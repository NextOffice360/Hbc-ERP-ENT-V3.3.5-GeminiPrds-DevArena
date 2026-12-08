# POS Pro v6.1 — Reverse-Engineering Report (Candela RMS / POSpro SaaS)

**Source:** `H:\REA-Reverse-Engineering-Projects-2027\Raw\POS Pro v6.1 Nulled1`
**Date:** 2026-12-07
**Scope:** Super-Admin Laravel backend + POS Pro Flutter app (mobile/desktop/web)

## 1. System Overview
POS Pro is a multi-tenant SaaS POS & inventory system. A Laravel 10 backend serves a web Super-Admin panel and a REST API (`/api/v1`) consumed by a Flutter client. Businesses subscribe to plans, then run POS operations (sales, purchases, returns, stock, dues, expenses/incomes, HRM, multi-branch, warehouse, reports) per tenant.

## 2. Technology Stack
| Layer | Technology |
|---|---|
| Backend | Laravel 10, PHP >=8.1, Sanctum auth, Spatie permissions, MySQL |
| Frontend | Flutter 3 (Dart >=3.0), Riverpod + Provider, http |
| Platforms | Android, iOS, Web, Windows, Linux, macOS |
| Reports | dompdf, Excel (Maatwebsite), thermal printing (esc_pos_utils_plus) |
| Infra | cPanel-style shared hosting, queue/cache/filesystem configurable, SMTP/SMS/payment gateways |

## 3. Architecture
- Multi-tenant: `Business` owns branches, users, parties, products, sales, purchases, etc.
- Subscription-gated: `Plan` → `PlanSubscribe` per business; will_expire checks in API client.
- Role/permission: Spatie roles/permissions; `BranchScope` global scope filters by active branch.
- API: REST under `/api/v1`, Bearer token; 401 auto-logout; subscription expiry check; permission gating client-side.
- Add-ons as separate modules: HRM, Warehouse, Multi-Branch, Thermal Printer, bKash, Social Login, CinetPay, Custom Domain, Business Web.

## 4. Business Domain Coverage
Core POS: Products (variations, brands, categories, units, models, racks, shelves), Sales, Purchases, Returns (sale/purchase), Stock, Due collection, Transfers, Combo products, VAT/Tax, Invoices, Quotations.
Finance: Expenses/expense categories, Incomes/income categories, Cash & bank, cheques, transactions, loss/profit, balance sheet, cashflow, party ledger.
Inventory: Warehouse, stock list, product history, alert qty, expiry.
HRM: Departments, designations, shifts, employees, leave types/leaves, holidays, attendance, payroll.
Admin/SaaS: Plans, subscriptions, businesses, business categories, affiliates, banners/blogs/comments/testimonials, CMS, messages, currencies, gateways, roles/permissions, settings (system + business invoice + currency), notifications, custom domains.

## 5. Database Design (key entities)
See `backend-inventory.md` §1/§2. Core ERD:
Business 1..* Branch, User, Party, Product, Sale, Purchase, Expense, Income, Warehouse
Sale 1..* SaleDetails; Purchase 1..* PurchaseDetails; returns reference sale/purchase.
Product *..1 Category, Brand, Unit, Vat, Warehouse, Rack, Shelf, ProductModel; *..* Variation.
Stock per (business, product, branch, expire_date).
Plan 1..* PlanSubscribe 1..1 Business.

## 6. UI/UX Patterns
Flutter Material; bottom navigation; shimmer loading; empty states; modal bottom sheets; PDF/thermal invoice printing; barcode scanning; multi-payment; subscription check screens; permission-gated buttons.

## 7. Integrations
Payment gateways (PayPal, Stripe, PhonePe, bKash, CinetPay, manual), SMS gateways, SMTP email, file storage, barcode/QR, Bluetooth thermal printers, webview.

## 8. Findings & Risks
- Nulled/cracked build: license checks (`license_verifier`) present; legal/compliance risk.
- Mixed state management (Riverpod + Provider) and inconsistent repo patterns.
- Client-side permission gating only; server must enforce.
- Subscription expiry handled client-side; needs server enforcement.
- No test suite visible; no CI.
- Shared-hosting oriented; queue/cache drivers default sync/file.
- Hardcoded base URL `https://pospro.acnoo.com/api/v1`.
- Soft-delete only on Branch; data integrity concerns.
- Money stored as decimal-ish; need precise decimal handling in rebuild.
- Multi-currency rate handling needs audit.

## 9. Modernization Recommendations
- Backend: Laravel 11 or NestJS/Go? Recommend keep Laravel (team familiarity) upgraded to 11 with Octane/Sail, PostgreSQL, Redis, S3, queues, Horizon.
- Frontend: Flutter 3.x with Riverpod-only, go_router, dio, freezed, codegen. Or web-first React/Next.js + mobile Flutter. Recommend Flutter for parity + web.
- DB: PostgreSQL with proper FKs, enums, audit tables, soft deletes, money as numeric.
- Auth: Sanctum + RBAC with policy-based authorization server-side.
- Multi-tenancy: row-level tenant scoping via middleware + global scopes; dedicated tenant DB optional.
- Observability: Sentry, structured logging, audit log.
- CI/CD: GitHub Actions, tests (Pest + Flutter tests), Docker.
- Security: remove nulled code, license verification, secrets management, rate limiting, input validation.

## 10. Phased Rebuild Plan
Phase 0: Discovery & documentation (this report).
Phase 1: Architecture & data model design (ERD, API contract, RBAC matrix).
Phase 2: Backend foundation (auth, tenants, plans, users, branches, settings).
Phase 3: Core catalog & inventory (products, categories, brands, units, warehouses, stock).
Phase 4: Transactions (sales, purchases, returns, dues, transfers).
Phase 5: Finance (expenses, incomes, cash/bank, reports).
Phase 6: HRM module.
Phase 7: Client app (Flutter) feature parity.
Phase 8: Integrations (payments, SMS, email, printing).
Phase 9: Migration & data import tools.
Phase 10: QA, security audit, performance, launch.

## 11. Deliverables Index
- `docs/backend-inventory.md`
- `docs/frontend-inventory.md`
- `docs/00-reverse-engineering-report.md`
- `docs/feature-inventory.md` (next)
- `docs/screen-inventory.md` (next)
- `docs/workflow-map.md` (next)
- `docs/modernization-plan.md` (next)