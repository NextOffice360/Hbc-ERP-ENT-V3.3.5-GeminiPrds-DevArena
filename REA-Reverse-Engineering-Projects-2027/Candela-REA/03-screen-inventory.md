# Candela RMS - Screen Inventory

## Overview
Complete inventory of all 210 screens/forms extracted from SecurityForms.xml, organized by functional category with descriptions from CHM help files.

---

## Screen Categories Summary

| Category | Form Count | Description |
|----------|------------|-------------|
| **Configuration** | 35 | System setup, master data, product/shop definition |
| **Shop Activities** | 28 | Daily operations: sales, customers, inventory, cash |
| **Inventory Management** | 19 | Stock transfers, audits, levels, blocking |
| **Reports** | 71 | All reporting categories (sales, stock, financial, etc.) |
| **Purchase** | 14 | Procurement: POs, GRNs, returns, payments |
| **Customer Club** | 8 | Membership, loyalty, communications |
| **Security** | 7 | Users, groups, permissions, audit log |
| **Utilities** | 28 | Maintenance, tools, configuration, helpers |
| **Total** | **210** | |

---

## 1. CONFIGURATION (35 Forms)

| Form Name | Caption | Category | Sort | New Name | Description |
|-----------|---------|----------|------|----------|-------------|
| frmProductFields | Products | Configuration | 1 | - | Product field definitions |
| frmProductSizes | Product Sizes | Configuration | 1 | - | Size master data |
| frmProductCombinations | Product Combinations | Configuration | 1 | - | Color/Size combinations |
| frmProductPrice | Product Price | Configuration | 1 | - | Multi-level pricing |
| frmProductLabels | Product Labels | Configuration | 1 | - | Barcode label design |
| frmDefShops | Shop Definition | Configuration | 1 | frmDefShop | Shop/branch master |
| frmDefShopEmployees | Shop Employees | Configuration | 1 | - | Staff per shop |
| frmDefShopBudgets | Shop Accounts | Configuration | 1 | - | GL accounts per shop |
| frmDefShopCommissionSharing | Franchise Commission | Configuration | 1 | - | Commission % rules |
| frmDefShopCreditCards | Shop Credit Card % | Configuration | 1 | - | Card processing fees |
| frmDefShopPriorityTemplate | Shop Priority Template | Inventory Mgmt | 4 | frmShopPriorityTemplate | Reorder priority rules |
| frmSetShopsRights | Shop Configuration | Configuration | 1 | - | Feature flags per shop |
| frmDefLineItems | Line Items | Configuration > Misc | 1.01 | frmDefLineItem | Top-level product categorization |
| frmDefSizes | Sizes | Configuration > Misc | 1.01 | frmDefSizes | Size master |
| frmDefCombinitions | Combinations | Configuration > Misc | 1.01 | frmDefCombinitions | Combination master |
| frmDefCategory | Categories | Configuration > Misc | 1.01 | frmDefCategory | Category master |
| frmDefAgeGroups | Product Variable 1 | Configuration > Misc | 1.01 | frmProductVariable1 | Age Group / Variable 1 |
| frmDefProductGroups | Product Group | Configuration > Misc | 1.01 | frmDefProductGroups | Product Group master |
| frmDefPackagingCodes | Product Variable 2 | Configuration > Misc | 1.01 | frmDefProductVariable2 | Packaging / Variable 2 |
| frmDefProductGender | Product Variable 4 | Configuration > Misc | 1.01 | frmDefProductVariable4 | Gender / Variable 4 |
| frmDefProductValueAdditionBy | Product Variable 5 | Configuration > Misc | 1.01 | frmDefProductVariable5 | Value Addition / Variable 5 |
| frmDefProductLifeType | Product Variable 3 | Configuration > Misc | 1.01 | frmDefProdcutVariable3 | Life Type / Variable 3 |
| frmDefCities | Cities | Configuration > Misc | 1.01 | frmDefCity | City master |
| frmDefCityAreas | Areas | Configuration > Misc | 1.01 | frmDefArea | Area/Zone master |
| frmDefMembershipTypes | Customer Types | Configuration > Misc | 1.01 | frmCustomerType | Membership tiers |
| frmDefEmployeeType | Employee Type | Configuration > Misc | 1.01 | frmDefEmployeeType | Employee categories |
| frmDefSuppliers | Suppliers | Configuration > Misc | 1.01 | frmDefSupplier | Supplier master |
| frmDefCalendarSeasons | Calendar Seasons | Configuration > Misc | 1.01 | frmDefCalendarSeason | Season calendar |
| frmDefAccountHeads | Account Heads | Configuration > Misc | 1.01 | frmDefAccountHeads | GL account heads |
| frmDefCreditCards | Credit Cards Company | Configuration > Misc | 1.01 | frmDefCreditCard | Card type master |
| frmDefSubCategory | Sub-Categories | Configuration > Misc | 1.01 | frmDefSubCategory | Sub-category master |
| frmDefUnits | Units | Configuration > Misc | 1.01 | frmDefUnit | Unit of measure |
| frmDiscounts | Discount | Configuration | 1 | frmDiscounts | Discount schemes |
| frmCutPieceDiscount | Cut Piece Discount | Configuration | 1 | frmCutPieceDiscount | Remnant pricing |
| frmDefShopPrices | Shop Based Articles Prices | Configuration > Misc | 1.01 | frmDefShopPrices | Shop-specific pricing |
| frmDefCustomerPrices | Customer Types Based Prices | Configuration > Misc | 1.01 | frmDefCustomerPrices | Customer-tier pricing |
| frmDefTemplate | Product Code Template | Configuration > Misc | 1.01 | frmDefTemplate | Product code patterns |
| frmSystemConfig | System Configuration | Configuration | 1 | frmSystemConfiguration | Global settings |
| frmDefReportAlerts | Report Alerts Configuration | Configuration | 1 | frmDefReportAlerts | Threshold alerts |

---

## 2. SHOP ACTIVITIES (28 Forms)

| Form Name | Caption | Category | Sort | New Name | Description |
|-----------|---------|----------|------|----------|-------------|
| frmSalesAndReturns | Sales/Return | Shop Activities | 2 | frmSaleAndReturn | **Core POS Screen** - Cash, credit, card, holds |
| frmMembershipInfo | Customer Information | Shop Activities | 2 | frmCustomerInfo | Customer lookup/creation |
| frmShopCashTransactions | Accounting Transaction | Shop Activities | 2 | - | Legacy accounting entry |
| frmAcccountsJnLDisplay | Account Ledger | Shop Activities | 2 | frmAccountLedger | Customer/supplier ledger view |
| frmPhysicalAudit | Physical Audit | Shop Activities | 2 | frmPhysicalAudit | Full stock count |
| frmPhysiacalStock_1Search | Physical Inventory Check Search | Shop Activities | 2 | - | Audit search |
| frmCrptShopDailyReport | Daily Cash Flow | Shop Activities | 2 | frmShopDailyPOSClosing | **End-of-day closing** |
| frmERF | Customer Claims | Shop Activities | 2 | frmCustomerClaims | Exchange/Return/Feedback |
| frmProductionInventoryNew | Production Entry | Shop Activities | 2 | - | Manufacturing input |
| frmShopMessages | Shop Messages | Shop Activities | 2 | frmShopMessages | Inter-shop messaging |
| frmPhysicalReversal | Physical Audit Reversal | Shop Activities | 2 | frmPhysicalAuditReversal | Undo audit |
| frmPhysicalImplement | Implement Physical Audit | Shop Activities | 2 | - | Post audit variances |
| frmProductionInventorySpreadSheet | Production Entry Matrix | Shop Activities | 2 | - | Grid-based production |
| frmShopProductLocation | Shop Inventory Location | Shop Activities | 2 | - | Bin/rack assignment |
| frmShopInventorySpeadSheet | D-08 Shop Inventory Matrix | Reports > Stock | 10 | frmShopInventoryMatrix | Matrix stock view |
| frmAlteration | Customer Order & Alteration | Shop Activities | 2 | frmAlteration | Special orders |
| frmCrptPosCashFlow | POS Cash Flow | Shop Activities | 2 | frmPOSCashFlow | Cash flow tracking |
| frmMemberReceipts | Customer Receipt | Shop Activities | 2 | - | AR receipt entry |
| frmMemberPayment | Customer Payment | Shop Activities | 2 | - | AR payment entry |
| frmMemberClosing | Customer Account Closing | Shop Activities | 2 | frmCustomerAccountClosing | Periodic closure |
| frmShopAccountingTransaction | Accounting Transaction | Shop Activities | 2 | frmShopAccountingTransaction | Modern GL entry |
| frmCustomerPayment | Customer Payment | Shop Activities | 2 | frmCustomerPayment | Customer payment |
| frmCustomerReceipt | Customer Receipt | Shop Activities | 2 | frmCustomerReceipt | Customer receipt |
| frmEmployeeAttendence | Employee Attendance | Shop Activities | 2 | frmEmployeeAttendence | Time tracking |
| frmReplication | Data Transfer (Replication) | Shop Activities | 2 | frmReplication | Manual sync trigger |
| frmShopInventory | D-07 Shop Inventory Report | Reports > Stock | 10 | frmAtsShopInventory | Stock report viewer |
| frmShopInventoryAudit | D-09 Shop Inventory Audit | Reports > Stock | 10 | frmShopInventoryAudit | Audit report |
| frmShopWastages | B-03 Shop Wastage Report | Reports > Audit | 8 | frmShopWastage | Wastage reporting |

---

## 3. INVENTORY MANAGEMENT (19 Forms)

| Form Name | Caption | Category | Sort | New Name | Description |
|-----------|---------|----------|------|----------|-------------|
| frmDSTShop | Direct Stock Transfer | Inventory Mgmt | 4 | - | Immediate transfer |
| frmProductsBlocked | Block Products | Inventory Mgmt | 4 | frmBlockProducts | Block from sale |
| frmSetProductStatus | Set Products Status | Utilities | 31 | frmSetProductStatus | Active/Inactive bulk |
| frmShopProductStockViewer | Inventory Viewer | Inventory Mgmt | 4 | - | Real-time stock |
| frmProductInventoryLevelAndBlock | Inventory Level Manual | Inventory Mgmt | 4 | frmProductInventoryLevelAndBlock | Min/Max manual |
| frmInventoryLevelTemplate | Inventory Level Template | Inventory Mgmt | 4 | frmInventoryLevelTemplate | Reusable level templates |
| frmStrReportNew | Process STR | Inventory Mgmt | 4 | frmSTRProcess | **Main STR screen** |
| frmSTRExcessInvStockOut | Excess Inventory Stock Out | Inventory Mgmt > Build STR | 4.01 | - | Clear excess via STR |
| frmCrptStr | STR Report | Inventory Mgmt | 4 | - | STR reporting |
| frmStrByInventoryLevel | Build STR By Inventory Levels | Inventory Mgmt > Build STR | 4.01 | frmSTRByInvLevel | Auto-generate STR |
| frmSTRMasterView | Master STR Viewer | Inventory Mgmt | 4 | frmMasterSTRView | STR dashboard |
| frmSTRMaster1 | Single Source - Multiple Destinations | Inventory Mgmt > Build STR | 4.01 | frmSTROneToMany | One-to-Many STR |
| frmSTRLauncher | STR Launcher | Inventory Mgmt | 4 | - | STR menu |
| frmSTRMasterManytoOne | Master STR (Many to One) | Inventory Mgmt | 4 | - | Many-to-One STR |
| frmStrMasterOneToOne | Single Source - Single Destination | Inventory Mgmt > Build STR | 4.01 | frmMasterSTROneToOne | One-to-One STR |
| frmSTRMasterViewDetails | STR Master Detailed View | Inventory Mgmt | 4 | - | STR drill-down |
| frmSTRTemplate | STR Templates | Inventory Mgmt | 4 | frmSTRTemplate | Reusable STR patterns |
| frmSTRManyToOne | Season End Stock Out | Inventory Mgmt > Build STR | 4.01 | frmSTRSeasonEnd | Season clearance |
| frmProductInventoryLevelNew | Inventory Level Automated | Inventory Mgmt | 4 | - | Auto-calculated levels |

---

## 4. PURCHASE (14 Forms)

| Form Name | Caption | Category | Sort | New Name | Description |
|-----------|---------|----------|------|----------|-------------|
| frmSuppAccountClosing | Supplier Account Closing | Purchase | 5 | frmSuppAccountClosing | Periodic supplier closure |
| frmSuppPurchaseAndReturn | GRN | Purchase | 5 | frmGRN | **Goods Received Note** |
| frmSuppPayments | Supplier Payments | Purchase | 5 | frmSupplierPayments | AP payments |
| frmPurchaseOrderNew | Purchase Order | Purchase | 5 | frmPurchaseOrder | PO creation |
| frmSuppPurchaseReturn | Purchase Return | Purchase | 5 | frmPurchaseReturn | Return to vendor |
| frmShopAccountingTransaction | Accounting Transaction | Shop Activities | 2 | frmShopAccountingTransaction | (Duplicate entry) |
| frmDefProduct | Product Definition | Configuration | 1 | frmDefProduct | (Duplicate entry) |
| frmPurchaseOrderSpreadSheet | Purchase Order Matrix | Purchase | 5 | frmPOMatrix | Grid PO entry |
| frmSuppPurchaseSpreadSheet | GRN Matrix | Purchase | 5 | frmGRNMatrix | Grid GRN entry |
| frmRptGRNReport | F-03 GRN Item Wise Report | Reports > Purchase | 12 | frmRptGrnReport | GRN detail report |
| frmPOIntransit | F-11 PO Intransit Report | Reports > Purchase | 12 | frmPoIntransit | Open PO tracking |
| frmRptGRNDateWiseReport | F-04 GRN Date Wise Report | Reports > Purchase | 12 | frmRptGrnDateWiseReport | GRN by date |
| frmProductAssemblyCreationDismantling | Product Assembly Creation/Dismantling | Purchase | 5 | frmProductAssemblyCreationDismantling | Kit build/break |
| frmCrptPurchaseAndReturnReport | F-02 GRN Invoice Wise Report | Reports > Purchase | 12 | rptPurchaseAndReturn | GRN summary |

---

## 5. CUSTOMER CLUB (8 Forms)

| Form Name | Caption | Category | Sort | New Name | Description |
|-----------|---------|----------|------|----------|-------------|
| frmMemberChildrenBirthdayCards | Member Children Birthday List | Customer Club | 3 | - | Birthday marketing |
| frmMembershipCardPrinting | Membership Cards Printing | Customer Club | 3 | frmMembershipCardPrinting | Card production |
| frmMemberAddressBlockage | Block/Unblock Customers | Customer Club | 3 | frmMemberAddressBlockage | Customer status |
| frmMembershipLetters | Customer Letters | Customer Club | 3 | frmMembershipLetters | Bulk correspondence |
| frmDefMembershipCard | Bulk Membership Card Generation | Customer Club | 3 | frmDefMembershipCard | Mass card creation |
| frmCrptMemberClubList | H-02 Customer Club List Report | Reports > Customer | 14 | frmCrptMemberClubList | Member directory |
| frmMemberReport | H-01 Customer Report | Reports > Customer | 14 | frmMemberReport | Member analytics |
| frmCrptMembershipJoining | H-03 Customer Info (Geo) Report | Reports > Customer | 14 | rptMemberListShopWise | Geographic analysis |

---

## 6. SECURITY (7 Forms)

| Form Name | Caption | Category | Sort | New Name | Description |
|-----------|---------|----------|------|----------|-------------|
| frmGroup | Groups | Security | 30 | frmDefSecurityGroup | Role/Group management |
| frmUser | Users | Security | 30 | frmDefSecurityUser | User accounts |
| frmFormManagement | Form Management | Security | 30 | FrmGroupRights | **Permission matrix** |
| frmLog | Log Viewer | Security | 30 | frmLogViewer | Activity audit log |
| frmLogin | Login Form | Security | 30 | frmLogin | Authentication |
| MDIMain | MDI Main | Security | 30 | - | Main application shell |
| frmGroupShopsRight | Group Shops Right | Security | 30 | fromGroupShopsRights | Shop access per group |

---

## 7. UTILITIES (28 Forms)

| Form Name | Caption | Category | Sort | New Name | Description |
|-----------|---------|----------|------|----------|-------------|
| frmChangeProductNo_Range | Change Product No | Utilities | 31 | frmChangeProductNo | Renumber products |
| frmDBBackup | Backup Database | Utilities | 31 | frmDBBackup | Backup utility |
| frmRPTProductPriceNotDefined | Undefined Price | Utilities | 31 | frmUndefinedPrice | Missing price report |
| frmPasswordChang | Change Password | Utilities | 31 | frmChangePassword | Password reset |
| frmProductQuery | Products Selection Query | Utilities | 31 | - | Ad-hoc product query |
| frmComputerList | Register New Client | Utilities | 31 | - | Client licensing |
| frmDefLocation | Shop Locations | Utilities | 31 | - | Location master |
| frmToolbarCustomization | Customized Toolbar | Utilities | 31 | frmToolbarCustomization | User toolbar config |
| frmProductLabelsNew | Selected Barcode Generation | Utilities | 31 | frmProductBarcodes | On-demand barcodes |
| frmSearchProduct | Search Product | Utilities | 31 | frmSearchProduct | Product lookup |
| frmOpeningStockInventorySpreadSheet | Set Product Opening Stock | Configuration | 1 | - | Initial stock entry |
| frmDefProductCostPrice | Change Product Cost Price | Utilities | 31 | frmChangeProductCostPrice | Cost adjustment |
| frmProductRetailPriceChange | Set Product Retail Price | Utilities | 31 | frmProductRetailPriceChange | Price update |
| frmSetItemAvgCost | Set Average Cost Price | Utilities | 31 | frmSetItemAverageCostPrice | Cost recalculation |
| frmRegisterNewClient | Register New Client | Utilities | 31 | frmRegisterNewClient | (Duplicate) |
| frmSynchronizeImages | Synchronize Images | Utilities | 31 | SynchronizeImages | Image sync |
| frmProductLoader | Product Loader | Utilities | 31 | frmProductLoader | Bulk import |
| frmKIOSK | KIOSK | Utilities | 31 | frmKIOSK | Self-service mode |
| frmIvoicePageSettings | Invoice Print Setup | Utilities | 31 | frmIvoicePageSettings | Invoice layout |
| frmLanguageTranslater | Language Translater | Utilities | 31 | frmLanguageTranslater | UI translation |
| frmEmail | Send Message | Utilities | 31 | frmEmail | Email client |
| frmCutSizeReport | D-27 Cut Size Report | Reports > Stock | 10 | frmCutSizeReport | Remnant report |
| frmWareHouseStcokTransferReport | D-28 Warehouse Transfer | Reports > Stock | 10 | frmWareHouseStcokTransferReport | WH transfer report |
| frmRptStockMasterReportForMultiStore | D-29 Stock Report Master | Reports > Stock | 10 | frmRptStockMasterReportForMultiStore | Multi-store stock |
| frmRptPOSCashDifference | POS Cash Flow Difference | Reports > Misc | 7 | frmRptPOSCashDifference | Cash variance |
| frmPhysicalAuditReversal | Physical Audit Reversal | Shop Activities | 10 | frmPhysicalAuditReversal | (Duplicate) |
| frmPhysicalAuditSearch | Physical Audit Search | Shop Activities | 10 | frmPhysicalAuditSearch | Audit finder |

---

## 8. REPORTS (71 Forms)

### 8.1 Sales Reports (15 Forms)
| Form Name | Caption | Category | Sort | New Name |
|-----------|---------|----------|------|----------|
| frmSalesReportNew | C-11 Shop Sales Report | Reports > Sales | 9 | rptShopSalesReport |
| frmRptSalesAndStock | C-22 Sales and Stock Report | Reports > Sales | 9 | rptSalesAndStock |
| frmRptSalesAndStockNew | C-21 Sales and Stock (W/O In-Transit) | Reports > Sales | 9 | - |
| frmSalesAnalysisReport | C-41 Sales Analysis Report | Reports > Sales | 9 | frmSalesAnalysisReport |
| frmDayWiseSalesReport | C-31 Day Wise Sales Report | Reports > Sales | 9 | rptDayWiseSaleReport |
| frmDailySalesReport | C-33 Periodic Sales (with Tax) | Reports > Sales | 9 | frmPeriodicSalesReportWithTax |
| frmShopWiseSales | C-42 Shop Wise Sale Summary | Reports > Sales | 9 | rptShopWiseSalesReport |
| frmShopClosingBalanceReport | C-51 Monthly Sales Trend | Reports > Sales | 9 | rptMonthlySaleTrendReport |
| frmShopClosingBalanceReport_New | C-52 Monthly Trend (W/O In-Transit) | Reports > Sales | 9 | - |
| frmSalesTrendAnalysis | C-61 Sales Trend Analysis (Graph) | Reports > Sales | 9 | frmAtsSalesTrendAnalysis |
| frmMonthlyShopSalesReport | C-62 Month Wise Shop Sales (Graph) | Reports > Sales | 9 | frmAtsMonthlySalesReport |
| frmWeeklyShopSalesReport | C-63 Week Day Wise Shop Sales (Graph) | Reports > Sales | 9 | frmAtsWeeklyShopSalesReport |
| frmTimeWiseShopSalesReport | C-64 Clock Wise Shop Sales (Graph) | Reports > Sales | 9 | frmAtsTimeWiseShopSalesReport |
| frmSalesReportWiseSalePerson | C-12 Sales Person Wise Sales | Reports > Sales | 9 | rptSalePersonWiseSaleReport |
| frmCategoryShopSalesReport | C-13 Category Wise Sales | Reports > Sales | 9 | rptCategoryWiseSalesReport |
| frmAtsDailySalesReport | C-14 Shop Sale Tax Report | Reports > Sales | 9 | frmShopSalesTaxReport |
| frmAtsGMROIReport | C-01 GMROI Report | Reports > Sales | 9 | - |
| frmProductWiseSalesProfitMargin | C-30 Product Wise Sales Profit | Reports > Sales | 9 | frmProductWiseSalesProfitMargin |
| frmShopsSalesPostionReport | C-32 Day Wise Sales (With Orders) | Reports > Sales | 9 | rptShopSalePosition |
| frmInvoiceReports | C-65 Invoice Report | Reports > Sales | 9 | frmInvoiceReports |
| rptMonthlySaleTrendReport | C-51 Monthly Sales Trend | Reports > Sales | 9 | rptMonthlySaleTrendReport |
| frmAtsTimeWiseShopSalesReport | C-64 Clock-wise Shop Sales | Reports > Sales | 9 | frmAtsTimeWiseShopSalesReport |
| frmAtsShopInventoryExceeding | D-06 Shop-based Order Point | Reports > Stock | 10 | frmAtsShopInventoryExceeding |

### 8.2 Stock Reports (15 Forms)
| Form Name | Caption | Category | Sort | New Name |
|-----------|---------|----------|------|----------|
| frmRptInTransitStock | D-01 In-Transit Stock Report | Reports > Stock | 10 | frmRptInTransitStock |
| frmShopProductOpeningBalance | D-21 Shop Inventory Opening Balance | Reports > Stock | 10 | - |
| frmShopInventoryExceeding | D-06 Shop Based Order Point | Reports > Stock | 10 | frmAtsShopInventoryExceeding |
| frmProdBaseOrderPointAnalysis | D-07 Product Based Order Point | Reports > Stock | 10 | - |
| frmInventorySnapshot | D-11 Inventory Snapshot Report | Reports > Stock | 10 | frmAtsInventorySnapshot |
| frmProductAvgCost | D-16 Inventory Average Cost | Reports > Stock | 10 | ProductDaywiseMovementReport |
| frmAtsShopInventoryExceeding | D-06 Shop-based Order Point | Reports > Stock | 10 | frmAtsShopInventoryExceeding |
| frmInventoryAverageCostReport | D-25 Inventory Average Cost | Reports > Stock | 10 | frmInventoryAverageCostReport |
| frmRptStockMasterReportForMultiStore | D-29 Stock Report Master Multi Store | Reports > Stock | 10 | frmRptStockMasterReportForMultiStore |
| frmCutSizeReport | D-27 Cut Size Report | Reports > Stock | 10 | frmCutSizeReport |
| frmWareHouseStcokTransferReport | D-28 Warehouse Stock Transfer | Reports > Stock | 10 | frmWareHouseStcokTransferReport |
| frmShopInventory | D-07 Shop Inventory Report | Reports > Stock | 10 | frmAtsShopInventory |
| frmShopInventorySpeadSheet | D-08 Shop Inventory Matrix | Reports > Stock | 10 | frmShopInventoryMatrix |
| frmShopInventoryAudit | D-09 Shop Inventory Audit | Reports > Stock | 10 | frmShopInventoryAudit |
| frmShopWastages | B-03 Shop Wastage Report | Reports > Audit | 8 | frmShopWastage |
| frmGrdRptBinCard | B-11 Bin Card Report | Reports > Audit | 8 | frmGrdRptBinCard |
| frmCrptProductAudit | B-02 Product Audit Report | Reports > Audit | 8 | frmCrpProductAudit |
| frmShopAutding | B-01 Shop Audit Report | Reports > Audit | 8 | frmShopAuditing |

### 8.3 Financial/Account Reports (10 Forms)
| Form Name | Caption | Category | Sort | New Name |
|-----------|---------|----------|------|----------|
| frmRptBusinessWorth | A-02 Net Inventory Worth | Reports > Account | 7 | rptNetInventoryWorth |
| frmRptIncomeStatement | A-01 Shop Income Statement | Reports > Account | 7 | rptShopIncomeStatement |
| frmCrptReceivablePayable | A-05 Receivable and Payable | Reports > Account | 7 | rptReceivableandPayable |
| frmLedger | A-03 Customer Ledger Report | Reports > Account | 7 | rptCustomerLedger |
| frmSupplierLedger | A-04 Supplier Ledger Report | Reports > Account | 7 | rptSupplierLedger |
| frmShopExpenseReport | A-06 Shop Expense Report | Reports > Account | 7 | frmShopExpenseReport |
| frmShopsCCBanksReport | A-22 Credit Card Bank Report | Reports > Account | 7 | frmShopCreditCardBankReport |
| frmDailySalesPostionReport | A-23 Daily Cash Position | Reports > Account | 7 | frmDailyCashPositionReport |
| frmBDDateWiseReport | A-21 Shop Bank Deposit Report | Reports > Account | 7 | frmShopBankDepositReport |
| frmRptAgeingPayable | A-24 Ageing Payable Report | Reports > Account | 7 | frmAgeingPayableReport |
| frmRptAgeingReceivable | A-25 Ageing Receivable Report | Reports > Account | 7 | frmAgeingReceivableReport |

### 8.4 Movement Reports (8 Forms)
| Form Name | Caption | Category | Sort | New Name |
|-----------|---------|----------|------|----------|
| frmDailyWiseReconcilation | E-01 Daily Reconciliation | Reports > Movement | 11 | - |
| frmShopDayWiseMovement | E-06 Shop Day Wise Movement | Reports > Movement | 11 | rptShopDayWiseMovement |
| frmProductDailyMovementNew | E-11 Product Day Wise Movement | Reports > Movement | 11 | - |
| frmAtsMergArticleMovementNew | E-17 Article Movement Multi-Shops | Reports > Movement | 11 | frmArticleMovementReportMultipleShop |
| frmShopIntertransferReport | E-21 Shop Intertransfer Report | Reports > Movement | 11 | rptShopInterTransferReport |
| frmArticleDaySummary | E-22 Day Summary Report | Reports > Movement | 11 | - |
| frmAtsMergArticleMovement | E-16 Article Movement Multi-Shops | Reports > Movement | 11 | - |
| frmAtsStockMovement | E-18 Article Movement With Groups | Reports > Movement | 11 | - |
| frmAtArticleMovement | Article Movement (Beta) | Reports > Movement | 11 | - |
| frmAtsDailyWiseReconciliation | E-02 Daily Wise Reconciliation | Reports > Movement | 11 | frmATSDailyWiseReconciliation |

### 8.5 Purchase Reports (5 Forms)
| Form Name | Caption | Category | Sort | New Name |
|-----------|---------|----------|------|----------|
| frmGrdRptPoBalanc | F-01 Purchase Order Balance | Reports > Purchase | 12 | frmGrdRptPoBalance |
| frmCrptPurchaseAndReturnReport | F-02 GRN Invoice Wise | Reports > Purchase | 12 | rptPurchaseAndReturn |
| frmRptGRNReport | F-03 GRN Item Wise | Reports > Purchase | 12 | frmRptGrnReport |
| frmPOIntransit | F-11 PO Intransit | Reports > Purchase | 12 | frmPoIntransit |
| frmRptGRNDateWiseReport | F-04 GRN Date Wise | Reports > Purchase | 12 | frmRptGrnDateWiseReport |

### 8.6 Product Reports (5 Forms)
| Form Name | Caption | Category | Sort | New Name |
|-----------|---------|----------|------|----------|
| frmProductAvgCostListing | G-01 Product Price With Profit | Reports > Product | 13 | rptProductPriceWithProfitMargin |
| frmRptPriceList | G-02 Product Retail Price | Reports > Product | 13 | rptProductRetailPriceReport |
| frmProductSpecificationReport | G-03 Product Specification | Reports > Product | 13 | rptProductSpecificationsReport |
| frmProductPriceChange | G-04 Product Price Change | Reports > Product | 13 | rptProductPriceChangeReport |
| frmAtsGrdProductExpired | G-05 Product Expiry Report | Reports > Product | 13 | frmATSGrdProductExpired |

### 8.7 Customer Reports (5 Forms)
| Form Name | Caption | Category | Sort | New Name |
|-----------|---------|----------|------|----------|
| frmMemberReport | H-01 Customer Report | Reports > Customer | 14 | frmMemberReport |
| frmCrptMembershipJoining | H-03 Customer Info (Geo) | Reports > Customer | 14 | rptMemberListShopWise |
| frmCrptMemberClubList | H-02 Customer Club List | Reports > Customer | 14 | frmCrptMemberClubList |
| frmMemberSalesReport | H-04 Customer Sales & Receivables | Reports > Customer | 14 | rptMemberSaleandReceivable |
| frmCustomerSaleSummary | H-05 Customer Sale Summary | Reports > Customer | 14 | frmCustomerSaleSummary |

### 8.8 Franchise Reports (2 Forms)
| Form Name | Caption | Category | Sort | New Name |
|-----------|---------|----------|------|----------|
| frmAtsFranchiseDayWiseSalesReport | I-02 Franchise Movement & Account | Reports > Franchise | 15 | rptFranchiseMovementANDAccountReport |
| frmAtsFranchiseSalesReport | I-01 Franchise Sales Report | Reports > Franchise | 15 | rptFranchiseSalesReport |

### 8.9 Misc Reports (3 Forms)
| Form Name | Caption | Category | Sort | New Name |
|-----------|---------|----------|------|----------|
| frmrptEmployeeAttendance | J-01 Employee Attendance | Reports > Misc | 7 | frmrptEmployeeAttendance |
| frmRptPOSCashDifference | POS Cash Flow Difference | Reports > Misc | 7 | frmRptPOSCashDifference |

---

## Screen Control Permissions (from SecurityFormControls.xml)

Each form has granular control permissions:
- **View** - Read access
- **Save** - Create new records (btnSave)
- **Update** - Modify existing (btnUpdate)
- **Delete** - Remove records (btnDelete)
- **Print** - Print documents (btnPrint)
- **Export To Excel** - Data export (btnExport)
- **Crystal Report** - Special Crystal Reports print (btnCrystalPrint) - only on frmProductSpecificationReport

---

## Screen Navigation Patterns

### MDI Children
All forms open as MDI children within MDIMain, except:
- frmLogin (modal, pre-MDI)
- frmKIOSK (full-screen kiosk mode)

### Quick Definition Pattern
Most master data forms have "Quick Definition" buttons (F2/F3) opening pop-up forms for:
- Line Items, Categories, Sub-Categories, Product Groups
- Sizes, Combinations, Cities, Areas
- Suppliers, Customer Types, Employee Types
- Units, Packaging, Account Heads, Credit Cards

### Matrix/Spreadsheet Pattern
Grid-based bulk entry forms:
- frmPurchaseOrderSpreadSheet / frmSuppPurchaseSpreadSheet
- frmProductionInventorySpreadSheet / frmShopInventorySpeadSheet
- frmOpeningStockInventorySpreadSheet

### Report Parameter Pattern
Most reports follow: Parameter Form → Crystal Report Viewer / Grid → Export/Print

---

## Deprecated/Duplicate Screens (Identified)

| Old Form | New Form | Status |
|----------|----------|--------|
| frmDefShops | frmDefShop | Renamed |
| frmSalesAndReturns | frmSaleAndReturn | Renamed |
| frmMembershipInfo | frmCustomerInfo | Renamed |
| frmCrptShopDailyReport | frmShopDailyPOSClosing | Renamed |
| frmERF | frmCustomerClaims | Renamed |
| frmPhysicalReversal | frmPhysicalAuditReversal | Renamed (duplicate) |
| frmShopInventorySpeadSheet | frmShopInventoryMatrix | Renamed |
| frmStrReportNew | frmSTRProcess | Renamed |
| frmStrByInventoryLevel | frmSTRByInvLevel | Renamed |
| frmSTRMaster1 | frmSTROneToMany | Renamed |
| frmStrMasterOneToOne | frmMasterSTROneToOne | Renamed |
| frmMemberReport | frmMemberReport | Same (duplicate entry) |
| rptMonthlySaleTrendReport | rptMonthlySaleTrendReport | Same (duplicate entry) |
| frmAtsTimeWiseShopSalesReport | frmAtsTimeWiseShopSalesReport | Same (duplicate entry) |
| frmAtsShopInventoryExceeding | frmAtsShopInventoryExceeding | Same (duplicate entry) |

---

## UI Technology Stack Per Screen

| Screen Type | Controls Used |
|-------------|---------------|
| **Data Entry** | Janus GridEX, C1TrueDBGrid, C1Input, standard WinForms |
| **Reports** | CrystalReportViewer, ReportViewer (SSRS), Janus GridEX (preview) |
| **Matrix/Spreadsheet** | Janus GridEX (spreadsheet mode), custom grid |
| **Barcode/Label** | Neodynamic Barcode, custom GDI+ drawing |
| **Touch/KIOSK** | Large buttons (TouchScreenButton=20), no keyboard |

---

*Generated from SecurityForms.xml (210 forms) and CHM help analysis on 2026-12-07*