# Feature Inventory — Mint POS v1.0.0

Evidence source: PostgreSQL `mint_db` schema (42 tables), installer, print worker, installed app dirs.

## Legend
- **E** = Evidence (DB schema/column)
- **I** = Inferred from structure

---

## 1. Core POS / Sales

| # | Feature | Evidence |
|---|---|---|
| 1.1 | Sale order creation | `sales`, `sale_items` tables |
| 1.2 | Multiple payment methods | `sales.payment_method`, `pos_user_preferences.custom_payment_methods` (default ["CASH","CARD"]) |
| 1.3 | Cash given / change calculation | `sales.cash_given`, `change_amount` |
| 1.4 | Discount per sale | `sales.discount`, `campaign_id`, `campaign_name` |
| 1.5 | Discount campaigns (percent/flat/cap) | `discount_campaigns` (mode, value, cap_value, active) |
| 1.6 | Split payments | `sales.is_split` |
| 1.7 | Extra charges (delivery, service) | `sales.extra_charges_json` |
| 1.8 | Order types (Dine-in/Takeaway/Delivery) | `sales.order_type` (default DINE_IN), `delivery_address`, `delivery_rider`, `delivery_cost` |
| 1.9 | Held orders / park | `held_orders` (cart_json, label, note, table_id) |
| 1.10 | Kitchen Order Tickets (KOT) | `held_orders.kot_sent_json`, `kot_first_sent_at`, `kot_reprint_count`, `kot_reprint_log_json` |
| 1.11 | Waiter assignment | `held_orders.waiter_name`, `sales.waiter_name` |
| 1.12 | Table management | `held_orders.table_id` |
| 1.13 | Voided items tracking | `voided_items` (reason, employee, terminal) |
| 1.14 | Daily sequential order numbers | `sales.daily_order_no`, `is_sequential_order_no` |
| 1.15 | Reprint logging | `sales.reprint_log_json` |
| 1.16 | Salesman commission | `sales.salesman_id/name`, `commission_rate`, `commission_amount` |
| 1.17 | FBR fake tax transaction flag | `sales.is_fake_tax_tx` |
| 1.18 | FBR invoice number | `sales.real_fbr_invoice_number` |
| 1.19 | PRA invoice number | `sales.pra_invoice_number` |
| 1.20 | KPRA invoice number + POS id | `sales.kpra_invoice_number`, `kpra_pos_id` |
| 1.21 | UAE FTA credit note | `sales.fta_credit_note_number`, `customer_trn` |
| 1.22 | Mobile-originated orders | `held_orders.is_from_mobile`, `is_unread_from_mobile` |

## 2. Catalog & Inventory

| # | Feature | Evidence |
|---|---|---|
| 2.1 | Products with barcode | `products.barcode` (unique) |
| 2.2 | Multiple barcodes per product | `products.additional_barcodes` (JSON) |
| 2.3 | Categories / subcategories | `categories`, `subcategories` |
| 2.4 | Product variants (size/color) | `product_variants` (option1/2 name+value) |
| 2.5 | Weighted/scale items | `products.is_weighted`, `uom`, `allow_decimals`, `plu_code`, `scale_sync`, `scale_barcode_prefix`, `tare_weight`, `shrinkage_percent` |
| 2.6 | Expiry & batch tracking | `products.track_expiry`, `expiry_days`, `batch_number` |
| 2.7 | Prescription-required (pharmacy) | `products.requires_prescription`, `composition` |
| 2.8 | Dietary preferences | `products.dietary_preference` |
| 2.9 | Kitchen printing flag | `products.print_to_kitchen`, `preparation_time_mins` |
| 2.10 | Low stock threshold | `products.low_stock_threshold`, `osm_shop_inventory.low_stock_threshold` |
| 2.11 | Stock quantity | `products.stock`, `product_variants.stock` |
| 2.12 | Cost/price/margin | `products.price`, `cost`, `discount` |
| 2.13 | Product images | `products.image`, `categories.image` |
| 2.14 | FBR HS code/UOM/rate/sale type | `products.real_fbr_hs_code`, `real_fbr_uom`, `real_fbr_rate`, `real_fbr_sale_type` |
| 2.15 | Loyalty points per product | `products.loyalty_points` |
| 2.16 | Total sold counter | `products.total_sold` |
| 2.17 | Availability toggle | `products.is_available`, `is_standard`, `product_type` |

## 3. Procurement

| # | Feature | Evidence |
|---|---|---|
| 3.1 | Purchase orders / GRN | `purchases` (supplier_id, invoice_number, dates, amounts) |
| 3.2 | Purchase line items | `purchase_items` (qty, bonus_qty, unit_cost, discount%, tax%, net_cost, retail_price, margin%) |
| 3.3 | Batch & expiry on purchase | `purchase_items.batch_number`, `expiry_date` |
| 3.4 | Payment status | `purchases.payment_status` (UNPAID default), `amount_paid`, `balance_due` |
| 3.5 | Purchase returns | `purchase_returns`, `purchase_return_items` |
| 3.6 | Refund modes | `purchase_returns.refund_mode` (CREDIT_NOTE default) |
| 3.7 | Supplier management | `parties` (party_type SUPPLIER) |

## 4. Parties / CRM / HR

| # | Feature | Evidence |
|---|---|---|
| 4.1 | Customers & suppliers | `parties.party_type` (CUSTOMER default) |
| 4.2 | Contact info | `parties.phone`, `email`, `address`, `city`, `company_name`, `tax_id` |
| 4.3 | Credit limit & balance | `parties.credit_limit`, `opening_balance`, `current_balance` |
| 4.4 | Staff PIN login | `parties.pin_hash`, `pin_length`, `can_login_terminal` |
| 4.5 | Staff roles | `parties.staff_role` (CASHIER default) |
| 4.6 | Salary & payroll | `parties.base_salary`, `salary_date` |
| 4.7 | Commission rate | `parties.commission_rate` |
| 4.8 | RFID card login | `parties.rfid_uid` |
| 4.9 | Tax exemption | `parties.is_tax_exempt` |
| 4.10 | Auto-discount per party | `parties.auto_discount_type`, `auto_discount_value` |
| 4.11 | Party image | `parties.image` |
| 4.12 | Party role name | `parties.party_role_name` |
| 4.13 | Ledger/accounting | `ledgers` (debit/credit/balance, ref_type/ref_id) |
| 4.14 | Cloud sync timestamps | `parties.synced_at`, `cloud_synced_at` |

## 5. Cash & Shifts

| # | Feature | Evidence |
|---|---|---|
| 5.1 | Shift open/close | `shifts` (opened_at, closed_at, status) |
| 5.2 | Float amount | `shifts.float_amount` |
| 5.3 | Cash drops | `cash_drops` (amount, dropped_by, reason) |
| 5.4 | Cash drawer log | `drawer_log` (open_reason, sale_id, notes) |
| 5.5 | Expected vs actual balance | `shifts.expected_balance`, `actual_balance`, `variance` |
| 5.6 | Shift name | `shifts.shift_name` |
| 5.7 | Closed by tracking | `shifts.closed_by_party_id`, `closed_by_name` |

## 6. Loyalty

| # | Feature | Evidence |
|---|---|---|
| 6.1 | Loyalty accounts | `loyalty_accounts` (points_balance, total_earned, total_redeemed, loyalty_barcode) |
| 6.2 | Earn/redeem transactions | `loyalty_transactions` (txn_type EARN default, points, order_id) |
| 6.3 | Configurable points rate | `pos_user_preferences.loyalty_points_per_currency`, `loyalty_redemption_rate`, `loyalty_points_mode` (price_wise) |
| 6.4 | Enable/disable loyalty | `pos_user_preferences.loyalty_enabled` |

## 7. Multi-Shop / Offline (OSM)

| # | Feature | Evidence |
|---|---|---|
| 7.1 | Offline shops | `osm_offline_shops` (shop_name, location, logo, note, tagline, status) |
| 7.2 | Per-shop inventory | `osm_shop_inventory` (barcode, price, cost, stock, threshold) |
| 7.3 | Stock transfers between shops | `osm_stock_transfers` (batch_id, quantity, status) |
| 7.4 | Offline transaction log | `osm_offline_logs` (transaction_type Sale default, quantity, total_amount) |

## 8. Printing

| # | Feature | Evidence |
|---|---|---|
| 8.1 | Printer areas (kitchen sections) | `printer_areas` (area_id, name) |
| 8.2 | Area-category links | `printer_area_links` (area_name, category_name, subcategory_name, parent_category_name) |
| 8.3 | Image-based receipt printing | `mint_pos_print_worker.ps1` (System.Drawing.PrintDocument) |
| 8.4 | Custom paper width | print worker `widthHundredths` |

## 9. Tax Integrations

| # | Feature | Evidence |
|---|---|---|
| 9.1 | FBR (Pakistan federal) | `pos_user_preferences.real_fbr_*` (enabled, sandbox, ntn_cnic, business_name, province, address, bearer_token, hs_code on products) |
| 9.2 | PRA (Punjab) | `pos_user_preferences.pra_*` (enabled, sandbox, ntn, strn, business_name, address, service_category, pos_id, api_token, access_code, branch, cnic_username, whitelisted_ip, sandbox pos/access) |
| 9.3 | KPRA (KPK) | `sales.kpra_invoice_number`, `kpra_pos_id` |
| 9.4 | UAE FTA | `pos_user_preferences.uae_trn`, `sales.customer_trn`, `fta_credit_note_number` |
| 9.5 | Tax modes | `pos_user_preferences.tax_enabled`, `inclusive_tax`, `tax_percentage`, `tax_percentage_cash/card`, `tax_authority` (fbr default), `fbr_mode_enabled` |
| 9.6 | Tax dev testing | `pos_user_preferences.tax_dev_santa_string`, `tax_dev_reset_on_refresh` |

## 10. Cloud Sync

| # | Feature | Evidence |
|---|---|---|
| 10.1 | Bi-directional sync timestamps | `synced_at`, `cloud_synced_at` on most tables |
| 10.2 | Soft-delete tombstones | `deleted_*_log` tables + triggers (11 entities) |
| 10.3 | Held order cloud sync watermark | `cloud_deleted_held_orders_watermark` |
| 10.4 | Mobile order sync | `held_orders.is_from_mobile`, `is_unread_from_mobile` |
| 10.5 | Update trigger skip on watermark change | `update_modified_column()` function |
| 10.6 | OSM offline logs sync | `osm_offline_logs.updated_at` |

## 11. Configuration & Preferences

| # | Feature | Evidence |
|---|---|---|
| 11.1 | Shop branding | `pos_user_preferences.shop_name`, `shop_tagline`, `shop_logo`, `shop_note` |
| 11.2 | Currency symbol | `pos_user_preferences.currency_symbol` (Rs. default) |
| 11.3 | Country profile | `pos_user_preferences.country_profile` (pakistan default) |
| 11.4 | Business type | `pos_user_preferences.business_type` (General default) |
| 11.5 | Payment methods customization | `pos_user_preferences.custom_payment_methods` |
| 11.6 | Salesman feature toggle | `pos_user_preferences.salesman_feature_enabled` |
| 11.7 | Terminal registration | `pos_terminal_data` (terminal_id, terminal_role, os_username, db_port, pos_user, heartbeat, server_install_id) |
| 11.8 | Vault lock on terminal data | `vault_lock_terminal_data()` trigger |

## 12. Audit & Compliance

| # | Feature | Evidence |
|---|---|---|
| 12.1 | Auto updated_at on all tables | `update_modified_column()` trigger on 17 tables |
| 12.2 | Soft-delete audit logs | `deleted_*_log` + triggers |
| 12.3 | Cash drop audit | `cash_drops` (dropped_by_party_id, dropped_by_name, reason) |
| 12.4 | Void audit | `voided_items` (employee_id, employee_name, reason, terminal_id) |

---

**Total features identified: ~95 discrete features across 12 domains.**
