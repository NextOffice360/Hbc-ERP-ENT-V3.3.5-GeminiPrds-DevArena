# Screen Inventory — Mint POS v1.0.0

Inferred from database schema, preferences, and feature set. Screens are logical UI views required to support all data entities and workflows.

## A. Authentication & Setup

| Screen | Purpose | Key Data |
|---|---|---|
| Login (PIN) | Staff PIN entry | `parties.pin_hash`, `can_login_terminal` |
| Terminal Registration | First-run terminal pairing | `pos_terminal_data` (terminal_id, role, os_username) |
| Setup Wizard | DB connection, shop info | `.env`, `pos_user_preferences` |

## B. Dashboard / Home

| Screen | Purpose | Key Data |
|---|---|---|
| Main Dashboard | Sales summary, quick actions | `sales`, `shifts` |
| Shift Open/Close | Open/close shift, float | `shifts` |
| Cash Drop Dialog | Record cash drop | `cash_drops` |
| Drawer Open (No Sale) | Open drawer | `drawer_log` |

## C. POS / Sales

| Screen | Purpose | Key Data |
|---|---|---|
| POS Checkout (Main) | Cart, scan, pay | `sales`, `sale_items`, `products` |
| Held Orders List | Parked orders | `held_orders` |
| KOT View | Kitchen ticket | `held_orders.kot_sent_json` |
| Order Type Selector | Dine-in/Takeaway/Delivery | `sales.order_type` |
| Delivery Details | Address/rider/cost | `sales.delivery_*` |
| Payment Dialog | Method, cash, change | `sales.payment_method`, `cash_given` |
| Split Payment | Multiple methods | `sales.is_split` |
| Discount Apply | Campaign/manual | `discount_campaigns` |
| Void Item Dialog | Void with reason | `voided_items` |
| Reprint Receipt | Reprint log | `sales.reprint_log_json` |
| Customer Select | Attach customer | `parties` (CUSTOMER) |
| Salesman Select | Assign salesman | `parties` (staff), `commission_rate` |

## D. Catalog Management

| Screen | Purpose | Key Data |
|---|---|---|
| Product List | Browse/search products | `products` |
| Product Add/Edit | Create/edit product | `products` (all fields) |
| Category Management | CRUD categories | `categories` |
| Subcategory Management | CRUD subcategories | `subcategories` |
| Variant Management | Manage variants | `product_variants` |
| Barcode Management | Additional barcodes | `products.additional_barcodes` |
| Weighted Item Config | Scale settings | `products` scale fields |

## E. Inventory & Procurement

| Screen | Purpose | Key Data |
|---|---|---|
| Purchase List | View purchases | `purchases` |
| New Purchase / GRN | Create purchase | `purchases`, `purchase_items` |
| Purchase Return | Return to supplier | `purchase_returns`, `purchase_return_items` |
| Supplier List | Manage suppliers | `parties` (SUPPLIER) |
| Stock View | Current stock | `products.stock` |
| Multi-Shop (OSM) Dashboard | Shop list | `osm_offline_shops` |
| Shop Inventory | Per-shop stock | `osm_shop_inventory` |
| Stock Transfer | Transfer between shops | `osm_stock_transfers` |
| Offline Logs | Per-shop transactions | `osm_offline_logs` |

## F. Parties & HR

| Screen | Purpose | Key Data |
|---|---|---|
| Customer List | Manage customers | `parties` (CUSTOMER) |
| Supplier List | Manage suppliers | `parties` (SUPPLIER) |
| Staff List | Manage staff | `parties` (staff_role) |
| Staff Edit (PIN, salary, commission) | HR details | `parties` HR fields |
| RFID Assignment | Link RFID card | `parties.rfid_uid` |
| Party Ledger | Account statement | `ledgers` |
| Credit Management | Credit limit/balance | `parties.credit_limit/current_balance` |

## G. Loyalty

| Screen | Purpose | Key Data |
|---|---|---|
| Loyalty Account View | Points balance | `loyalty_accounts` |
| Loyalty Transactions | Earn/redeem history | `loyalty_transactions` |
| Loyalty Settings | Rates & enable | `pos_user_preferences.loyalty_*` |

## H. Discounts

| Screen | Purpose | Key Data |
|---|---|---|
| Discount Campaign List | Manage campaigns | `discount_campaigns` |
| Campaign Create/Edit | Configure discount | `discount_campaigns` |

## I. Printing

| Screen | Purpose | Key Data |
|---|---|---|
| Printer Areas | Manage kitchen sections | `printer_areas` |
| Area-Category Links | Route categories to printers | `printer_area_links` |
| Print Settings | Paper width, printer | print worker params |

## J. Tax

| Screen | Purpose | Key Data |
|---|---|---|
| Tax Settings (FBR/PRA/KPRA/UAE) | Configure tax authority | `pos_user_preferences` tax fields |
| Tax Sandbox Toggle | Test mode | `real_fbr_sandbox_mode`, `pra_sandbox_mode` |
| Invoice Number View | FBR/PRA/KPRA invoices | `sales` invoice fields |

## K. Reports

| Screen | Purpose | Key Data |
|---|---|---|
| Sales Report | By date/terminal/employee | `sales`, `sale_items` |
| Purchase Report | By supplier/date | `purchases` |
| Inventory Report | Stock levels | `products` |
| Shift Report | Cash reconciliation | `shifts`, `cash_drops` |
| Void Report | Voided items | `voided_items` |
| Commission Report | Salesman commissions | `sales.commission_*` |
| Loyalty Report | Points activity | `loyalty_transactions` |

## L. Settings & Admin

| Screen | Purpose | Key Data |
|---|---|---|
| Shop Settings | Name, logo, tagline, currency | `pos_user_preferences` |
| Payment Methods | Customize methods | `custom_payment_methods` |
| Terminal Management | View/pair terminals | `pos_terminal_data` |
| Cloud Sync Status | Sync health | `synced_at` watermarks |
| User Preferences | General settings | `pos_user_preferences` |

## M. Mobile / Web Portal (Inferred)

| Screen | Purpose | Evidence |
|---|---|---|
| Mobile Order Intake | Orders from mobile | `held_orders.is_from_mobile` |
| Owner Dashboard (Web) | Multi-shop overview | OSM + cloud sync |
| Remote Stock View | Cross-shop inventory | `osm_shop_inventory` |

**Total screens estimated: ~65 logical views.**
