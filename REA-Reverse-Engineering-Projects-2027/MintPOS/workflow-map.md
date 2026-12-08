# Workflow Map — Mint POS v1.0.0

Derived from database relationships, triggers, and feature logic.

## Legend
- **Actor**: User role
- **Action**: UI/operation
- **Data**: Tables touched
- **Sync**: Cloud sync implications

---

## 1. Shift Lifecycle

```mermaid
flowchart TD
    A[Staff PIN Login] --> B{Terminal Paired?}
    B -- No --> C[Terminal Registration]
    C --> D[Shift Open: Float Amount]
    B -- Yes --> D
    D --> E[POS Active]
    E --> F{Sale/Hold/Return}
    F -->|Sale| G[Checkout Flow]
    F -->|Hold| H[Hold Order]
    F -->|Return| I[Purchase Return]
    F -->|Cash Drop| J[Cash Drop]
    F -->|Drawer| K[Open Drawer]
    F -->|Shift Close| L[Close Shift]
    L --> M[Reconcile: Expected vs Actual]
    M --> N[Variance Logged]
    N --> O[Shift Closed]
    O --> P[Cloud Sync]
```

**Tables**: `shifts`, `cash_drops`, `drawer_log`, `pos_terminal_data`, `parties`

---

## 2. Sales Checkout Flow

```mermaid
flowchart TD
    A[Scan/Select Product] --> B{Weighted?}
    B -- Yes --> C[Scale Input / Weight]
    B -- No --> D[Qty Input]
    C --> E[Add to Cart]
    D --> E
    E --> F{More Items?}
    F -- Yes --> A
    F -- No --> G[Customer Select]
    G --> H[Apply Discount/Campaign]
    H --> I[Select Order Type]
    I -->|Delivery| J[Delivery Details]
    I -->|Dine-in| K[Table/Waiter]
    J --> L[Payment]
    K --> L
    L --> M{Payment Type}
    M -->|Cash| N[Cash Given → Change]
    M -->|Card| O[Card Terminal]
    M -->|Split| P[Split Dialog]
    N --> Q[Print Receipt]
    O --> Q
    P --> Q
    Q --> R[KOT Print if Kitchen Items]
    R --> S[Save Sale + Items]
    S --> T[Update Stock]
    T --> U[Update Ledger if Customer]
    U --> V[Cloud Sync]
```

**Tables**: `sales`, `sale_items`, `products`, `product_variants`, `parties`, `ledgers`, `held_orders`, `printer_area_links`

---

## 3. Held Order / KOT Flow

```mermaid
flowchart TD
    A[New Held Order] --> B[Enter Label/Note]
    B --> C[Add Items to Cart JSON]
    C --> D[Assign Table/Waiter]
    D --> E[Save Held Order]
    E --> F[KOT Print]
    F --> G{Customer Calls}
    G -->|Modify| H[Edit Held Order]
    G -->|Convert to Sale| I[Open Checkout with Cart]
    H --> C
    I --> J[Sales Checkout Flow]
    J --> K[Delete Held Order]
    K --> L[Log to deleted_held_orders_log]
    L --> M[Cloud Sync Watermark]
```

**Tables**: `held_orders`, `sales`, `deleted_held_orders_log`, `cloud_deleted_held_orders_watermark`

---

## 4. Purchase / GRN Flow

```mermaid
flowchart TD
    A[New Purchase] --> B[Select Supplier]
    B --> C[Add Items: Qty, Cost, Bonus, Tax]
    C --> D[Batch/Expiry Entry]
    D --> E[Save Purchase]
    E --> F[Receive Stock]
    F --> G[Update Product Stock]
    G --> H[Update Product Cost]
    H --> I[Payment: Cash/Card/Credit]
    I --> J[Update Supplier Balance]
    J --> K[Ledger Entry]
    K --> L[Cloud Sync]
```

**Tables**: `purchases`, `purchase_items`, `products`, `parties`, `ledgers`

---

## 5. Purchase Return Flow

```mermaid
flowchart TD
    A[New Purchase Return] --> B[Select Supplier]
    B --> C[Select Original Purchase]
    C --> D[Add Return Items]
    D --> E[Reason Entry]
    E --> F[Save Return]
    F --> G[Refund Mode: Credit Note/Refund]
    G --> H[Update Stock Down]
    H --> I[Update Supplier Balance]
    I --> J[Ledger Entry]
    J --> K[Cloud Sync]
```

**Tables**: `purchase_returns`, `purchase_return_items`, `products`, `parties`, `ledgers`, `deleted_purchase_returns_log`

---

## 6. Customer Sale on Credit / Ledger Flow

```mermaid
flowchart TD
    A[Sale with Customer] --> B[Customer Selected]
    B --> C{Credit Limit Check}
    C -- Exceeded --> D[Block / Override]
    C -- OK --> E[Save Sale]
    E --> F[Ledger: Debit Customer]
    F --> G[Update Party Balance]
    G --> H[Cloud Sync]
```

**Tables**: `sales`, `parties`, `ledgers`

---

## 7. Loyalty Flow

```mermaid
flowchart TD
    A[Sale Complete] --> B{Loyalty Enabled?}
    B -- Yes --> C[Calculate Points]
    C --> D{Earn or Redeem?}
    D -->|Earn| E[Create loyalty_transactions EARN]
    D -->|Redeem| F[Create loyalty_transactions REDEEM]
    E --> G[Update loyalty_accounts Balance]
    F --> G
    G --> H[Cloud Sync]
```

**Tables**: `loyalty_accounts`, `loyalty_transactions`, `sales`, `pos_user_preferences`

---

## 8. Multi-Shop / OSM Flow

```mermaid
flowchart TD
    A[Shop Selection] --> B[Per-Shop Inventory]
    B --> C{Transfer Needed?}
    C -- Yes --> D[Create Stock Transfer]
    D --> E[Source Shop: Deduct]
    E --> F[Dest Shop: Receive]
    F --> G[Log osm_stock_transfers]
    G --> H[Sync Both Shops]
    C -- No --> I[Offline Sale]
    I --> J[Log osm_offline_logs]
    J --> K[Later Sync to Central]
```

**Tables**: `osm_offline_shops`, `osm_shop_inventory`, `osm_stock_transfers`, `osm_offline_logs`

---

## 9. Cloud Sync Reconciliation

```mermaid
flowchart TD
    A[Background Sync] --> B[Read synced_at Watermark]
    B --> C[Push Local Changes]
    C --> D{Pull Remote}
    D --> E[Conflict?]
    E -- Yes --> F[Resolve: Last-Write-Wins / Merge]
    E -- No --> G[Apply Remote]
    F --> G
    G --> H[Update cloud_synced_at]
    H --> I[Prune Tombstones]
    I --> J[Next Cycle]
```

**Tables**: All tables with `synced_at`/`cloud_synced_at`, `deleted_*_log`, `cloud_deleted_held_orders_watermark`

---

## 10. Tax Invoice Flow (FBR/PRA/KPRA)

```mermaid
flowchart TD
    A[Sale Complete] --> B{Tax Enabled?}
    B -- Yes --> C[Generate Invoice JSON]
    C --> D[Call Tax API]
    D --> E{Success?}
    E -- Yes --> F[Store Invoice Number]
    E -- No --> G[Queue Retry / Manual]
    F --> H[Print Invoice Number on Receipt]
    G --> I[Flag is_fake_tax_tx if Test]
    H --> J[Cloud Sync]
    I --> J
```

**Tables**: `sales` (invoice fields), `pos_user_preferences` (tax config)

---

## 11. Print Routing

```mermaid
flowchart TD
    A[Print Trigger] --> B{Receipt or KOT?}
    B -->|Receipt| C[Build Receipt Image]
    B -->|KOT| D[Group Items by Printer Area]
    C --> E[PowerShell Print Worker]
    D --> F[Per-Area Image Build]
    F --> E
    E --> G[System.Drawing.PrintDocument]
    G --> H[Hardware Printer]
```

**Tables**: `printer_areas`, `printer_area_links`, `products.print_to_kitchen`

---

## 12. Product Lifecycle

```mermaid
flowchart TD
    A[Create Product] --> B[Set Barcode/Category]
    B --> C[Define Variants]
    C --> D[Configure Tax (FBR HS)]
    D --> E[Set Stock/Low Threshold]
    E --> F[Save]
    F --> G[Available in POS]
    G --> H{Sale/Purchase}
    H -->|Sale| I[Decrement Stock]
    H -->|Purchase| J[Increment Stock]
    I --> K[Check Low Stock]
    K --> L[Alert]
    J --> M[Update Cost/Price]
    M --> N[Cloud Sync]
```

**Tables**: `products`, `product_variants`, `categories`, `subcategories`

---

## 13. Staff Management Flow

```mermaid
flowchart TD
    A[Add Staff] --> B[Set Role/PIN]
    B --> C[Set Salary/Commission]
    C --> D[Optional RFID]
    D --> E[Save Party]
    E --> F[Can Login Terminal]
    F --> G[Shift Open/Close]
    G --> H[Sales Attribution]
    H --> I[Commission Calc]
    I --> J[Payroll]
```

**Tables**: `parties`, `shifts`, `sales` (employee fields)

---

## Cross-Cutting Concerns

| Concern | Mechanism |
|---|---|
| Audit Trail | `deleted_*_log` triggers + `updated_at` trigger |
| Concurrency | `synced_at` watermarks, vault lock |
| Offline-First | Local PG, sync on reconnect |
| Security | PIN hash, vault lock, terminal pairing |
| Data Integrity | Soft-delete, unique constraints |

---

**Key Integration Points:**
1. Terminal ↔ Server: `pos_terminal_data.heartbeat_unix`
2. Mobile ↔ POS: `held_orders.is_from_mobile`
3. Shop ↔ Shop: `osm_stock_transfers`
4. POS ↔ Cloud: `cloud_synced_at` watermarks
5. POS ↔ Tax: FBR/PRA/KPRA API calls
6. POS ↔ Printer: PowerShell worker via JSON IPC
