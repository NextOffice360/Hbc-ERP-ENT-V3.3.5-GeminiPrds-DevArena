# Candela RMS - Feature Inventory

## Overview
This document catalogs all identified features, modules, and capabilities extracted from:
- CHM Help Files (241 HTML topics)
- Security Forms Registry (210 forms)
- Database Schema (542 tables, 59 views, 291 routines)
- Application Binaries (8 assemblies analyzed)
- Configuration Files (RCMSKeys.xml with 200+ keys)

---

## 1. CORE FUNCTIONAL MODULES

### 1.1 Product Management (Configuration)
| Feature ID | Feature Name | Description | Source | Forms | Tables |
|------------|--------------|-------------|--------|-------|--------|
| PM-01 | Product Definition | Master product entry with basics, attributes, pricing, assembly | CHM, Forms | frmDefProduct, frmProductFields | tblDefProducts (346 cols) |
| PM-02 | Product Sizes | Size definitions per product | CHM, Forms | frmProductSizes | tblDefSizes, tblDefProductSizes_old |
| PM-03 | Product Combinations | Color/Size combinations matrix | CHM, Forms | frmProductCombinations | tblDefCombinitions |
| PM-04 | Product Pricing | Multi-level pricing (base, shop-based, customer-based) | CHM, Forms | frmProductPrice | tblDefProductPrice, tblDefProductPriceShopBased, tblDefProductPriceCustomerBased |
| PM-05 | Product Labels/Barcode | Barcode generation, label printing | CHM, Forms | frmProductLabels, frmProductLabelsNew | tblTemplateProductBarcode |
| PM-06 | Product Assembly | Kit/bundle creation (parent-child products) | CHM, Forms | frmProductAssemblyCreationDismantling | tblDefProductAssembly |
| PM-07 | Product Categories/Hierarchy | Line Item → Category → Sub-Category → Product Group | CHM, Forms | frmDefCategory, frmDefSubCategory, frmDefProductGroups, frmDefLineItems | tblDefLineItems, tblDefCategory, tblDefSubCategory, tblDefProductGroups |
| PM-08 | Product Variables (1-5) | 5 customizable attributes (Age Group, Life Type, Packaging, Gender, Value Addition) | CHM, Keys | Config keys | cboProductLifeType, cboProductGender, etc. |
| PM-09 | Product Status Management | Active/Inactive, Block products from sale | Forms | frmSetProductStatus, frmProductsBlocked | tblProductsBlocked, tblProductsBlockedforPO |
| PM-10 | Product Opening Stock | Initial inventory setup per shop | Forms | frmOpeningStockInventorySpreadSheet | tblShopProductOpeningInventory |
| PM-11 | Product Cost Price Management | Average cost, cost price changes, weighted price | CHM, Keys | frmDefProductCostPrice, frmSetItemAvgCost | Keys: Is_Weighted_Price, AllowUpdateAvgCostPrice |
| PM-12 | Product Import/Loader | Bulk product loading utilities | Forms | frmProductLoader | - |
| PM-13 | Alternate Barcodes | Multiple barcodes per product with price | Forms | - | tbldefProductAlternateBarcode, tblDefproductAlternateBarcodePrice |

### 1.2 Shop/Branch Management
| Feature ID | Feature Name | Description | Source | Forms | Tables |
|------------|--------------|-------------|--------|-------|--------|
| SM-01 | Shop Definition | Branch/outlet master with accounts, commission, employees | CHM, Forms | frmDefShops, frmDefShopEmployees | tblDefShops, tblDefShopEmployees |
| SM-02 | Shop Groups | Logical grouping of shops | Forms | - | tblDefShopGroups |
| SM-03 | Shop Commission Sharing | Franchise commission models | CHM, Forms | frmDefShopCommissionSharing | tblDefShopCommissionSharing, tblDefShopCommissionSharingAttrBased |
| SM-04 | Shop Expense Sharing | Shared expense allocation | Forms | - | tblDefShopExpenseSharing |
| SM-05 | Shop Credit Cards | Card-specific percentage configuration | CHM, Forms | frmDefShopCreditCards | tblDefShopCreditCards, tblDefCreditCards |
| SM-06 | Shop Priority Templates | Inventory priority rules per shop | CHM, Forms | frmDefShopPriorityTemplate | tblDefShopPriorityTemplate |
| SM-07 | Shop Configuration/Rights | Per-shop feature enablement | Forms | frmSetShopsRights | tblShopConfiguration |
| SM-08 | Shop Locations/Areas | Physical location hierarchy | Forms | frmDefLocation | tblDefLocations, tblDefCities, tblDefCityAreas |
| SM-09 | Shop Opening Balances | Financial opening balances per shop | Forms | - | tblDefShopOpenBalance |
| SM-10 | Shop Seasons | Seasonal calendar per shop | Forms | - | tblDefShopSeasons |
| SM-11 | Shop Inventory Locations | Bin/rack/warehouse locations within shop | Forms | frmShopProductLocation | tblDefShopProductLocations, tblDefRacks |

### 1.3 Inventory Management
| Feature ID | Feature Name | Description | Source | Forms | Tables |
|------------|--------------|-------------|--------|-------|--------|
| IM-01 | Stock Transfer (STR) | Multi-mode: One-to-One, One-to-Many, Many-to-One, Season End | CHM, Forms | frmStrReportNew, frmSTRMaster1, frmSTRManyToOne, frmStrMasterOneToOne, frmSTRMasterManytoOne, frmSTRMasterView, frmSTRLauncher | tblStrMaster, tblStrItems, tblStrChain, tblStrMasterProductData, tblStrMasterShopData |
| IM-02 | STR Templates | Reusable transfer templates | Forms | frmSTRTemplate | tblDefStrTemplate, tblDefStrTemplateDetails |
| IM-03 | Build STR by Inventory Levels | Auto-generate transfers based on min/max levels | Forms | frmStrByInventoryLevel | tblDefProductInvLevelNBlock, tblInventoryLevelTemplate |
| IM-04 | Direct Stock Transfer (DST) | Immediate inter-shop transfer | Forms | frmDSTShop | tblStrs |
| IM-05 | Physical Audit | Full physical inventory count with variance | CHM, Forms | frmPhysicalAudit, frmPhysicalReversal, frmPhysicalImplement, frmPhysiacalStock_1Search, frmPhysicalAuditSearch, frmPhysicalAuditReversal | tblPhysicalInventoryChecks, tblPhysicalInventoryItems |
| IM-06 | Inventory Levels (Min/Max) | Automated & manual reorder points | Forms | frmProductInventoryLevelAndBlock, frmInventoryLevelTemplate, frmProductInventoryLevelNew | tblDefProductInvLevelNBlock, tblInventoryLevelTemplate |
| IM-07 | Block Products | Prevent sale of specific products | Forms | frmProductsBlocked | tblProductsBlocked |
| IM-08 | Shop Inventory Viewer | Real-time stock visibility across shops | Forms | frmShopProductStockViewer | tblShopProductInventory |
| IM-09 | Excess Inventory Stock Out | Clear excess stock via STR | Forms | frmSTRExcessInvStockOut | - |
| IM-10 | Production Entry | Manufacturing/production recording | Forms | frmProductionInventoryNew, frmProductionInventorySpreadSheet | tblProductionInventory, tblProductionInventoryHistory, tblProductionInventoryHold |
| IM-11 | Product Assembly Creation/Dismantling | Kit assembly and disassembly | Forms | frmProductAssemblyCreationDismantling | - |
| IM-12 | Wastage Management | Record and report product wastage | Forms | frmShopWastages | tblShopWastage, tblShopWastageDetails, tblDefWastages |
| IM-13 | Cut Piece Discount | Discount for cut/remnant pieces | Forms | frmCutPieceDiscount | - |
| IM-14 | Inventory Snapshots | Point-in-time inventory valuation | Forms | frmInventorySnapshot | - |

### 1.4 Sales & POS (Shop Activities)
| Feature ID | Feature Name | Description | Source | Forms | Tables |
|------------|--------------|-------------|--------|-------|--------|
| SP-01 | Sales & Returns | Core POS screen - cash, credit, card, hold invoices | CHM, Forms | frmSalesAndReturns, frmSaleAndReturn | tblSales, tblSalesLineItems, tblSalesHolding, tblSalesLineItemsHolding |
| SP-02 | Customer/Member Management | Customer registry with credit limits, loyalty | CHM, Forms | frmMembershipInfo, frmCustomerInfo | tblMemberInfo, tblMemberChildren, tblMemberClosing |
| SP-03 | Invoice Holding | Park/unpark invoices, auto-hold option | CHM, Forms | Keys | Keys: IsInvoiceHolding, AutoHolding |
| SP-04 | Discounts Engine | Multi-level: Invoice, Customer, Product, Adjustment, Special (50/40/30%) | CHM, Forms | frmDiscounts | tblDefDiscounts, tblDefDiscountProducts, tblDefDiscountShops, tblDefDiscountCustomerType |
| SP-05 | Customer Orders & Alterations | Special orders, modifications | Forms | frmAlteration, frmShopOrderAlteration, tblShopOrderAttribute | tblShopOrderAlteration, tblShopOrderDetail, tblShopOrderAttribute |
| SP-06 | POS Cash Flow / Daily Closing | End-of-day cash reconciliation | CHM, Forms | frmCrptShopDailyReport, frmShopDailyPOSClosing, frmCrptPosCashFlow, frmPOSCashFlow | tblShopDailyReport, tblPosCashFlowReport, tblPosOpeningBalance, tblPOSCashManagement |
| SP-07 | Customer Receipts/Payments | AR collections | Forms | frmCustomerReceipt, frmCustomerPayment, frmMemberReceipts, frmMemberPayment | tblMemberReceipts, tblGLCustomer_Receipts, tblGLCustomer_Receipts_Detail |
| SP-08 | Customer Account Closing | Periodic customer balance closure | Forms | frmMemberClosing, frmCustomerAccountClosing | tblMemberClosing |
| SP-09 | Employee Attendance | Staff time tracking | Forms | frmEmployeeAttendence | tblEmployeeAttendance |
| SP-10 | Shop Messages | Inter-shop communication | Forms | frmShopMessages | tblShopMessages |
| SP-11 | Customer Claims (ERF) | Exchange/Return/Feedback handling | Forms | frmERF, frmCustomerClaims | tblExchangeRequests, tblExchangeRequestItems |
| SP-12 | Sales Person Tracking | Commission, performance | Forms | - | tblSalespersonCommission, tblSalespersonCommissionSlab, tblSalespersonPayments |
| SP-13 | KIOSK Mode | Self-service terminal | Forms | frmKIOSK | - |
| SP-14 | Touch Screen Support | Touch-optimized POS | Keys | Key: EnableTouchScreen, TouchScreenButton | - |
| SP-15 | Weight/Scale Integration | Weight-based pricing (barcode pattern) | Keys | Key: weight_barcode_pattern, Is_Weighted_Price | - |
| SP-16 | Split Invoice | Divide invoice across payments/customers | Keys | Key: isEnableSplitInvoice | - |
| SP-17 | Multiple Customer Discounts | Stackable discounts per customer type | Keys | Key: Multiple_Customer_Disc | - |
| SP-18 | NPTill (Non-POS Till) | Alternative till mode | Forms | - | tblSalesNPTill, tblSalesLineItemsNPTill |

### 1.5 Purchasing & Supplier Management
| Feature ID | Feature Name | Description | Source | Forms | Tables |
|------------|--------------|-------------|--------|-------|--------|
| PU-01 | Purchase Orders | PO creation with matrix/spreadsheet entry | CHM, Forms | frmPurchaseOrderNew, frmPurchaseOrderSpreadSheet | tblPurchaseOrders, tblPurchaseOrderDetail, tblPurchaseOrdersHold, tblPurchaseOrderDetailHold |
| PU-02 | GRN (Goods Received Note) | Receive against PO or direct, with matrix entry | CHM, Forms | frmSuppPurchaseAndReturn, frmSuppPurchaseSpreadSheet, frmGRN | tblSupplierInvoice, tblSupplierInvoiceHistory, tblSupplierInvoiceHold, tblSuppPurchaseReturn |
| PU-03 | Purchase Returns | Return to supplier | Forms | frmSuppPurchaseReturn | tblSuppPurchaseReturn |
| PU-04 | Supplier Payments | AP payments | Forms | frmSuppPayments, frmSupplierPayments | tblSupplierPayments |
| PU-05 | Supplier Account Closing | Periodic supplier balance closure | Forms | frmSuppAccountClosing | tblSuppConsignmentAccount, tblSuppConsignmentInvoice, tblSuppConsignmentReceipts, tblSuppConsignmentPayments, tblSuppConsignmentReturn, tblSuppConsignmentDiscount |
| PU-06 | Consignment Stock | Consignment inventory management | Forms | - | tblSuppConsigClosingBalance, tblSuppConsigDefProduct |
| PU-07 | Supplier Product Prices | Vendor-specific pricing | Forms | - | tblSupplierProductPrices |
| PU-08 | GRN Posting | Post GRN to GL/stock | Forms | - | tblGRNPosting |

### 1.6 General Ledger / Accounting
| Feature ID | Feature Name | Description | Source | Forms | Tables |
|------------|--------------|-------------|--------|-------|--------|
| GL-01 | Chart of Accounts | 4-level hierarchy (Main → Sub → SubSub → Detail) | Forms, DB | - | tblGlCOAMain, tblGlCOAMainSub, tblGlCOAMainSubSub, tblGlCOAMainSubSubDetail |
| GL-02 | Voucher Entry | General journal vouchers | Forms | - | tblGlVoucher, tblGlVoucherDetail, tblGlVoucherTemp, tblGlVoucherTempDetail |
| GL-03 | Financial Years | Multi-year with open/close periods | Forms | - | tblGlDefFinancialYear, tblGlDefFinancialYearStatus |
| GL-04 | Cost Centers | Department/branch cost tracking | Forms | - | tblGlDefGLCostCenter |
| GL-05 | Voucher Types | Configurable voucher categories | Forms | - | tblGlDefVoucherType |
| GL-06 | Customer/Supplier Ledgers | Sub-ledger integration | Forms | frmAcccountsJnLDisplay, frmAccountLedger | tblAccountTransactions, tblCustomerAccountLedger, tblVendorAccountLedgerwithDebitCredit |
| GL-07 | Bank/Cash Management | Bank reconciliation, cash books | Forms | frmShopCashTransactions, frmShopAccountingTransaction | tblCashBankClosing, tblChequeSetting |
| GL-08 | Post Dated Cheques | PDC tracking | Keys, Procs | - | sp_PostDatedCheques |
| GL-09 | Sales Tax / VAT | Multi-rate tax engine | CHM, Keys | Keys: IsEnablePriceIncludesVAT, SalesTax% | tblGlDefGLNotes, gl_acc_sales_tax_payable, gl_acc_sales_tax_deducted |
| GL-10 | Income Tax | TDS/withholding tax | Keys | gl_acc_income_tax_payable, gl_acc_income_tax_deducted | - |
| GL-11 | Freight/Loading/Other Expenses | Purchase expense tracking | Keys | gl_acc_freight_expense, gl_acc_loading_expense, gl_acc_other_expense | - |
| GL-12 | Auto Customer/Supplier GL Creation | On-the-fly account creation | Keys | Key: IsAutoCreateCusSuppinGL | - |
| GL-13 | Opening Balances | GL, Customer, Supplier, Cash/Bank | Procs | - | usp_AccOpeningBalance, usp_AccTrialOpeningBalance, usp_CashBankOpeningBalance |

### 1.7 Customer Loyalty & Membership
| Feature ID | Feature Name | Description | Source | Forms | Tables |
|------------|--------------|-------------|--------|-------|--------|
| LM-01 | Customer Types | Configurable membership tiers | CHM, Forms | frmDefMembershipTypes, frmCustomerType | tblDefMemberTypes, tblDefMembershipGroups |
| LM-02 | Membership Cards | Physical card generation/printing | Forms | frmMembershipCardPrinting, frmDefMembershipCard | tblDefMemberCardRenewal |
| LM-03 | Loyalty Points | Earn/redeem points (10 pts/unit, min 100 redeem) | Keys, Forms | Keys: PointsRedeemSystem, EarnPointUnitValue, RedemPointUnitValue, MinPointsToRedem | tblMemberNetPoints, tblMemberPointsDetail, tblMemberPointsEarnings, tblMemberPointsRedeemed |
| LM-04 | Birthday/Anniversary | Automated cards/letters | Forms | frmMemberChildrenBirthdayCards, frmMembershipLetters | spMembershipBirthdayCardsEnvelops, spMembershipLetters |
| LM-05 | Customer Blocking | Block/unblock customers | Forms | frmMemberAddressBlockage | - |
| LM-06 | Customer Feedback | Feedback collection | Forms | - | tblDefCustomerFeedback, sp_GetcustomerFeedbackData |
| LM-07 | Customer Sale Summary | Purchase history analysis | Forms | frmCustomerSaleSummary | spCustomerSaleSummary |
| LM-08 | Gift Cards | Gift card sale/redemption | Forms | - | tblGiftCardLedger, tblGiftCardRegions, tblGiftCardTender |
| LM-09 | Coupons/Discounts | Promotional coupons | Forms | - | tblCouponMaster, tblCouponDtl, tblCouponLineItemDtl, spDiscountCoupons |
| LM-10 | Loyalty Club Promotions | Threshold-based promotions | Forms | - | tblDefLoyaltyClubPromoPoints, tblDefLoyaltyClubThershold, spLoyaltyClubReceipts, spLoyaltyGiftCard |

### 1.8 Reporting & Analytics
| Feature ID | Feature Name | Description | Source | Forms | Tables/Views |
|------------|--------------|-------------|--------|-------|--------------|
| RP-01 | Crystal Reports Integration | 70+ pre-built Crystal Reports | CHM, Binaries | - | CrystalDecisions.* DLLs, Reports/ folder |
| RP-02 | SSRS Report Viewer | Microsoft ReportViewer integration | Binaries | - | Microsoft.ReportViewer.* DLLs |
| RP-03 | Custom Report Templates | User-defined report layouts | Forms | frmReportTemplateMain, frmReportTemplateDetail | tblReportTemplateMain, tblReportTemplateDetail |
| RP-04 | Scheduled Reports | Automated report generation/email | Forms | frmReportsSchedule | tblReportsSchedule |
| RP-05 | Report Alerts | Threshold-based alerting | Forms | frmDefReportAlerts | tblAlertsMaster, tblAlertsDetail, tblAlertMessages |
| RP-06 | Sales Reports (15+) | Shop, category, time, trend, tax, person-wise | CHM, Forms | 15+ forms | vwSales, vwShopSalesPosition, tblSalesReport, spSalesInvoiceNew |
| RP-07 | Stock Reports (15+) | In-transit, snapshot, audit, expiry, average cost | CHM, Forms | 15+ forms | vwStockIn, vwStockOut, SP_Stock, vwOpeningBalanceVendor |
| RP-08 | Movement Reports (10+) | Daily recon, day-wise, inter-transfer, article | CHM, Forms | 10+ forms | vwDailyActivityReport, vwShopDayWiseMovement, frmShopIntertransferReport |
| RP-09 | Purchase Reports (5+) | PO balance, GRN, in-transit | CHM, Forms | 5+ forms | vwPOReport, vwGrnReport, vwGrnDateWiseReport |
| RP-10 | Financial Reports (10+) | BS, PL, Cash Flow, Trail Balance, Ledgers | CHM, Forms | 10+ forms | vwGLBalanceSheet, vwGLProfitLoss, vwGLCashFlowForPeriod, vwGlTrailBalance |
| RP-11 | Customer Reports (5+) | Geographical, club, sales, receivables | CHM, Forms | 5+ forms | vwCustomerAccountLedger, spMemberInfoShopWise |
| RP-12 | Franchise Reports (2) | Sales, movement & account | CHM, Forms | 2 forms | frmAtsFranchiseDayWiseSalesReport, frmAtsFranchiseSalesReport |
| RP-13 | Product Reports (5+) | Price, margin, specs, expiry, price change | CHM, Forms | 5+ forms | frmProductAvgCostListing, frmRptPriceList, frmProductSpecificationReport |
| RP-14 | GMROI Analysis | Gross Margin Return on Investment | Forms | frmAtsGMROIReport | SPStockForGMROI |
| RP-15 | Graphical/ATS Reports | Charts, trends, dashboards | Forms | frmSalesTrendAnalysis, frmMonthlyShopSalesReport, frmWeeklyShopSalesReport, frmTimeWiseShopSalesReport | ATS = Analytical Trend System? |

### 1.9 Security & Administration
| Feature ID | Feature Name | Description | Source | Forms | Tables |
|------------|--------------|-------------|--------|-------|--------|
| SA-01 | User Management | User accounts, passwords | Forms | frmUser, frmDefSecurityUser | TblSecurityUser |
| SA-02 | Group/Role Management | Security groups with form/control rights | Forms | frmGroup, frmDefSecurityGroup | tblSecurityGroup |
| SA-03 | Form-Level Security | Per-form View/Save/Update/Delete/Print/Export | Forms | frmFormManagement, FrmGroupRights | tblSecurityForm, tblSecurityFormControl, tblSecurityFormRight |
| SA-04 | Group Shop Rights | Restrict groups to specific shops | Forms | frmGroupShopsRight, fromGroupShopsRights | tblSecurityGroupShops, tblSecurityGroupLineItems |
| SA-05 | Activity Logging | Audit trail | Forms | frmLog, frmLogViewer | tblActivityLog, tblGLActivityLog, tblEventLog |
| SA-06 | Password Policy | Change password, reset control | Forms | frmPasswordChang, frmChangePassword | Key: IsAllowResetPassword |
| SA-07 | Computer/Client Registration | License per client machine | Forms | frmComputerList, frmRegisterNewClient | tblComputerList, tblGLComputerList |
| SA-08 | Language/Translation | Multi-language UI support | Forms | frmLanguageTranslater | tblLanguageBasedControls, Key: SystemLanguage, InputLanguage |
| SA-09 | Data Replication (SSB) | SQL Service Broker sync HO↔Shops | Forms, Procs | frmReplication | usp_DSync_*, tblDataLog*, tblSyncTables, Key: ReplicationInterval |
| SA-10 | Database Backup | Scheduled/manual backup | Forms | frmDBBackup | Key: default_backup_location, BackupTime1/2/3 |

### 1.10 Manufacturing Module (tblmm*)
| Feature ID | Feature Name | Description | Source | Tables |
|------------|--------------|-------------|--------|--------|
| MF-01 | Work Orders | Production work order management | DB | tblmmWorkOrderMaster, tblmmWOSeqDetail, tblmmWOQtyDetail |
| MF-02 | Material Issues | Raw material issuance to production | DB | tblmmMaterialIssueMaster, tblmmMaterialIssueDetail, Sp_MaterialIssue |
| MF-03 | Material Returns | Return unused materials | DB | tblmmReturnMaterial, sp_mmrptMaterialReturn |
| MF-04 | Goods Transfer | Inter-process transfers | DB | tblmmGoodsTransfer, tblmmGoodsTransferDetail |
| MF-05 | Wastage Tracking | Production wastage by type | DB | tblmmGoodsWastage, tblmmDefWastageType |
| MF-06 | Cost Sheets | Product cost calculation | DB | tblmmCostSheet, Sp_ProductCostSheet, Sp_ProductCostSheetDetail |
| MF-07 | Operation Costs | Labor/overhead per operation | DB | tblmmOperationCost, Sp_ProductOperationCost |
| MF-08 | Department/Job Templates | Routing definitions | DB | tblmmDefDepartment, tblmmDefDepartmentJobs, tblmmDefJobTemplate |
| MF-09 | Operator Payables | Piece-rate worker payments | DB | tblmmOperatorPayables, tblmmOperatorPayablesDetail |
| MF-10 | Production Reports | Work order costing, plan cards | Procs | sp_mmrptWorkOrder, sp_mmrptWOPlanCard* |

### 1.11 Restaurant/Hospitality Module
| Feature ID | Feature Name | Description | Source | Tables |
|------------|--------------|-------------|--------|--------|
| RH-01 | Table Management | Restaurant table layout | DB | tblTables, tblTableGroups, tblTableReserved, tblTableReservedDetail |
| RH-02 | Kitchen Display (KDS) | Order routing to kitchen | DB | tblDefKDS, tblDefKitchens, tblDefKitchenItems |
| RH-03 | Order Types | Dine-in, takeaway, delivery | DB | tblDefOrderType |
| RH-04 | Restaurant Sales | Specialized sales flow | DB | tblSalesRestaurant, tblSalesRestaurantDetail, tblSalesRestaurantItemDetail |
| RH-05 | Home Delivery | Delivery management | DB | tblHomeDeliveryMaster, tblHomeDeliveryDetail, tblDefDeliveryMan |
| RH-06 | Campaigns | Promotional campaigns | DB | tblCampaignMembers, sp_SaleByCampaign |

### 1.12 Tourism/Travel Module
| Feature ID | Feature Name | Description | Source | Tables |
|------------|--------------|-------------|--------|--------|
| TR-01 | Tour Management | Tour packages, companies | DB | tblTourMaster, tblTourDetail, tblDefTourCompanies, tblDefTourGuides, tblDefTourLeaders, tblDefTourBusDrivers |
| TR-02 | Tour Commissions | Agent commission tracking | DB | tblDefTourCommissions |
| TR-03 | Tourism Sales | Specialized invoicing | DB | tblSales_RetalTourism |

### 1.13 Franchise/Multi-Entity
| Feature ID | Feature Name | Description | Source | Tables/Keys |
|------------|--------------|-------------|--------|-------------|
| FR-01 | Commission Sharing | % or attribute-based | Forms | tblDefShopCommissionSharing, tblDefShopCommissionSharingAttrBased |
| FR-02 | Expense Sharing | Shared cost allocation | Forms | tblDefShopExpenseSharing |
| FR-03 | Franchise Reports | Dedicated franchise analytics | Forms | frmAtsFranchiseDayWiseSalesReport, frmAtsFranchiseSalesReport |
| FR-04 | HO/Shop Replication | SSB-based data sync | Procs | usp_DSync_*, tblDataLog* |

### 1.14 Integrations & External Systems
| Feature ID | Feature Name | Description | Source | Details |
|------------|--------------|-------------|--------|---------|
| INT-01 | SAP Integration | Transaction export, master data sync | Procs, Tables | SPExportSAPTransactions, tblSAP*, 10+ export procedures |
| INT-02 | Web Store/E-Commerce | Bidirectional product/order sync | Procs, Tables | tblDataLogForWebStore, usp_DSync_*, usp_MaintainImportExportSession |
| INT-03 | POS Hardware (OPOS) | Cash drawer, customer display, scanner | Binaries, Keys | Microsoft.PointOfService, Keys: IsEnableCashDrawer, CashDrawerPort, DisplayUnitPort |
| INT-04 | RFID | Phychips reader integration | Binaries, Tables | Phychips.RCP, tblProductRFID, tblSaleRFID, tblGRNRFID |
| INT-05 | SMS Gateway | VisionOn, custom SMS | Binaries, Keys | VisionOn.Branded.SMS, SMSUtility, Keys: IsEnableMobileSMS, MobilePort |
| INT-06 | Email/SMTP | Automated emails | Keys | Keys: EMailFromAddress, Pop3Server, MailServerUser/Password/SSL |
| INT-07 | FTP Sync | File-based data exchange | Procs | ftpUpload, ftpDownload, ftpCreateDirectory, ftpMoveFile |
| INT-08 | FBR (Pakistan Tax) | Fiscal compliance reporting | Tables | tblFBRLog, tblFBRSales, tblFBRSalesLineItems, Sp_GST03_TaxReport |
| INT-09 | Finja/Sapphire | Loyalty points integration | Tables | tblFinjaSapphirePointsDetail, UspInsertFinjaSapphirePointsDetail |
| INT-10 | Barcode/QR Generation | Multiple symbologies | Binaries | Neodynamic.SDK.Barcode, MessagingToolkit.QRCode |
| INT-11 | Payment Gateway | Credit card terminals | Keys, Tables | tblConfigCreditCardMachine, tblCreditCardInfo |
| INT-12 | OneLoad | Mobile wallet integration | Forms, Tables | frmOneLoad, tblOneLoadDetails, spSalesInvoiceOneLoad |

---

## 2. CROSS-CUTTING FEATURES

### 2.1 Configuration System (RCMSKeys - 200+ Keys)
| Category | Key Count | Examples |
|----------|-----------|----------|
| Product/Inventory | ~40 | product_code_length, Is_Weighted_Price, Is_Editable_Price, Product_Batch_Expiry |
| Sales/POS | ~35 | Invoice_Caption, IsInvoiceHolding, IsShowSalePerson, EnablePrintInvoice, NoofInvoiceCopies |
| Discounts/Pricing | ~15 | FristSpecialDiscount (50%), SecondSpecialDiscount (40%), ThirdSpecialDiscount (30%) |
| Membership/Loyalty | ~10 | PointsRedeemSystem, EarnPointUnitValue (10), MinPointsToRedem (100) |
| STR/Inventory Transfer | ~10 | STR_Auto_Process, AllowNewSTRInAdjustment |
| Security/Licensing | ~15 | Shop_License, POS_License, Terminal_License, IsMultipleSession |
| Accounting/GL | ~15 | gl_acc_* (12 accounts), integrated_with_gl |
| Replication | ~5 | ReplicationInterval (1), Total Send Record Per Queue (5000) |
| Hardware/POS | ~10 | EnableTouchScreen, TouchScreenButton (20), DefultSaleUnit |
| Localization | ~5 | SystemLanguage (ENGL_US), DisplayDateFormat (dd/MMM/yyyy), IsRightToLeft |
| Vertical-Specific | ~20 | BusinessType, PetroleumProductLineItem, EnableWarehouseManagement |

### 2.2 Document Numbering & Year Codes
- DO Year Code (6), Invoice Year Code (0)
- Auto-numbering for: Invoices, POs, GRNs, Vouchers, STR, Cheques

### 2.3 Multi-Currency Support
- Currency rates table (tblCurrencyRates)
- Currency conversion factor (currencyConFeator key)
- Foreign currency POs/GRNs

### 2.4 Batch/Expiry Management
- Product_Batch_Expiry key
- Batch tracking in GRN/Sales
- Expiry reports (frmAtsGrdProductExpired)

### 2.5 Serialized Inventory
- tblSerializedInventory for high-value items
- RFID tag association

### 2.6 Offline/Disconnected Operation
- tblOfflinePosInfo, tblOfflineSync, tblOfflineTillSessions
- SP_OfflineTillSessions procedure

### 2.7 Advance Orders / Layby
- tblAdvanceOrder, tblAdvanceOrderDetail
- spAdvanceOrder procedures

---

## 3. VERTICAL-SPECIFIC FEATURES

| Vertical | Key Features | Config Keys | Special Tables |
|----------|--------------|-------------|----------------|
| **Garments/Apparel** | Sizes, Colors, Combinations, Cut pieces, Seasonal | ShowCutPieceDiscount, ProductSeasonFitness | tblDefProductSizes_old, tblProductSeasonFitness |
| **Footwear** | Size curves, Width fittings | - | Similar to garments |
| **Medicine/Pharmacy** | Batch, Expiry, Drug control, Schedule H | Product_Batch_Expiry, spControlDrug | tblBatchDetail |
| **General Retail** | Basic inventory, serial numbers | - | Core tables only |
| **Manufacturing** | Work orders, BOM, costing, routing | - | tblmm* (30+ tables) |
| **Restaurant** | Tables, KDS, delivery, order types | - | tblTables, tblDefKDS, tblHomeDelivery* |
| **Tourism** | Tours, guides, commissions, packages | - | tblTour*, tblDefTour* |
| **Franchise** | Commission, expense sharing, HO sync | replicated_shop_license | tblDefShopCommissionSharing* |

---

## 4. TECHNICAL FEATURES

### 4.1 Architecture Patterns
- **MDI Application** - Main form (MDIMain) with child forms
- **Module-Based** - DAL, Model, Utility separation
- **DataSet/DataTable** - Disconnected data architecture
- **XML Serialization** - Configuration and data exchange
- **Custom DAL** - Stored procedure wrappers, no ORM

### 4.2 UI/UX Patterns
- **Janus GridEX** - Advanced data grids with grouping, filtering, export
- **ComponentOne** - Specialized input controls (C1Input, TrueDBGrid)
- **Crystal Reports Viewer** - Embedded report preview/print
- **Toolbar Customization** - User-defined toolbars (frmToolbarCustomization)
- **Screen Customization** - tblDefScreenCustomization per user/role
- **Touch Screen Mode** - Large button interface (TouchScreenButton=20)

### 4.3 Data Management
- **Service Broker Replication** - Async HO↔Shop sync
- **Data Log** - Change capture for replication (tblDataLog*)
- **Conflict Prevention** - tblConflictPrevention for distributed edits
- **Audit Trail** - tblActivityLog, tblGLDMLLog, tblDeletionLog
- **Soft Deletes** - IsActive/Active flags vs hard deletes

### 4.4 Performance Features
- **Indexing Strategy** - Heavy non-clustered indexes on FK columns
- **Temp Tables** - Extensive use of #temp and ##global temp tables
- **Bulk Operations** - Spreadsheet/matrix entry for PO, GRN, Inventory
- **Pagination** - Grid virtual mode for large datasets

---

## 5. FEATURE GAPS / MISSING CAPABILITIES (vs Modern ERP)

| Missing Feature | Current Workaround | Priority |
|-----------------|-------------------|----------|
| Web/Mobile Access | None (WinForms only) | Critical |
| Cloud Deployment | On-premise only | Critical |
| REST API | ASMX Web Services only | High |
| Real-time Dashboards | Periodic reports only | High |
| Role-Based Access (RBAC) | Form/Control level only | Medium |
| Workflow Engine | Hard-coded business logic | Medium |
| Document Management | File system only | Medium |
| Advanced Analytics/BI | Crystal/SSRS static reports | Medium |
| Multi-Tenant | Single tenant per DB | Low (vertical-specific) |
| AI/ML Features | None | Future |
| IoT/Edge Integration | Basic POS hardware only | Future |
| Headless/API-First | Not designed for it | Architectural |

---

## 6. FEATURE MATRIX BY USER ROLE

| Feature Area | Cashier | Store Manager | Area Manager | HO Admin | Accountant | Purchase Officer | IT Admin |
|--------------|---------|---------------|--------------|----------|------------|------------------|----------|
| Sales/POS | ✅ Full | ✅ Full | ✅ View | ✅ View | ❌ | ❌ | ❌ |
| Customer Mgmt | ✅ Basic | ✅ Full | ✅ View | ✅ Full | ❌ | ❌ | ❌ |
| Inventory | ❌ | ✅ Full | ✅ Multi-shop | ✅ Full | ❌ | ✅ View | ❌ |
| Purchasing | ❌ | ✅ Create | ✅ Approve | ✅ Full | ❌ | ✅ Full | ❌ |
| Accounting/GL | ❌ | ❌ | ❌ | ✅ View | ✅ Full | ❌ | ❌ |
| Reports | ✅ Own | ✅ Shop | ✅ Region | ✅ All | ✅ Financial | ✅ Purchase | ❌ |
| Configuration | ❌ | ❌ | Limited | ✅ Full | Limited | Limited | ✅ Full |
| Security | ❌ | ❌ | ❌ | ✅ Full | ❌ | ❌ | ✅ Full |
| Replication | ❌ | ✅ Trigger | ✅ Monitor | ✅ Configure | ❌ | ❌ | ✅ Manage |
| Manufacturing | ❌ | ❌ | ❌ | ✅ View | ✅ Costing | ✅ Materials | ❌ |

---

*Generated from reverse engineering analysis on 2026-12-07*
*Total: 100+ distinct features across 14 functional modules*