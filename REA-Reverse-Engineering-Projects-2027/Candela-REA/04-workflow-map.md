# Candela RMS - Workflow Map

## Overview
End-to-end business process flows extracted from CHM help, database procedures, screen sequences, and configuration keys.

---

## 1. CORE RETAIL WORKFLOWS

### 1.1 Product Lifecycle

```
┌─────────────────┐
│  Product Defn   │◄─── Template (frmDefTemplate)
│  (frmDefProduct)│
└────────┬────────┘
         │
         ▼
┌─────────────────┐     ┌─────────────────┐
│  Attributes     │     │  Sizes/Colors   │
│  (Line Items,   │     │  (frmProduct    │
│   Category,     │     │   Sizes,        │
│   Sub-Cat,      │     │   Combinations) │
│   Groups,       │     └────────┬────────┘
│   Variables 1-5)│              │
└────────┬────────┘             ▼
         │            ┌─────────────────┐
         │            │  Pricing        │
         │            │  (frmProduct    │
         └───────────►│   Price)        │
                      │  Base, Shop,    │
                      │  Customer       │
                      └────────┬────────┘
                               │
                               ▼
                      ┌─────────────────┐
                      │  Barcode/Label  │
                      │  (frmProduct    │
                      │   Labels)       │
                      └────────┬────────┘
                               │
                               ▼
                      ┌─────────────────┐
                      │  Opening Stock  │
                      │  (Spreadsheet)  │
                      └────────┬────────┘
                               │
                               ▼
                      ┌─────────────────┐
                      │  ACTIVE FOR     │
                      │  SALE/PURCHASE  │
                      └─────────────────┘
```

**Key Decision Points:**
- Product Code: Auto-generated from template (Key: product_code_length=7, variable_length_code)
- Weighted Price: Key: Is_Weighted_Price, weight_barcode_pattern
- User Price: Flexible pricing at POS (User price checkbox)
- Floating Price: Currency conversion at sale time
- Active Flag: Controlled via frmSetProductStatus

---

### 1.2 Sales/POS Workflow (Core Revenue)

```
┌─────────────────┐
│  Customer       │◄─── Walk-in (no customer)
│  Selection      │     or Member (F1 lookup)
│  (F1 / Quick    │
│   Def)          │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Sales Person   │◄─── Optional (Key: IsShowSalePerson)
│  Assignment     │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Item Entry     │◄─── F1: Product List
│  (Scan/Key/     │     F5: Product List + Stock
│   Weight)       │     Weight: barcode pattern parse
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Discounts      │◄─── Auto: Discount Schemes
│  Application    │     Manual: Adjustment (cashier)
│                 │     Customer: Member discount
│                 │     Invoice: Invoice discount
│                 │     Special: 50/40/30% tiers
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Payment Mode   │◄─── Cash | Credit | Card | Cash/Credit
│  Selection      │     (Key: EnablePrintInvoice,
└────────┬────────┘      NoofInvoiceCopies)
         │
         ▼
┌─────────────────┐
│  Hold / Save    │◄─── Hold: Park invoice (Key: IsInvoiceHolding)
│  & Print        │     Auto-Hold: Key: AutoHolding
└────────┬────────┘
         │
         ├──────────────────┐
         ▼                  ▼
┌───────────────┐  ┌───────────────┐
│  Print        │  │  Update       │
│  Invoice      │  │  Inventory    │
│  (Crystal/    │  │  (tblSales,   │
│   Thermal)    │  │   tblSales    │
└───────────────┘  │   LineItems,  │
                   │   tblShop     │
                   │   Product     │
                   │   Inventory)  │
                   └───────────────┘
```

**Return/Exchange Flow:**
```
Sale Screen → Return Button (Red) → Negative Qty → Credit Note / Exchange
                                        ↓
                              Inventory Restored
                              Customer Credit Updated
```

**Invoice Holding:**
```
New Invoice → [Hold] → Scroll/Search Held → Recall → Complete → Save
     ↓
Auto-Hold (config) → New = Hold Current
```

---

### 1.3 Purchase-to-Pay Workflow

```
┌─────────────────┐
│  Purchase Order │◄─── Matrix Entry (frmPurchaseOrderSpreadSheet)
│  (frmPurchase   │     Or Standard (frmPurchaseOrderNew)
│   OrderNew)     │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  PO Approval/   │◄─── Email to supplier? (frmEmail)
│  Dispatch       │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  GRN (Goods     │◄─── Against PO (dropdown) or Direct
│  Received Note) │     Matrix Entry (frmSuppPurchaseSpreadSheet)
│  (frmGRN)       │     Batch/Expiry tracking (Key: Product_Batch_Expiry)
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  GRN Posting    │◄─── Key: AllowGRNPosting
│  (tblGRNPosting)│     Updates: Stock, GL, AP
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Quality Check  │◄─── frmPhysicalAudit if needed
│  / Physical     │
│  Audit          │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Supplier       │◄─── Due Date from GRN
│  Payment        │     Payment Mode: Cash/Credit (pre-config)
│  (frmSupplier   │     PDC Tracking (sp_PostDatedCheques)
│   Payments)     │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Account        │◄─── Periodic (frmSuppAccountClosing)
│  Closing        │     Reconcile: Invoices vs Payments
└─────────────────┘
```

**Purchase Return Flow:**
```
GRN → frmPurchaseReturn → Credit Note to Supplier → Stock Reduced → AP Adjusted
```

---

### 1.4 Inventory Transfer (STR) Workflow

```
┌─────────────────┐
│  STR Mode       │◄─── Key: cboSTRMode (Single/Multi)
│  Selection      │
└────────┬────────┘
         │
         ├────────────────────┬────────────────────┐
         ▼                    ▼                    ▼
┌───────────────┐    ┌───────────────┐    ┌───────────────┐
│  One-to-One   │    │  One-to-Many  │    │  Many-to-One  │
│  (frmMaster   │    │  (frmSTR      │    │  (frmSTR      │
│   STROneToOne)│    │   OneToMany)  │    │   ManytoOne)  │
└───────┬───────┘    └───────┬───────┘    └───────┬───────┘
        │                    │                    │
        ▼                    ▼                    ▼
┌─────────────────────────────────────────────────────────┐
│              STR MASTER (tblStrMaster)                   │
│  Source Shop → Destination Shop(s)                      │
│  Status: Draft → Dispatched → Received → Closed         │
│  Template: frmSTRTemplate (tblDefStrTemplate)           │
└─────────────────────────────────────────────────────────┘
        │
        ▼
┌─────────────────┐
│  Dispatch       │◄─── Source: Stock Out (tblStrItems)
│  (Stock Out)    │     Status: Dispatched
└────────┬────────┘
        │
        ▼
┌─────────────────┐
│  Receive        │◄─── Destination: Stock In (tblStrItems)
│  (Stock In)     │     Qty verification
│                 │     Excess/Short handling
└────────┬────────┘
        │
        ▼
┌─────────────────┐
│  Auto-Process   │◄─── Key: STR_Auto_Process
│  (Background)   │     Or Manual Complete
└─────────────────┘
```

**Build STR by Inventory Levels:**
```
Min/Max Levels (frmInventoryLevelTemplate)
       ↓
Current Stock < Min → Auto-generate STR Items
       ↓
Review/Adjust → Process STR
```

**Season End Stock Out:**
```
frmSTRSeasonEnd (Many-to-One)
       ↓
All seasonal stock → Central Warehouse
       ↓
Clear for new season
```

---

### 1.5 Physical Audit Workflow

```
┌─────────────────┐
│  Create Audit   │◄─── frmPhysicalAudit
│  (Select Shop,  │     Select Products/Location
│   Date, Scope)  │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Count Entry    │◄─── Grid/Scanner/Spreadsheet
│  (tblPhysical   │     Multiple count sessions
│   Inventory     │
│   Checks/Items) │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Variance       │◄─── System Qty vs Counted Qty
│  Analysis       │     Reports: frmShopAuditing (B-01),
└────────┬────────┘     frmGrdRptBinCard (B-11)
         │
         ├──────────────┐
         ▼              ▼
┌─────────────┐  ┌─────────────┐
│  Implement  │  │  Reversal   │
│  (Post      │  │  (Undo      │
│   Variances)│  │   if error) │
└──────┬──────┘  └──────┬──────┘
       │                │
       ▼                ▼
┌─────────────┐  ┌─────────────┐
│  Stock      │  │  Original   │
│  Adjusted   │  │  Restored   │
│  GL Posted  │  │             │
└─────────────┘  └─────────────┘
```

---

### 1.6 Customer Membership Workflow

```
┌─────────────────┐
│  Enrollment     │◄─── frmCustomerInfo (Quick Def on POS)
│  (Walk-in →     │     Membership Type (frmDefMembershipTypes)
│   Member)       │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Card Issuance  │◄─── frmMembershipCardPrinting
│  (Physical/     │     Bulk: frmDefMembershipCard
│   Digital)      │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Loyalty Points │◄─── Earn: Key: EarnPointUnitValue (10/unit)
│  Accrual        │     Redeem: Key: RedemPointUnitValue (10/pt)
│                 │     Min: Key: MinPointsToRedem (100)
│                 │     Key: PointsRedeemSystem
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Communications │◄─── Birthday: spMembershipBirthdayCardsEnvelops
│  (Letters,      │     Bulk Letters: frmMembershipLetters
│   SMS, Email)   │     SMS: Key: IsEnableMobileSMS
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Tier Upgrade/  │◄─── Based on spend/points
│  Renewal        │     frmDefMemberCardRenewal
└─────────────────┘
```

---

### 1.7 General Ledger / Accounting Workflow

```
┌─────────────────┐
│  Chart of       │◄─── 4-Level: Main → Sub → SubSub → Detail
│  Accounts Setup │     (tblGlCOAMain, Sub, SubSub, Detail)
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Financial      │◄─── tblGlDefFinancialYear
│  Year Setup     │     Period Status (tblGlDefFinancialYearStatus)
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Voucher Entry  │◄─── Types: tblGlDefVoucherType
│  (Journal,      │     Temp: tblGlVoucherTemp → Post → tblGlVoucher
│   Receipt,      │     Cost Centers: tblGlDefGLCostCenter
│   Payment,      │
│   Contra)       │
└────────┬────────┘
         │
         ├──────────────────────┐
         ▼                      ▼
┌───────────────┐      ┌───────────────┐
│  Auto-Post    │      │  Manual       │
│  from Sub-    │      │  Adjustments  │
│  Systems      │      │               │
└───────┬───────┘      └───────┬───────┘
        │                      │
        ▼                      ▼
┌─────────────────────────────────────────┐
│           GL Posting                    │
│  Sales → Revenue, AR, Inventory, COGS  │
│  Purchase → Inventory, AP, Expenses    │
│  POS → Cash, Bank, Card Receivables    │
│  STR → Inter-shop, Transfer Accounts   │
│  Payroll → Expense, Liabilities        │
└─────────────────────────────────────────┘
        │
        ▼
┌─────────────────┐
│  Period Close   │◄─── usp_AccOpeningBalance
│  (Opening Bal   │     usp_AccTrialOpeningBalance
│   Carryforward) │     usp_CashBankOpeningBalance
└─────────────────┘
```

**Key GL Integration Points:**
| Sub-System | GL Impact |
|------------|-----------|
| Sales | Dr Cash/Bank/AR, Cr Revenue, Dr COGS, Cr Inventory |
| Purchase | Dr Inventory, Cr AP/ Cash, Dr Expenses (Freight/Loading) |
| POS Closing | Dr Cash/Bank, Cr Sales, Reconcile Tenders |
| STR | Dr Transfer Out, Cr Transfer In (inter-shop) |
| Customer Receipt | Dr Cash/Bank, Cr AR |
| Supplier Payment | Dr AP, Cr Cash/Bank |

---

### 1.8 End-of-Day / Period Closing

```
DAILY (Shop Level):
┌─────────────────┐
│  POS Cash Flow  │◄─── frmShopDailyPOSClosing / frmCrptPosCashFlow
│  Closing        │     Tenders: Cash, Card, Credit, Cheque
└────────┬────────┘     Variance Report: frmRptPOSCashDifference
         │
         ▼
┌─────────────────┐
│  Daily          │◄─── SP_DailyReconciliation
│  Reconciliation │     Sales vs Cash vs Inventory
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Shop Daily     │◄─── frmCrptShopDailyReport
│  Report         │     Financial summary
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Replication    │◄─── usp_DSync_* (Service Broker)
│  to HO          │     Key: ReplicationInterval (1 hour)
└─────────────────┘

MONTHLY (HO Level):
┌─────────────────┐
│  Customer       │◄─── frmMemberClosing / frmCustomerAccountClosing
│  Account Close  │     Statements, Ageing
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Supplier       │◄─── frmSuppAccountClosing
│  Account Close  │     Payables Ageing
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Inventory      │◄─── Physical Audit (if scheduled)
│  Valuation      │     SP_Stock, SP_Stock_for_GRN
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Financial      │◄─── GL Close: usp_AccOpeningBalance
│  Statements     │     BS, PL, Cash Flow, Trial Balance
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Tax Filing     │◄─── FBR (Pakistan): Sp_GST03_TaxReport
│  Compliance     │     Sales Tax, Income Tax reports
└─────────────────┘
```

---

## 2. VERTICAL-SPECIFIC WORKFLOWS

### 2.1 Garments/Apparel
```
Product Definition
    ↓
Sizes (S/M/L/XL) + Colors (Red/Blue) + Combinations
    ↓
Seasonal Collections (Calendar Seasons)
    ↓
Cut Piece Management (ShowCutPieceDiscount)
    ↓
Season End → STR Season End Stock Out
    ↓
New Season → New Product Codes
```

### 2.2 Medicine/Pharmacy
```
Product Definition
    ↓
Batch + Expiry Tracking (Product_Batch_Expiry=true)
    ↓
Drug Schedule Control (spControlDrug)
    ↓
GRN: Batch No, Expiry Date, Mfg Date mandatory
    ↓
Sales: FEFO (First Expiry First Out) enforcement
    ↓
Expiry Reports (frmAtsGrdProductExpired)
    ↓
Regulatory Reporting (FBR, Drug Authority)
```

### 2.3 Manufacturing
```
Work Order (tblmmWorkOrderMaster)
    ↓
Material Issue (Sp_MaterialIssue) → Raw Material Consumption
    ↓
Operations (tblmmWOSeqDetail) → Labor/Overhead (tblmmOperationCost)
    ↓
Goods Transfer (tblmmGoodsTransfer) → WIP Movement
    ↓
Wastage (tblmmGoodsWastage) → By Type
    ↓
Finished Good Receipt → Stock In
    ↓
Cost Sheet (Sp_ProductCostSheet) → Standard Cost
    ↓
Variance Analysis → Reports
```

### 2.4 Restaurant/Hospitality
```
Table Management (tblTables, tblTableGroups)
    ↓
Order Entry → Kitchen Display (KDS - tblDefKDS)
    ↓
Order Types: Dine-in / Takeaway / Delivery (tblDefOrderType)
    ↓
Home Delivery (tblHomeDeliveryMaster/Detail)
    ↓
Bill Settlement → Split Bills, Tips
    ↓
Kitchen/Bar Printing → Fiscal Printer
```

### 2.5 Franchise/Multi-Entity
```
HO Creates: Products, Pricing, Discounts, Commission Rules
    ↓
Replication → Shops (Service Broker)
    ↓
Shop Operations: Sales, STR, POS Closing
    ↓
Replication ← HO (Sales, Inventory, Cash)
    ↓
Commission Calculation (tblDefShopCommissionSharing*)
    ↓
Franchise Reports (I-01, I-02)
    ↓
Settlement: HO pays/collects net
```

---

## 3. INTEGRATION WORKFLOWS

### 3.1 SAP Integration
```
Candela → Extract (SPExportSAPTransactions)
    ↓
Transform: Sales, GRN, Inventory, Master Data
    ↓
Load: IDoc / BAPI / RFC
    ↓
Ack → Update tblSAPExported* flags
    ↓
Error Handling → tblSAPErrorLog → Retry
```

### 3.2 Web Store / E-Commerce
```
HO → Product/Prices/Stock → usp_MaintainImportExportSession
    ↓
tblDataLogForWebStore (Change Capture)
    ↓
usp_DSync_ExecuteDataAtHO → Web Service
    ↓
Web Store → Orders → usp_DSync_ProcessReceivedLogHO
    ↓
Create: Sales Orders (tblAdvanceOrder) / Direct Sales
    ↓
Inventory Reservation → POS fulfillment
```

### 3.3 Service Broker Replication (HO ↔ Shops)
```
HO: usp_DSync_PrepareDataForShop → Queue
    ↓
Shop: usp_DSync_ProcessReceivedLogShop → Apply
    ↓
Shop: usp_DSync_PrepareDataForHO → Queue
    ↓
HO: usp_DSync_ExecuteDataAtHO → Apply
    ↓
Conflict: tblConflictPrevention → Manual Resolve
    ↓
Monitor: SP_SSB_UpdateStatusAtHO/Shop
```

---

## 4. EXCEPTION / ALTERNATE FLOWS

### 4.1 Credit Limit Exceeded
```
Customer Selection → Check Credit Limit (tblMemberInfo)
    ↓
If Exceeded: Block / Warn / Override (permission)
    ↓
Payment Mode forced to Cash/Card
```

### 4.2 Negative Inventory Block
```
Sale Entry → Check Stock (Key: Block_Negative_Inventory_Sale)
    ↓
If Blocked: Prevent Save / Warn Only
    ↓
Override: Permission-based (Security)
```

### 4.3 Price Override
```
Sale Entry → User Price Checkbox on Product
    ↓
If Enabled: Cashier enters custom rate
    ↓
If Disabled: Rate locked from Product Price
```

### 4.4 Offline POS Operation
```
Network Down → tblOfflinePosInfo / tblOfflineSync
    ↓
Local DB / Cache → Continue Sales
    ↓
Network Restored → usp_DSync_* → Sync Up
```

### 4.5 Return Without Receipt
```
Customer Claims → frmERF / frmCustomerClaims
    ↓
Exchange Request (tblExchangeRequests)
    ↓
Approval → Credit Note / Exchange
    ↓
Inventory Restored
```

---

## 5. WORKFLOW AUTOMATION POINTS

| Trigger | Automated Action | Configuration |
|---------|------------------|---------------|
| GRN Posted | Stock Update, GL Post, AP Create | AllowGRNPosting |
| Sale Saved | Stock Decrement, AR Create, GL Post | - |
| STR Dispatched | Stock Out Source, In-Transit | - |
| STR Received | Stock In Dest, Close STR | STR_Auto_Process |
| Day End | Reconciliation, Replication | ReplicationInterval |
| Low Stock | Alert (tblAlertsMaster) | frmDefReportAlerts |
| Expiry Near | Alert/Report | frmAtsGrdProductExpired |
| Birthday | SMS/Email/Letter | IsEnableMobileSMS, EMailFromAddress |
| Backup Time | Auto Backup | BackupTime1/2/3 |

---

## 6. ROLE-BASED WORKFLOW ACCESS

| Workflow | Cashier | Supervisor | Store Mgr | Area Mgr | HO Admin | Accountant | Purchaser |
|----------|---------|------------|-----------|----------|----------|------------|-----------|
| POS Sale | ✅ | ✅ | ✅ | View | View | ❌ | ❌ |
| Return/Exchange | ✅* | ✅ | ✅ | View | View | ❌ | ❌ |
| Hold Invoice | ✅ | ✅ | ✅ | ❌ | ❌ | ❌ | ❌ |
| POS Close | ❌ | ✅ | ✅ | View | View | View | ❌ |
| Customer Mgmt | Basic | ✅ | ✅ | View | ✅ | ❌ | ❌ |
| Product Def | ❌ | ❌ | View | View | ✅ | ❌ | View |
| Inventory Adj | ❌ | ✅ | ✅ | View | ✅ | ❌ | ❌ |
| Physical Audit | ❌ | Assist | ✅ | View | ✅ | ✅ | ❌ |
| STR Create | ❌ | ❌ | ✅ | ✅ | ✅ | ❌ | ✅ |
| STR Receive | ❌ | ✅ | ✅ | View | View | ❌ | ❌ |
| PO Create | ❌ | ❌ | ✅ | View | ✅ | ❌ | ✅ |
| GRN | ❌ | ✅ | ✅ | View | View | ✅ | ✅ |
| Supplier Pay | ❌ | ❌ | ❌ | ❌ | ✅ | ✅ | View |
| GL Voucher | ❌ | ❌ | ❌ | ❌ | ✅ | ✅ | ❌ |
| Financial Close | ❌ | ❌ | ❌ | ❌ | ✅ | ✅ | ❌ |
| Security Admin | ❌ | ❌ | ❌ | ❌ | ✅ | ❌ | ❌ |
| Replication | ❌ | Trigger | Monitor | Monitor | Configure | ❌ | ❌ |

*With permission (SecurityFormControls: frmSalesAndReturns → Update/Delete)

---

## 7. DATA FLOW DIAGRAM (Context Level)

```
                    ┌──────────────┐
                    │   SUPPLIERS  │
                    └──────┬───────┘
                           │ PO / GRN / Payments
                           ▼
┌──────────────┐    ┌────────────────────────┐    ┌──────────────┐
│  CUSTOMERS   │───►│      CANDELA RMS       │◄───│   HO / HQ    │
│  (Walk-in,   │    │  (Multi-Shop, Multi-   │    │  (Config,    │
│   Members,   │    │   Vertical, Replicated)│    │   Reports,   │
│   Web Store) │    └────────────────────────┘    │   SAP, Web)  │
└──────────────┘           │        ▲              └──────┬───────┘
       ▲                   │        │                     │
       │                   ▼        │                     ▼
       │          ┌─────────────────┐           ┌─────────────────┐
       │          │  SQL SERVER     │           │  EXTERNAL       │
       │          │  (Replicated    │           │  SYSTEMS        │
       │          │   per Shop)     │           │  (POS HW, SMS,  │
       │          └─────────────────┘           │   Email, FTP,   │
       │                                       │   RFID, FBR)    │
       └───────────────────────────────────────┴─────────────────┘
```

---

*Generated from CHM help, SecurityForms, database procedures, and configuration analysis on 2026-12-07*