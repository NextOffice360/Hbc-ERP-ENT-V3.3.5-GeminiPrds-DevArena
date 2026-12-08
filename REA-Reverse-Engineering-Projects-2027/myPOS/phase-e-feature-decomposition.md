# Phase E: Feature Decomposition Documentation

## myPOS RetailPro - Complete Feature Breakdown

### Source Verification
- **Sources**: Web research (Phase A), Reverse engineering (Phase B), Live mapping (Phase C), Modal extraction (Phase D)
- **Analysis Date**: 2026-12-08
- **Evidence Type**: Mixed (Verified + High Confidence Inference)
- **Confidence**: High for observed, Medium for inferred

---

## 1. Feature Inventory Matrix

| # | Feature Name | Module | Business Purpose | Complexity | ERP Classification |
|---|--------------|--------|------------------|------------|-------------------|
| 1 | User Authentication | Core | Secure access control | Low | Security |
| 2 | Role-Based Access Control | Core | Permission management | Medium | Security |
| 3 | Multi-Language Support (EN/UR/AR) | Core | Localization | Medium | Core |
| 4 | Offline-First Operation | Core | Business continuity | High | Core |
| 5 | Auto-Sync on Reconnect | Core | Data consistency | High | Core |
| 6 | Ribbon-Based Navigation | UI | User productivity | Low | UI/UX |
| 7 | Skin/Theming Engine | UI | Branding/customization | Low | UI/UX |
| 8 | Dashboard/Business Overview | Reporting | Executive visibility | Medium | BI |
| 9 | Trial License Enforcement | Licensing | Revenue protection | Low | Licensing |

---

## 2. Inventory Management Features

| # | Feature Name | Business Purpose | Workflow | Input | Output | Database Entities | API Requirements | Permissions | Automation Potential | Complexity |
|---|--------------|------------------|----------|-------|--------|-------------------|------------------|-------------|---------------------|------------|
| 10 | Product Master Management | Central product catalog | Create/Read/Update/Delete products | Name, SKU, barcode, category, unit, prices, tax, stock levels, attributes, images | Product records | Products, Categories, Units, TaxCodes, Attributes, Images | CRUD REST API | Inventory: Read/Write | Bulk import/export, auto-reorder | Medium |
| 11 | Barcode Scanning & Printing | Fast POS entry, label printing | Scan → Lookup → Add to invoice | Barcode scanner input | Product added to sale | Products, Barcodes | Hardware integration | Inventory: Read | Auto-print on receive | Medium |
| 12 | Stock Level Tracking (Real-time) | Inventory visibility | Auto-update on sale/purchase/adjustment | Transactions | Current stock per location | StockLedger, Warehouses | WebSocket/long-poll | Inventory: Read | Low-stock alerts | High |
| 13 | Multi-Location Stock | Branch inventory | Transfer, receive, audit per branch | Transfer orders, receipts | Branch stock levels | StockLedger, Warehouses, Transfers | Multi-location API | Inventory: Read/Write | Auto-transfer rules | High |
| 14 | Stock Audit/Count | Accuracy verification | Count → Compare → Adjust | Physical counts | Variance reports | StockAudit, StockAdjustments | Audit API | Inventory: Write | Scheduled audits | Medium |
| 15 | Stock Adjustment | Correct discrepancies | Reason → Quantity ± → Approve | Adjustment reason, qty | Corrected stock | StockAdjustments | Adjustment API | Inventory: Write | Auto-adjust on variance | Low |
| 16 | Stock Transfer | Inter-branch movement | Request → Approve → Ship → Receive | From/to branch, items, qty | Transfer records | StockTransfers, TransferLines | Transfer API | Inventory: Write | Auto-receive on scan | High |
| 17 | Purchase Order Management | Procurement | Create PO → Send → Receive → Match | Supplier, items, prices, dates | PO records, receipts | PurchaseOrders, POLines, GRNs | PO API | Purchases: Write | Auto-PO from reorder | Medium |
| 18 | Supplier Management | Vendor master data | CRUD suppliers | Name, contact, terms, tax info | Supplier records | Suppliers | Supplier API | Purchases: Read/Write | Performance scoring | Low |
| 19 | Item Attributes (Size/Color/Variants) | Garments/apparel support | Define attributes → Assign to products | Attribute definitions, values | Variant matrix | Attributes, AttributeValues, Variants | Attribute API | Inventory: Write | Auto-generate variants | Medium |
| 20 | Expiry Date Tracking | Perishables management | Capture expiry on receive → Alert | Expiry dates | Expiry reports, alerts | ProductBatches, ExpiryAlerts | Expiry API | Inventory: Read | Auto-alerts, FEFO | Medium |
| 21 | Combo/Bundle Items | Kit selling | Define components → Sell as unit | Parent item, components, qty | Kit decomposition | ComboItems, ComboComponents | Kit API | Sales: Read | Auto-explode on sale | Medium |
| 22 | Price Groups/Tiers | Multi-price support | Assign customer → Price group | Customer, price group | Price lookup | PriceGroups, PriceGroupItems | Pricing API | Sales: Read | Auto-assign on customer | Low |
| 23 | Bulk Product Import | Mass data entry | CSV/Excel → Validate → Import | File | Imported products | ImportLogs | Bulk API | Inventory: Write | Scheduled imports | Medium |
| 24 | WooCommerce Sync | E-commerce integration | Bi-directional product sync | Product data, stock, orders | Synced catalog | WooCommerceSyncLog | WooCommerce REST | Inventory: Write | Real-time sync | High |

---

## 3. Sales / POS Features

| # | Feature Name | Business Purpose | Workflow | Input | Output | Database Entities | API Requirements | Permissions | Automation Potential | Complexity |
|---|--------------|------------------|----------|-------|--------|-------------------|------------------|-------------|---------------------|------------|
| 25 | New Sale Invoice (Core POS) | Transaction capture | Scan items → Customer → Payment → Print | Barcodes, customer, payment | Sale invoice | Sales, SaleLines, Payments, Customers | POS API | Sales: Write | Recurring sales, templates | High |
| 26 | Sale Return | Reverse transactions | Select invoice → Items → Reason → Refund | Original sale, items, reason | Return invoice | SaleReturns, ReturnLines | Return API | Sales: Write | Auto-refund to original | Medium |
| 27 | Sale Quotation | Pre-sale commitment | Create quote → Send → Convert | Items, prices, validity | Quotation | Quotations, QuotationLines | Quote API | Sales: Write | Auto-convert to sale | Low |
| 28 | Customer Management (POS) | Customer lookup/creation | Search → Select/New → Attach | Phone, name, CNIC | Customer linked | Customers, CustomerLedgers | Customer API | Sales: Read/Write | Auto-create walk-in | Medium |
| 29 | Split/Multi Payment | Flexible payment | Select modes → Amounts → Process | Cash, card, cheque, gift, coupon | Payment records | Payments, PaymentMethods | Payment API | Sales: Write | Auto-split by tender | Medium |
| 30 | Discount Management | Promotions | Item/bill discount % or amount | Discount rules | Discounted totals | Discounts, DiscountRules | Discount API | Sales: Write | Auto-apply rules | Medium |
| 31 | Tax Calculation (FBR/PRA/KPRA/SRB) | Compliance | Auto-calc per tax authority | Items, location, tax config | Tax breakdown | TaxCodes, TaxAuthorities | Tax API | Sales: Read | Real-time filing | High |
| 32 | Hold/Recall Invoice | Park transactions | Hold → List → Recall | Held invoice ID | Restored invoice | HeldInvoices | Hold API | Sales: Write | Auto-hold on timeout | Low |
| 33 | Customer Credit/Ledger (Udhaar) | B2B credit | Sale on account → Track → Collect | Customer, credit limit | Ledger entries | CustomerLedgers, CreditLimits | Ledger API | Sales: Read/Write | Auto-reminders | Medium |
| 34 | Loyalty Points | Retention | Earn on sale → Redeem | Points rules, transactions | Points balance | LoyaltyPoints, LoyaltyRules | Loyalty API | Sales: Read | Auto-earn/redeem | Medium |
| 35 | Order Taker / Waiter App | Restaurant orders | Mobile → Kitchen → Serve | Table, items, notes | Kitchen orders | Orders, OrderLines, Tables | Mobile API | Sales: Write | KOT/KDS integration | High |
| 36 | Kitchen Display (KDS) | Kitchen efficiency | Receive → Prepare → Complete | Orders, status | Kitchen tickets | KitchenOrders, KitchenDisplay | Real-time API | Kitchen: Read/Write | Auto-routing | High |
| 37 | Quick Print / Receipt | Customer proof | Print → Hand to customer | Invoice data | Printed receipt | PrintLogs | Printer driver | Sales: Write | Auto-print on save | Low |
| 38 | Invoice Customization | Branding | Design template → Assign | Template, logo, fields | Custom invoice | InvoiceTemplates | Template API | Admin: Write | Per-customer template | Medium |

---

## 4. Purchase Management Features

| # | Feature Name | Business Purpose | Workflow | Input | Output | Database Entities | Permissions | Complexity |
|---|--------------|------------------|----------|-------|--------|-------------------|-------------|------------|
| 39 | New Purchase Entry | Record procurement | Supplier → Items → Receive | Supplier, items, qty, rate | Purchase invoice | Purchases, PurchaseLines | Purchases: Write | Medium |
| 40 | Purchase Order | Commit to buy | Create → Approve → Send → Track | Supplier, items, dates, terms | PO document | PurchaseOrders, POLines | Purchases: Write | Medium |
| 41 | Purchase Return | Return to vendor | Select PO → Items → Reason | Original purchase, items | Return record | PurchaseReturns | Purchases: Write | Low |
| 42 | Supplier Payment | Pay vendors | Select invoices → Amount → Method | Supplier, invoices, payment | Payment record | SupplierPayments | Purchases: Write | Low |
| 43 | Supplier Ledger | Track payables | Auto on purchase/payment | Transactions | Balance | SupplierLedgers | Purchases: Read | Low |
| 44 | Post-Dated Checks (PDC) | Future payments | Record PDC → Track → Clear | Check details, due date | PDC register | PDCs, PDCClearing | Accounting: Write | Medium |

---

## 5. Accounting & Financial Features

| # | Feature Name | Business Purpose | Workflow | Input | Output | Database Entities | Permissions | Complexity |
|---|--------------|------------------|----------|-------|--------|-------------------|-------------|------------|
| 45 | Chart of Accounts | Financial structure | Define hierarchy → Opening balances | Code, name, type, parent | COA tree | ChartOfAccounts | Accounting: Write | Medium |
| 46 | Journal Voucher | Manual entries | Date → Dr/Cr lines → Narration | Accounts, amounts | Journal entry | JournalVouchers, JVLines | Accounting: Write | Medium |
| 47 | General Ledger | Account history | Auto from transactions | All financial events | Ledger per account | GeneralLedger | Accounting: Read | High (auto) |
| 48 | Trial Balance | Verify balances | Period → List all accounts | As-of date | TB report | - (computed) | Accounting: Read | High (auto) |
| 49 | Income Statement (P&L) | Profitability | Period → Revenue/Expense | Date range | P&L report | - (computed) | Accounting: Read | High (auto) |
| 50 | Balance Sheet | Financial position | As-of date → Assets/Liabilities | Date | BS report | - (computed) | Accounting: Read | High (auto) |
| 51 | Account Statement | Customer/Supplier history | Party → Period → Details | Party, date range | Statement | - (computed) | Accounting: Read | High (auto) |
| 52 | Bank Reconciliation | Bank matching | Import statement → Match | Bank statement, book entries | Reconciliation | BankReconciliations | Accounting: Write | Medium |
| 53 | Opening Balances Setup | Go-live initialization | Enter per account → Verify | Account, Dr, Cr, Date | Opening balances | OpeningBalances | Accounting: Write | One-time |
| 54 | Fixed Assets | Asset tracking | Acquire → Depreciate → Dispose | Asset details, schedule | Asset register | FixedAssets, Depreciation | Accounting: Write | Medium |
| 55 | Budgeting | Planning | Define budget → Track actuals | Period, account, amount | Budget vs Actual | Budgets | Accounting: Write | Medium |

---

## 6. Tax Compliance Features (Pakistan Specific)

| # | Feature Name | Authority | Business Purpose | Workflow | Automation Level | Complexity |
|---|--------------|-----------|------------------|----------|------------------|------------|
| 56 | FBR Integration | Federal Board of Revenue | Real-time invoice reporting | Invoice → Sign → Submit → Get QR → Print | Fully automated | Very High |
| 57 | PRA Integration | Punjab Revenue Authority | Provincial sales tax | Invoice → Submit → Acknowledge | Fully automated | Very High |
| 58 | KPRA Integration | KP Revenue Authority | KP sales tax | Invoice → Submit → Acknowledge | Fully automated | High |
| 59 | SRB Integration | Sindh Revenue Board | Sindh sales tax | Invoice → Submit → Acknowledge | Fully automated | High |
| 60 | FBR POS ID Management | FBR | Device registration | Register → Get ID → Configure | Semi-automated | Medium |
| 61 | PCT Code Management | FBR | Product classification | Map products → PCT codes | Lookup table | ProductPCTCodes | Medium |
| 62 | Invoice QR Code | FBR/PRA | Verification | Generate → Print on receipt | QR on every receipt | Auto on print | Medium |
| 63 | Offline Invoice Queue | All | Resilience | Queue offline → Sync online | Background sync | InvoiceSyncQueue | High |
| 64 | Tax Rate Configuration | All | Compliance | Configure per authority → Auto-apply | TaxRates, TaxJurisdictions | Auto-calc | Medium |

---

## 7. Employee & HR Features

| # | Feature Name | Business Purpose | Workflow | Input | Output | Database Entities | Permissions | Complexity |
|---|--------------|------------------|----------|-------|--------|-------------------|-------------|------------|
| 65 | Employee Master | Staff directory | CRUD employees | Personal, job, contact | Employee records | Employees | HR: Write | Low |
| 66 | Attendance Management | Time tracking | Mark in/out → Review → Approve | Biometric/manual, shifts | Attendance records | Attendance, Shifts | HR: Write | Medium |
| 67 | Payroll Processing | Salary calculation | Define components → Compute → Pay | Salary structure, attendance | Pay slips | Payroll, PaySlips, SalaryComponents | HR: Write | High |
| 68 | Pay Slip Generation | Employee communication | Generate → Distribute | Payroll run | Pay slips | PaySlipDocuments | HR: Read | Medium |
| 69 | Employee Payments | Disbursement | Select staff → Amount → Mode | Employee, amount, method | Payment records | EmployeePayments | HR: Write | Low |
| 70 | Commission Tracking | Sales incentives | Define rules → Calculate on sale | Rules, sales data | Commission ledger | Commissions, CommissionRules | Sales/HR: Read | Medium |
| 71 | Advance/Loan Management | Staff advances | Grant → Deduct from salary | Employee, amount, schedule | Advance ledger | Advances, AdvanceDeductions | HR: Write | Low |
| 72 | Group Permissions (RBAC) | Access control | Define roles → Assign permissions | Role, permissions matrix | Role assignments | Roles, Permissions, UserRoles | Admin: Write | Medium |
| 73 | Define Billers (Cashiers) | POS user setup | Create → Assign register → Permissions | User, register, role | Biller config | Billers, Registers | Admin: Write | Low |

---

## 8. Reporting & Analytics Features

| # | Feature Name | Category | Business Purpose | Parameters | Output | Automation | Complexity |
|---|--------------|----------|------------------|------------|--------|------------|------------|
| 74 | Sales Dashboard | Executive | Real-time KPIs | Branch, period | Visual dashboard | Auto-refresh | High |
| 75 | Daily/Monthly/Yearly Sales | Sales | Performance tracking | Date range, branch | Tabular report | Scheduled | Medium |
| 76 | Product Summary | Sales | Best/worst sellers | Period, category | Ranked list | On-demand | Low |
| 77 | Sales Detail/Master | Sales | Transaction audit | Filters | Detailed list | On-demand | Medium |
| 78 | Payment Report | Sales | Collection tracking | Period, mode | Payment summary | Daily | Medium |
| 79 | Cancelled Items | Sales | Loss analysis | Period, reason | Cancelled list | On-demand | Low |
| 80 | FBR Sync Status | Compliance | Filing monitoring | Period, branch | Sync report | Real-time | High |
| 81 | Inventory Report | Stock | Stock visibility | Branch, category | Stock list | Real-time | Medium |
| 82 | Low Stock Alert | Stock | Reorder trigger | Threshold | Alert list | Auto (background) | Medium |
| 83 | Inventory Movement | Stock | Audit trail | Period, item, branch | Movement log | On-demand | High |
| 84 | Expiry Products | Stock | Waste reduction | Days ahead | Expiring list | Auto-alert | Medium |
| 85 | Purchase Reports | Procurement | Vendor analysis | Period, supplier | Purchase summary | On-demand | Medium |
| 86 | Expense Reports | Finance | Cost control | Period, category | Expense summary | Monthly | Medium |
| 87 | Register/Z-Report | POS | End-of-day | Register, shift | Z-report | Per shift | Medium |
| 88 | Financial Statements | Accounting | Compliance/analysis | Period | BS, P&L, TB | Period-end | High |
| 89 | Account/Ledger Reports | Accounting | Audit trail | Account, period | Ledger | On-demand | High |
| 90 | Custom Report Builder | BI | Ad-hoc analysis | Drag-drop designer | Custom reports | User-driven | Very High |

---

## 9. Integration & Connectivity Features

| # | Feature Name | Integration Type | Business Purpose | Protocol | Direction | Complexity |
|---|--------------|------------------|------------------|----------|-----------|------------|
| 91 | myPOS Cloud ERP Sync | Cloud | Multi-branch centralization | HTTPS/REST | Bi-directional | Very High |
| 92 | WooCommerce Integration | E-commerce | Online store sync | REST/Webhooks | Bi-directional | High |
| 93 | WhatsApp Business API | Messaging | Invoice/promo delivery | HTTPS/REST | Outbound | High |
| 94 | SMS Gateway | Messaging | Alerts/OTP/invoices | SMPP/HTTP | Outbound | Medium |
| 95 | Email (SMTP) | Messaging | Reports/receipts | SMTP | Outbound | Low |
| 96 | EasyPaisa / JazzCash | Payment | Digital payments | REST | Inbound/Outbound | High |
| 97 | Bank Card Machines | Payment | Card payments | Serial/TCP | Inbound | Medium |
| 98 | POS Hardware (Scanner/Printer/Scale/Cash Drawer) | Hardware | Peripheral support | USB/Serial/Bluetooth | Bi-directional | Medium |
| 99 | Weigh Scale Integration | Hardware | Weight-based pricing | Serial | Inbound | Medium |
| 100 | Customer Pole Display | Hardware | Customer-facing display | Serial | Outbound | Low |
| 101 | Mobile Reporting App | Mobile | Remote monitoring | HTTPS/REST | Outbound (push) | High |
| 102 | FBR/PRA/KPRA/SRB APIs | Government | Tax filing | HTTPS/REST | Outbound | Very High |

---

## 10. System & Configuration Features

| # | Feature Name | Category | Business Purpose | Complexity |
|---|--------------|----------|------------------|------------|
| 103 | Database Backup/Restore | System | Data protection | Medium |
| 104 | XML Import/Export | System | Data migration | Medium |
| 105 | License Management | Licensing | Revenue enforcement | Medium |
| 106 | Hardware Fingerprinting | Licensing | Anti-piracy | Medium |
| 107 | Audit Trail | Security | Compliance | High |
| 108 | User Activity Logging | Security | Accountability | High |
| 109 | Data Encryption | Security | Data protection | High |
| 110 | Multi-Company Support | Core | Holding structures | High |
| 111 | Branch/Location Management | Core | Multi-site ops | High |
| 112 | Currency Management | Core | Multi-currency | Medium |
| 113 | Unit of Measure | Core | Inventory flexibility | Low |
| 114 | Document Numbering | Core | Sequential control | Low |
| 115 | Year-End Closing | Accounting | Period management | Medium |
| 116 | Custom Fields | Extensibility | Business-specific data | High |
| 117 | Workflow/Approval Engine | Process | Control | Very High |
| 118 | Notification Engine | System | Alerts/reminders | High |

---

## 11. Feature Complexity & Priority Matrix

### High Complexity / High Value (Core Differentiators)
| Feature | Complexity | Business Value | ERP Module |
|---------|------------|----------------|------------|
| FBR/PRA/KPRA/SRB Real-time Integration | Very High | Critical (Legal) | Tax Compliance |
| Offline-First with Auto-Sync | Very High | Critical (Operations) | Core Platform |
| Multi-Location Real-time Stock | High | High | Inventory |
| Cloud ERP Sync (myPOS) | Very High | High | Integration |
| Payroll Engine | High | High | HR |
| Custom Report Builder | Very High | Medium | BI |
| Order Taker/KDS (Restaurant) | High | High (Vertical) | Restaurant POS |

### Medium Complexity / High Value
| Feature | Complexity | Business Value | ERP Module |
|---------|------------|----------------|------------|
| Sale Invoice (POS Core) | High | Critical | Sales |
| Purchase Order Cycle | Medium | High | Procurement |
| Financial Statements (Auto) | High | High | Accounting |
| Customer Credit/Ledger | Medium | High | Sales/AR |
| Stock Audit/Transfer | Medium | High | Inventory |
| Barcode/Label Printing | Medium | Medium | Inventory |
| WooCommerce Sync | High | Medium | E-commerce |
| WhatsApp/SMS/Email | Medium | Medium | Communication |

### Low Complexity / High Value (Quick Wins)
| Feature | Complexity | Business Value | ERP Module |
|---------|------------|----------------|------------|
| Multi-Language (EN/UR/AR) | Low | High | Core |
| Skin/Theming | Low | Medium | UI/UX |
| Dashboard/KPIs | Medium | High | BI |
| Low Stock Alerts | Medium | High | Inventory |
| Expiry Alerts | Medium | Medium | Inventory |
| Document Numbering | Low | Medium | Core |

---

## 12. Feature Dependencies

```mermaid
graph TD
    Auth[1. Authentication] --> RBAC[2. RBAC]
    Auth --> License[9. License Enforcement]
    RBAC --> AllModules[All Features]
    
    Core[Core Platform] --> Offline[4. Offline-First]
    Core --> Sync[5. Auto-Sync]
    Core --> MultiLang[3. Multi-Language]
    Core --> MultiCompany[110. Multi-Company]
    Core --> MultiBranch[111. Multi-Branch]
    
    Offline --> POS[25. Sale Invoice]
    Offline --> Purchase[39. Purchase Entry]
    Offline --> Inventory[12. Stock Tracking]
    
    Sync --> CloudERP[91. Cloud Sync]
    Sync --> Mobile[101. Mobile Reporting]
    Sync --> WooCommerce[92. WooCommerce]
    
    POS --> Customer[28. Customer Mgmt]
    POS --> Payment[29. Split Payment]
    POS --> Discount[30. Discounts]
    POS --> Tax[31. Tax Calculation]
    Tax --> FBR[56. FBR Integration]
    Tax --> PRA[57. PRA Integration]
    Tax --> KPRA[58. KPRA Integration]
    Tax --> SRB[59. SRB Integration]
    
    Inventory --> Barcode[11. Barcode]
    Inventory --> MultiLoc[13. Multi-Location]
    Inventory --> Audit[14. Stock Audit]
    Inventory --> Transfer[16. Stock Transfer]
    Inventory --> Expiry[20. Expiry Tracking]
    Inventory --> Variants[19. Attributes/Variants]
    Inventory --> Combo[21. Combo Items]
    Inventory --> Pricing[22. Price Groups]
    Inventory --> Import[23. Bulk Import]
    Inventory --> WooSync[24. WooCommerce Sync]
    
    Purchase --> PO[40. Purchase Order]
    Purchase --> Return[41. Purchase Return]
    Purchase --> Payment[42. Supplier Payment]
    Purchase --> PDC[44. PDC]
    Purchase --> Ledger[43. Supplier Ledger]
    
    Accounting --> COA[45. Chart of Accounts]
    Accounting --> JV[46. Journal Voucher]
    Accounting --> GL[47. General Ledger]
    Accounting --> TB[48. Trial Balance]
    Accounting --> PL[49. Income Statement]
    Accounting --> BS[50. Balance Sheet]
    Accounting --> Stmt[51. Account Statement]
    Accounting --> BankRec[52. Bank Reconciliation]
    Accounting --> Opening[53. Opening Balances]
    Accounting --> Assets[54. Fixed Assets]
    Accounting --> Budget[55. Budgeting]
    
    HR --> Employee[65. Employee Master]
    HR --> Attendance[66. Attendance]
    HR --> Payroll[67. Payroll]
    HR --> Payslip[68. Pay Slips]
    HR --> EmpPayment[69. Employee Payments]
    HR --> Commission[70. Commission]
    HR --> Advance[71. Advance/Loan]
    HR --> Permissions[72. RBAC Config]
    HR --> Billers[73. Define Billers]
    
    Reporting --> Dashboard[74. Dashboard]
    Reporting --> SalesReports[75-79. Sales Reports]
    Reporting --> FBRStatus[80. FBR Sync]
    Reporting --> InvReports[81-84. Inventory Reports]
    Reporting --> PurReports[85. Purchase Reports]
    Reporting --> ExpReports[86. Expense Reports]
    Reporting --> ZReport[87. Z-Report]
    Reporting --> FinReports[88-89. Financial Reports]
    Reporting --> CustomBuilder[90. Custom Builder]
    
    Integration --> CloudERP
    Integration --> WooCommerce
    Integration --> WhatsApp[93. WhatsApp]
    Integration --> SMS[94. SMS]
    Integration --> Email[95. Email]
    Integration --> Payments[96-97. Payment Gateways]
    Integration --> Hardware[98-100. POS Hardware]
    Integration --> Mobile[101. Mobile]
    Integration --> GovtAPIs[102. Tax APIs]
    
    System --> Backup[103. Backup/Restore]
    System --> XML[104. XML Import/Export]
    System --> LicenseMgmt[105. License Mgmt]
    System --> Fingerprint[106. Fingerprinting]
    System --> AuditTrail[107. Audit Trail]
    System --> ActivityLog[108. Activity Logging]
    System --> Encryption[109. Encryption]
    System --> Currency[112. Currency]
    System --> UOM[113. UOM]
    System --> DocNum[114. Doc Numbering]
    System --> YearEnd[115. Year-End]
    System --> CustomFields[116. Custom Fields]
    System --> Workflow[117. Workflow Engine]
    System --> Notifications[118. Notification Engine]
```

---

## 13. ERP Classification Mapping

| Feature | ERP Module | Sub-Module | Plugin Potential |
|---------|------------|------------|------------------|
| Authentication, RBAC, License | **Security** | Access Control | Security Plugin |
| Multi-Language, Offline, Sync, Multi-Company/Branch | **Core Platform** | Foundation | Platform Core |
| Product Master, Barcode, Stock, Multi-Loc, Audit, Transfer, Expiry, Variants, Combo, Pricing, Import | **Inventory** | Stock Management | Inventory Plugin |
| Purchase Entry, PO, Return, Payment, PDC, Supplier Ledger | **Procurement** | Purchasing | Procurement Plugin |
| Sale Invoice, Return, Quote, Customer, Payment, Discount, Tax, Hold, Credit, Loyalty, Order Taker, KDS | **Sales** | POS/Sales | Sales Plugin |
| COA, JV, GL, TB, P&L, BS, Statements, Bank Rec, Opening, Assets, Budget | **Accounting** | Financials | Accounting Plugin |
| FBR, PRA, KPRA, SRB, PCT, QR, Offline Queue, Rates | **Tax Compliance** | Pakistan Tax | Tax Plugin (Pakistan) |
| Employee, Attendance, Payroll, Payslip, Payment, Commission, Advance, Permissions, Billers | **HR & Payroll** | Human Resources | HR Plugin |
| Dashboard, Sales/Inv/Pur/Exp/Fin Reports, Z-Report, Custom Builder | **Business Intelligence** | Reporting | BI Plugin |
| Cloud Sync, WooCommerce, WhatsApp, SMS, Email, Payments, Hardware, Mobile, Govt APIs | **Integrations** | Connectivity | Integration Hub |

---

## 14. Automation Potential Assessment

| Automation Level | Features | Implementation Approach |
|------------------|----------|------------------------|
| **Fully Automated** | Tax filing, Stock updates, GL posting, Trial balance, P&L, BS, Low-stock alerts, Expiry alerts, FBR sync status | Background services, triggers, scheduled jobs |
| **Semi-Automated** | PO from reorder, Invoice QR generation, Commission calc, Payroll compute, Bank reconciliation matching, Report scheduling | User-triggered with auto-complete |
| **Rule-Based** | Discount application, Price group assignment, Tax calculation, Credit limit check, Approval workflows | Business rule engine |
| **Manual with Assistance** | Stock audit, Physical count, Bank rec review, Year-end close, Custom reports | Guided workflows, templates |
| **Manual** | New product setup, Customer creation, Journal vouchers, Opening balances, Custom fields | Forms with validation |

---

## Evidence Classification

| Feature Category | Classification | Primary Source |
|-----------------|---------------|----------------|
| Core Platform (Auth, Offline, Sync, Multi-lang) | Verified | Phase B (code) + Phase C (UI) |
| Inventory Management (15 features) | Verified + Inferred | Phase A (web) + Phase C (UI buttons) + Phase B (DB schema inference) |
| Sales/POS (14 features) | Verified + Inferred | Phase C (POS screen) + Phase A (web features) |
| Purchase Management (6 features) | Verified + Inferred | Phase C (Purchases tab) |
| Accounting (11 features) | Verified + Inferred | Phase C (Accounting tab) + Phase B (XPO ORM) |
| Tax Compliance (9 features) | Verified + Inferred | Phase A (web) + Phase C (FBR tab) + Phase D (FBR settings) |
| HR & Payroll (9 features) | Verified + Inferred | Phase C (Employee tab) |
| Reporting (17 features) | Verified | Phase C (Reports tab - 46 buttons!) |
| Integrations (12 features) | Verified + Inferred | Phase A (web) + Phase B (libs) + Phase C (settings tabs) |
| System/Config (16 features) | Verified + Inferred | Phase C (Options dialog) + Phase B (config) |

---

## Mermaid: Feature Dependency Graph (Simplified)
```mermaid
graph LR
    subgraph "Foundation"
        Auth[Auth & RBAC]
        Core[Core Platform\nOffline, Sync, Multi-Lang]
        License[License Mgmt]
    end
    
    subgraph "Master Data"
        Products[Products & Variants]
        Customers[Customers & Credit]
        Suppliers[Suppliers]
        Employees[Employees]
        COA[Chart of Accounts]
    end
    
    subgraph "Operations"
        POS[Sale Invoice]
        Purchase[Purchase Entry]
        Inventory[Stock Mgmt]
        Accounting[Financials]
        HR[Payroll & HR]
    end
    
    subgraph "Compliance"
        Tax[Tax Compliance\nFBR/PRA/KPRA/SRB]
        Audit[Audit Trail]
    end
    
    subgraph "Intelligence"
        Reports[Reporting & BI]
        Dashboard[Dashboard]
    end
    
    subgraph "Connectivity"
        Cloud[Cloud ERP Sync]
        Ecom[WooCommerce]
        Comm[WhatsApp/SMS/Email]
        Pay[Payment Gateways]
        Hardware[POS Hardware]
        Mobile[Mobile App]
        Govt[Govt APIs]
    end
    
    Auth --> Core
    License --> Core
    Core --> Products
    Core --> Customers
    Core --> Suppliers
    Core --> Employees
    Core --> COA
    
    Products --> POS
    Products --> Purchase
    Products --> Inventory
    
    Customers --> POS
    Customers --> Accounting
    
    Suppliers --> Purchase
    Suppliers --> Accounting
    
    Employees --> HR
    Employees --> POS
    
    COA --> Accounting
    COA --> Tax
    
    POS --> Inventory
    POS --> Accounting
    POS --> Tax
    POS --> Reports
    
    Purchase --> Inventory
    Purchase --> Accounting
    Purchase --> Tax
    
    Inventory --> Accounting
    Inventory --> Tax
    Inventory --> Reports
    
    Accounting --> Reports
    Accounting --> Tax
    Accounting --> Dashboard
    
    HR --> Accounting
    HR --> Reports
    
    Tax --> Govt
    Tax --> Reports
    
    Reports --> Dashboard
    Dashboard --> Cloud
    
    Cloud --> Ecom
    Cloud --> Mobile
    POS --> Comm
    POS --> Pay
    POS --> Hardware
```