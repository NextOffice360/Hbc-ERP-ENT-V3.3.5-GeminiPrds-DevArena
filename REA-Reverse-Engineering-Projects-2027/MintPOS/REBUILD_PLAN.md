# Mint POS — Reverse Engineering & Modernization/Rebuild Plan

**Source application:** Mint POS v1.0.0 (https://mintpos.pk/)
**Installer:** `Mint_POS_Setup_v1.0.0.exe` (377 MB, PE32+ GUI, x86-64)
**Installed locations:** `%LOCALAPPDATA%\com.mint.pos`, `%LOCALAPPDATA%\Mint Pos`, `%LOCALAPPDATA%\Maniac Technologies\Mint Pos`
**Database:** PostgreSQL 16.2 local, DB `mint_db`, user `postgres` / password `mintpos123`
**Output folder:** `H:\REA-Reverse-Engineering-Projects-2027\MintPOS`

---

## 1. Executive Summary

Mint POS is a desktop Point-of-Sale system built on a **web-technology shell** (Edge WebView2 / `EBWebView` user data, Electron-style app data under `com.mint.pos` and `Maniac Technologies`) with a **local PostgreSQL 16** database. It targets the Pakistani retail/restaurant market (FBR, PRA tax authorities) and includes multi-terminal, multi-shop, cloud-sync, loyalty, and hardware (printer) integration. The reverse-engineered evidence (DB schema, installer, print worker, env) confirms a feature-rich POS/ERP-lite product.

---

## 2. Technology Stack (Reverse-Engineered)

| Layer | Evidence | Inferred Stack |
|---|---|---|
| Desktop shell | `EBWebView` (Edge WebView2), `com.mint.pos`, `Maniac Technologies` dirs | Electron or Tauri with WebView2 backend (Windows) |
| UI | Web frontend rendered in WebView | HTML/CSS/JS (likely React/Vue) |
| Backend/DB access | `application_name = 'mint_pos_backend'` (vault lock), local PG | Node.js/Electron main process talking to PG via `pg` |
| Database | PostgreSQL 16.2 (`pg_dump` 16.2) | PostgreSQL 16 |
| Installer | `installbuilder_installer.log`, InstallBuilder | InstallBuilder (BitRock) installer bundling PG |
| Print | `mint_pos_print_worker.ps1` (PowerShell + System.Drawing) | Image-based receipt printing via PowerShell worker |
| Cloud sync | `cloud_synced_at`, `synced_at`, deleted_*_log tables, watermarks | Bi-directional cloud sync with soft-delete tombstones |
| Tax | FBR, PRA, KPRA, UAE TRN fields | Pakistan tax authority integrations + UAE |
| Hardware | `printer_areas`, `printer_area_links`, drawer log | ESC/POS-style area-based kitchen printing, cash drawer |

---

## 3. System Architecture

```
┌─────────────────────────────────────────────────────┐
│  Desktop App (Electron/WebView2)                    │
│  ┌──────────────┐  ┌────────────────────────────┐   │
│  │ Renderer UI  │  │ Main/Backend Process       │   │
│  │ (web)        │◄►│ (Node, app_name=mint_pos_backend)│
│  └──────────────┘  └────────────┬───────────────┘   │
└─────────────────────────────────┼───────────────────┘
                                  │
        ┌─────────────────────────┼──────────────────┐
        ▼                         ▼                  ▼
   PostgreSQL 16 (local)    Cloud Sync API     Tax APIs (FBR/PRA/KPRA)
   mint_db                  (watermarks,      (invoice numbers)
                            tombstones)
        │
        ▼
   PowerShell print worker (receipt images → printer)
```

**Key architectural traits observed:**
- Single-tenant-per-machine DB (local PG), multi-terminal via `pos_terminal_data` (MAIN_SERVER role).
- "Vault lock": `pos_terminal_data.terminal_role`/`terminal_id` cannot be changed unless `application_name='mint_pos_backend'` — anti-tampering.
- Soft-delete + tombstone logs for cloud sync reconciliation.
- `updated_at` trigger skips bump when only watermark columns change (avoids sync loops).

---

## 4. Database Design (ERD Summary)

42 tables. Core domains:

**Catalog:** `categories`, `subcategories`, `products`, `product_variants`
**Parties/HR:** `parties` (customers/suppliers/staff with PIN, salary, commission, RFID)
**Sales:** `sales`, `sale_items`, `held_orders`, `voided_items`
**Purchases:** `purchases`, `purchase_items`, `purchase_returns`, `purchase_return_items`
**Cash/Shifts:** `shifts`, `cash_drops`, `drawer_log`
**Inventory/OSM (multi-shop):** `osm_offline_shops`, `osm_shop_inventory`, `osm_stock_transfers`, `osm_offline_logs`
**Loyalty:** `loyalty_accounts`, `loyalty_transactions`
**Accounting:** `ledgers`
**Discounts:** `discount_campaigns`
**Printers:** `printer_areas`, `printer_area_links`
**Config:** `pos_user_preferences`, `pos_terminal_data`
**Cloud sync tombstones:** `deleted_*_log` (11 tables), `cloud_deleted_held_orders_watermark`

**Notable columns:** products support weighted items, scale barcodes, expiry, prescriptions, dietary, FBR HS codes/UOM/rate/sale type. Sales support split payment, commission, daily order numbers, reprint logs, FBR/PRA/KPRA invoice numbers, UAE TRN. Preferences support FBR sandbox, PRA full config, loyalty, salesman feature, country profile.

---

## 5. Feature Inventory (Evidence-Based)

| # | Feature | Evidence |
|---|---|---|
| 1 | Product catalog with categories/subcategories | `products`, `categories`, `subcategories` |
| 2 | Product variants (size/color) | `product_variants` |
| 3 | Weighted/scale items, PLU, tare, shrinkage | `products.is_weighted`, `plu_code`, `scale_*`, `tare_weight` |
| 4 | Expiry/batch tracking | `track_expiry`, `expiry_days`, `batch_number` |
| 5 | Prescription-required items | `requires_prescription` |
| 6 | Dietary preferences | `dietary_preference` |
| 7 | Sales/POS checkout | `sales`, `sale_items` |
| 8 | Held orders / KOT (kitchen) | `held_orders` with `kot_sent_json`, `kot_first_sent_at`, `kot_reprint_count` |
| 9 | Dine-in/Takeaway/Delivery | `order_type`, `delivery_*` |
| 10 | Voided items tracking | `voided_items` |
| 11 | Purchases & GRN | `purchases`, `purchase_items` |
| 12 | Purchase returns | `purchase_returns`, `purchase_return_items` |
| 13 | Supplier/party management | `parties` (SUPPLIER type) |
| 14 | Customer CRM | `parties` (CUSTOMER), `current_balance`, `credit_limit` |
| 15 | Staff/HR with PIN login, roles, salary, commission | `parties.staff_role`, `pin_hash`, `base_salary`, `commission_rate` |
| 16 | RFID login | `rfid_uid` |
| 17 | Shifts & cash management | `shifts`, `cash_drops`, `drawer_log` |
| 18 | Loyalty program | `loyalty_accounts`, `loyalty_transactions` |
| 19 | Discount campaigns | `discount_campaigns` |
| 20 | Multi-terminal (server/client) | `pos_terminal_data`, `terminal_role` (MAIN_SERVER) |
| 21 | Multi-shop offline (OSM) | `osm_offline_shops`, inventory, transfers, logs |
| 22 | Kitchen printing by area | `printer_areas`, `printer_area_links` |
| 23 | FBR integration (Pakistan) | `real_fbr_*`, `is_fake_tax_tx`, `real_fbr_invoice_number` |
| 24 | PRA integration (Punjab) | `pra_*` fields |
| 25 | KPRA integration (KPK) | `kpra_invoice_number`, `kpra_pos_id` |
| 26 | UAE TRN / FTA credit notes | `uae_trn`, `fta_credit_note_number`, `customer_trn` |
| 27 | Cloud sync (bi-directional) | `synced_at`, `cloud_synced_at`, tombstone logs, watermarks |
| 28 | Auto-updated timestamps | `update_modified_column` trigger |
| 29 | Soft-delete audit | `deleted_*_log` + triggers |
| 30 | User preferences (tax, payments, branding) | `pos_user_preferences` |
| 31 | Extra charges on sales | `extra_charges_json` |
| 32 | Split payments | `is_split` |
| 33 | Reprint logging | `reprint_log_json` |
| 34 | Commission tracking | `commission_amount`, `salesman_*` |

---

## 6. Security & Risk Findings

- **Hardcoded DB password** in `.env`: `mintpos123` — critical. Plaintext credentials on disk.
- **No FK constraints** between most core tables (only OSM, products, purchases, sales, subcategories have FKs) — data integrity relies on app layer.
- **`double precision`** used for money (floating point) — rounding errors risk.
- **Vault lock bypassable** if attacker sets `application_name='mint_pos_backend'` in PG connection.
- **Cloud sync watermark logic** fragile; soft-delete via UPDATE-of-key triggers could mask real edits.
- **Print worker** spawns PowerShell + System.Drawing — slow, Windows-only, fragile.
- **Single local PG instance** = SPOF; no replication/backup evident.
- **Tax authority tokens stored in DB** (`real_fbr_bearer_token`, `pra_api_token`) in plaintext.
- **No RBAC tables** visible — permissions likely hardcoded in frontend (risk).

---

## 7. Modernization Recommendations

### Tech Stack (Recommended)
| Layer | Recommendation |
|---|---|
| Desktop | Tauri 2 (Rust) or Electron 32; prefer Tauri for size/security |
| Frontend | React 18 + TypeScript + Tailwind + shadcn/ui |
| Backend | Node.js (Fastify) or Rust (Axum) local service; or tauri commands |
| DB | PostgreSQL 16 (keep) with Prisma/Drizzle ORM; migrate money to `numeric(12,2)` |
| Sync | Event-sourced sync with vector clocks; replace tombstone tables with outbox pattern |
| Tax | Isolated integration service with retry queue + signed invoice storage |
| Print | Native ESC/POS library (node-escpos) instead of PowerShell image worker |
| Auth | PIN + role-based (RBAC tables), JWT for terminals, hashed tokens (bcrypt/argon2) |
| Offline | SQLite for offline-first terminals + PG for server; sync via CRDT/outbox |
| Mobile | React Native / Flutter companion app for owners (reports, stock) |
| Web portal | Next.js admin portal for multi-shop owners & cloud dashboard |
| Infra | Dockerized PG, automated backups, health checks |

### Architecture Changes
- Split into **core POS service** + **sync service** + **integration service**.
- Introduce **RBAC & audit log** tables.
- Replace `double precision` money with `numeric`.
- Add foreign keys + constraints.
- Encrypt secrets at rest (OS keychain / Vault).
- Multi-tenant cloud: shop_id scoping on all tables.

---

## 8. Phased Rebuild Plan

**Phase 0 — Discovery & Spec (4 weeks)**
- Complete feature spec from DB + binary (deeper RE of installer payload & EBWebView cache).
- Stakeholder validation; freeze scope.

**Phase 1 — Data & Backend Foundation (6 weeks)**
- Design normalized schema (money as numeric, FKs, RBAC, audit).
- Build local service + ORM; migration scripts from mint_db.
- Vault + secrets management.

**Phase 2 — Core POS (8 weeks)**
- Catalog, sales, held orders/KOT, shifts, cash drawer, receipts.
- Printer area routing (ESC/POS).

**Phase 3 — Inventory & Procurement (6 weeks)**
- Purchases, returns, suppliers, stock transfers, multi-shop (OSM).

**Phase 4 — Customers, Loyalty, Accounting (4 weeks)**
- Parties/CRM, loyalty, ledgers, discounts.

**Phase 5 — Tax Integrations (4 weeks)**
- FBR/PRA/KPRA/UAE with sandbox + retry + invoice storage.

**Phase 6 — Sync & Multi-terminal (6 weeks)**
- Terminal pairing (vault lock), cloud sync outbox, offline-first.

**Phase 7 — Web/Mobile Portal (6 weeks)**
- Owner dashboard, reports, remote monitoring.

**Phase 8 — QA, Migration, Rollout (4 weeks)**
- Data migration, parallel run, cutover, training.

**Total: ~48 weeks**

---

## 9. Missing / Outdated / High-Risk Areas

- No automated backups / DR strategy evident.
- No test infrastructure (unit/integration) visible.
- Monolithic DB with no tenant isolation.
- Floating-point money.
- Plaintext secrets.
- Windows-only printing.
- Cloud sync conflict resolution unspecified.
- No observability (logging/metrics) beyond EBWebView crashpad.
- Installer bundles PG manually (heavy 377MB) — consider managed cloud DB option.

---

## 10. Deliverables in This Folder

- `mint_db_schema.sql` — full PostgreSQL schema dump
- `mint_db_data.sql` — data dump (mostly empty, fresh install)
- `REBUILD_PLAN.md` — this document
- (Recommended next) ERD diagram image, screen inventory, workflow diagrams via Archify MCP.

---

*Generated from evidence: DB schema/data, installer PE analysis, installed app directories, env files, print worker script, install logs. No features assumed beyond evidence.*
