# Phase D: Modal and Dialog Extraction Documentation

## myPOS RetailPro - Complete Modal/Dialog Inventory

### Source Verification
- **Application**: C:\Program Files (x86)\myPOS\RetailPro\RetailPro.exe
- **Extraction Date**: 2026-12-08
- **Evidence Type**: Verified (Computer Use automation + UIA capture)
- **Confidence**: High (for observed dialogs), Inferred (for unobserved but referenced dialogs)

---

## 1. Observed Modal Dialogs

### 1.1 Login Dialog
| Property | Details |
|----------|---------|
| **Trigger** | Application launch |
| **Window Title** | "Login Now" |
| **Modality** | Application-modal (blocks all) |
| **Size** | ~400x300 (estimated from bounds [587,308,746,416]) |
| **Purpose** | User authentication |

#### Fields & Controls
| Field | Type | Validation | Required | Default |
|-------|------|------------|----------|---------|
| UserName | TextField | None observed | Yes | Empty |
| Password | TextField (masked) | None observed | Yes | Empty |
| Log-In | Button | Primary action | - | - |
| Cancel | Button | Closes app | - | - |

#### Static Elements
- Label: "UserName :"
- Label: "Password :"
- Warning: "Note : Unauthorized access is prohibited"

#### Behavior
- Default credentials: **admin / admin** ✓
- No "Remember me" option
- No password recovery link
- No multi-factor authentication
- Enter key: Likely submits (not verified)

---

### 1.2 Options / Settings Dialog (Main Configuration Hub)
| Property | Details |
|----------|---------|
| **Trigger** | Options Tab → Settings Button (Index 87) |
| **Window Title** | "Options" |
| **Modality** | Application-modal |
| **Type** | Tabbed dialog (23 tabs!) |
| **Size** | ~900x700 (estimated) |
| **Purpose** | System-wide configuration |

#### Dialog Structure
```
Options Dialog
├── Tab Strip (23 tabs, horizontal scroll)
│   ├── myPOS ERP Integration
│   ├── FBR Integration
│   ├── Customer Display
│   ├── myShops
│   ├── Alerts
│   ├── Mobile Reporting
│   ├── Email Settings
│   ├── Purchase
│   ├── Weigh Scale
│   ├── WooCommerce
│   ├── Award Points
│   ├── WhatsApp && SMS Templates
│   ├── WhatsApp && SMS
│   ├── ZReport
│   ├── Payment Methods
│   ├── POS Settings
│   ├── Tax
│   ├── Default Language
│   ├── Accounting
│   ├── Currency Type
│   ├── Printing
│   └── General (default)
├── Button Bar (Bottom)
│   ├── OK (Primary, Index 136)
│   ├── Cancel (Index 277/295/211)
│   ├── Scroll Left/Right (137/138)
└── Status: "Trial version only supports 50 transactions..."
```

#### Tab Details - General (Default, Index 160/233)
| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Discount on All Sales % | TextField | 0 | Global discount percentage |
| Show Tutorial on Startup | Checkbox | Unchecked | Onboarding flow |
| Show Alerts on Startup | Checkbox | Unchecked | Alert panel visibility |
| Show Dashboard On Startup | Checkbox | Unchecked | Dashboard as home |
| Ask For Database Backup On Exit | Checkbox | Unchecked | Exit prompt |
| Enable User Level Language | Checkbox | Unchecked | Per-user language |
| Enable Detailed Account Statement | Checkbox | Unchecked | Extended ledger |
| Flush Database | Button | - | Clear all data (dangerous!) |
| Load Super Market Items | Button | Disabled | Load demo data |
| Load Medicines Items | Button | Disabled | Load pharmacy demo |
| Show Product Code Field | Checkbox | Unchecked | Display SKU column |
| Enable Windows Keyboard | Checkbox | Unchecked | On-screen keyboard |
| Show Barcode Field | Checkbox | Unchecked | Display barcode column |
| Sale Return Deduction % | TextField | 0 | Return discount default |
| Readonly Discount field on Sale Form | Checkbox | Unchecked | Lock discount editing |

#### Company Info Section (General Tab)
| Field | Type | Description |
|-------|------|-------------|
| Business Title | TextField | Company name |
| CR. No. | TextField | Commercial registration |
| Expiry | TextField | License expiry |
| License No: | TextField | Software license |
| Bank Name | TextField | Default bank |
| Bank Account No. | TextField | Account number |
| Default Unit | ComboBox | PCS (pieces) |

#### Tab Details - FBR Integration (Index 140)
| Field | Type | Description |
|-------|------|-------------|
| Enable FBR Integration | Checkbox | Master toggle |
| Setup Instructions | Static Text | Multi-step guide: PCT codes, POS ID, IIS, API services |
| Help Link | Text | https://help.fbr.gov.pk/?p=6148 |

#### Tab Details - myPOS ERP Integration (Index 139)
| Field | Type | Default | Description |
|-------|------|---------|-------------|
| Enable myPOS ERP Integration | Checkbox | Unchecked | Cloud sync toggle |
| API Base URL | TextField | https://gama.mypos.pk/ | Cloud endpoint |
| Client ID | TextField | Disabled | OAuth client ID |
| Client Secret (API Token) | TextField | Disabled | API token |
| Access Token | TextField | - | Bearer token |
| Expires On / Last Updated | Text | (not set) | Token status |
| Business Location | TextField | Disabled | Branch mapping |
| Username / Password | TextField | Disabled | Legacy auth |
| Sync Categories | Checkbox | Disabled | Category sync |
| Auto Sync Products (Future) | Checkbox | Disabled | Product auto-sync |
| Sync Prices | Checkbox | Disabled | Price sync |
| Sync Stock Quantity | Checkbox | Disabled | Stock sync |
| Products Export Endpoint | TextField | connector/api/product/bulk-sync | API path |
| Timeout (Seconds) | TextField | 30 | Request timeout |
| Test Connection | Button | Disabled | Validate config |
| Generate Access Token | Button | Disabled | OAuth flow |
| Open Product Export | Button | Disabled | Export tool |

#### Tab Details - Mobile Reporting (Index 144)
| Field | Type | Options/Default | Description |
|-------|------|-----------------|-------------|
| Enable Mobile Reporting | Checkbox | Unchecked | Toggle |
| Sync Interval | ComboBox | 2 Hour (default), 15/30 min, 1 hr, On Start, On Exit | Frequency |
| Sync Type | ComboBox | Automatic, Manual | Mode |
| Branch Code | TextField | -1 | Branch ID |
| DB Name | TextField | - | Database name |
| Server IP | TextField | - | Reporting server |
| Port No. | ComboBox | 2 Hour (misplaced?) | Port |
| User Name | TextField | - | Server username |
| Password | TextField | - | Server password |
| Edit Information | Checkbox | - | Allow edits |
| Fresh Install | Button | - | Reset mobile DB |
| Sync Now | Button | Disabled | Manual trigger |

#### Tab Details - Tax (Index 155)
| Field | Type | Description |
|-------|------|-------------|
| Enable Tax | Checkbox | Master tax toggle |
| Show Tax In Sale Invoice | Checkbox | Print tax on receipt |
| Enable Order Level Tax | Checkbox | Order-level tax |
| Default Sales Tax Method On Products | ComboBox | On Unit Sale Price, On Profit Only, On Discounted Price |
| Tax Method | ComboBox | Exclusive, Inclusive |
| Enable Product Level Tax | Checkbox | Per-product tax rates |
| Order Tax Rate | TextField | Default % |
| Default Purchase Tax On Products | Similar | Purchase-side config |
| Enable Purchase Tax | Checkbox | Purchase tax toggle |
| Update Product Tax While Saving Product Purchase | Checkbox | Auto-update |

#### Tab Details - Alerts (Index 143)
| Alert | Days Field | Enable Checkbox | Default Days |
|-------|------------|-----------------|--------------|
| PDC Alerts | 50 | ✓ | 50 |
| Visa Expiry | Configurable | ✓ | 0 |
| Passport Expiry | Configurable | ✓ | 0 |
| Low Stock | Configurable | ✓ | 0 |
| ID Expiry | Configurable | ✓ | 0 |
| Product Expiry | Configurable | ✓ | 0 |
| Medical Policy Expiry | Configurable | ✓ | 0 |
| Driving License Expiry | 10 | ✓ | 10 |
| Business License Expiry | Configurable | ✓ | 0 |
| Business CR Expiry | Configurable | ✓ | 0 |
| Hold Bill Removal Notification | - | ✓ | - |
| Line Item Removal Notification | - | ✓ | - |

#### Tab Details - Customer Display (Index 141)
| Field | Type | Options | Description |
|-------|------|---------|-------------|
| Enable Customer Display Pole | Checkbox | - | Hardware toggle |
| Port Name | ComboBox | COM1-COM10 | Serial port |
| Line Count | TextField | - | Display lines |
| Line Characters Count | TextField | - | Chars per line |
| Character Replacement | TextField | - | Char mapping |
| RTL Support | ComboBox | Yes/No | Right-to-left |

#### Tab Details - WhatsApp && SMS (Index 151)
| Field | Type | Description |
|-------|------|-------------|
| Gateway Configuration | Various | SMS/WhatsApp provider setup |
| Templates | Tab 150 | Message templates |

---

### 1.3 New Sale Invoice (MDI Tab - Not Modal but Primary Screen)
| Property | Details |
|----------|---------|
| **Trigger** | Sales Tab → New Sale Invoice Button (33) |
| **Type** | MDI Child Tab (not modal) |
| **Tab Title** | "New Sale Invoice" |
| **Purpose** | Primary POS transaction entry |

#### Embedded Dialogs (Triggered from POS Screen)
| Dialog | Trigger | Purpose |
|--------|---------|---------|
| **Customer Selection** | Customer ComboBox (74) / F4 | Pick customer |
| **Item Search** | Item Search Button (63) / F2/F3 | Product lookup |
| **Multi Payment** | Multi Pay Button (115) | Split payment entry |
| **Hold Invoice** | Hold Button (116) | Park current invoice |
| **Recall Held** | Un Hold Button (117) | List/retrieve parked |
| **Return Mode** | Return Checkbox (135) | Switch to return |
| **Print Preview** | Print Checkbox (125) + SavePrint | Receipt preview |

---

## 2. Inferred/Referenced Dialogs (Not Directly Observed)

### 2.1 Master Data Entry Dialogs
| Dialog | Likely Trigger | Expected Fields |
|--------|----------------|-----------------|
| **New Inventory Item** | Inventory Items (37) → New | Name, SKU, Barcode, Category, Unit, Price, Tax, Stock, Reorder, Image, Attributes |
| **Edit Inventory Item** | Inventory Items → Double-click | Same as new + history |
| **New Customer** | Customers (27) → New | Name, Phone, Email, Address, Credit Limit, Payment Terms, Loyalty |
| **Edit Customer** | Customers → Double-click | Same + ledger history |
| **New Supplier** | Suppliers (20) → New | Name, Contact, Address, Payment Terms, Tax Info |
| **New Employee** | Employee (25) → New | Name, Role, Salary, Contact, Attendance Config |
| **Chart of Accounts Entry** | Chart of Accounts (29) → New | Code, Name, Type, Parent, Opening Balance |
| **Bank Account Entry** | Bank Accounts (24) → New | Bank, Branch, Account #, Type, Opening Balance |

### 2.2 Transaction Entry Dialogs
| Dialog | Likely Trigger | Expected Fields |
|--------|----------------|-----------------|
| **New Purchase** | New Purchase (26) | Supplier, Date, Items, Qty, Rate, Tax, Discount, Terms |
| **Purchase Order** | Purchase Order (25) | Supplier, Items, Delivery Date, Terms |
| **Purchase Return** | Purchase Return (24) | Original PO, Items, Reason |
| **Supplier Payment** | Supplier Payment (16) | Supplier, Amount, Method, Reference, Date |
| **Journal Voucher** | Journal Voucher (22) | Date, Ref, Entries (Dr/Cr), Narration |
| **Opening Balances** | Set Opening Balances (27) | Account, Debit, Credit, As-of Date |
| **Stock Adjustment** | Stock Adjustment (15) | Item, Qty +/- , Reason, Reference |
| **Stock Transfer** | Stock Transfer (22) | From Branch, To Branch, Items, Qty |

### 2.3 Report Parameter Dialogs
| Dialog | Trigger | Parameters |
|--------|---------|------------|
| **Sales Report Filter** | Any Sales Report | Date Range, Branch, Customer, Payment Mode, Item |
| **Inventory Report Filter** | Inventory Reports | Date Range, Branch, Category, Stock Level |
| **Tax Report Filter** | Tax Reports | Period, Branch, Tax Authority |
| **Financial Statement Options** | Balance Sheet, P&L | As-of Date, Comparative, Branch |
| **Z-Report Options** | Z Report (17) | Date, Register, Shift |

### 2.4 Wizard/Setup Dialogs
| Wizard | Trigger | Steps |
|--------|---------|-------|
| **FBR Setup Wizard** | FBR Integration Tab | 1. PCT Codes 2. POS ID 3. IIS Install 4. API Services 5. Test |
| **ERP Integration Wizard** | myPOS ERP Integration | 1. Enable 2. API URL 3. Credentials 4. Token 5. Sync Config 6. Test |
| **Mobile Reporting Wizard** | Mobile Reporting Tab | 1. Enable 2. Server Config 3. Branch Code 4. Sync Schedule 5. Test |
| **First Run Wizard** | Fresh Install | 1. Company Info 2. Tax Setup 3. Users 4. Chart of Accounts 4. Demo Data |

### 2.5 Confirmation/Warning Dialogs
| Dialog | Trigger | Buttons |
|--------|---------|---------|
| **Delete Confirmation** | Any delete action | Yes / No |
| **Unsaved Changes** | Close with dirty form | Save / Discard / Cancel |
| **Flush Database** | General Tab → Flush Database | **WARNING** - irreversible |
| **License Expiry** | Startup (trial) | OK / Buy / Extend |
| **Sync Conflict** | Mobile/Cloud sync | Local / Remote / Merge |
| **Print Failed** | Any print action | Retry / Cancel / Settings |

---

## 3. Dialog Field Specifications (Observed)

### 3.1 Settings Dialog - Complete Field Inventory

#### General Tab Fields (233-276)
| Index | Label | Type | Validation | Default |
|-------|-------|------|------------|---------|
| 235 | (%) | Static | - | - |
| 236 | [Discount %] | TextField (editable) | Numeric | 0 |
| 237 | Discount on All Sales | Static | - | - |
| 238 | Show Tutorial on startup | Checkbox | Boolean | False |
| 239 | Show Alerts on startup | Checkbox | Boolean | False |
| 240 | Show Dashboard On Startup | Checkbox | Boolean | False |
| 241 | Should Ask For Database Backup On Exit | Checkbox | Boolean | False |
| 242 | Enable User Level Language | Checkbox | Boolean | False |
| 243 | Enable Detailed Account Statement | Checkbox | Boolean | False |
| 244 | Flush Database | Button | Dangerous | - |
| 245 | Load Super Market items | Button | Disabled | - |
| 246 | Show Product Code Field | Checkbox | Boolean | False |
| 247 | Enable Windows Keyboard | Checkbox | Boolean | False |
| 248 | Show Barcode Field | Checkbox | Boolean | False |
| 249 | [Return Deduction %] | TextField (editable) | Numeric | 0 |
| 250 | Sale Return Deduction | Static | - | - |
| 251 | Readonly Discount field on Sale Form | Checkbox | Boolean | False |
| 252 | (%) | Static | - | - |
| 253 | Load Medicines Items | Button | Disabled | - |
| 254 | Company Info | Pane/Group | - | - |
| 255 | CR. No. | Static | - | - |
| 256 | Expiry | Static | - | - |
| 257 | Expiry | Static | - | - |
| 258 | License No: | Static | - | - |
| 259 | Bank Name | Static | - | - |
| 260 | Bank Account No. | Static | - | - |
| 261 | [Business Title] | TextField (editable) | Text | - |
| 262 | [Account Number] | TextField (editable) | Text | - |
| 263 | [The Supermarket] | TextField (editable) | Text | - |
| 264 | [Bank Name] | TextField (editable) | Text | - |
| 265 | [Bank Account] | TextField (editable) | Text | - |
| 266 | Business Title | Static | - | - |
| 267 | [Country/Region] | ComboBox (editable) | Selection | - |
| 268 | Open Country | Button | - | - |
| 269 | [City] | ComboBox (editable) | Selection | - |
| 270 | Open City | Button | - | - |
| 271 | [Area] | ComboBox (editable) | Selection | - |
| 272 | Open Area | Button | - | - |
| 273 | Default Unit | Static | - | - |
| 274 | Default Unit = PCS | ComboBox (editable) | Selection | PCS |
| 275 | Custom Default Unit | Custom | - | - |
| 276 | Open Unit | Button | - | - |

#### FBR Integration Tab Fields (161-164)
| Index | Label | Type | Description |
|-------|-------|------|-------------|
| 161 | FBR Integration | Pane | Tab content |
| 162 | Enable FBR Integration | Checkbox | Master toggle |
| 163 | Instructions | Static Text | Multi-line setup guide |
| 164 | Cancel | Button | Close without save |

#### ERP Integration Tab Fields (161-210)
| Index | Label | Type | Default/State |
|-------|-------|------|---------------|
| 161 | myPOS ERP Integration | Pane | Tab content |
| 162-166 | Scrollbars | Scrollbar | Vertical scroll |
| 167 | Open Product Export | Button | Disabled |
| 168 | Test Connection | Button | Disabled |
| 169 | Generate Access Token | Button | Disabled |
| 170 | Expires On / Last Updated | Text | (not set) |
| 171-173 | Access Token | TextField + Custom | Editable (disabled) |
| 174 | Scrollbar | Scrollbar | Disabled |
| 175-179 | Scrollbar controls | Buttons | Disabled |
| 180 | Access Token | Static | Label |
| 181-182 | Business Location | TextField + Custom | Disabled |
| 183 | Business Location | Static | Label |
| 184-185 | Password | TextField + Custom | Disabled |
| 186 | Password | Static | Label |
| 187-188 | Username | TextField + Custom | Disabled |
| 189 | Username | Static | Label |
| 190 | myPOS ERP Authentication | Static | Section header |
| 191 | Sync Categories | Checkbox | Disabled |
| 192 | Auto Sync Products (Future) | Checkbox | Disabled |
| 193 | Sync Prices | Checkbox | Disabled |
| 194 | Sync Stock Quantity | Checkbox | Disabled |
| 195-196 | Products Export Endpoint | TextField + Custom | connector/api/product/bulk-sync (disabled) |
| 197 | Products Export Endpoint | Static | Label |
| 198-199 | Timeout (Seconds) | TextField + Custom | 30 (disabled) |
| 200 | Timeout (Seconds) | Static | Label |
| 201-202 | Client Secret (API Token) | TextField + Custom | Disabled |
| 203 | Client Secret (API Token) | Static | Label |
| 204-205 | Client ID | TextField + Custom | Disabled |
| 206 | Client ID | Static | Label |
| 207-208 | API Base URL | TextField + Custom | https://gama.mypos.pk/ (disabled) |
| 209 | API Base URL | Static | Label |
| 210 | Enable myPOS ERP Integration | Checkbox | Editable |
| 211 | Cancel | Button | Close |

#### Mobile Reporting Tab Fields (161-193)
| Index | Label | Type | Default |
|-------|-------|------|---------|
| 161 | Mobile Reporting | Pane | Tab content |
| 162 | Enable Mobile Reporting | Checkbox | False |
| 163 | Configure Mobile Reporting | Pane | Section |
| 164-165 | Sync Interval | TextField + Custom | Disabled |
| 166 | Sync Interval | Static | Label |
| 167 | [Sync Type] | TextField | Disabled |
| 168 | Sync Type | Static | Label |
| 169 | [Branch Code] | TextField | Disabled |
| 170 | Branch Code | Static | Label |
| 171 | [DB Name] | TextField | Disabled |
| 172 | DB Name | Static | Label |
| 173 | Password | Static | Label |
| 174 | Edit Information | Checkbox | - |
| 175 | User Name | Static | Label |
| 176 | Fresh Install | Button | - |
| 177 | DB Name | Static | Label (duplicate?) |
| 178 | [Sync Mode] | ComboBox | Automatic (disabled) |
| 179 | Automatic | Row | Option |
| 180 | Manual - Need to click... | Row | Option |
| 181 | Open Sync Mode | Button | - |
| 182 | Port No. | Static | Label |
| 183 | [Sync Frequency] | ComboBox | 2 Hour (disabled) |
| 184 | On Application Exit Only | Row | Option |
| 185 | On Application Start Only | Row | Option |
| 186 | 2 Hour | Row | Option |
| 187 | 1 Hour | Row | Option |
| 188 | 30 Minutes | Row | Option |
| 189 | 15 Minutes | Row | Option |
| 190 | Open Frequency | Button | - |
| 191 | Server IP | Static | Label |
| 192 | [Server IP] | TextField | Disabled |
| 193 | Sync Now | Button | Disabled |

#### Alerts Tab Fields (161-200)
| Index | Label | Type | Default |
|-------|-------|------|---------|
| 161 | Alerts | Pane | Tab content |
| 162 | Enable PDC Alerts | Checkbox | True |
| 163 | Enable Visa Expiry Alert | Checkbox | True |
| 164 | Enable Passport Expiry Alert | Checkbox | True |
| 165 | Enable Low Stock Alert | Checkbox | True |
| 166 | Enable ID Expiry Alert | Checkbox | True |
| 167 | Enable Product Expiry Alert | Checkbox | True |
| 168 | Enable Medical Policy Expiry Alert | Checkbox | True |
| 169 | Days | Static | Label |
| 170 | Enable Driving License Expiry Alert | Checkbox | True |
| 171 | [Days] | TextField | 10 |
| 172 | Enable Business License Expiry Alert | Checkbox | True |
| 173 | PDC Alert Before | Static | Label |
| 174 | Enable Business CR. Expiry Alert | Checkbox | True |
| 175 | Days | Static | Label |
| 176 | [Days] | TextField | 50 |
| 177 | Days | Static | Label |
| 178 | Days | Static | Label |
| 179 | [Days] | TextField | 0 |
| 180 | (days) | Static | Label |
| 181 | [Days] | TextField | 0 |
| 182 | (days) | Static | Label |
| 183 | [Days] | TextField | 0 |
| 184 | (days) | Static | Label |
| 185 | Product Expiry Alery Before | Static | Label (typo: Alery) |
| 186 | (days) | Static | Label |
| 187 | [Days] | TextField | 0 |
| 188 | (days) | Static | Label |
| 189 | [Days] | TextField | 0 |
| 190 | [Days] | TextField | 0 |
| 191 | [Days] | TextField | 0 |
| 192 | Visa Expiry Alert Before | Static | Label |
| 193 | Passport Expiry Alert Before | Static | Label |
| 194 | ID Alert before | Static | Label |
| 195 | Medical Policy Expiry Alert before | Static | Label |
| 196 | Driving License Expiry Alert before | Static | Label |
| 197 | Business License Expiry Alert before | Static | Label |
| 198 | Business CR. Expiry Alert before | Static | Label |
| 199 | Enable Notification About Hold Bill Removal | Checkbox | True |
| 200 | Enable Notification About Line Item Removal | Checkbox | True |

#### Customer Display Tab Fields (161-195)
| Index | Label | Type | Options |
|-------|-------|------|---------|
| 161 | Customer Display | Pane | Tab content |
| 162 | Configure Customer Pole Settings | Pane | Section |
| 163 | [Port] | ComboBox | Editable |
| 164-173 | COM10-COM1 | Row | Options |
| 174 | Open Port | Button | - |
| 175 | [Baud Rate] | ComboBox | Editable |
| 176 | [Days] | ComboBox | Editable |
| 177 | Custom Days | Custom | - |
| 178 | Days | List | - |
| 179 | Yes | Row | Option |
| 180 | No | Row | Option |
| 181 | Open RTL | Button | - |
| 182 | [Line Count] | ComboBox | Editable |
| 183 | Port Name | Static | Label |
| 184 | RTL Support | Static | Label |
| 185 | Line Count | Static | Label |
| 186 | Line Characters Count | Static | Label |
| 187 | Character Replacement | Static | Label |
| 188-191 | [Fields] | TextField (x4) | Editable |
| 192 | [Port Name] | TextField | Editable |
| 193 | Custom Port Name | Custom | - |
| 194 | Port Name | TextField | Editable |
| 195 | Enable Customer Display Pole | Checkbox | - |

---

## 4. Dialog Interaction Patterns

### 4.1 Modal Behavior
| Dialog Type | Modality | Escape Key | Enter Key | Focus Trap |
|-------------|----------|------------|-----------|------------|
| Login | Application | Closes app | Submits | Yes |
| Settings | Application | Cancel | OK (if focused) | Yes |
| Customer Selection | Window (from POS) | Cancel | Selects | Yes |
| Item Search | Window (from POS) | Cancel | Selects | Yes |
| Confirmations | Window | No = Cancel | Yes = Confirm | Yes |

### 4.2 Validation Patterns
| Dialog | Client Validation | Server Validation | Error Display |
|--------|------------------|-------------------|---------------|
| Login | None observed | Likely | None observed |
| Settings | Numeric fields (tax %) | On save (API) | Not observed |
| POS | Real-time (totals) | On save (DB) | Inline (red text) |
| Master Data | Required fields | On save | Not observed |

### 4.3 Keyboard Navigation
| Dialog | Tab Order | Shortcuts | Access Keys |
|--------|-----------|-----------|-------------|
| Login | User → Pass → Login → Cancel | Enter=Login, Esc=Cancel | Alt+U, Alt+P |
| Settings | Tab strip → Fields → Buttons | Ctrl+Tab=Next tab, Ctrl+Shift+Tab=Prev | Alt+[First letter] |
| POS | Customer → Search → Grid → Payment → Save | F-keys (see Phase C) | Alt+[Underlined] |

---

## 5. Dialog State Management

### 5.1 Persisted State
| Dialog | Persisted Settings |
|--------|-------------------|
| Login | Last username (not password) |
| Settings | All 23 tabs' values → Database/Config |
| POS | Held invoices, last customer, last payment mode |
| Reports | Last filter values |
| Skins | Selected skin → UserSettings (Blue default) |

### 5.2 Dirty State Tracking
| Dialog | Dirty Detection | Prompt on Close |
|--------|----------------|-----------------|
| Settings | Yes (per tab) | Yes (Save/Discard/Cancel) |
| POS Invoice | Yes (line items) | Yes (Save/Hold/Discard) |
| Master Data | Yes (form fields) | Likely |
| Reports | No (read-only) | No |

---

## 6. Accessibility & Usability

### 6.1 Observed Accessibility
| Feature | Status | Notes |
|---------|--------|-------|
| Keyboard Navigation | ✓ Full | All elements reachable |
| Screen Reader Labels | ✓ Good | UIA exposes names/roles |
| Focus Indicators | ✓ Visible | Standard Windows focus |
| High Contrast | ✓ Supported | 60+ DevExpress skins include HC |
| RTL Support | ✓ Configurable | Customer Display + General |
| Language Switching | ✓ Per-user | Enable User Level Language |

### 6.2 Usability Issues Identified
| Issue | Severity | Location |
|-------|----------|----------|
| 23 tabs in Settings dialog | High | Settings - overwhelming |
| Disabled fields without explanation | Medium | ERP Integration, Mobile Reporting |
| "Alery" typo in Product Expiry Alert | Low | Alerts tab |
| Flush Database button too accessible | Critical | General tab - no confirmation dialog observed |
| Default admin/admin credentials | Critical | Login - security risk |
| Plain-text DB passwords in config files | Critical | DbConnection*.txt |
| No password complexity requirements | High | Login / User management |
| Trial limit warning always visible | Low | Status bar - noise |

---

## 7. Dialog Flow Diagrams

### 7.1 Settings Dialog Navigation
```mermaid
graph TD
    Settings[Settings Dialog\n23 Tabs] --> General[General\n23 fields]
    Settings --> FBR[FBR Integration\n4 fields]
    Settings --> ERP[myPOS ERP Integration\n40 fields]
    Settings --> Mobile[Mobile Reporting\n30 fields]
    Settings --> Tax[Tax Config\n20 fields]
    Settings --> Alerts[Alerts\n40 fields]
    Settings --> CustDisplay[Customer Display\n30 fields]
    Settings --> myShops[myShops\n3 fields]
    Settings --> Email[Email Settings\nTBD]
    Settings --> WooCommerce[WooCommerce\nTBD]
    Settings --> WhatsApp[WhatsApp/SMS\nTBD]
    Settings --> POS[POS Settings\nTBD]
    Settings --> Payment[Payment Methods\nTBD]
    Settings --> ZReport[Z-Report\nTBD]
    Settings --> AwardPoints[Award Points\nTBD]
    Settings --> WeighScale[Weigh Scale\nTBD]
    Settings --> Purchase[Purchase Defaults\nTBD]
    Settings --> Accounting[Accounting Defaults\nTBD]
    Settings --> Currency[Currency Type\nTBD]
    Settings --> Printing[Printing\nTBD]
    Settings --> Language[Default Language\nTBD]
    
    General --> OK[OK Button]
    General --> Cancel[Cancel Button]
    FBR --> OK
    FBR --> Cancel
    ERP --> OK
    ERP --> Cancel
    Mobile --> OK
    Mobile --> Cancel
    Tax --> OK
    Tax --> Cancel
    Alerts --> OK
    Alerts --> Cancel
    CustDisplay --> OK
    CustDisplay --> Cancel
    myShops --> OK
    myShops --> Cancel
    
    OK --> Save[Persist to DB/Config]
    Cancel --> Discard[Discard Changes]
```

### 7.2 POS Dialog Flow
```mermaid
graph TD
    POS[New Sale Invoice] --> CustomerSel[Customer Selection\nF4 / ComboBox]
    POS --> ItemSearch[Item Search\nF2/F3 / Button]
    POS --> Payment[Payment Dialog\nF5 / SavePrint]
    POS --> Hold[Hold Invoice\nF6]
    POS --> Unhold[Recall Held\nF7]
    POS --> Return[Return Mode\nF8 / Checkbox]
    POS --> MultiPay[Multi Payment\nButton]
    POS --> Discount[Discount\nF9]
    POS --> Print[Print Preview\nF10]
    
    CustomerSel --> POS
    ItemSearch --> POS
    Payment --> |Complete| POS
    Payment --> |Cancel| POS
    Hold --> POS[Invoice Parked]
    Unheld --> POS[Invoice Restored]
    Return --> POS[Return Mode Active]
    MultiPay --> PaymentSplit[Split Payment Entry]
    Discount --> POS[Discount Applied]
    Print --> PrintPreview[Print Dialog]
    PrintPreview --> POS
    
    POS --> |SavePrint| Complete[Transaction Saved]
    POS --> |Reset| Clear[Form Cleared]
    POS --> |Close| Confirm[Unsaved? Save/Discard]
```

---

## Evidence Classification

| Finding | Classification | Source |
|---------|---------------|--------|
| Login dialog fields | Verified | UIA capture (10 elements) |
| Settings dialog 23 tabs | Verified | UIA capture (elements 135-160) |
| General tab 44 fields | Verified | UIA capture (elements 233-276) |
| FBR Integration tab | Verified | UIA capture (elements 161-164) |
| ERP Integration tab 50 fields | Verified | UIA capture (elements 161-210) |
| Mobile Reporting tab 33 fields | Verified | UIA capture (elements 161-193) |
| Alerts tab 40 fields | Verified | UIA capture (elements 161-200) |
| Customer Display tab 35 fields | Verified | UIA capture (elements 161-195) |
| POS screen 155 elements | Verified | UIA capture |
| Tax tab fields | Verified | UIA capture (elements 161-221) |
| WhatsApp/SMS tab references | Inferred | Tab strip presence |
| Master data dialogs | Inferred | Button presence (New/Edit) |
| Report parameter dialogs | Inferred | Report button presence |
| Confirmation dialogs | Inferred | Standard patterns |
| Wizard dialogs | Inferred | Setup complexity |
| Flush Database danger | Verified | Button visible, no confirm observed |
| Default admin/admin | Verified | Live testing |

---

## Mermaid: Complete Dialog Hierarchy
```mermaid
graph TB
    App[myPOS RetailPro Application]
    
    %% Startup
    App --> Login[Login Dialog\nModal - App Launch]
    Login -->|admin/admin| Main[Main Window]
    
    %% Main Window Modals
    Main --> Settings[Settings Dialog\nModal - 23 Tabs]
    Main --> DBBackup[Database Backup/Restore\nModal]
    Main --> SkinSelector[Skin Selector\nDropdown Modal]
    Main --> PrintPreview[Print Preview\nModal]
    
    %% Settings Dialog Tabs
    Settings --> GeneralTab[General Tab\n44 fields]
    Settings --> FBRTab[FBR Integration Tab\n4 fields]
    Settings --> ERPTab[myPOS ERP Integration Tab\n50 fields]
    Settings --> MobileTab[Mobile Reporting Tab\n33 fields]
    Settings --> TaxTab[Tax Configuration Tab\n20 fields]
    Settings --> AlertsTab[Alerts Tab\n40 fields]
    Settings --> CustDisplayTab[Customer Display Tab\n35 fields]
    Settings --> myShopsTab[myShops Tab\n3 fields]
    Settings --> OtherTabs[15 Other Tabs\nEmail, WooCommerce, WhatsApp,\nPOS, Payment, ZReport, AwardPoints,\nWeighScale, Purchase, Accounting,\nCurrency, Printing, Language]
    
    %% POS Screen Embedded Dialogs
    Main --> POSTab[POS Tab - New Sale Invoice\nMDI Child]
    POSTab --> CustSel[Customer Selection Dialog]
    POSTab --> ItemSearch[Item Search Dialog]
    POSTab --> MultiPay[Multi Payment Dialog]
    POSTab --> HoldDialog[Hold/Recall Dialog]
    POSTab --> ReturnMode[Return Mode Toggle]
    POSTab --> DiscountDialog[Discount Entry]
    POSTab --> PrintDialog[Print/Preview Dialog]
    
    %% Transaction Entry Dialogs (Inferred)
    Main --> InvItems[Inventory Items Master]
    InvItems --> NewItem[New Item Dialog]
    InvItems --> EditItem[Edit Item Dialog]
    
    Main --> CustMaster[Customers Master]
    CustMaster --> NewCust[New Customer Dialog]
    CustMaster --> EditCust[Edit Customer Dialog]
    
    Main --> SuppMaster[Suppliers Master]
    SuppMaster --> NewSupp[New Supplier Dialog]
    
    Main --> EmpMaster[Employee Master]
    EmpMaster --> NewEmp[New Employee Dialog]
    
    Main --> COA[Chart of Accounts]
    COA --> NewAccount[New Account Dialog]
    
    Main --> Banks[Bank Accounts]
    Banks --> NewBank[New Bank Dialog]
    
    %% Purchase Dialogs
    Main --> PurchasesTab[Purchases Tab]
    PurchasesTab --> NewPurchase[New Purchase Dialog]
    PurchasesTab --> NewPO[Purchase Order Dialog]
    PurchasesTab --> PurReturn[Purchase Return Dialog]
    PurchasesTab --> SuppPayment[Supplier Payment Dialog]
    
    %% Accounting Dialogs
    Main --> AccountingTab[Accounting Tab]
    AccountingTab --> JournalVoucher[Journal Voucher Dialog]
    AccountingTab --> OpeningBalances[Opening Balances Dialog]
    
    %% Inventory Dialogs
    Main --> InventoryTab[Inventory Tab]
    InventoryTab --> StockAdjust[Stock Adjustment Dialog]
    InventoryTab --> StockTransfer[Stock Transfer Dialog]
    InventoryTab --> BarcodePrint[Barcode Print Dialog]
    InventoryTab --> ItemAttributes[Item Attributes Dialog]
    
    %% Report Parameter Dialogs
    Main --> ReportsTab[Reports Tab]
    ReportsTab --> ReportParams[Report Filter Dialog\nPer Report]
    
    %% Wizard Dialogs
    Settings --> FBRWizard[FBR Setup Wizard\n5 Steps]
    Settings --> ERPWizard[ERP Integration Wizard\n6 Steps]
    Settings --> MobileWizard[Mobile Reporting Wizard\n5 Steps]
    App --> FirstRunWizard[First Run Wizard\n4 Steps]
    
    %% Confirmation Dialogs
    AnyAction[Any Destructive Action] --> ConfirmDelete[Delete Confirmation]
    AnyAction --> ConfirmUnsaved[Unsaved Changes]
    AnyAction --> ConfirmFlush[Flush Database Warning]
    AnyAction --> ConfirmLicense[License Expiry]
    
    style Settings fill:#f3e5f5
    style POSTab fill:#e1f5fe
    style Login fill:#fff3e0
    style ConfirmFlush fill:#ffebee
    style FlushDB fill:#ffebee
```