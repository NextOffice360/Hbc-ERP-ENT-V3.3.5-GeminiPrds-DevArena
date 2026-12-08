# Workflow Map — POS Pro v6.1

## Tenant Onboarding
```
Super-Admin creates Plan → Business signs up (web) → PlanSubscribe created → Business + Main Branch + Admin User created → Login to Flutter app
```

## Daily POS Operations
### Sale Flow
```
POS Sale screen → Scan/Select Products → Add to Cart → Apply Discount → Select Customer (Party) → Choose Payment Type(s) → Multi-payment (cash/card/cheque/bank) → Confirm → Generate Invoice (PDF/Thermal) → Update Stock → Create Sale + SaleDetails → Update Party Due → Print Receipt
```

### Purchase Flow
```
Purchase screen → Select Supplier (Party) → Add Products → Apply Discount → Payment Type → Confirm → Generate Invoice → Update Stock → Create Purchase + PurchaseDetails → Update Party Due
```

### Return Flows
```
Sale Return: Select Sale → Select Items → Qty → Reason → Refund/Store Credit → Update Stock → Create SaleReturn + SaleReturnDetails → Adjust Party Due
Purchase Return: Select Purchase → Select Items → Qty → Reason → Refund/Store Credit → Update Stock → Create PurchaseReturn + PurchaseReturnDetails → Adjust Party Due
```

### Stock Transfer
```
Transfer screen → From Branch/Warehouse → To Branch/Warehouse → Select Products + Qty → Confirm → Create Transfer + TransferProducts → Update Source/Dest Stock
```

### Due Collection
```
Due List → Select Party → Enter Amount → Payment Type → Confirm → Create DueCollect → Update Party Due → Update Sale/Purchase isPaid
```

## Inventory Management
```
Add Product → Category/Brand/Unit/Model/Variation/Vat/Warehouse/Rack/Shelf → Prices + Stock → Save → Stock created per branch/warehouse
Stock Alert: Background check alert_qty → Notify
Expiry Tracking: Stock.expire_date → Report
```

## Finance Workflows
```
Expense: Category → Expense (date, amount, note) → Record
Income: Category → Income (date, amount, note) → Record
Cash/Bank: Account → Transaction (deposit/withdraw/transfer) → Cheque tracking
Reports: Date range + filters → Aggregated SQL → PDF/Excel/Chart
```

## HRM Workflows
```
Department → Designation → Shift → Employee (assign dept/desig/shift) → Attendance (check-in/out) → Leave Request (type, dates) → Approve/Reject → Payroll (salary, deductions, bonuses) → Payslip
```

## Subscription & SaaS
```
Plan features: multi-branch, addon limits, domain limits
Business subscribes → PlanSubscribe (pending) → Payment → Approved → will_expire set → API checks expiry → Client blocks if expired
Affiliate: Register → Referral link → Business signs up → Commission tracked → Withdraw request → Approve/Pay
```

## Super-Admin Operations
```
Dashboard → Stats
Business List → CRUD, suspend, login-as
Plans → CRUD, features
Roles/Permissions → Spatie matrix
Settings → Global + per-business override
CMS → Static pages
Reports → Aggregated across tenants
```

## Key State Transitions
| Entity | States | Triggers |
|---|---|---|
| PlanSubscribe | pending → active → expired/cancelled | Payment, cron, manual |
| Sale/Purchase | draft → confirmed → returned/partial | Confirm, return |
| Party Due | 0 → positive → 0 | Sale/Purchase, DueCollect |
| Stock | on_hand → reserved → sold/transferred | Sale, transfer |
| Employee | active → on_leave → terminated | Leave, HR action |