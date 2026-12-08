# Backend Inventory — Mint POS v1.0.0

Inferred from database schema, installer analysis, and app behavior. The backend is a local Node.js/Electron main process (`application_name = 'mint_pos_backend'`) talking to PostgreSQL 16.

## 1. Database Layer

| Component | Tables | Responsibility |
|---|---|---|
| `mint_db` (PostgreSQL 16) | 42 tables | Single source of truth |
| Connection pool | — | Likely `pg` pool in Node main process |
| Migration system | — | Implicit (InstallBuilder sets up schema) |
| Triggers | 30+ | Audit, timestamps, vault lock, sync watermarks |

**Core Table Groups:**
- **Transactional**: `sales`, `sale_items`, `purchases`, `purchase_items`, `held_orders`
- **Master Data**: `products`, `product_variants`, `categories`, `subcategories`, `parties`
- **Financial**: `ledgers`, `cash_drops`, `drawer_log`, `shifts`, `discount_campaigns`
- **Multi-shop**: `osm_offline_shops`, `osm_shop_inventory`, `osm_stock_transfers`, `osm_offline_logs`
- **Loyalty**: `loyalty_accounts`, `loyalty_transactions`
- **Print**: `printer_areas`, `printer_area_links`
- **Config**: `pos_user_preferences`, `pos_terminal_data`
- **Sync**: `*_synced_at`, `cloud_synced_at`, `deleted_*_log`, `cloud_deleted_held_orders_watermark`

---

## 2. Services / Modules (Inferred)

| Service | Responsibility | Evidence |
|---|---|---|
| **AuthService** | PIN verify, staff login, terminal pairing | `parties.pin_hash`, `pos_terminal_data` |
| **CatalogService** | CRUD products, categories, variants | `products`, `categories`, `product_variants` |
| **SalesService** | Checkout, payments, discounts, voids | `sales`, `sale_items`, `held_orders` |
| **PurchaseService** | GRN, returns, supplier mgmt | `purchases`, `purchase_items`, `purchase_returns` |
| **InventoryService** | Stock levels, low-stock alerts, transfers | `products.stock`, `osm_shop_inventory` |
| **ShiftService** | Open/close, cash drops, reconciliation | `shifts`, `cash_drops`, `drawer_log` |
| **PartyService** | Customer/supplier/staff, ledgers | `parties`, `ledgers` |
| **LoyaltyService** | Points earn/redeem, account mgmt | `loyalty_accounts`, `loyalty_transactions` |
| **PrintService** | Receipt/KOT rendering, print worker IPC | `printer_areas`, `mint_pos_print_worker.ps1` |
| **TaxService** | FBR/PRA/KPRA/UAE integration | `pos_user_preferences` tax fields, `sales` invoice fields |
| **SyncService** | Bi-directional cloud sync | `synced_at`, `cloud_synced_at`, tombstones |
| **ConfigService** | Shop prefs, payment methods, terminal | `pos_user_preferences`, `pos_terminal_data` |
| **ReportService** | Aggregations for reports | All transactional tables |
| **OSMService** | Multi-shop offline operations | `osm_*` tables |

---

## 3. IPC / Internal API (Renderer ↔ Main)

| Channel | Direction | Payload |
|---|---|---|
| `auth:login` | Renderer → Main | `{pin}` → `{party, token}` |
| `terminal:register` | Renderer → Main | `{terminal_id, role}` |
| `catalog:*` | Bidirectional | CRUD products/categories |
| `sales:checkout` | Renderer → Main | Cart, payment, customer |
| `sales:hold` | Renderer → Main | Cart JSON, table, waiter |
| `sales:kot` | Main → Renderer | KOT HTML/image for print |
| `purchase:*` | Bidirectional | GRN, returns |
| `shift:open/close/drop` | Renderer → Main | Float, amounts |
| `party:*` | Bidirectional | CRM, ledger |
| `loyalty:*` | Bidirectional | Earn/redeem |
| `print:receipt` | Main → Print Worker | Image path, printer name, width |
| `print:kot` | Main → Print Worker | Per-area images |
| `tax:invoice` | Main → Tax API | Invoice JSON |
| `sync:push/pull` | Background | Watermarks, changesets |
| `config:*` | Bidirectional | Preferences |

---

## 4. External Integrations

| Integration | Protocol | Auth | Endpoint Pattern |
|---|---|---|---|
| **FBR (Pakistan)** | REST/HTTPS | Bearer token | `pos_user_preferences.real_fbr_bearer_token` |
| **PRA (Punjab)** | REST/HTTPS | API token + access code | `pra_api_token`, `pra_access_code` |
| **KPRA (KPK)** | REST/HTTPS | POS ID | `kpra_pos_id` |
| **UAE FTA** | REST/HTTPS | TRN | `uae_trn` |
| **Cloud Sync** | WebSocket/REST | JWT/TLS | Inferred (watermark-based) |
| **Printer** | Local IPC | — | PowerShell worker (stdin/stdout JSON) |

---

## 5. Background Jobs

| Job | Schedule | Tables |
|---|---|---|
| Cloud Sync Push | Every 30s / on change | All `synced_at` |
| Cloud Sync Pull | Every 60s | All `cloud_synced_at` |
| Tombstone Cleanup | Daily | `deleted_*_log` |
| Heartbeat Update | Every 10s | `pos_terminal_data.heartbeat_unix` |
| Tax Invoice Retry | Exponential backoff | `sales` (pending invoices) |
| Low Stock Check | On stock change | `products`, `osm_shop_inventory` |
| Shift Auto-Close | Configurable | `shifts` |

---

## 6. Security Boundaries

| Boundary | Protection |
|---|---|
| DB Credentials | `.env` file (plaintext — **risk**) |
| Terminal Pairing | `vault_lock_terminal_data` trigger |
| PIN Storage | `pin_hash` (algorithm unknown — **risk**) |
| Tax Tokens | Plaintext in DB — **risk** |
| Sync Auth | Inferred JWT — **needs verification** |
| Print Worker | Local only — OK |

---

## 7. Data Access Patterns

| Pattern | Example |
|---|---|
| Single-tenant local | All queries scoped to local DB |
| Optimistic locking | `synced_at` / `cloud_synced_at` comparison |
| Soft delete | UPDATE key → trigger logs to `deleted_*_log` |
| Watermark sync | `cloud_deleted_held_orders_watermark.last_pushed_at` |
| Audit trail | Triggers on DELETE/UPDATE of PK |

---

## 8. Gaps / Unknowns (Need Binary Analysis)

- Exact IPC protocol (Electron `ipcMain`/`ipcRenderer` or Tauri commands)
- Encryption of `pin_hash` (bcrypt? argon2? custom?)
- Sync server API contract
- Background job scheduler (node-cron? custom?)
- Error handling / retry policies
- Logging framework (EBWebView Crashpad only)
- Auto-update mechanism (InstallBuilder?)

---

## 9. Modernization Target (Backend)

| Current | Target |
|---|---|
| Node/Electron main | Rust (Tauri) or Node (Fastify) service |
| Plaintext `.env` | OS keychain / Vault / sealed secrets |
| `double precision` money | `numeric(12,2)` + Prisma/Drizzle |
| Ad-hoc triggers | Outbox pattern + event sourcing |
| Soft-delete tombstones | Append-only event log |
| PowerShell print | Native ESC/POS (node-escpos / rust-escpos) |
| No RBAC | Role/permission tables + JWT |
| No API versioning | Versioned REST + OpenAPI |
| No observability | OpenTelemetry + structured logs |
