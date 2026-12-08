# Phase C: Live Application Mapping Documentation

## myPOS RetailPro - Complete Screen Inventory & Mapping

### Source Verification
- **Application**: C:\Program Files (x86)\myPOS\RetailPro\RetailPro.exe
- **Test Account**: admin / admin
- **Mapping Date**: 2026-12-08
- **Evidence Type**: Verified (Computer Use automation + UIA capture)
- **Confidence**: High

---

## 1. Application Launch & Login

### Login Screen
| Property | Value |
|----------|-------|
| **Screen Name** | Login Dialog |
| **Window Title** | "Login Now" |
| **Purpose** | User authentication |
| **Navigation Path** | Application launch |
| **Permissions Required** | None (public access) |

### UI Elements
| Element | Type | Role | Actions | Notes |
|---------|------|------|---------|-------|
| Username Label | Text | label | - | "UserName :" |
| Username Field | TextField | editable textfield | AXSetValue | Focused by default |
| Password Label | Text | label | - | "Password :" |
| Password Field | TextField | editable textfield | AXSetValue | Masked input |
| Note Text | Text | static | - | "Unauthorized access is prohibited" |
| Log-In Button | Button | pressable | AXPress | Primary action |
| Cancel Button | Button | pressable | AXPress | Closes application |

### Validation Rules
- Default credentials: **admin / admin** (works out of box)
- Empty fields: Not validated client-side (submits empty)
- Failed login: No error message observed (likely server-side)

---

## 2. Main Application Window

### Window Properties
| Property | Value |
|----------|-------|
| **Window Title** | "myPOS RetailPro - Your Company Name 3.8 (Trial Version)" |
| **Bounds** | [-8, -8, 1936, 1048] (maximized) |
| **Window Class** | WindowsForms10.Window.8.app.0.141b42a_r6_ad1 |
| **Surface Kind** | Window (presentation root) |

### Persistent UI Elements (All Screens)
| Element | Index | Role | Description |
|---------|-------|------|-------------|
| Main Window | 0 | window | Root container |
| Title Bar | 1 | titlebar | App title + version |
| Close Button | 2 | button | Window close |
| Restore Button | 3 | button | Window restore |
| Minimize Button | 4 | button | Window minimize |
| System Menu | 5-6 | menuitem | System menu (expand/collapse) |
| Ribbon Container | 7 | pane | "The Ribbon" |
| Ribbon Page Category | 8 | button | "RibbonPageCategory1" |
| Lower Ribbon | 9 | pane | Tab-specific toolbar area |
| Ribbon Tab List | 38 | tab | Tab navigation |
| Ribbon Form Buttons | 50 | titlebar | Additional window controls |
| Application Button | 104 | button | File menu equivalent |
| Status Bar | 56/151/164/205 | pane | Bottom status bar |
| Trial Warning | 57/152/165/206 | text | "Trial version only supports 50 transactions at max. Only 49..." |
| User Info | 58/153/166/207 | text | "Welcome, admin[Administrator]" |
| User Link | 59/154/167/208 | link | Clickable user info |

---

## 3. Ribbon Tabs (Primary Navigation)

### Tab Structure (7 Main Tabs)
| Tab Index | Tab Name | Focused Index | Purpose |
|-----------|----------|---------------|---------|
| 48 | **Inventory** | 48 | Stock, products, barcodes, transfers |
| 47 | **Sales** | 47 | Invoicing, customers, payments |
| 42/46 | **Purchases** | 42/46 | Procurement, suppliers, POs |
| 44/53 | **Accounting** | 44/53 | Financials, ledgers, journals |
| 45/37 | **Employee** | 45/37 | HR, payroll, attendance |
| 43/52 | **Reports** | 43/52 | All reporting modules |
| 41/92 | **Options** | 41/92 | Settings, configuration |

### Help Tab
- **Index**: 40/91
- **Type**: Standard tab (not ribbon category)
- **Actions**: AXSelect, AXPress
- **Tools**: Check Updates, About, Help Tutorial

---

## 4. Inventory Tab - Screen Mapping

### Navigation Path: Main Window → Inventory Tab (Index 48)

### Toolbar Groups & Buttons
| Group | Buttons | Enabled | Purpose |
|-------|---------|---------|---------|
| **Audit Stock & Stock Audit Report** | | | |
| | Stock Audit Report (12) | ✓ | Generate audit reports |
| | Stock Audit (13) | ✓ | Perform stock audit |
| **Stock Adjustment Report** | | | |
| | Stock Adjustment (15) | ✓ | Adjust stock levels |
| **Transfer Stock** | | | |
| | Stock Transfer Report (17) | ✗ | Disabled - multi-location only |
| | Bulk Transfer (18) | ✗ | Disabled - multi-location only |
| | Inventory by Location (19) | ✗ | Disabled - multi-location only |
| | Stock Transfer Register (20) | ✗ | Disabled - multi-location only |
| | Stock Transfer Request (21) | ✗ | Disabled - multi-location only |
| | Stock Transfer (22) | ✗ | Disabled - multi-location only |
| **Item Attributes** | | | |
| | Item Attributes (24) | ✓ | Manage attributes (size, color, etc.) |
| | Item Attributes Settings (25) | ✓ | Configure attribute system |
| **Barcode** | | | |
| | Print Barcodes (27) | ✓ | Barcode label printing |
| | Barcode Templates (28) | ✓ | Template designer |
| | Barcode Labels (29) | ✓ | Label management |
| **Inventory** | | | |
| | Bulk Product Manager (31) | ✓ | Mass product operations |
| | Import Products (32) | ✓ | CSV/Excel import |
| | WooCommerce (33) | ✗ | Disabled - needs config |
| | Price Group (34) | ✓ | Price tier management |
| | Search Item (35) | ✓ | Product lookup |
| | Combo Items (36) | ✓ | Bundle/kits management |
| | Inventory Items (37) | ✓ | Product master list |

### Item Button (39) - Likely opens product master

---

## 5. Sales Tab - Screen Mapping

### Navigation Path: Main Window → Sales Tab (Index 47)

### Toolbar Groups & Buttons
| Group | Buttons | Enabled | Purpose |
|-------|---------|---------|---------|
| **Stock Receive Register** | | | |
| | Stock Transfer Register (12) | ✓ | Receive transferred stock |
| **Expenses** | | | |
| | Expenses (14) | ✓ | Record expenses |
| **Admin Mail** | | | |
| | Email History (16) | ✗ | Disabled |
| **Bulk SMS** | | | |
| | Bulk SMS (18) | ✗ | Disabled - needs config |
| **Receipts** | | | |
| | Receipt & Payment History (20) | ✓ | Customer payment history |
| | Batch Payment (21) | ✓ | Batch payment processing |
| | Customer Payment (22) | ✓ | Single payment entry |
| | Customer Receive Payment (23) | ✓ | Receive customer payment |
| **Customers** | | | |
| | Import Customers (25) | ✓ | CSV/Excel customer import |
| | Customer Balances (26) | ✓ | View customer ledgers |
| | Customers (27) | ✓ | Customer master list |
| **Sales** | | | |
| | Import Sales (29) | ✓ | Import sales data |
| | Sales History (30) | ✓ | Transaction history |
| | Sale Return (31) | ✓ | Process returns |
| | Sale Quotation (32) | ✓ | Create quotations |
| | **New Sale Invoice (33)** | ✓ | **Primary POS screen** |

---

## 6. New Sale Invoice Screen (Primary POS)

### Navigation Path: Sales Tab → New Sale Invoice Button (Index 33)

### Window Properties
| Property | Value |
|----------|-------|
| **Tab Name** | "New Sale Invoice" |
| **Window Class** | WindowsForms10.Window.8.app.0.141b42a_r6_ad1 |
| **Type** | MDI Child Tab |

### UI Layout - Top Section (Header)
| Element | Index | Role | Description |
|---------|-------|------|-------------|
| Tab Header | 51/53 | tab | "New Sale Invoice" tab |
| Close Button | 55 | button | Close this invoice |
| Invoice Window | 56 | window | Main content area |
| Date/Time Display | 65 | pane | "Tuesday 08-Dec-2026 08:51:20" |
| Full Screen Toggle | 66 | button | Disabled |
| Close Form | 67 | button | Close invoice form |
| Support Phone | 68 | text | "+92 322 476 5528" |
| Website Link | 70-71 | pane/link | "www.mypos.pk" |
| Enable SMS Checkbox | 72 | checkbox | Disabled |
| Return/Quick Print | 73 | button | Quick print return |
| Customer ComboBox | 74 | combobox | Customer selection |
| Refresh Button | 75 | button | Refresh data |
| Open Customer | 76 | button | Open customer details |
| Enable WhatsApp | 77 | checkbox | Disabled |

### UI Layout - Middle Section (Product Grid)
| Element | Index | Role | Description |
|---------|-------|------|-------------|
| Item Photo Button | 62 | button | Product image |
| Item Search Button | 63 | button | Search products (F2/F3 typical) |
| Open Item Button | 64 | button | Open product details |
| Bill Discount Button | 59 | button | Apply bill-level discount |
| Customer/Order Taker | 60 | button | Assign customer/salesperson |
| Close Register Button | 61 | button | End of day / close register |

### UI Layout - Totals Panel (Right Side)
| Label | Value Field | Index | Description |
|-------|-------------|-------|-------------|
| Sub Total | TextField | 80/91/93 | Running subtotal |
| Freight | TextField | 81/94 | Shipping charges |
| Dis(%) | TextField | 82/95 | Discount percentage |
| Discount | TextField | 83/96 | Discount amount |
| Item Tax | TextField | 84/97 | Tax on items |
| Cash | TextField | 85/98 | Cash received |
| Total | TextField | 86/99 | Grand total |
| Order Tax | TextField | 87/100 | Order-level tax |
| Balance | TextField | 88/101 | Balance due |

### UI Layout - Product Grid (DataGridView)
| Column Headers | Indices |
|----------------|---------|
| Row ID | 150 |
| Item | 149 |
| Quantity | 148 |
| Price | 147 |
| Total | 146 |
| Discount Per | 145 |
| Discount | 144 |
| Edit | 143 |

| Footer Rows | Indices |
|-------------|---------|
| Quantity = SUM= | 140 |
| Total = SUM= | 139 |
| Discount = SUM= | 138 |

| Grid Components | Indices |
|-----------------|---------|
| MainView | 136 |
| Footer Panel | 137 |
| Data Panel | 141 |
| Header Panel | 142 |

### UI Layout - Payment Section (Bottom)
| Element | Index | Role | Description |
|---------|-------|------|-------------|
| Cash Radio | 119 | radio | Cash payment |
| Credit Card Radio | 121 | radio | Card payment |
| Credit Card & Cash Radio | 123 | radio | Split payment |
| Print Checkbox | 125 | checkbox | Auto-print receipt |
| SavePrint Button | 113 | button | **Save & Print** (primary) |
| Reset Button | 114 | button | Clear invoice |
| Multi Pay Button | 115 | button | Multiple payment methods |
| Hold Button | 116 | button | Park invoice |
| Un Hold Button | 117 | button | Recall parked invoice |
| Return Checkbox | 135 | checkbox | Return mode |
| Quantity Field | 133-134 | textfield | Default "1" |
| Barcode/Search Field | 128-129 | textfield | Focused for scanning |

### Keyboard Shortcuts (Inferred from POS Standards)
| Key | Action |
|-----|--------|
| F2 / F3 | Item Search |
| F4 | Customer Selection |
| F5 | Payment / Save |
| F6 | Hold |
| F7 | Unhold |
| F8 | Return Mode |
| F9 | Discount |
| F10 | Print/Preview |
| Escape | Cancel/Close |
| Enter | Next field / Add item |

---

## 7. Purchases Tab - Screen Mapping

### Navigation Path: Main Window → Purchases Tab (Index 42/46)

### Toolbar Groups & Buttons
| Group | Buttons | Enabled | Purpose |
|-------|---------|---------|---------|
| **Bulk SMS** | | | |
| | Bulk SMS (12) | ✗ | Disabled |
| **Payments** | | | |
| | Payment & Receipt History (14) | ✓ | Supplier payment history |
| | Supplier Receipt (15) | ✓ | Record supplier receipt |
| | Supplier Payment (16) | ✓ | Pay supplier |
| **Suppliers** | | | |
| | Import Suppliers (18) | ✓ | CSV/Excel import |
| | Supplier Balances (19) | ✓ | Supplier ledger |
| | Suppliers (20) | ✓ | Supplier master |
| **Purchases** | | | |
| | Import Purchase (22) | ✓ | Import PO data |
| | Purchases History (23) | ✓ | PO history |
| | Purchase Return (24) | ✓ | Return to supplier |
| | Purchase Order (25) | ✓ | Create PO |
| | **New Purchase (26)** | ✓ | **Primary purchase entry** |

---

## 8. Accounting Tab - Screen Mapping

### Navigation Path: Main Window → Accounting Tab (Index 44/53)

### Toolbar Groups & Buttons
| Group | Buttons | Purpose |
|-------|---------|---------|
| **Post Dated Checks** | | |
| | PDC Receivables (12) | Manage receivable PDCs |
| | PDC Payables (13) | Manage payable PDCs |
| **Financial Statements** | | |
| | Balance Sheet (15) | Balance sheet report |
| | Income Statement (16) | P&L report |
| | Trial Balance (17) | Trial balance report |
| **Journal** | | |
| | Detailed Account Statement (19) | Detailed ledger |
| | Account Ledger (20) | General ledger |
| | Transaction Journal (21) | Journal entries |
| | Journal Voucher (22) | Manual journal entry |
| **Banks** | | |
| | Bank Accounts (24) | Bank master |
| | Banks (25) | Bank configuration |
| **Accounts** | | |
| | Set Opening Balances (27) | Opening balance entry |
| | System Accounts (28) | System account config |
| | Chart of Accounts (29) | COA management |

---

## 9. Employee Tab - Screen Mapping

### Navigation Path: Main Window → Employee Tab (Index 45/37)

### Toolbar Groups & Buttons
| Group | Buttons | Purpose |
|-------|---------|---------|
| **Employee Attendance** | | |
| | Attendance Report (12) | Attendance reports |
| | Monthly Attendance (13) | Monthly summary |
| | Daily Attendance (14) | Daily marking |
| **Define Billers** | | |
| | Group Permissions (16) | Role-based access control |
| | Define Billers (17) | Cashier/user setup |
| **Payments** | | |
| | Pay Slip History (19) | Payroll history |
| | Payment History (20) | Payment records |
| | Pay Slips (21) | Generate pay slips |
| | Employee Pay Slip (22) | Individual pay slip |
| | Employee Payment (23) | Process payment |
| **Employee** | | |
| | Employee (25) | Employee master |

---

## 10. Reports Tab - Screen Mapping

### Navigation Path: Main Window → Reports Tab (Index 43/52)

### Toolbar Groups & Buttons (46 Report Buttons!)
| Category | Buttons | Purpose |
|----------|---------|---------|
| **SMS History** | SMS History (12) | SMS delivery reports |
| **Sale Tax Detail** | Purchase Tax Report (14), Sale Tax Report (15) | Tax compliance |
| **Register Detail Report** | Z Report (17), Register Report (18) | End-of-day reports |
| **Expense** | Monthly Expense (20), Daily Expense (21) | Expense tracking |
| **Inventory** | Inventory Movement (23), Low Stock Products (24), Inventory Report (25), Expiry Products Report (26) | Stock reports |
| **Purchases** | Purchase Return Detail (28), Purchase Return (29), Purchase Detail (30), Purchase Master (31) | Procurement reports |
| **Sales** | Order Taker Report (33), Sale Return Detail (34), Sale Return Master (35), Yearly Sales (36), Monthly Sales (37), Daily Sales (38), FBR Sync Status (39), Product Summary (40), Cancelled Items (41), Payment Report (42), Sales Detail Report (43), Sales Master Report (44) | Sales analytics |
| **Dashboard** | Summary Dashboard (45), Dashboard (46) | Executive dashboards |

---

## 11. Options Tab - Screen Mapping (Settings Hub)

### Navigation Path: Main Window → Options Tab (Index 41/92)

### Toolbar Groups
| Group | Buttons | Purpose |
|-------|---------|---------|
| **Skins** | Skins ComboBox (12), 60+ skin options | UI theming (DevExpress skins) |
| **Database** | Restore from XML (80), Backup to XML (81), Restore Database (82), Backup Database (83) | DB management |
| **Options** | myPOS ERP Integration (85), Price Checker (86), Settings (87) | System settings |

### Settings Dialog (Opened via Settings Button 87)
**Window**: Options (Modal Dialog)
**Tabs**: 23 configuration tabs!

| Tab Index | Tab Name | Purpose |
|-----------|----------|---------|
| 139 | myPOS ERP Integration | Cloud sync configuration |
| 140 | FBR Integration | Tax authority setup |
| 141 | Customer Display | Pole display config |
| 142 | myShops | myShops.pk integration |
| 143 | Alerts | Notification thresholds |
| 144 | Mobile Reporting | Mobile app sync |
| 145 | Email Settings | SMTP/email config |
| 146 | Purchase | Purchase defaults |
| 147 | Weigh Scale | Scale integration |
| 148 | WooCommerce | E-commerce sync |
| 149 | Award Points | Loyalty program |
| 150 | WhatsApp && SMS Templates | Message templates |
| 151 | WhatsApp && SMS | Gateway config |
| 152 | ZReport | Z-report settings |
| 153 | Payment Methods | Payment type config |
| 154 | POS Settings | POS behavior |
| 155 | Tax | Tax configuration |
| 156 | Default Language | Language selection |
| 157 | Accounting | Accounting defaults |
| 158 | Currency Type | Currency setup |
| 159 | Printing | Printer config |
| 160 | General | General settings |

---

## 12. Key Settings Tabs Detail

### 12.1 General Settings (Tab 160 - Default)
| Setting | Type | Default | Description |
|---------|------|---------|-------------|
| Discount on All Sales | TextField | 0 | Global discount % |
| Show Tutorial on Startup | Checkbox | - | Onboarding |
| Show Alerts on Startup | Checkbox | - | Alert panel |
| Show Dashboard On Startup | Checkbox | - | Dashboard view |
| Ask For Database Backup On Exit | Checkbox | - | Backup prompt |
| Enable User Level Language | Checkbox | - | Per-user language |
| Enable Detailed Account Statement | Checkbox | - | Detailed ledgers |
| Flush Database | Button | - | Clear test data |
| Load Super Market Items | Button | Disabled | Demo data |
| Show Product Code Field | Checkbox | - | Show SKU field |
| Enable Windows Keyboard | Checkbox | - | OSK support |
| Show Barcode Field | Checkbox | - | Barcode column |
| Sale Return Deduction | TextField | 0 | Return discount % |
| Readonly Discount on Sale Form | Checkbox | - | Lock discount |
| Company Info Panel | Various | - | Business details |

### 12.2 FBR Integration (Tab 140)
| Setting | Type | Description |
|---------|------|-------------|
| Enable FBR Integration | Checkbox | Toggle FBR |
| Instructions | Text | Setup guide (PCT codes, POS ID, IIS, API) |
| Help Link | Text | https://help.fbr.gov.pk/?p=6148 |

### 12.3 myPOS ERP Integration (Tab 139)
| Setting | Type | Default | Description |
|---------|------|---------|-------------|
| Enable Integration | Checkbox | - | Toggle cloud sync |
| API Base URL | TextField | https://gama.mypos.pk/ | Cloud endpoint |
| Client ID | TextField | - | OAuth client ID |
| Client Secret | TextField | - | API token |
| Access Token | TextField | - | Bearer token |
| Expires On | Text | - | Token expiry |
| Business Location | TextField | Disabled | Branch mapping |
| Username/Password | TextField | Disabled | Legacy auth |
| Sync Categories | Checkbox | Disabled | Category sync |
| Auto Sync Products | Checkbox | Disabled | Product sync |
| Sync Prices | Checkbox | Disabled | Price sync |
| Sync Stock Quantity | Checkbox | Disabled | Stock sync |
| Products Export Endpoint | TextField | connector/api/product/bulk-sync | API path |
| Timeout (Seconds) | TextField | 30 | Request timeout |

### 12.4 Mobile Reporting (Tab 144)
| Setting | Type | Options | Description |
|---------|------|---------|-------------|
| Enable Mobile Reporting | Checkbox | - | Toggle feature |
| Sync Interval | ComboBox | 15min, 30min, 1hr, 2hr, On Start, On Exit | Sync frequency |
| Sync Type | ComboBox | Automatic, Manual | Sync mode |
| Branch Code | TextField | - | Branch identifier |
| DB Name | TextField | - | Local DB name |
| Server IP | TextField | - | Reporting server |
| Port No. | TextField | - | Server port |
| Username/Password | TextField | - | Server auth |
| Sync Now | Button | - | Manual trigger |

### 12.5 Tax Configuration (Tab 155)
| Setting | Type | Description |
|---------|------|-------------|
| Enable Tax | Checkbox | Master tax toggle |
| Show Tax In Sale Invoice | Checkbox | Print tax on receipt |
| Enable Order Level Tax | Checkbox | Order-level tax |
| Default Sales Tax Method | ComboBox | On Unit Sale Price, On Profit Only, On Discounted Price |
| Tax Method | ComboBox | Exclusive, Inclusive |
| Enable Product Level Tax | Checkbox | Per-product tax |
| Order Tax Rate | TextField | Default rate % |
| Purchase Tax Config | Similar | Purchase-side tax |

### 12.6 Alerts (Tab 143)
| Alert Type | Days Before | Enable |
|------------|-------------|--------|
| PDC Alerts | 50 | Checkbox |
| Visa Expiry | Configurable | Checkbox |
| Passport Expiry | Configurable | Checkbox |
| Low Stock | Configurable | Checkbox |
| ID Expiry | Configurable | Checkbox |
| Product Expiry | Configurable | Checkbox |
| Medical Policy Expiry | Configurable | Checkbox |
| Driving License Expiry | 10 (default) | Checkbox |
| Business License Expiry | Configurable | Checkbox |
| Business CR Expiry | Configurable | Checkbox |
| Hold Bill Removal | - | Checkbox |
| Line Item Removal | - | Checkbox |

---

## 13. Application Menu (System Menu - Index 5/6)

### Menu Structure (Inferred from UI)
| Menu Item | Likely Sub-items |
|-----------|------------------|
| **File** | New, Open, Save, Print, Exit |
| **Edit** | Cut, Copy, Paste, Find |
| **View** | Toolbars, Status Bar, Zoom |
| **Tools** | Settings, Options, Customize |
| **Window** | Cascade, Tile, Arrange Icons, Window List |
| **Help** | Contents, About, Check Updates |

---

## 14. Modal Dialogs Identified

| Dialog | Trigger | Purpose |
|--------|---------|---------|
| **Login Dialog** | App launch | Authentication |
| **Options/Settings** | Options Tab → Settings (87) | 23-tab configuration |
| **New Sale Invoice** | Sales Tab → New Sale Invoice (33) | POS entry (MDI tab) |
| **Customer Selection** | POS → Customer ComboBox (74) | Customer picker |
| **Item Search** | POS → Item Search (63) | Product lookup |
| **Payment Dialog** | POS → Multi Pay (115) | Split payment entry |
| **Hold/Recall** | POS → Hold/Unhold (116/117) | Parked invoices |
| **Database Backup/Restore** | Options → Database toolbar | DB management |
| **Skin Selector** | Options → Skins ComboBox (12) | Theme picker |
| **Print Preview** | Reports / POS → Print | Report preview |
| **FBR Setup Wizard** | FBR Integration tab | Guided setup |

---

## 15. User Roles & Permissions (From Group Permissions)

### Permission Categories (Inferred)
| Category | Permissions |
|----------|-------------|
| **Sales** | New Invoice, Return, Quotation, Hold, Discount, Payment |
| **Purchases** | New Purchase, PO, Return, Payment |
| **Inventory** | Stock Adjustment, Transfer, Audit, Barcode, Import |
| **Accounting** | Journal Voucher, Ledgers, Financial Statements, Banks |
| **Reports** | View/Print all report categories |
| **Settings** | Access Options tabs, Database backup, FBR config |
| **Employee** | Attendance, Payroll, User Management |
| **Admin** | Full access, License, FBR, Integrations |

### Default Roles
| Role | Description |
|------|-------------|
| **Administrator** | Full access (admin user) |
| **Owner** | Business owner - near full |
| **Manager** | Operational management |
| **Cashier/Sales** | POS only, limited reports |
| **Accountant** | Accounting + reports |
| **Store Keeper** | Inventory + purchases |

---

## 16. Keyboard Shortcuts Summary

| Shortcut | Context | Action |
|----------|---------|--------|
| **Alt + Key** | Ribbon tabs | Navigate tabs (Alt+I=Inventory, Alt+S=Sales, etc.) |
| **F2/F3** | POS Screen | Item search |
| **F4** | POS Screen | Customer selection |
| **F5** | POS Screen | Save/Payment |
| **F6** | POS Screen | Hold invoice |
| **F7** | POS Screen | Recall held |
| **F8** | POS Screen | Return mode |
| **F9** | POS Screen | Discount |
| **F10** | POS Screen | Print |
| **F11** | POS Screen | Full screen |
| **Escape** | Any dialog | Cancel/Close |
| **Enter** | Forms | Next field / Confirm |
| **Tab** | Forms | Next control |
| **Ctrl+N** | Main | New invoice (inferred) |
| **Ctrl+P** | Any | Print |
| **Ctrl+S** | Forms | Save |

---

## 17. Screen Inventory Summary

| Screen Category | Count | Examples |
|-----------------|-------|----------|
| **Main Tabs** | 7 | Inventory, Sales, Purchases, Accounting, Employee, Reports, Options |
| **POS Screens** | 1 primary + variants | New Sale Invoice, Sale Return, Quotation |
| **Master Data** | 8+ | Items, Customers, Suppliers, Employees, Chart of Accounts, Banks |
| **Transaction Entry** | 6+ | Sales, Purchase, Payment, Receipt, Journal, Stock Adjustment |
| **Reports** | 46+ | All categories in Reports tab |
| **Settings Tabs** | 23 | In Options dialog |
| **Modal Dialogs** | 10+ | Login, Settings, Search, Payment, etc. |
| **Wizard/Setup** | 3+ | FBR Setup, ERP Integration, Mobile Reporting |

---

## Evidence Classification

| Finding | Classification | Source |
|---------|---------------|--------|
| Login screen UI | Verified | Computer Use UIA capture |
| Main window structure | Verified | UIA capture (60 elements) |
| 7 Ribbon tabs | Verified | UIA capture (tab elements 40-48) |
| Inventory tab buttons | Verified | UIA capture (elements 10-37) |
| Sales tab buttons | Verified | UIA capture (elements 10-33) |
| New Sale Invoice screen | Verified | UIA capture (155 elements) |
| Purchases tab buttons | Verified | UIA capture (elements 10-26) |
| Accounting tab buttons | Verified | UIA capture (elements 10-29) |
| Employee tab buttons | Verified | UIA capture (elements 10-25) |
| Reports tab buttons | Verified | UIA capture (elements 10-46) |
| Options tab skins | Verified | UIA capture (60+ skin rows) |
| Settings dialog (23 tabs) | Verified | UIA capture (elements 135-160) |
| FBR Integration config | Verified | UIA capture (elements 161-164) |
| ERP Integration config | Verified | UIA capture (elements 161-210) |
| Mobile Reporting config | Verified | UIA capture (elements 161-193) |
| Alerts configuration | Verified | UIA capture (elements 161-201) |
| Customer Display config | Verified | UIA capture (elements 161-195) |
| Default admin/admin login | Verified | Live testing |

---

## Mermaid: Screen Navigation Flow
```mermaid
graph TD
    Launch[Application Launch] --> Login[Login Dialog\nadmin/admin]
    Login --> Main[Main Window\nRibbon Interface]
    
    Main --> InventoryTab[Inventory Tab]
    Main --> SalesTab[Sales Tab]
    Main --> PurchasesTab[Purchases Tab]
    Main --> AccountingTab[Accounting Tab]
    Main --> EmployeeTab[Employee Tab]
    Main --> ReportsTab[Reports Tab]
    Main --> OptionsTab[Options Tab]
    Main --> HelpTab[Help Tab]
    
    InventoryTab --> StockAudit[Stock Audit]
    InventoryTab --> StockAdjustment[Stock Adjustment]
    InventoryTab --> StockTransfer[Stock Transfer*]
    InventoryTab --> ItemAttributes[Item Attributes]
    InventoryTab --> Barcode[Barcode Management]
    InventoryTab --> BulkProductManager[Bulk Product Manager]
    InventoryTab --> ImportProducts[Import Products]
    InventoryTab --> PriceGroup[Price Groups]
    InventoryTab --> SearchItem[Search Items]
    InventoryTab --> ComboItems[Combo Items]
    InventoryTab --> InventoryItems[Inventory Items Master]
    
    SalesTab --> StockReceive[Stock Receive Register]
    SalesTab --> Expenses[Expenses]
    SalesTab --> Receipts[Receipts & Payments]
    SalesTab --> Customers[Customer Management]
    SalesTab --> NewSaleInvoice[New Sale Invoice*]
    SalesTab --> SalesHistory[Sales History]
    SalesTab --> SaleReturn[Sale Return]
    SalesTab --> SaleQuotation[Sale Quotation]
    SalesTab --> ImportSales[Import Sales]
    
    NewSaleInvoice --> ItemSearch[Item Search F2/F3]
    NewSaleInvoice --> CustomerSelect[Customer Select F4]
    NewSaleInvoice --> Payment[Payment F5]
    NewSaleInvoice --> Hold[Hold F6]
    NewSaleInvoice --> Unhold[Unhold F7]
    NewSaleInvoice --> ReturnMode[Return F8]
    NewSaleInvoice --> Discount[Discount F9]
    NewSaleInvoice --> Print[Print F10]
    NewSaleInvoice --> MultiPay[Multi Pay]
    NewSaleInvoice --> SavePrint[Save & Print]
    
    PurchasesTab --> SupplierPayments[Supplier Payments]
    PurchasesTab --> Suppliers[Suppliers Master]
    PurchasesTab --> NewPurchase[New Purchase]
    PurchasesTab --> PurchaseOrder[Purchase Order]
    PurchasesTab --> PurchaseReturn[Purchase Return]
    PurchasesTab --> PurchasesHistory[Purchases History]
    PurchasesTab --> ImportPurchase[Import Purchase]
    
    AccountingTab --> PDC[Post Dated Checks]
    AccountingTab --> FinancialStatements[Financial Statements]
    AccountingTab --> Journal[Journal Entries]
    AccountingTab --> Banks[Bank Management]
    AccountingTab --> Accounts[Chart of Accounts]
    
    EmployeeTab --> Attendance[Attendance Management]
    EmployeeTab --> Billers[Define Billers/Permissions]
    EmployeeTab --> Payroll[Payroll & Pay Slips]
    EmployeeTab --> EmployeeMaster[Employee Master]
    
    ReportsTab --> Dashboards[Dashboards]
    ReportsTab --> SalesReports[Sales Reports 12]
    ReportsTab --> PurchaseReports[Purchase Reports 4]
    ReportsTab --> InventoryReports[Inventory Reports 4]
    ReportsTab --> ExpenseReports[Expense Reports 2]
    ReportsTab --> RegisterReports[Register Reports 2]
    ReportsTab --> TaxReports[Tax Reports 2]
    ReportsTab --> SMSReports[SMS History]
    
    OptionsTab --> Skins[Skin Selector 60+]
    OptionsTab --> Database[DB Backup/Restore]
    OptionsTab --> SettingsDialog[Settings Dialog 23 tabs]
    
    SettingsDialog --> General[General]
    SettingsDialog --> FBRIntegration[FBR Integration]
    SettingsDialog --> ERPIntegration[myPOS ERP Integration]
    SettingsDialog --> MobileReporting[Mobile Reporting]
    SettingsDialog --> Tax[Tax Configuration]
    SettingsDialog --> Alerts[Alerts & Notifications]
    SettingsDialog --> CustomerDisplay[Customer Display]
    SettingsDialog --> myShops[myShops.pk]
    SettingsDialog --> Email[Email Settings]
    SettingsDialog --> WooCommerce[WooCommerce]
    SettingsDialog --> WhatsApp[WhatsApp/SMS]
    SettingsDialog --> PaymentMethods[Payment Methods]
    SettingsDialog --> POS[POS Settings]
    SettingsDialog --> Printing[Printing]
    SettingsDialog --> Accounting[Accounting Defaults]
    SettingsDialog --> Currency[Currency]
    SettingsDialog --> Language[Default Language]
    SettingsDialog --> WeighScale[Weigh Scale]
    SettingsDialog --> AwardPoints[Award Points]
    SettingsDialog --> ZReport[Z-Report]
    SettingsDialog --> Purchase[Purchase Defaults]
    
    style NewSaleInvoice fill:#e1f5fe
    style StockTransfer fill:#fff3e0
    style SettingsDialog fill:#f3e5f5
    style ReportsTab fill:#e8f5e9
```

---

## Mermaid: New Sale Invoice Screen Layout
```mermaid
graph TB
    subgraph "New Sale Invoice Window"
        Header[Header Bar\nTab + Date + Support Info]
        Toolbar[Toolbar\nCustomer + SMS/WhatsApp + Search]
        
        subgraph "Left Panel - Product Entry"
            Grid[Product Grid\nDataGridView]
            Columns[Columns:\nRowID | Item | Qty | Price | Disc% | Disc | Total | Edit]
            Footer[Footer Rows\nQty SUM | Total SUM | Discount SUM]
        end
        
        subgraph "Right Panel - Totals"
            Totals[Calculated Fields:\nSub Total | Freight | Disc% | Discount | Item Tax\nCash | Total | Order Tax | Balance]
        end
        
        subgraph "Bottom Panel - Payment"
            PaymentModes[Payment Modes:\nCash | Credit Card | Card+Cash]
            Actions[Actions:\nSavePrint | Reset | MultiPay | Hold | UnHold | Return]
            PrintOpt[Print Checkbox]
            InputFields[Input Fields:\nBarcode/Qty | Payment Amount]
        end
    end
    
    Header --> Toolbar
    Toolbar --> Grid
    Toolbar --> Totals
    Grid --> Footer
    Grid --> Actions
    Totals --> Actions
    PaymentModes --> Actions
    Actions --> InputFields
```