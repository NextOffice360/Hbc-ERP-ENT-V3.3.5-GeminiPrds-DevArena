# Frontend Inventory — Mint POS v1.0.0

Inferred from: EBWebView (Edge WebView2) user data, feature set, screen inventory, and typical POS UI patterns.

## 1. Technology Stack (Inferred)

| Layer | Evidence | Likely Stack |
|---|---|---|
| WebView | `EBWebView` dirs (Chromium-based) | Edge WebView2 (Chromium 120+) |
| Framework | SPA in WebView | React 18+ or Vue 3 + TypeScript |
| Styling | Modern POS UI | Tailwind CSS + Headless UI / shadcn/ui |
| State | Complex forms, cart | Redux Toolkit / Zustand / Pinia |
| Routing | Multi-screen app | React Router / Vue Router |
| Build | Bundled in installer | Vite / Webpack |
| IPC | Renderer ↔ Main | Electron `ipcRenderer` / Tauri `invoke` |

---

## 2. Page / Route Map (Inferred from Screen Inventory)

| Route | Screen | Key Components |
|---|---|---|
| `/login` | PIN Login | `PinPad`, `TerminalSelect` |
| `/setup` | First Run Wizard | `DbConfig`, `ShopInfo`, `TerminalPair` |
| `/dashboard` | Main Dashboard | `SalesSummary`, `QuickActions`, `ShiftStatus` |
| `/pos` | POS Checkout | `ProductGrid`, `Cart`, `CustomerSelect`, `PaymentDialog` |
| `/pos/held` | Held Orders | `HeldOrderList`, `KotButton`, `TableMap` |
| `/pos/held/:id` | Held Order Detail | `CartEditor`, `WaiterAssign`, `TableAssign` |
| `/products` | Product List | `ProductTable`, `SearchFilter`, `BulkActions` |
| `/products/new` | Product Form | `ProductForm` (all 40+ fields) |
| `/products/:id` | Product Detail | `VariantManager`, `BarcodeManager`, `TaxConfig` |
| `/categories` | Category Manager | `CategoryTree`, `ImageUpload` |
| `/purchases` | Purchase List | `PurchaseTable`, `StatusFilter` |
| `/purchases/new` | New GRN | `SupplierSelect`, `ItemGrid`, `BatchExpiryGrid` |
| `/purchases/returns` | Purchase Returns | `ReturnForm`, `OriginalPurchaseLink` |
| `/suppliers` | Supplier CRM | `PartyForm` (SUPPLIER type) |
| `/customers` | Customer CRM | `PartyForm` (CUSTOMER), `LedgerView`, `CreditLimit` |
| `/staff` | Staff Management | `StaffList`, `PinSetup`, `SalaryCommission`, `RfidAssign` |
| `/shifts` | Shift Management | `ShiftList`, `OpenShiftDialog`, `CloseShiftDialog` |
| `/shifts/:id` | Shift Detail | `CashDropsList`, `DrawerLog`, `Reconciliation` |
| `/loyalty` | Loyalty Dashboard | `AccountList`, `TransactionLog`, `Settings` |
| `/discounts` | Discount Campaigns | `CampaignList`, `CampaignForm` |
| `/inventory` | Stock View | `StockTable`, `LowStockAlert`, `AdjustmentDialog` |
| `/osm` | Multi-Shop Dashboard | `ShopList`, `ShopInventory`, `TransferWizard` |
| `/osm/:shopId` | Shop Detail | `InventoryGrid`, `OfflineLogs` |
| `/print` | Print Settings | `PrinterAreaGrid`, `AreaCategoryLinker`, `PaperConfig` |
| `/tax` | Tax Configuration | `FbrConfig`, `PraConfig`, `KpraConfig`, `UaeConfig` |
| `/reports/sales` | Sales Report | `DateRange`, `TerminalFilter`, `Export` |
| `/reports/purchases` | Purchase Report | `SupplierFilter`, `DateRange` |
| `/reports/inventory` | Stock Report | `CategoryFilter`, `ThresholdAlert` |
| `/reports/shifts` | Shift Report | `TerminalFilter`, `VarianceHighlight` |
| `/reports/voids` | Void Report | `EmployeeFilter`, `ReasonBreakdown` |
| `/reports/commission` | Commission Report | `SalesmanFilter`, `Period` |
| `/settings/shop` | Shop Settings | `BrandingForm`, `Currency`, `BusinessType` |
| `/settings/payments` | Payment Methods | `MethodEditor` |
| `/settings/terminals` | Terminal Manager | `TerminalList`, `PairingStatus` |
| `/settings/sync` | Sync Status | `WatermarkDisplay`, `ManualSyncButton` |
| `/settings/general` | General Preferences | `Country`, `Language`, `DateFormat` |

---

## 3. Reusable Components (Inferred)

### Layout & Navigation
- `AppShell` — Top bar, side nav, terminal indicator
- `SideNav` — Collapsible, role-based items
- `Header` — Shop name, sync status, user menu
- `Breadcrumb` — Context aware

### POS-Specific
- `ProductGrid` — Virtualized, category tabs, search
- `Cart` — Line items, qty stepper, discount, void, notes
- `PinPad` — 3x4 grid, submit, backspace
- `PaymentDialog` — Method tabs, cash calculator, split view
- `CustomerSelect` — Searchable, create inline, balance display
- `TableMap` — Visual floor plan, drag-drop orders
- `KotTicket` — HTML template → image for print

### Forms
- `ProductForm` — 8 sections: Basic, Pricing, Inventory, Variants, Tax, Kitchen, Loyalty, Advanced
- `PartyForm` — Tabs: Info, Financial, HR, Security, Tax
- `PurchaseItemGrid` — Inline add, batch/expiry rows, bonus qty
- `CampaignForm` — Mode selector (%, Rs, Cap), date range, applicability

### Data Display
- `DataTable` — Sort, filter, pagination, column toggle, export
- `StatCard` — KPI with trend
- `ChartCard` — Recharts/Chart.js wrapper
- `StatusBadge` — Color-coded (ACTIVE, PENDING, SYNCED, ERROR)

### Feedback
- `Toast` — Success/error/info
- `ConfirmDialog` — Destructive actions
- `LoadingOverlay` — Full-screen + inline
- `SyncIndicator` — Pulsing icon with last sync time

---

## 4. State Management (Inferred)

| Slice | Contents |
|---|---|
| `auth` | `party`, `permissions`, `terminal`, `token` |
| `cart` | `items[]`, `customer`, `discount`, `orderType`, `delivery`, `table`, `waiter` |
| `catalog` | `products[]`, `categories[]`, `variants[]`, `filters` |
| `ui` | `sidebarOpen`, `toasts[]`, `modals[]`, `loading` |
| `sync` | `lastPush`, `lastPull`, `pendingCount`, `conflicts[]` |
| `settings` | `preferences` (full `pos_user_preferences` row) |
| `reports` | `dateRange`, `filters`, `cachedData` |

---

## 5. Key User Journeys (UI Flow)

### Journey 1: Open Shift → Sell → Close Shift
```
Login → Dashboard → Open Shift (float) → POS
  → Scan items → Customer → Payment → Receipt/KOT
  → (repeat) → Cash Drop (optional) → Close Shift
  → Reconcile → Confirm → Dashboard
```

### Journey 2: Purchase Receiving
```
Purchases → New GRN → Supplier → Add items (batch/expiry)
  → Save → Payment → Stock updated → Dashboard
```

### Journey 3: Multi-Shop Transfer
```
OSM Dashboard → Select Source Shop → Create Transfer
  → Select Dest Shop → Items + Qty → Confirm
  → Both shops sync → Inventory updated
```

### Journey 4: Tax Invoice
```
Settings → Tax → Configure FBR/PRA → Enable
  → POS Sale → Auto-call API → Invoice # on receipt
  → Retry queue on failure
```

---

## 6. Responsive / Form Factor

| Viewport | Adaptation |
|---|---|
| Desktop (1920x1080+) | Full side nav, multi-column grids |
| Laptop (1366x768) | Collapsible nav, stacked forms |
| Touch POS (15" 1024x768) | Large touch targets, no hover |
| Mobile companion (portrait) | Bottom nav, single-column, swipe actions |

---

## 7. Accessibility (Current Gaps)

- No evidence of ARIA labels in DB
- PIN pad needs screen reader support
- Color-only status badges (risk)
- Keyboard navigation unconfirmed

---

## 8. Modernization Target (Frontend)

| Current | Target |
|---|---|
| React/Vue in WebView2 | React 18 + TypeScript + Vite + Tauri 2 |
| Ad-hoc CSS | Tailwind CSS + design tokens |
| Custom components | shadcn/ui / Radix primitives |
| Redux/Zustand | Zustand + Immer (simpler) |
| Electron IPC | Tauri commands (type-safe) |
| No storybook | Storybook + Chromatic |
| No tests | Vitest + Playwright (e2e) |
| No a11y audit | axe-core + manual testing |
| Print via PowerShell | Native ESC/POS + PDF receipt fallback |

---

## 9. Component Inventory Summary

| Category | Count (Est.) |
|---|---|
| Pages/Routes | 35 |
| Layout Components | 8 |
| POS Components | 12 |
| Form Components | 15 |
| Data Display | 10 |
| Feedback/Overlay | 6 |
| Reusable Atoms | 25+ |
| **Total Unique Components** | **~110** |
