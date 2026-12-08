# Instamsgs — Security Audit & Threat Model

## 1. Threat Model (STRIDE)

### 1.1 Assets
| Asset | Classification | Impact if Compromised |
|-------|----------------|----------------------|
| Customer PII (contacts, messages) | Confidential | High (GDPR, privacy laws) |
| Conversation history | Confidential | High |
| Knowledge base content | Proprietary | Medium-High |
| API tokens / credentials | Secret | Critical |
| Billing / payment data | Confidential | High |
| Workspace configuration | Internal | Medium |
| Audit logs | Integrity-critical | High |
| Embeddings / vectors | Proprietary | Medium |

### 1.2 Actors
| Actor | Trust Level | Access |
|-------|-------------|--------|
| End Customer | Untrusted | Channel messages only |
| Agent | Semi-trusted | Assigned conversations, KB, Deals |
| Admin | Trusted | Full workspace |
| Platform Admin | Highly trusted | All workspaces (audited) |
| Developer (API) | Semi-trusted | Scoped tokens |
| Webhook Consumer | Untrusted | Signed payloads only |
| Attacker (External) | Untrusted | None |

### 1.3 STRIDE Analysis

| Threat | Vectors | Mitigations |
|--------|---------|-------------|
| **Spoofing** | Stolen credentials, session hijacking, token theft | MFA, short-lived JWT, refresh token rotation, device tracking, IP binding |
| **Tampering** | Message injection, webhook replay, DB injection | HMAC webhook signatures, parameterized queries, immutable audit log, CSP |
| **Repudiation** | Deny actions taken | Immutable audit log, signed webhook deliveries, non-repudiation timestamps |
| **Information Disclosure** | Data leakage via API, logs, errors, cache | RLS, field-level encryption, error sanitization, log redaction, cache headers |
| **Denial of Service** | API flood, webhook spam, queue exhaustion | Rate limiting (per IP/workspace/token), queue depth limits, circuit breakers, WAF |
| **Elevation of Privilege** | RBAC bypass, workspace escape, plugin exploit | RLS enforcement, plugin sandboxing, least-privilege tokens, code review |

## 2. Authentication Security

### 2.1 Password Policy
- Min 12 chars, entropy check (zxcvbn ≥ 3)
- Breach check (HaveIBeenPwned API)
- Argon2id hashing (memory=64MB, iterations=3, parallelism=4)
- No password hints, no recovery questions

### 2.2 Session Management
| Parameter | Value |
|-----------|-------|
| Access Token (JWT) | 15 min, RS256, `aud`, `iss`, `sub`, `workspace_id`, `role`, `scopes` |
| Refresh Token | 30 days, rotating, one-time use, stored hashed |
| Session Cookie | `Secure`, `HttpOnly`, `SameSite=Strict`, `__Host-` prefix |
| CSRF | Double-submit cookie + `X-CSRF-Token` header |
| Concurrent Sessions | Max 5 per user (configurable) |
| Idle Timeout | 30 min (configurable) |
| Absolute Timeout | 8 hours (re-auth required) |

### 2.3 Multi-Factor Authentication
- TOTP (RFC 6238) — primary
- WebAuthn / Passkeys — secondary
- Recovery codes (10, single-use)
- Enforced for Admins, optional for Agents

### 2.4 API Token Security
- Opaque tokens (random 32 bytes), stored as bcrypt hash
- Scoped abilities (fine-grained)
- Expiry (max 5 years)
- Rotation on revocation
- Last-used tracking
- IP allowlist (optional per token)

## 3. Authorization

### 3.1 RBAC Model
```yaml
Roles:
  - admin: [workspace:*, contacts:*, conversations:*, deals:*, automations:*, billing:*, settings:*]
  - agent: [conversations:read, conversations:write, contacts:read, kb:read, deals:read, deals:write, lead_forms:read]

Permissions: {resource}:{action} (e.g., deals:write)
Resource Ownership: workspace_id on all entities
```

### 3.2 ABAC Rules
- Agents can only access conversations assigned to them or in "Waiting" state
- Admins can access all workspace data
- Cross-workspace access: denied (RLS)
- API tokens: ability-based, no role inheritance

### 3.3 Workspace Isolation
- PostgreSQL Row Level Security on all tables
- Middleware sets `SET LOCAL app.current_workspace = '<uuid>'`
- Admin bypass requires `app.admin_bypass = 'true'` (audited)
- Integration tests verify isolation

## 4. Data Protection

### 4.1 Encryption
| Data | At Rest | In Transit |
|------|---------|------------|
| Database | AES-256 (PG TDE / volume encryption) | TLS 1.3 |
| Object Storage | SSE-KMS (AWS) / SSE-C (MinIO) | TLS 1.3 |
| Redis | TLS + AUTH | TLS 1.3 |
| Backups | AES-256 (KMS) | TLS 1.3 |
| Secrets | HashiCorp Vault (AES-256-GCM) | mTLS |
| Local DB (Desktop/Mobile) | SQLCipher (AES-256) | N/A |

### 4.2 Key Management
- **DEK**: Per-workspace data encryption keys (Vault)
- **KEK**: Master key in HSM / Cloud KMS
- **Rotation**: Annual DEK rotation, immediate on breach
- **Access**: Services request DEK via Vault agent sidecar

### 4.3 PII Handling
- Email, phone: encrypted at rest (column-level)
- Message content: encrypted at rest
- Search: blind index (HMAC-SHA256) for exact match
- Export: user-initiated only, logged

### 4.4 Data Retention
| Data | Retention | Deletion |
|------|-----------|----------|
| Messages | Indefinite (user-controlled) | Soft delete → purge 30d |
| Contacts | Indefinite | Soft delete → purge 30d |
| Conversations | Indefinite | Soft delete → purge 30d |
| Audit Logs | 7 years (compliance) | Immutable, no delete |
| Analytics Events | 2 years | Auto-purge |
| Webhook Deliveries | 90 days | Auto-purge |
| API Token Hashes | Until revoked + 1 year | Auto-purge |

## 5. Network Security

### 5.1 Perimeter
```
Internet → WAF (AWS WAF / Cloudflare) → ALB → Kong (mTLS) → Services
                              │
                              └─ DDoS protection, rate limiting, bot mitigation
```

### 5.2 Service Mesh (Future)
- Istio / Linkerd for mTLS between services
- Authorization policies per service
- Traffic encryption, observability

### 5.3 Egress Control
- Services: allowlist only (API providers, Vault, DB)
- Plugins: sandboxed, no direct egress (via proxy)
- Build: no internet in build containers (cached deps)

### 5.4 Certificate Management
- Public: ACM / Let's Encrypt (auto-renew)
- Internal: cert-manager + Vault PKI (mTLS)
- Pinning: Mobile apps pin CA, Desktop uses system store

## 6. Application Security

### 6.1 Input Validation
- All APIs: JSON Schema validation (Ajv)
- File uploads: MIME verification, magic bytes, size limits, virus scan (ClamAV)
- No eval, no dynamic code execution
- Template rendering: sandboxed (Nunjucks with safe filters)

### 6.2 Output Encoding
- HTML: React auto-escapes
- JSON: Content-Type `application/json; charset=utf-8`
- CSV: Formula injection prevention (prefix `'`)

### 6.3 Security Headers
```http
Content-Security-Policy: default-src 'self'; script-src 'self' 'wasm-unsafe-eval'; style-src 'self' 'unsafe-inline'; img-src 'self' data: https:; font-src 'self' data:; connect-src 'self' wss: https:; frame-ancestors 'none'; base-uri 'self'; form-action 'self'
Strict-Transport-Security: max-age=31536000; includeSubDomains; preload
X-Content-Type-Options: nosniff
X-Frame-Options: DENY
Referrer-Policy: strict-origin-when-cross-origin
Permissions-Policy: camera=(), microphone=(), geolocation=()
Cross-Origin-Opener-Policy: same-origin
Cross-Origin-Resource-Policy: same-origin
```

### 6.4 Dependency Management
- `pnpm audit` + `npm audit` in CI
- Renovate for automated updates
- SBOM generation (Syft)
- License compliance (FOSSA)
- No unpinned dependencies

### 6.5 Plugin Sandboxing (Self-Hosted)
- gVisor / Kata Containers
- CPU/memory limits (cgroups)
- No host network, no host filesystem
- Syscall filtering (seccomp)
- Egress via sidecar proxy (allowlist)
- Secrets via Vault CSI driver

## 7. Webhook Security

### 7.1 Signature Verification
```python
def verify(payload: bytes, signature: str, secret: str, timestamp: str) -> bool:
    # signature = "sha256=" + HMAC_SHA256(secret, f"{timestamp}.{payload}")
    expected = "sha256=" + hmac.new(secret.encode(), f"{timestamp}.{payload}".encode(), hashlib.sha256).hexdigest()
    return hmac.compare_digest(signature, expected)
```

### 7.2 Replay Protection
- Timestamp tolerance: ±5 minutes
- Nonce tracking (Redis, 24h TTL)
- Idempotency key per delivery

### 7.3 Delivery Guarantees
- At-least-once (with idempotency)
- Exponential backoff retry
- Dead letter queue after max retries
- Delivery logs retained 90 days

## 8. Compliance

### 8.1 GDPR
- Lawful basis: Contract (Art 6.1.b), Legitimate Interest (Art 6.1.f)
- DPA with subprocessors
- Data Processing Addendum available
- Rights: Access, Rectification, Erasure, Portability, Restriction, Objection
- DPO: designated
- Breach notification: 72h

### 8.2 SOC 2 Type II
- Security, Availability, Confidentiality
- Annual audit
- Controls: Access control, Encryption, Monitoring, Incident response, Change management

### 8.3 Other
- CCPA: California residents rights
- HIPAA: Not supported (no BAA)
- PCI DSS: Not in scope (no card data)

## 9. Incident Response

### 9.1 Phases
1. **Detect**: Alerts (PagerDuty), user reports, audit log anomalies
2. **Triage**: Severity (SEV-1 to SEV-4), assign incident commander
3. **Contain**: Revoke tokens, block IPs, disable plugins, snapshot DB
4. **Eradicate**: Root cause, patch, rotate keys, purge malicious data
5. **Recover**: Restore from backup, verify integrity, gradual rollout
6. **Learn**: Postmortem (blameless), action items, update runbooks

### 9.2 Runbooks
- Credential compromise
- Data exfiltration
- Ransomware
- Supply chain attack
- Insider threat

## 10. Security Testing

| Test | Frequency | Tool |
|------|-----------|------|
| SAST | Every PR | CodeQL, Semgrep |
| DAST | Weekly | OWASP ZAP |
| Dependency Scan | Daily | Snyk, Dependabot |
| Container Scan | Every build | Trivy, Grype |
| Penetration Test | Annual | External firm |
| Bug Bounty | Continuous | HackerOne |
| Red Team | Annual | Internal/External |
| Chaos Engineering | Quarterly | Litmus |

## 11. Secure Development Lifecycle

1. **Requirements**: Threat model new features
2. **Design**: Security review (Architecture Review Board)
3. **Code**: Secure coding standards, pair review
4. **Test**: SAST/DAST in pipeline, security unit tests
5. **Deploy**: Signed images, policy enforcement (Kyverno)
6. **Operate**: Monitoring, alerting, patch management
7. **Retire**: Secure decommission, data sanitization

## 12. OWASP Top 10 Mapping

| Risk | Mitigation |
|------|------------|
| A01: Broken Access Control | RLS, RBAC/ABAC, integration tests |
| A02: Cryptographic Failures | TLS 1.3, AES-256, Argon2id, Vault |
| A03: Injection | Parameterized queries, validation, CSP |
| A04: Insecure Design | Threat modeling, secure defaults |
| A05: Security Misconfiguration | IaC scanning, hardening, least privilege |
| A06: Vulnerable Components | Dependency scanning, SBOM, Renovate |
| A07: Auth Failures | MFA, short JWT, rotation, rate limiting |
| A08: Software Integrity | Signed builds, SBOM, provenance (SLSA) |
| A09: Logging Failures | Structured logs, audit trail, alerting |
| A10: SSRF | Egress allowlist, no user-controlled fetch |

## 13. Security Architecture Diagram

```mermaid
graph TB
    subgraph "Edge"
        WAF[WAF + DDoS]
        ALB[ALB + TLS 1.3]
    end
    
    subgraph "Gateway"
        Kong[Kong + mTLS]
        RateLimit[Rate Limiting]
        Auth[OIDC Introspection]
        CSP[CSP Headers]
    end
    
    subgraph "Services"
        Svc[Microservices]
        RLS[PostgreSQL RLS]
        Vault[Vault Secrets]
        Audit[Audit Log]
    end
    
    subgraph "Data"
        PG[(PostgreSQL + TDE)]
        Redis[(Redis + TLS)]
        CH[(ClickHouse)]
        S3[(S3 + SSE-KMS)]
    end
    
    subgraph "Client"
        Web[Web App]
        Desk[Desktop]
        Mob[Mobile]
        Ext[Extension]
    end
    
    Web --> WAF
    Desk --> WAF
    Mob --> WAF
    Ext --> WAF
    WAF --> ALB
    ALB --> Kong
    Kong --> RateLimit
    Kong --> Auth
    Kong --> CSP
    Auth --> Svc
    Svc --> RLS
    Svc --> Vault
    Svc --> Audit
    Svc --> PG
    Svc --> Redis
    Svc --> CH
    Svc --> S3
```

## 14. Security Checklist for Releases

- [ ] Threat model updated
- [ ] SAST/DAST clean
- [ ] Dependencies scanned
- [ ] Container scanned
- [ ] Secrets not in code
- [ ] CSP tested
- [ ] Rate limits verified
- [ ] Auth flows tested
- [ ] RLS policies tested
- [ ] Audit logs verified
- [ ] Backup/restore tested
- [ ] Incident runbook current

---

*This document is reviewed quarterly. Last updated: 2024-12-08*
