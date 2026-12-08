# Modernization Plan — POS Pro v6.1 Rebuild

## Executive Summary
Rebuild as a modern, cloud-native, multi-tenant POS/ERP SaaS. Retain Flutter client for cross-platform parity; upgrade backend to Laravel 11 + PostgreSQL + Redis. Phase delivery for early value.

## Recommended Tech Stack

| Layer | Current | Recommended | Rationale |
|---|---|---|---|
| API | Laravel 10 | Laravel 11 + Octane (Swoole/RoadRunner) | Performance, native async, team familiarity |
| DB | MySQL | PostgreSQL 16 | JSONB, CTEs, row-level security, better types |
| Cache/Queue | file/database | Redis + Horizon | Scale, scheduled jobs, rate limiting |
| Auth | Sanctum | Sanctum + Policies + Laravel Permissions | Zero-trust, server-side enforcement |
| Multi-tenancy | Global scopes | stancl/tenancy or custom middleware | Row-level + schema options |
| Storage | local | S3-compatible (MinIO/R2/S3) | Durability, CDN |
| Search | none | Meilisearch/Typesense | Product/party search |
| Observability | none | Sentry + OpenTelemetry + Laravel Pulse | Errors, traces, metrics |
| CI/CD | none | GitHub Actions + Docker + Helm/K8s or Railway/Render | Reproducible deploys |
| Frontend | Flutter 3 (Riverpod+Provider) | Flutter 3.19+ (Riverpod 2 + go_router + freezed + dio) | Type-safe, modern nav, testable |
| Desktop | Flutter desktop | Flutter desktop + web (PWA) | Single codebase |
| Reporting | dompdf/Excel | PDF (pdf_lib) + Excel (xlsx) + Charts (fl_chart) | Consistent |
| Printing | esc_pos utils | esc_pos_bluetooth + platform channels | Reliable thermal |
| Real-time | none | Laravel Reverb (WebSockets) | Live POS sync, notifications |
| API Docs | none | OpenAPI/Scalar | Contract-first |

## Database Improvements
- Use `numeric(18,4)` for money, never float.
- Proper FKs, `ON DELETE RESTRICT`/`CASCADE` by domain.
- Soft deletes on all tenant-owned tables (`deleted_at`).
- Audit log table (entity, entity_id, action, diff, user_id, ip).
- Partition `sale_details`, `purchase_details`, `transactions` by date.
- Enum types for statuses (sale_status, payment_status, etc.).
- Row-level security policies for tenant isolation.
- Materialized views for dashboard KPIs.

## Architecture Patterns
- **Modules**: Bounded contexts (Catalog, Sales, Purchases, Inventory, Finance, HRM, Tenancy, Billing).
- **Commands/Queries**: CQRS-lite via Actions (Laravel Actions) + Resources.
- **Events**: Domain events for cross-module sync (stock, due, loyalty).
- **Policies**: Every mutation authorized via Policy.
- **API Versioning**: Header `Accept: application/vnd.pospro.v1+json`.
- **Idempotency**: `Idempotency-Key` header on POST/PUT.
- **Webhooks**: Outbound for sale/purchase/invoice events.

## Security Hardening
- Remove all nulled/license code.
- Rotate all secrets; use Vault/1Password/Env.
- Rate limit: 60 req/min auth, 300 req/min API.
- CSP, HSTS, Referrer-Policy, Permissions-Policy.
- Input validation: FormRequests + DTOs.
- SQL injection: Eloquent only, no raw where possible.
- File upload: type/size validation, virus scan (ClamAV), signed URLs.
- PII encryption at rest (credit cards not stored; tokenize via gateway).
- Audit login/failed login; lockout after 5 failures.

## Migration Strategy
1. **Schema diff**: Generate target PostgreSQL schema from ERD; write migration scripts.
2. **Data migration**: ETL scripts (Laravel seeds + custom) with dry-run + checksum.
3. **Dual-write period**: Write to both old/new for critical paths; compare.
4. **Cutover**: Read from new; old read-only; DNS switch.
5. **Rollback plan**: DB snapshot + feature flags.

## Phased Delivery

### Phase 0 — Foundation (Weeks 1-3)
- Repo setup, Docker, CI, linting, testing infra.
- Laravel 11 + Octane + PostgreSQL + Redis.
- Tenancy package, auth, RBAC, policies.
- Plan/Business/Branch/User CRUD + API.
- OpenAPI spec + Scalar docs.
- Flutter app scaffold: Riverpod 2, go_router, dio, freezed, codegen.

### Phase 1 — Catalog & Inventory (Weeks 4-7)
- Categories, Brands, Units, Vats, Warehouses, Racks, Shelves.
- Products (variations, serial, batch, expiry, images).
- Stock per (branch, warehouse, product, lot/expiry).
- Stock alerts, transfers, adjustments.
- Barcode/QR generate & scan.
- API + Flutter screens.

### Phase 2 — Sales & Purchases (Weeks 8-12)
- Parties (customers/suppliers) with credit limit, loyalty, wallet.
- POS Sale: cart, discounts, multi-payment, rounding, change.
- Sale Returns, Quotations, Invoices (PDF).
- Purchases, Purchase Returns.
- Due tracking & collection.
- Real-time stock decrement/increment.
- Thermal + PDF printing.

### Phase 3 — Finance (Weeks 13-16)
- Expense/Income categories & entries.
- Cash/Bank accounts, transactions, cheques.
- Chart of accounts (optional).
- Journal entries, trial balance.
- Reports: P&L, Balance Sheet, Cashflow, Party Ledger, Tax/VAT.
- Export PDF/Excel.

### Phase 4 — HRM (Weeks 17-20)
- Departments, Designations, Shifts.
- Employees, contracts, documents.
- Attendance (biometric/geo-fence optional).
- Leave types, requests, approvals, balances.
- Payroll: components, runs, payslips, statutory.
- HR reports.

### Phase 5 — SaaS & Super-Admin (Weeks 21-25)
- Plans, features, limits, pricing.
- Subscription lifecycle (trial, active, past_due, cancelled).
- Billing: invoices, payments (Stripe/PayPal/PhonePe/bKash/CinetPay), webhooks.
- Affiliates, commissions, withdrawals.
- CMS (pages, blogs, banners, testimonials).
- Roles/Permissions matrix UI.
- Notifications (email, SMS, in-app).
- Custom domains, white-label.

### Phase 6 — Advanced & Polish (Weeks 26-30)
- Multi-currency with daily rates.
- Advanced pricing (tier, customer-specific, promo).
- Purchase orders, goods receipt, 3-way match.
- Serial/batch tracking end-to-end.
- Loyalty points engine.
- KDS (kitchen display) for hospitality.
- Offline-first POS (IndexedDB/SQLite sync).
- Performance: query optimization, indexes, caching.
- Load testing, chaos engineering.
- Security audit, pen test.
- Documentation, runbooks.

## Risk Register

| Risk | Impact | Likelihood | Mitigation |
|---|---|---|---|
| Data migration fidelity | High | Medium | Automated reconciliation, dual-write, staged cutover |
| Flutter desktop/web parity gaps | Medium | Medium | Test matrix; fallback to web PWA |
| Thermal printer reliability | Medium | High | Abstract printer service; test matrix of models |
| Payment gateway compliance | High | Low | Use hosted fields; PCI SAQ-A |
| Multi-tenancy data leaks | Critical | Low | RLS + integration tests per tenant |
| Scope creep | High | High | Strict phase gates; change control board |
| Team skill gaps (Octane, Riverpod 2) | Medium | Medium | Training sprints; pair programming |

## Success Metrics
- API p95 < 200ms; p99 < 500ms.
- Zero critical/severe security findings.
- 99.9% uptime SLA.
- Migration data accuracy 100% (checksum match).
- Feature parity checklist 100% by Phase 5.
- Test coverage > 80% (unit) + critical E2E.

## Estimated Effort
| Phase | Backend (dev-weeks) | Frontend (dev-weeks) | QA/DevOps |
|---|---|---|---|
| 0 | 3 | 2 | 1 |
| 1 | 4 | 3 | 1 |
| 2 | 5 | 4 | 2 |
| 3 | 4 | 3 | 1 |
| 4 | 4 | 3 | 1 |
| 5 | 5 | 4 | 2 |
| 6 | 5 | 4 | 2 |
| **Total** | **30** | **23** | **10** |

~2-2.5 FTE-years with 2 backend + 1 frontend + 0.5 QA/DevOps.

## Next Steps
1. Stakeholder sign-off on scope/phases.
2. Provision repos, CI, environments (dev/staging/prod).
3. Begin Phase 0 sprint 1.
4. Weekly demo + retro.