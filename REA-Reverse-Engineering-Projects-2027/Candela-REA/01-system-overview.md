# Candela RMS - System Overview

## Executive Summary

Candela RMS (Retail Management System) is a comprehensive Windows-based ERP/POS application developed by LumenSoft. It's a .NET Framework 4.5.1 application written primarily in VB.NET, targeting 32-bit (x86) architecture.

## Application Identity

| Attribute | Value |
|-----------|-------|
| **Application Name** | Candela RMS |
| **Vendor** | LumenSoft (www.lumensoft.biz) |
| **Main Executable** | Candela.exe (86.2 MB) |
| **Version** | 12.2.0.9 (based on assembly version) |
| **Framework** | .NET Framework 4.5.1 |
| **Architecture** | x86 (32-bit) |
| **Language** | VB.NET (primary), some C# |
| **Database** | Microsoft SQL Server |

## Key Assemblies

| Assembly | Size | Purpose |
|----------|------|---------|
| Candela.exe | 86.2 MB | Main application entry point, UI forms, business logic |
| DAL.DLL | 5.8 MB | Data Access Layer - database operations |
| Model.DLL | 586 KB | Data models / entity classes |
| Utility.dll | 82 KB | Utility functions, helpers, progress bars |
| EncryptionClassLibrary.dll | 44 KB | Encryption/decryption utilities |
| SMSUtility.dll | 20 KB | SMS messaging utilities |

## Third-Party Dependencies

### UI Components
- **Janus.Windows.GridEX.v3** - Advanced grid controls
- **Janus.Windows.UI.v3** - UI components (docking, tabs, etc.)
- **C1.Win.C1Input.2 / C1.Win.C1TrueDBGrid.2** - ComponentOne input/grid controls
- **Microsoft.ReportViewer.WinForms** - Report viewing

### Reporting
- **Crystal Reports** - Full Crystal Reports runtime (multiple DLLs)
- **Microsoft.ReportViewer** - SSRS report viewer

### Database
- **Microsoft.SqlServer.* libraries** - SMO, management, connection libraries
- **MySql.Data** - MySQL connector
- **Oracle.ManagedDataAccess** - Oracle connector
- **Sap.Data.Hana** - SAP HANA connector

### Other
- **Newtonsoft.Json** - JSON serialization
- **JsonFx.Json** - Alternative JSON library
- **Neodynamic.SDK.Barcode** - Barcode generation
- **MessagingToolkit.QRCode** - QR code generation
- **itextsharp** - PDF generation
- **log4net** - Logging
- **Microsoft.PointOfService** - POS hardware integration
- **Phychips.RCP** - RFID reader integration

## Configuration Files

| File | Purpose |
|------|---------|
| Candela.exe.config | Main app config with encrypted connection string |
| Autoalert.exe.config | Auto-alert service config |
| ConfigurationFile.ini | SQL Server Express installation template |
| ConfigureSQL.sql | Database configuration script |
| config.sql | Additional SQL configuration |

## Database Backups (Sample Databases)

| Database | Size | Purpose |
|----------|------|---------|
| CandelaBlank.bak | 25 MB | Empty/template database |
| CandelaMedicine.bak | 25 MB | Pharmacy/medical vertical |
| CandelaGarments.bak | 24 MB | Garments/apparel vertical |
| CandelaGeneral.bak | 25 MB | General retail |
| CandelaShoes.bak | 25 MB | Footwear vertical |

## Security & Licensing

- **Shop License** - Encrypted license key in RCMSKeys.xml
- **POS/Terminal Licenses** - Separate license keys
- **Encryption** - Custom EncryptionClassLibrary for sensitive data
- **User/Role Security** - Form-level and control-level permissions (SecurityForms.xml, SecurityFormControls.xml)

## Key Configuration Keys (from RCMSKeys.xml)

The system uses 200+ configuration keys controlling:
- Product code formats and lengths
- Invoice formats and numbering
- Discount structures (special discounts: 50%, 40%, 30%)
- Tax/VAT settings
- Membership/loyalty points (earn 10 pts per unit, redeem 10 pts per unit, min 100 pts)
- STR (Stock Transfer) behavior
- Physical audit workflows
- Replication settings
- Touch screen / KIOSK mode
- Multi-currency support
- Warehouse management
- Barcode patterns (weight barcode: 17|1-7|9-12|14-17)
- Integration settings (SAP, web store, etc.)

## Module Architecture

Based on SecurityForms.xml (210 forms), the system is organized into these functional areas:

### 1. Configuration (~30 forms)
- Product Definition (fields, sizes, combinations, prices, labels)
- Shop Definition (shops, employees, budgets, commission, credit cards)
- System Configuration
- Miscellaneous (categories, cities, sizes, combinations, product groups, packaging, etc.)

### 2. Shop Activities (~25 forms)
- Sales & Returns (POS)
- Customer Information (membership)
- Accounting Transactions
- Physical Audit / Inventory Checks
- Daily Cash Flow / POS Closing
- Customer Claims (ERF)
- Production Entry
- Shop Messages
- Customer Orders & Alterations
- Employee Attendance

### 3. Inventory Management (~20 forms)
- Direct Stock Transfer (STR) - multiple modes (one-to-one, one-to-many, many-to-one)
- STR Templates
- Build STR by Inventory Levels
- Season End Stock Out
- Block Products
- Product Inventory Levels (manual & automated)
- Inventory Templates
- Shop Inventory Viewer/Reports

### 4. Purchase (~15 forms)
- Purchase Orders (including matrix/spreadsheet entry)
- GRN (Goods Received Notes) - with matrix entry
- Purchase Returns
- Supplier Account Closing
- Supplier Payments
- Product Assembly Creation/Dismantling

### 5. Customer Club (~8 forms)
- Customer Information
- Membership Cards Printing
- Customer Letters
- Block/Unblock Customers
- Birthday Cards
- Bulk Membership Card Generation

### 6. Reports (~70 forms)
Organized by category:
- **Account Reports** (7): Income Statement, Net Worth, Ledgers, Receivable/Payable, Ageing, Bank Deposits, Cash Position
- **Sales Reports** (15): Shop Sales, Sales & Stock, Sales Analysis, Day/Period/Week/Time-wise, Sales Person, GMROI, Trends, Tax
- **Stock Reports** (15): In-Transit, Inventory, Exceeding Order Points, Snapshots, Average Cost, Audit, Cut Size, Warehouse Transfers
- **Movement Reports** (10): Daily Reconciliation, Shop/Product Day-wise, Article Movement, Inter-transfer, Day Summary
- **Purchase Reports** (5): PO Balance, GRN Invoice/Date-wise, PO In-Transit
- **Product Reports** (5): Price/Profit Margin, Retail Price, Specifications, Price Change, Expiry
- **Customer Reports** (5): Customer Report, Geographical, Club List, Sales/Receivables, Sale Summary
- **Franchise Reports** (2): Sales, Movement & Account
- **Misc Reports** (3): Employee Attendance, POS Cash Difference

### 7. Security (~6 forms)
- Groups, Users, Form Management, Group Shop Rights, Log Viewer, Login

### 8. Utilities (~20 forms)
- Password Change, DB Backup, Product Loaders, Search, Barcode Generation
- System Configuration, Language Translator, Toolbar Customization
- Email, Synchronize Images, KIOSK mode
- Report Alerts, Invoice Print Setup

## Database Schema Summary (CandelaBlank)

- **542 Tables** (including system tables)
- **59 Views**
- **291 Stored Procedures/Functions**
- **26 Foreign Key Relationships** (limited - mostly in manufacturing/module-specific tables)

### Core Entity Tables
| Table | Purpose |
|-------|---------|
| tblDefProducts | Product master (346 columns) |
| tblDefShops | Shop/branch master |
| tblDefSuppliers | Supplier master |
| tblMemberInfo | Customer/member master |
| tblSales | Sales invoices header |
| tblSalesLineItems | Sales invoice lines |
| tblPurchaseOrders | Purchase orders header |
| tblPurchaseOrderDetail | Purchase order lines |
| tblStrMaster / tblStrItems | Stock Transfer Requests |
| tblGlCOAMain / Sub / SubSub / Detail | Chart of Accounts (4-level) |
| tblGlVoucher / Detail | GL Vouchers |
| tblDefProductPrice | Product pricing (shop/customer based) |

### Key Configuration Tables
- tblRCMSConfiguration - System configuration
- tblRCMSKeys - License/feature keys
- tblSecurityGroup / User / Form / FormControl / FormRight - Security
- tblDefCategory / SubCategory / ProductGroups / LineItems / Sizes / Combinations - Product hierarchy

## Technology Stack Summary

| Layer | Technology |
|-------|------------|
| **Frontend** | Windows Forms (.NET Framework 4.5.1), VB.NET |
| **UI Libraries** | Janus GridEX/UI, ComponentOne, Crystal Reports Viewer |
| **Backend** | VB.NET, ADO.NET (SqlClient) |
| **Database** | Microsoft SQL Server (2008 R2 → 2019) |
| **ORM/Data Access** | Custom DAL (Data Access Layer) with DataSets/DataTables |
| **Reporting** | Crystal Reports, SSRS (ReportViewer), Custom Reports |
| **Serialization** | XML Serialization, Newtonsoft.Json, JsonFx.Json |
| **Encryption** | Custom EncryptionClassLibrary |
| **POS Hardware** | Microsoft.PointOfService (OPOS) |
| **Barcode/QR** | Neodynamic Barcode, MessagingToolkit QRCode |
| **Communication** | SMS (VisionOn, custom), Email, FTP |
| **Integration** | Web Services (ASMX), SAP, Web Store sync |
| **Deployment** | ClickOnce / InstallShield (setup.exe, .cab files) |

## Vertical Variants

The system supports multiple retail verticals through configuration:
1. **General Retail** (CandelaGeneral)
2. **Garments/Apparel** (CandelaGarments) - sizes, colors, combinations
3. **Footwear** (CandelaShoes)
4. **Medicine/Pharmacy** (CandelaMedicine) - batch, expiry
5. **Manufacturing** (tblmm* tables) - work orders, material issues
6. **Restaurant/Hospitality** (tblSalesRestaurant, tblTables)
7. **Tourism** (tblTourMaster, tblSales_RetalTourism)
8. **Franchise** (commission sharing, franchise reports)

## Integration Points

| Integration | Details |
|-------------|---------|
| **SAP** | Multiple export procedures (SPExportSAPTransactions, tblSAP*) |
| **Web Store** | Bidirectional sync (tblDataLogForWebStore, usp_DSync_*) |
| **Franchise/HO** | Replication via Service Broker (SSB) |
| **POS Hardware** | OPOS compliant (cash drawer, customer display, barcode scanner) |
| **RFID** | Phychips integration, tblProductRFID, tblSaleRFID |
| **SMS** | VisionOn Branded SMS, custom SMSUtility |
| **Email** | SMTP configuration in RCMSKeys |
| **FBR (Pakistan Tax)** | tblFBRLog, tblFBRSales - fiscal compliance |
| **Finja/Sapphire** | Loyalty points integration |

## Deployment Artifacts

- **InstallShield** setup (setup.exe, data1.cab, data2.cab, engine32.cab)
- **SQL Scripts** (InstallSQL.bat, ConfigureSQL.sql, config.sql)
- **Prerequisites**: SQL Express, Crystal Reports Runtime, ReportViewer, MySQL
- **ClickOnce** support (Candela.vshost.exe, .manifest files)

## Risk Areas Identified

1. **Legacy Framework** - .NET Framework 4.5.1 (out of support)
2. **32-bit Only** - "32-bit-required" flag, won't run as 64-bit
3. **VB.NET Heavy** - Harder to find modern developers
4. **Custom DAL** - No standard ORM, tight coupling to DataSets
5. **Crystal Reports Dependency** - Legacy reporting, licensing costs
6. **Limited FK Constraints** - Only 26 FKs across 542 tables (data integrity risk)
7. **Encrypted Config** - Connection strings encrypted, hard to manage
8. **No Automated Tests** - Microsoft.QualityTools.Testing.Fakes present but no test project found
9. **Service Broker Replication** - Complex, fragile distributed architecture
10. **Vertical-Specific Tables** - Manufacturing, Restaurant, Tourism tables mixed in core DB

---

*Generated from reverse engineering analysis on 2026-12-07*