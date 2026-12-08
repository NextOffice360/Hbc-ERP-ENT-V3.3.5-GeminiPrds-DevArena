# Modernization Plan — Mint POS v1.0.0 → Modern ERP/POS

## 1. Vision
Transform Mint POS from a **Windows-only, single-tenant desktop app** into a **cloud-native, multi-tenant, offline-first, cross-platform POS/ERP** serving retail, restaurants, and multi-shop chains, with first-class tax compliance (FBR/PRA/KPRA/UAE FTA).

---

## 2. Current State Summary (from RE)

| Dimension | Current | Pain |
|---|---|---|
| Platform | Windows desktop (WebView2) | No macOS/Linux/mobile |
| Database | Local PG 16 (single instance) | SPOF, no replication, heavy installer |
| Money | `double precision` | Rounding errors |
| Auth | PIN hash (algo unknown), no RBAC | Security gaps |
| Secrets | Plaintext `.env` + DB | Critical risk |
| Printing | PowerShell + System.Drawing | Slow, Windows-only |
| Sync | Watermark + tombstones | Fragile conflict resolution |
| Tax | Direct API calls, no retry | Lost invoices |
| Testing | None visible | Regression risk |
| Observability | Crashpad only | Blind in production |

---

## 3. Target Architecture

```
┌─────────────────────────────────────────────────────┐
│  Clients: Web (PWA), Desktop (Tauri), Mobile (RN)   │
└──────────────────────┬──────────────────────────────┘
                       │ HTTPS / WebSocket
┌──────────────────────▼──────────────────────────────┐
│  API Gateway (Fastify/Node or Axum/Rust)            │
│  ┌──────────┐ ┌──────────┐ ┌────────────┐          │
│  │ Auth/RBAC│ │ POS Core │ │ Sync Svc   │          │
│  └──────────┘ └──────────┘ └────────────┘          │
│  ┌──────────┐ ┌──────────┐ ┌────────────┐          │
│  │ Tax Svc  │ │ Print Svc│ │ Report Svc │          │
│  └──────────┘ └──────────┘ └────────────┘          │
└──────────────────────┬──────────────────────────────┘
                       │
        ┌──────────────┼──────────────┐
        ▼              ▼              ▼
   PostgreSQL 16    Redis Cache    S3/Blob (images)
   (multi-tenant,   (sessions,    (receipts,
    RLS, numeric)    rate limits)   invoices)
        │
        ▼
   Cloud Sync (event outbox + CDC)
```

---

## 4. Recommended Tech Stack

| Layer | Choice | Rationale |
|---|---|---|
| **Desktop** | Tauri 2 (Rust) | 10x smaller than Electron, secure, cross-platform |
| **Web** | Next.js 14 (App Router) | SSR, RSC, edge-ready |
| **Mobile** | React Native (Expo) | Shared logic with web, OTA updates |
| **UI** | Tailwind + shadcn/ui + Radix | Accessible, themeable, consistent |
| **State** | Zustand + Immer + TanStack Query | Simple, cache-aware |
| **Backend** | Fastify (Node) or Axum (Rust) | Type-safe, high-perf, OpenAPI |
| **ORM** | Prisma (Node) / SQLx (Rust) | Migrations, type-safe queries |
| **DB** | PostgreSQL 16 (managed: RDS/Supabase) | Keep, but managed + RLS |
| **Cache** | Redis (Upstash) | Sessions, rate limits, pub/sub |
| **Queue** | BullMQ (Redis) / SQS | Tax retry, sync, print jobs |
| **Print** | node-escpos / rust-escpos | Native ESC/POS, no PowerShell |
| **Auth** | JWT (short-lived) + refresh + PIN + RBAC | Secure, stateless |
| **Secrets** | OS keychain (desktop) / Vault (cloud) | No plaintext |
| **Sync** | Event outbox + CDC (Debezium) | Reliable, ordered |
| **Observability** | OpenTelemetry + Sentry + Grafana | Full visibility |
| **CI/CD** | GitHub Actions + Docker | Automated, reproducible |
| **Testing** | Vitest + Playwright + k6 | Unit, e2e, load |

---

## 5. Data Migration Strategy

### 5.1 Schema Changes
| Current | Target |
|---|---|
| `double precision` money | `numeric(12,2)` |
| No FKs | Add FKs with `ON DELETE` policies |
| `text` for IDs | `uuid` (server) / `text` (offline) |
| `timestamp` (no TZ) | `timestamptz` |
| Single-tenant | `shop_id` + `tenant_id` on all tables |
| No RBAC | `roles`, `permissions`, `role_permissions`, `user_roles` |
| Soft-delete triggers | `deleted_at` timestamp + outbox events |
| No audit log | `audit_log` (actor, action, entity, diff, timestamp) |

### 5.2 Migration Script
1. Export `mint_db` → dump (done: `mint_db_schema.sql`, `mint_db_data.sql`)
2. Transform: `double` → `numeric`, add `tenant_id`/`shop_id`, generate UUIDs
3. Load into new schema via ETL (Python + SQLAlchemy or Node + Prisma)
4. Validate row counts + checksums
5. Parallel run: old app reads old DB, new app reads new DB (shadow mode)
6. Cutover: redirect traffic, archive old DB

### 5.3 Rollback Plan
- Keep old DB snapshot for 90 days
- Feature flags to switch between old/new sync
- Blue-green deployment for cloud services

---

## 6. Phased Rebuild Plan (Detailed)

### Phase 0 — Discovery & Spec (4 weeks)
**Deliverables:**
- Complete feature spec (this doc + feature-inventory.md)
- User journey maps
- Data dictionary
- Risk register
- Stakeholder sign-off

**Activities:**
- Deeper RE of installer payload (extract embedded PG, frontend bundle)
- Extract EBWebView cache (JS bundle → route/component mapping)
- Identify all API calls (network capture during app usage)
- Document business rules from DB constraints + triggers

### Phase 1 — Foundation (6 weeks)
**Deliverables:**
- New DB schema (Prisma migrations)
- Auth service (PIN + JWT + RBAC)
- Config service
- Terminal pairing (vault lock equivalent)
- CI/CD pipeline
- Dev environment (Docker Compose)

**Tech:**
- PostgreSQL 16 (Docker)
- Redis (Docker)
- Fastify + Prisma
- GitHub Actions

### Phase 2 — Core POS (8 weeks)
**Deliverables:**
- Product catalog CRUD
- Category/subcategory management
- Sales checkout (cart, payment, discount)
- Held orders + KOT
- Shift management (open/close, cash drops)
- Receipt printing (ESC/POS)
- Basic reports (sales, shift)

**Acceptance:**
- Can complete full sale cycle
- Print receipt < 2s
- Offline mode works (local DB)

### Phase 3 — Inventory & Procurement (6 weeks)
**Deliverables:**
- Purchase orders / GRN
- Purchase returns
- Supplier management
- Stock adjustments
- Multi-shop (OSM) → multi-tenant
- Stock transfers
- Low stock alerts

### Phase 4 — CRM, Loyalty, Accounting (4 weeks)
**Deliverables:**
- Customer/supplier CRM
- Ledger (debit/credit)
- Credit limits & balances
- Loyalty program (earn/redeem)
- Discount campaigns
- Staff HR (salary, commission, RFID)

### Phase 5 — Tax Integrations (4 weeks)
**Deliverables:**
- FBR integration (sandbox + production)
- PRA integration
- KPRA integration
- UAE FTA integration
- Retry queue + dead letter
- Invoice storage (S3)
- Tax reports

### Phase 6 — Sync & Multi-Terminal (6 weeks)
**Deliverables:**
- Event outbox pattern
- Terminal pairing & heartbeat
- Cloud sync (push/pull)
- Conflict resolution (last-write-wins + merge)
- Offline-first with sync on reconnect
- Mobile order intake

### Phase 7 — Web/Mobile Portal (6 weeks)
**Deliverables:**
- Owner dashboard (Next.js)
- Multi-shop overview
- Remote stock view
- Reports (sales, inventory, shift, commission)
- Mobile companion (React Native)
- Push notifications

### Phase 8 — QA, Migration, Rollout (4 weeks)
**Deliverables:**
- E2E test suite (Playwright)
- Load testing (k6)
- Data migration validation
- Parallel run (2 weeks)
- Cutover + training
- Post-launch monitoring

**Total: 48 weeks (11 months)**

---

## 7. Modernization Priorities (MoSCoW)

### Must Have (P0)
- Sales checkout + receipt printing
- Product catalog + stock
- Shift management
- Customer/supplier CRM
- Basic reporting
- FBR integration (Pakistan market)
- Offline mode

### Should Have (P1)
- Multi-shop (OSM → multi-tenant)
- Loyalty program
- Discount campaigns
- Purchase/GRN
- KOT / kitchen printing
- Cloud sync

### Could Have (P2)
- Mobile companion app
- Web owner portal
- Advanced analytics
- UAE FTA integration
- RFID login
- Weighted/scale items

### Won't Have (v1)
- Full ERP (manufacturing, HR, payroll beyond staff)
- Multi-language (beyond English/Urdu)
- AI forecasting

---

## 8. Risk Register

| Risk | Impact | Mitigation |
|---|---|---|
| Data migration corruption | High | Checksums, parallel run, rollback |
| Sync conflicts lose data | High | Event sourcing, conflict UI |
| Tax API downtime | Medium | Retry queue, manual fallback |
| Printer incompatibility | Medium | Support common ESC/POS, PDF fallback |
| User adoption | Medium | Training, parallel run period |
| Scope creep | High | Strict MoSCoW, phase gates |
| Security breach | Critical | Pen test, OWASP audit, secrets mgmt |
| Performance (multi-shop) | Medium | Indexing, caching, pagination |

---

## 9. Success Metrics

| Metric | Target |
|---|---|
| Sale checkout time | < 3s (from scan to receipt) |
| Receipt print time | < 2s |
| Sync latency | < 5s for 95% of changes |
| Uptime | 99.9% (cloud), 100% (offline POS) |
| Test coverage | > 80% (unit), 100% (critical paths e2e) |
| Installer size | < 50 MB (vs 377 MB) |
| Migration accuracy | 100% row count + checksum match |

---

## 10. Team & Resources (Estimate)

| Role | Count | Phases |
|---|---|---|
| Tech Lead / Architect | 1 | All |
| Backend Engineer | 2 | 1-6 |
| Frontend Engineer | 2 | 2-7 |
| Mobile Engineer | 1 | 6-7 |
| QA Engineer | 1 | 3-8 |
| DevOps | 1 | 1, 6, 8 |
| Product Owner | 1 | All |
| **Total** | **9** | |

---

## 11. Next Steps (Immediate)

1. **Extract frontend bundle** from installer / EBWebView cache → map all routes & components
2. **Network capture** during app usage → document all API calls
3. **Deeper binary analysis** of `Mint_POS_Setup_v1.0.0.exe` (Ghidra/PE) → find embedded resources
4. **Interview stakeholders** for business rules not in DB
5. **Prototype** Tauri + Fastify + Prisma scaffold
6. **Set up** Docker dev environment + CI/CD

---

*This plan is derived from evidence (DB schema, installer, app dirs, print worker). All estimates are planning guidelines subject to refinement after Phase 0.*
