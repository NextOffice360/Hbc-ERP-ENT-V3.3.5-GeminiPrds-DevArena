# Candela RMS - Database ERD & Schema Documentation

## Overview
Database schema analysis from restored CandelaBlank database (SQL Server 2019 upgraded from 2008 R2).
- **542 Tables** (518 user tables + 24 system)
- **59 Views**
- **291 Stored Procedures/Functions**
- **26 Foreign Keys** (sparse - mostly in manufacturing module)
- **Heavy use of non-clustered indexes** on FK-like columns

---

## 1. CORE ENTITY RELATIONSHIP DIAGRAM

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              CORE RETAIL ERD                                        │
└─────────────────────────────────────────────────────────────────────────────────────┘

┌──────────────┐       ┌──────────────┐       ┌──────────────────┐
│ tblDefShops  │       │ tblDefProducts│      │  tblMemberInfo   │
│              │       │              │      │                  │
│ PK shop_id   │       │ PK product_id│      │  PK member_id    │
│ shop_code    │       │ line_item_id │      │  shop_id ───────┐│
│ shop_name    │       │ item_name    │      │  City_Area_ID  ││
│ city_id ─────┼──┐    │ Product_code │      │  city_ID     │││
│ gl_acc_*     │  │    │ Product_number│     │  gl_acc_member │││
└──────┬───────┘  │    │ Average_cost │      └──────┬─────────┘││
       │          │    │ supplier_id  │             │          ││
       │          │    │ category_id  │             │          ││
       │          │    └──────┬───────┘             │          ││
       │          │           │                     │          ││
       │          │           ▼                     │          ││
       │          │    ┌──────────────┐             │          ││
       │          │    │ tblDefCategory│            │          ││
       │          │    │              │             │          ││
       │          │    │ PK category_id│            │          ││
       │          │    └──────┬───────┘             │          ││
       │          │           │                     │          ││
       │          │           ▼                     │          ││
       │          │    ┌──────────────┐             │          ││
       │          │    │tblDefSubCategory           │          ││
       │          │    │              │             │          ││
       │          │    │ PK subcategory_id│         │          ││
       │          │    │ category_id  │             │          ││
       │          │    └──────────────┘             │          ││
       │          │                                 │          ││
       │          │    ┌──────────────┐             │          ││
       │          │    │tblDefProductGroups        │          ││
       │          │    │              │             │          ││
       │          │    │ PK Product_group_id       │          ││
       │          │    └──────────────┘             │          ││
       │          │                                 │          ││
       │          │    ┌──────────────┐             │          ││
       └──────────┼───►│tblShopProductInventory    │          ││
                  │    │              │             │          ││
                  │    │ PK shop_id   │             │          ││
                  │    │ PK product_id│             │          ││
                  │    │ qty, min, max│             │          ││
                  │    └──────────────┘             │          ││
                  │                                 │          ││
                  │    ┌──────────────┐             │          ││
                  └───►│   tblSales   │             │          ││
                       │              │             │          ││
                       │ PK sale_id   │             │          ││
                       │ shop_id ─────┘             │          ││
                       │ member_id ─────────────────┘          │
                       │ invoice_no                       │
                       │ sale_date                        │
                       │ pos_code                         │
                       │ employee_id                      │
                       │ isCreditSale                     │
                       └────────┬─────────────────────────┘
                                │
                                ▼
                       ┌──────────────────┐
                       │tblSalesLineItems │
                       │                  │
                       │ PK sale_line_item│
                       │ sale_id ─────────┘
                       │ shop_id ─────────┘
                       │ Product_Item_ID  │
                       │ qty, Unit_price  │
                       │ avg_Cost         │
                       │ discount amounts │
                       │ is_return_item   │
                       └──────────────────┘

┌──────────────────┐       ┌──────────────────┐
│  tblDefSuppliers │       │  tblPurchaseOrders│
│                  │       │                  │
│ PK supplier_id   │       │ PK po_id         │
│ gl_acc_supplier  │       │ shop_id ─────────┘
└────────┬─────────┘       │ supplier_id ─────┘
         │                │ UserType         │
         │                └────────┬─────────┘
         │                         │
         │                         ▼
         │                ┌──────────────────┐
         │                │tblPurchaseOrder  │
         │                │Detail            │
         │                │                  │
         │                │ PK po_detail_id  │
         │                │ po_id ───────────┘
         │                │ Product_Item_ID  │
         │                │ qty, rate        │
         └───────────────►│                  │
                          └──────────────────┘
                                 │
                                 ▼
                       ┌──────────────────┐
                       │  tblSupplierInvoice│
                       │     (GRN)         │
                       │                  │
                       │ PK supplier_invoice_id│
                       │ supplier_id ──────┘
                       │ po_id ────────────┘
                       │ shop_id ──────────┘
                       │ bill_no, bill_date│
                       │ due_date          │
                       │ payment_mode      │
                       │ adj_amount        │
                       │ sales_tax%        │
                       └────────┬─────────┘
                                │
                                ▼
                       ┌──────────────────┐
                       │tblSupplierInvoice│
                       │Detail            │
                       │                  │
                       │ PK si_detail_id  │
                       │ supplier_invoice_│
                       │ Product_Item_ID  │
                       │ qty, rate, disc  │
                       └──────────────────┘
```

---

## 2. INVENTORY & STOCK TRANSFER (STR)

```
┌─────────────────────────────────────────────────────────────────┐
│                    STOCK TRANSFER (STR)                         │
└─────────────────────────────────────────────────────────────────┘

┌──────────────┐       ┌──────────────┐       ┌──────────────┐
│ tblStrMaster │       │  tblStrItems │       │ tblStrChain  │
│              │       │              │       │              │
│ PK str_id    │◄──────│ PK str_item_id│      │ PK chain_id  │
│ str_no       │       │ str_id ──────┘      │ str_id ──────┘
│ source_shop  │       │ Product_Item_ID     │ from_shop_id │
│ dest_shop    │       │ qty_dispatched      │ to_shop_id   │
│ status       │       │ qty_received        │ sequence_no  │
│ str_date     │       │ avg_cost            │              │
│ str_mode     │       │ status              └──────────────┘
│ template_id  │
└──────┬───────┘
       │
       ▼
┌──────────────────────────┐
│  STR Template            │
│  tblDefStrTemplate       │
│  tblDefStrTemplateDetails│
└──────────────────────────┘
```

**STR Status Flow:**
```
Draft → Dispatched → In-Transit → Received → Closed
  │         │            │           │
  │         │            │           └─► Stock In (dest)
  │         │            └─────────────► Stock Out (source)
  │         └──────────────────────────► In-Transit (tblShopProductInventory)
  └────────────────────────────────────► Reservation
```

---

## 3. GENERAL LEDGER (4-Level COA)

```
┌─────────────────────────────────────────────────────────────────┐
│                    CHART OF ACCOUNTS                            │
└─────────────────────────────────────────────────────────────────┘

┌──────────────┐       ┌──────────────────┐       ┌────────────────────┐
│tblGlCOAMain  │       │ tblGlCOAMainSub  │       │ tblGlCOAMainSubSub │
│              │       │                  │       │                    │
│ PK coa_main_ │       │ PK coa_main_sub  │       │ PK coa_main_sub_sub│
│    id        │◄──────│ coa_main_id ─────┘       │ coa_main_sub_id ───┘
│ main_code    │       │ sub_code           │       │ sub_sub_code     │
│ main_name    │       │ sub_name           │       │ sub_sub_name     │
│ main_type    │       │ sub_type           │       │ sub_sub_type     │
│ (Asset,      │       │                   │       │                  │
│  Liability,  │       │                   │       │                  │
│  Equity,     │       │                   │       │                  │
│  Income,     │       │                   │       │                  │
│  Expense)    │       │                   │       │                  │
└──────────────┘       └──────────────────┘       └────────┬───────────┘
                                                           │
                                                           ▼
                                               ┌────────────────────────┐
                                               │tblGlCOAMainSubSubDetail│
                                               │                        │
                                               │ PK coa_main_sub_sub_  │
                                               │    detail_id          │
                                               │ coa_main_sub_sub_id ──┘
                                               │ detail_code           │
                                               │ detail_name           │
                                               │ is_control_account    │
                                               └────────────────────────┘
```

**GL Voucher Flow:**
```
┌──────────────┐       ┌──────────────────┐
│tblGlVoucher  │       │tblGlVoucherDetail│
│              │       │                  │
│ PK voucher_id│◄──────│ PK voucher_detail│
│ voucher_type │       │ voucher_id ──────┘
│ voucher_no   │       │ coa_detail_id ───┐
│ voucher_date │       │ debit_amount     │ │
│ narration    │       │ credit_amount    │ │
│ status       │       │ cost_center_id ──┼──► tblGlDefGLCostCenter
│ posted_by    │       │ cheque_no/date   │ │
└──────────────┘       └──────────────────┘ │
                                             │
                                    ┌────────▼────────┐
                                    │tblGlDefVoucherType│
                                    │                  │
                                    │ PK voucher_type_id│
                                    │ type_name        │
                                    │ prefix           │
                                    │ numbering_method │
                                    └──────────────────┘
```

---

## 4. KEY TABLE SCHEMAS (Representative)

### 4.1 tblDefProducts (346 columns - Core Product Master)

| Column Category | Key Columns |
|-----------------|-------------|
| **Identity** | product_id (PK, numeric), Product_number (unique, nvarchar 50), Product_code (nvarchar 50) |
| **Classification** | line_item_id, category_id, subcategory_id, Product_group_id, calendar_season_id |
| **Attributes** | Gender (nvarchar 50), product_life_type, Value_addition_by_ID, Acquire_type, Manufacture_type, Purchase_type, Packaging_code_id, Age_groups_id |
| **Pricing** | Average_cost, Price (retail), Sales_Tax_Purchase, Sales_Tax_Sales, User_price (bit), Floating_price (bit) |
| **Inventory** | number_of_pieces, Default_Size, Default_Color, Active (bit), Block_negative_sale (bit) |
| **Supplier** | supplier_id, Opening_stock_supplier (bit) |
| **Barcodes** | Barcode, Alternate_barcodes (via tbldefProductAlternateBarcode) |
| **Assembly** | Is_Assembly (bit), Assembly_SupplierID |
| **Tax/VAT** | VAT_Included_In_Price (bit), VAT_Percentage |
| **Discounts** | Discount_Eligible (bit), Special_Discount_Tier |
| **Dates** | Creation_Date, Last_Modified_Date |
| **Integration** | External_Ref_ID, SAP_Product_Code, Web_Store_Sync_Flag |
| **Vertical-Specific** | Batch_Expiry (medicine), Style_Number (garments), Drug_Schedule (pharmacy) |

**Indexes (19 non-clustered + 1 clustered PK + 2 unique):**
- PK: product_id (clustered)
- UC: Product_code + Product_number (unique)
- NC: line_item_id, category_id, Gender, product_life_type, Product_code, Product_number, calendar_season_id, supplier_id, Value_addition_by_ID, Product_group_id, Acquire_type, Manufacture_type, Purchase_type, Packaging_code_id, Age_groups_id, subcategory_id, number_of_pieces

### 4.2 tblSales (Sales Header)

| Column | Type | Notes |
|--------|------|-------|
| sale_id | numeric | PK (clustered, composite with shop_id, invoice_no) |
| shop_id | numeric | FK to tblDefShops, PK component |
| invoice_no | nvarchar | PK component, unique per shop |
| member_id | numeric | FK to tblMemberInfo (nullable) |
| sale_date | datetime | Indexed |
| pos_code | nvarchar | Indexed |
| employee_id | numeric | Sales person |
| isCreditSale | bit | |
| isMixSale | bit | Cash + Credit |
| memberShopID | numeric | Member's home shop |
| TableId | numeric | Restaurant table |
| DepartmentId | numeric | Department |
| external_ref_id | nvarchar | Web store order ref (indexed) |
| TourID, TouristID | numeric | Tourism module |

### 4.3 tblSalesLineItems (Sales Detail)

| Column | Type | Notes |
|--------|------|-------|
| sale_line_item_id | numeric | PK (clustered, composite with shop_id, sale_id) |
| sale_id | numeric | FK to tblSales, PK component |
| shop_id | numeric | PK component |
| Product_Item_ID | numeric | FK to tblProductItem (not direct to tblDefProducts) |
| qty | numeric | Negative for returns |
| Unit_price | numeric | Sale price |
| avg_Cost | numeric | Cost at time of sale |
| product_discount_amount | numeric | |
| mem_discount_amount | numeric | Member discount |
| product_adj_Discount | numeric | Adjustment discount |
| product_mkt_Discount | numeric | Marketing discount |
| is_return_item | bit | Return flag |
| discount_ID | numeric | Applied discount scheme |
| employee_id | numeric | Sales person for line |
| VendorId | numeric | Consignment vendor |

### 4.4 tblShopProductInventory (Real-time Stock per Shop)

| Column | Type | Notes |
|--------|------|-------|
| shop_id | numeric | PK component |
| product_id | numeric | PK component |
| qty | numeric | Current qty |
| min_level | numeric | Reorder min |
| max_level | numeric | Reorder max |
| blocked_qty | numeric | Reserved/blocked |
| in_transit_qty | numeric | STR in-transit |
| last_updated | datetime | |

### 4.5 tblMemberInfo (Customer Master)

| Column | Type | Notes |
|--------|------|-------|
| member_id | numeric | PK (clustered, composite with shop_id) |
| shop_id | numeric | PK component (home shop) |
| member_code | nvarchar | Unique code |
| member_name | nvarchar | |
| member_type_id | numeric | FK to tblDefMemberTypes |
| city_ID, City_Area_ID | numeric | Geography |
| gl_acc_member | numeric | GL control account |
| credit_limit | numeric | |
| is_credit_customer | bit | |
| Active | bit | |
| Card_No | nvarchar | Membership card |
| Points_Balance | numeric | Loyalty points |
| Email, Mobile | nvarchar | Contact |
| Birthday, Anniversary | datetime | Marketing |

---

## 5. VIEWS (59 Total - Key Analytical Views)

| View | Purpose | Base Tables |
|------|---------|-------------|
| vwSales | Sales with product/customer denormalized | tblSales, tblSalesLineItems, tblDefProducts, tblMemberInfo |
| vwShopSalesPosition | Daily sales dashboard per shop | tblSales, tblSalesLineItems |
| vwStockIn / vwStockOut | Inventory movement consolidation | tblSalesLineItems, tblStrItems, tblSupplierInvoiceDetail, tblProductionInventory |
| vwRate | Current product rates | tblDefProductPrice, tblDefProductPriceShopBased, tblDefProductPriceCustomerBased |
| vwCustomerAccountLedger | AR aging | tblMemberInfo, tblMemberReceipts, tblGLCustomer_Receipts |
| vwvendorLedger | AP aging | tblDefSuppliers, tblSupplierPayments, tblGLSupplier_Payments |
| vwGLBalanceSheet / vwGLProfitLoss | Financial statements | tblGlCOAMain*, tblGlVoucherDetail |
| vwGLCashFlowForPeriod | Cash flow | tblGlVoucherDetail, tblCashBankClosing |
| vwGlTrailBalance | Trial balance | tblGlVoucherDetail |
| vwGrnReport / vwGrnDateWiseReport | GRN analytics | tblSupplierInvoice, tblSupplierInvoiceDetail |
| vwPOReport | PO tracking | tblPurchaseOrders, tblPurchaseOrderDetail |
| vwPosCash / vwPosCashFlowMaster | POS cash management | tblPosCashFlowReport, tblPOSCashManagement |
| vwStrNew | STR status | tblStrMaster, tblStrItems |
| vwPurchaseInvoice | Purchase analytics | tblSupplierInvoice, tblSupplierInvoiceDetail |
| vwDailyActivityReport | Daily operations | Multiple |
| vwShopDayWiseMovement | Stock movement | Multiple |

---

## 6. STORED PROCEDURES (291 Total - Key Categories)

### 6.1 Core Business Logic Procedures

| Procedure | Purpose | Called From |
|-----------|---------|-------------|
| spSalesInvoiceNew | Complete sale processing (stock, GL, AR) | frmSalesAndReturns |
| spBillInvoiceNew | Billing invoice | - |
| spPurchase_GRN | GRN processing (stock, GL, AP) | frmSuppPurchaseAndReturn |
| spPurchaseOrder | PO creation | frmPurchaseOrderNew |
| SP_Stock / SP_Stock_for_GRN | Stock calculation (multiple variants) | Reports, STR, Audit |
| SP_DailyReconciliation | End-of-day reconciliation | Daily close |
| PrcCalculateMemberNetPoints | Loyalty points calc | Nightly job / sale |
| spCustomerSaleSummary | Customer analytics | frmCustomerSaleSummary |
| spMemberInfoShopWise | Member directory | Reports |
| sp_LoadPayments / sp_LoadReceipts | AR/AP loading | - |

### 6.2 Reporting Procedures (Parameterized)

| Procedure | Report | Parameters |
|-----------|--------|------------|
| sp_Rpt_AgedPayable / Receivable | Ageing | @AsOnDate, @ShopID |
| SP_Stock | Stock position | @ShopID, @ProductID, @AsOnDate |
| SP_Stock_for_GRN | GRN stock | @ShopID, @GRNID |
| SP_Stock_for_PhysicalAudit | Audit stock | @ShopID, @AuditID |
| spSalesInvoiceNewCustomerOrder | Customer order invoice | @OrderID |
| spSalesInvoiceOneLoad | OneLoad wallet sale | @SaleID |
| spPOSCashDetail / spPOSCashManagment | POS cash | @ShopID, @Date |
| Sp_ProductCostSheet | Manufacturing cost | @ProductID |
| sp_mmWOOperations | Work order ops | @WOID |

### 6.3 Replication / Sync Procedures (SSB)

| Procedure | Direction | Purpose |
|-----------|-----------|---------|
| usp_DSync_PrepareDataForShop | HO → Shop | Capture changes |
| usp_DSync_ExecuteDataAtShop | HO → Shop | Apply at shop |
| usp_DSync_PrepareDataForHO | Shop → HO | Capture changes |
| usp_DSync_ExecuteDataAtHO | Shop → HO | Apply at HO |
| usp_DSync_SyncProcess | Orchestrator | Manage sync cycle |
| SP_SSB_UpdateStatusAtHO/Shop | Monitor | Queue status |

### 6.4 Utility Functions

| Function | Purpose |
|----------|---------|
| fn_Split / ufnSplit | String splitting (CSV to table) |
| CsvToInt | CSV string to int table |
| GetFormID / GetFormID_LangScript | Form security resolution |
| GetGLAccountName | GL account name lookup |
| fnGetSalesOtherIncome | Other income calculation |
| GetCancelSaleRight / GetSaleRight | Permission checks |

---

## 7. FOREIGN KEY RELATIONSHIPS (Only 26 Defined)

| Child Table | Parent Table | Columns | Notes |
|-------------|--------------|---------|-------|
| tblDefTouchGroupProduct | tblDefTouchSubGroups | TouchSubGroup_ID | Touch screen |
| tblDetailTemplate | tblTemplate | P_Id | Label templates |
| tblmmDefDepartmentJobs | tblDefLineItems | LineItem_ID | Manufacturing |
| tblmmDefDepartmentJobs | tblmmDefDepartment | Department_ID | Manufacturing |
| tblmmDefJobTemplateDetail | tblmmDefDepartment | Department_ID | Manufacturing |
| tblmmDefJobTemplateDetail | tblmmDefDepartmentJobs | DeptJob_ID | Manufacturing |
| tblmmDefJobTemplateDetail | tblmmDefJobTemplate | JobTemplate_ID | Manufacturing |
| tblmmDefUserDeptRightsDetail | tblmmDefUserDeptRights | UserDeptRights_ID | Manufacturing |
| tblmmGoodsTransfer | tblmmWorkOrderMaster | WO_ID | Manufacturing |
| tblmmGoodsTransferDetail | tblDefCombinitions | Combination_ID | Manufacturing |
| tblmmGoodsTransferDetail | tblDefSizes | Size_ID | Manufacturing |
| tblmmGoodsTransferDetail | tblmmGoodsTransfer | GT_ID | Manufacturing |
| tblmmGoodsTransferDetail | tblProductItem | Product_Item_ID | Manufacturing |
| tblmmGoodsWastage | tblDefCombinitions | Combination_ID | Manufacturing |
| tblmmGoodsWastage | tblDefSizes | Size_ID | Manufacturing |
| tblmmGoodsWastage | tblmmDefWastageType | WastageType_ID | Manufacturing |
| tblmmGoodsWastage | tblmmGoodsTransfer | GT_ID | Manufacturing |
| tblmmGoodsWastage | tblProductItem | Product_Item_ID | Manufacturing |
| tblmmMaterialCost | tblmmCostSheet | CostSheet_ID | Manufacturing |
| tblmmMaterialCost | tblmmDefDepartment | Department_ID | Manufacturing |
| tblmmOperationCost | tblmmCostSheet | CostSheet_ID | Manufacturing |
| tblmmOperationCost | tblmmDefDepartment | Department_ID | Manufacturing |
| tblmmOperationCost | tblmmDefDepartmentJobs | DeptJob_ID | Manufacturing |
| tblmmOperatorPayablesDetail | tblmmOperatorPayables | OperatorPayable_ID | Manufacturing |
| tblStrItemAdjustment | tblStrItems | StrItem_ID | STR adjustment |
| tblStrItems | tblStrs | Str_ID | STR legacy |

**Critical Observation:** Only 26 FKs across 542 tables. Core retail tables (tblDefProducts, tblSales, tblSalesLineItems, tblPurchaseOrders, tblDefShops, tblDefSuppliers, tblMemberInfo) have **ZERO** foreign keys enforced at database level. Referential integrity is maintained entirely in application code (DAL).

---

## 8. INDEXING STRATEGY

### 8.1 Clustered Indexes (Primary Keys)
- Most tables: Single-column numeric ID (product_id, sale_id, shop_id, etc.)
- Composite PKs: tblSales (sale_id, shop_id, invoice_no), tblSalesLineItems (sale_line_item_id, shop_id, sale_id), tblMemberInfo (member_id, shop_id), tblPurchaseOrders (po_id, shop_id, UserType)

### 8.2 Non-Clustered Indexes (Heavy Usage)
Pattern: Individual column indexes on every "FK-like" column
- tblDefProducts: 19 NC indexes (one per classification column)
- tblSales: 13 NC indexes (member_id, sale_date, pos_code, employee_id, etc.)
- tblSalesLineItems: 15+ NC indexes (Product_Item_ID, shop_id, sale_id, discount_ID, etc.)
- tblPurchaseOrders: 1 NC index (supplier_id)
- tblDefShops: 9 NC indexes (shop_group_id, city_id, gl_acc_*)

### 8.3 Unique Constraints
- tblDefProducts: UC_tbldefProducts_Code_Number (Product_code, Product_number)
- tblDefShops: uc_UniqueShopCode (shop_code), uc_UniqueShopName (shop_name)
- tblMemberInfo: Implicit on member_code per shop

---

## 9. CONFIGURATION / METADATA TABLES

| Table | Purpose | Row Count (Blank) |
|-------|---------|-------------------|
| tblRCMSConfiguration | System settings (key-value) | ~200 |
| tblRCMSKeyDetails | Key metadata (descriptions) | ~200 |
| tblSecurityForm | Form registry | 210 |
| tblSecurityFormControl | Control permissions | 757 |
| tblSecurityFormRight | Group-Form-Control rights | Variable |
| tblSecurityGroup | Roles | Variable |
| TblSecurityUser | Users | Variable |
| tblSecurityGroupShops | Group-Shop access | Variable |
| tblSecurityGroupLineItems | Group-LineItem access | Variable |
| tblListOfConfigurationTables | Config table registry | ~50 |
| tblListOfReplicatedTables | Replication table list | ~100 |
| tblTableGroups | Table grouping for sync | Variable |

---

## 10. VERTICAL-SPECIFIC TABLE GROUPS

### 10.1 Manufacturing (tblmm* - 30+ tables)
| Table Group | Tables |
|-------------|--------|
| Work Orders | tblmmWorkOrderMaster, tblmmWOSeqDetail, tblmmWOQtyDetail, tblmmWOQtyDetailCopy |
| Materials | tblmmMaterialIssueMaster, tblmmMaterialIssueDetail, tblmmMaterialReturnDetail, tblmmReturnMaterial |
| Costing | tblmmCostSheet, tblmmMaterialCost, tblmmOperationCost, tblmmWOCost, tblmmWOMaterialCost |
| Routing | tblmmDefDepartment, tblmmDefDepartmentJobs, tblmmDefJobTemplate, tblmmDefSeqTemplate* |
| Production | tblmmGoodsTransfer, tblmmGoodsTransferDetail, tblmmGoodsWastage, tblmmDefWastageType |
| Payroll | tblmmOperatorPayables, tblmmOperatorPayablesDetail, tblmmDefOperators |

### 10.2 Restaurant (tbl*Restaurant* + tblTable*)
| Table | Purpose |
|-------|---------|
| tblTables, tblTableGroups, tblTableReserved, tblTableReservedDetail | Table management |
| tblDefKDS, tblDefKitchens, tblDefKitchenItems | Kitchen Display System |
| tblSalesRestaurant, tblSalesRestaurantDetail, tblSalesRestaurantItemDetail | Restaurant sales |
| tblHomeDeliveryMaster, tblHomeDeliveryDetail, tblDefDeliveryMan | Delivery |
| tblDefOrderType | Order types |

### 10.3 Tourism (tblTour* + tblDefTour*)
| Table | Purpose |
|-------|---------|
| tblTourMaster, tblTourDetail | Tour packages |
| tblDefTourCompanies, tblDefTourGuides, tblDefTourLeaders, tblDefTourBusDrivers | Resources |
| tblDefTourCommissions | Commissions |
| tblSales_RetalTourism | Tourism sales |

### 10.4 Pharmacy/Medicine
| Table | Purpose |
|-------|---------|
| tblBatchDetail | Batch/expiry tracking |
| spControlDrug | Drug schedule enforcement |

### 10.5 Franchise
| Table | Purpose |
|-------|---------|
| tblDefShopCommissionSharing, tblDefShopCommissionSharingAttrBased | Commission rules |
| tblDefShopExpenseSharing | Expense sharing |
| Franchise reports | I-01, I-02 |

---

## 11. DATA QUALITY / INTEGRITY CONCERNS

| Issue | Impact | Tables Affected |
|-------|--------|-----------------|
| **No FK enforcement** | Orphaned records, referential integrity in app only | All core tables |
| **Composite PKs with shop_id** | Sharding pattern, but no partition alignment | tblSales, tblSalesLineItems, tblMemberInfo, tblPurchaseOrders |
| **Numeric IDs vs Identity** | Manual ID management (GetFormID, SP_GetID) | All tables |
| **Soft deletes (Active bit)** | Query complexity, index bloat | Most master tables |
| **Wide tables** | tblDefProducts: 346 columns - performance, maintenance | tblDefProducts |
| **Duplicate/legacy tables** | _old suffix tables still exist | tblDefProductCombinitions_old, tblDefProductSizes_old |
| **Temp table proliferation** | 50+ tblTemp*, tmp* tables | Various |
| **Replication metadata** | Complex SSB setup, conflict tables | tblDataLog*, tblSyncTables, tblConflictPrevention |
| **Vertical tables in shared DB** | Schema pollution, upgrade risk | Manufacturing, Restaurant, Tourism |

---

## 12. SCHEMA EVOLUTION EVIDENCE

| Pattern | Evidence |
|---------|----------|
| **Renaming** | formNameNew in SecurityForms.xml (frmDefShops → frmDefShop) |
| **Versioning** | Schema_Version key (6033), Database version upgrade 611→904 |
| **Vertical branching** | Separate .bak files per vertical, but shared schema |
| **Feature flags** | 200+ RCMSKeys control schema behavior |
| **Gradual migration** | _old tables retained, new tables added alongside |

---

## 13. RECOMMENDED ERD FOR MODERNIZATION

### 13.1 Core Retail (Normalized)
```
Shop (1) ──< ShopInventory >── (1) Product
    │                              │
    │                              ├──< ProductPrice (Shop/Customer based)
    │                              ├──< ProductAttribute (EAV for variables 1-5)
    │                              ├──< ProductBarcode
    │                              ├──< ProductAssembly (self-ref, parent-child)
    │                              └──< ProductCategory (hierarchy)
    │
    ├──< Sale (1) ──< SaleLineItem
    │                    │
    │                    ├── Product (ref)
    │                    ├── Discount (ref)
    │                    └── Tax (ref)
    │
    ├──< PurchaseOrder ──< POLineItem
    │        │
    │        └──< GRN (ref PO) ──< GRNLineItem
    │
    ├──< STR (1) ──< STRLineItem
    │        │
    │        ├── SourceShop (ref)
    │        └── DestShop (ref)
    │
    ├──< Customer (Member)
    │        ├──< CustomerPoints
    │        ├──< CustomerAddress
    │        └──< CustomerCommunication
    │
    └──< GLAccount (4-level hierarchy)
             └──< GLVoucher ──< GLVoucherLine
```

### 13.2 Vertical Extensions (Separate Schemas/Modules)
```
Manufacturing Schema:
  WorkOrder ──< WOOperation ──< WOMaterial
  CostSheet ──< CostComponent
  Routing ──< Operation

Restaurant Schema:
  Table ──< TableReservation
  KitchenDisplay ──< KitchenOrder
  Delivery ──< DeliveryRoute

Tourism Schema:
  Tour ──< TourItinerary ──< TourResource
  Commission ──< CommissionRule
```

---

*Generated from database schema analysis on 2026-12-07*
*Source: Restored CandelaBlank database (SQL Server 2019)*