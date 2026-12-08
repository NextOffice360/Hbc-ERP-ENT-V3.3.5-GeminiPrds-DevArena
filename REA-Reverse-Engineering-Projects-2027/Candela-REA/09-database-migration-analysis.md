# Candela RMS - Database Schema Migration Analysis Report

**Source Database**: `Candela_Legacy_Prod` (restored from `Candela_Backup2024_3_29_3_49_2withPRODUCTS.bak`)
**Target Database**: `Candela_Current_App` (restored from `CandelaGarments.bak`)
**Analysis Date**: 2026-12-07
**Status**: Analysis complete — ready for migration planning

---

## 1. Executive Summary

| Metric | Legacy Production | Current Application | Difference |
|--------|------------------|---------------------|------------|
| Total Tables | 491 | 542 | +51 |
| Views | 63 | 114 | +51 |
| Stored Procedures | ~250 | ~291 | +~41 |
| Tables Only in Legacy | 0 | — | 0 |
| Tables Only in Current | — | 51 | +51 |
| Columns Only in Legacy | — | 29 | Deprecated columns |
| Columns Only in Current | — | ~800+ | New columns |

**Key Finding**: No tables were removed between legacy and current. All legacy tables exist in current. The migration is purely **additive** (new tables, new columns) plus a few **data type changes** and **column renames**. This is the safest migration scenario — data preservation is straightforward.

---

## 2. New Tables in Current Schema (51 tables)

These tables represent new features/modules added to the application:

### New Functional Areas

| Category | Tables | Purpose |
|----------|--------|---------|
| **Restaurant/Hospitality** | tblDefKDS, tblDefKitchens, tblDefOrderType, tblSalesRestaurant, tblSalesRestaurantDetail, tblSalesRestaurantItemDetail, tblDefTableGroups | Kitchen Display System, restaurant order types, table management |
| **E-Commerce/Web Store** | tblOnlineProductAttributeMapping, tblSalesInvoices, tblEcommerceErrorLog, tblEconnectErrorLog | Online store integration, product attribute mapping |
| **Manufacturing** | tblMRPO, tblRPO, tblRPODetail | Material Requirements Planning, Purchase Orders |
| **Loyalty/Points** | tblBirthdayPointsLog, tblDefBirthdayPolicy, tblMemberPointsEarnings (extended), tblFinjaSapphirePointsDetail | Birthday loyalty, Finja Sapphire integration |
| **SMS/Communication** | tblGiftCardLedger (extended), tblIntegrationLog*, tblIntegrationErrorLog | SMS integration, gift card tracking |
| **Error Logging** | tblExceptionLogging, tblMaxisLog, tblMyDiscountFact, tblMyInvTable | Application exception and diagnostic logging |
| **Receipt Printing** | tblCustomReceiptDesigner | Custom receipt/template design |
| **Adjustments** | tblAdjustmentMaster, tblAdjustmentDetail | Inventory adjustments (restructured) |
| **Gift Cards** | tblRptGiftCards | Gift card reporting |

### All 51 New Tables (Complete List)

```
AdjustmentDetail, AdjustmentMaster, BirthdayPointsLog, CustomReceiptDesigner,
ExceptionLogging, LSAC, LSS1, LSS1D, MaxisLog, MyDiscountFact, MyInvTable,
tblDefAttributes, tblDefBirthdayPolicy, tblDefBuyingpurpose, tblDefKDS,
tblDefOrderType, tblDefTouchSubGroups, tblDiscountedPriceWithoutShop,
tblEcommerceErrorLog, tblEconnectErrorLog, tblFinjaSapphirePointsDetail,
tblIntegrationErrorLog, tblIntegrationLog, tblIntegrationLogSuccess,
tblMRPO, tblMultiRowData, tblOnlineProductAttributeMapping,
tblProductAttribute, tblProductAttributeValue, tblProductGroups,
tblProductHold, tblProductHoldDetail, tblRPO, tblRPODetail,
tblRptGiftCards, tblSales_Order, tblSalesDeletedLog, tblSalesHMS,
tblSalesInvoices, tblSalesLineItems_Order, tblSalesLineItemsHMS,
tblSalesLineItemsTemp, tblSalespersonCommissionSlab,
tblSalespersonCommissionSlabDetail, tblSalespersonPayments,
tblSalesRestaurant, tblSalesRestaurantDetail, tblSalesRestaurantItemDetail,
tblSalesTemp, tblSupplierVoucherPosted, tblZeroSlipLog
```

---

## 3. New Columns in Current Schema (~800+ columns)

New columns added across existing tables. Key categories:

### Critical New Columns (Application Functionality Depends On)

| Table | Column | Type | Notes |
|-------|--------|------|-------|
| tblSales | Cust_name | nvarchar(500) | Changed from varchar — Unicode support |
| tblSales | BuyingPurposeID | numeric(10,0) | New buying purpose tracking |
| tblSales | OrderTypeID | numeric(10,0) | Restaurant/order type |
| tblSales | FBRResponseCode | varchar(100) | Changed from int — FBR compliance |
| tblSalesLineItems | product_batch_no | nvarchar(500) | Changed from nvarchar(50) — batch tracking |
| tblSalesLineItems | IsRelatedItem | bit | Related item flag |
| tblSalesLineItems | RRP | numeric(12,4) | Recommended retail price |
| tblDefLineItems | sort_order | numeric(10,0) | Default 0 — ordering |
| tblDefLineItems | IsServiceLineItem | bit | Service item flag |
| tblComputerList | Sec_* (8 columns) | various | Printer/margin configuration |
| tblDefProducts | NotForDiscount | bit | Discount exclusion flag |
| tblDefProducts | OnlineProductId | numeric(18,0) | E-commerce sync |
| tblProductItem | OnlineProductId, OnlineVariantId | numeric(18,0) | E-commerce |
| tblProductItem | WholeSalePrice | numeric(18,4) | Wholesale pricing |
| tblDefShops | TaxInfo | nvarchar(500) | Tax information |
| tblPurchaseOrders | MRPOID, MRPOStatus | int/bit | Manufacturing PO |
| tblCustomerAccountLedger | Complete restructure | — | See below |

### Column Data Type Changes (Critical — Will Cause Application Errors)

| Table | Column | Legacy Type | Current Type | Impact |
|-------|--------|-------------|--------------|--------|
| tblSales | Cust_name | varchar(500) | nvarchar(500) | Unicode support needed |
| tblSales | FBRResponseCode | int(10,0) | varchar(100) | **MAJOR** — FBR response storage changed |
| tblSalesLineItems | product_batch_no | nvarchar(50) | nvarchar(500) | **MAJOR** — batch numbers longer |
| tblCustomerAccountLedger | Multiple columns | float/varchar | numeric/nvarchar | **MAJOR** — ledger restructured |
| tblCustomerAccountLedger | Balance | float | numeric(19,4) | Precision change |
| tblCustomerAccountLedger | debit_amount | float | numeric(19,4) | Precision change |
| tblCustomerAccountLedger | credit_amount | float | numeric(19,4) | Precision change |

### Columns Only in Legacy (Deprecated in Current)

| Table | Column | Type | Action |
|-------|--------|------|--------|
| tblCustomerAccountLedger | Balance | float | Removed — replaced by numeric |
| tblCustomerAccountLedger | debit_amount | float | Removed — replaced by numeric |
| tblCustomerAccountLedger | credit_amount | float | Removed — replaced by numeric |
| tblCustomerAccountLedger | description | varchar | Removed — replaced by nvarchar |
| tblCustomerAccountLedger | member_id | int | Removed — replaced by numeric |
| tblDefLineItems | sort_order | numeric | Removed — re-added with default |
| tblDefProductPrice | SyncDate | datetime | Removed — re-added NOT NULL |
| tblDiscountTemplateMain | LINE_ITEM | nvarchar | Removed — type changed |
| tblFBRSalesLineItems | product_batch_no | nvarchar(50) | Removed — replaced by nvarchar(500) |
| tblSales | Cust_name | varchar(500) | Removed — replaced by nvarchar |
| tblSales | FBRResponseCode | int | Removed — replaced by varchar |
| tblSalesLineItems | product_batch_no | nvarchar(50) | Removed — replaced by nvarchar(500) |
| tblWebstoreSale | CustomerNo | nvarchar(20) | Removed |

---

## 4. Schema Differences Causing Frontend Failures

### HIGH IMPACT — Will Cause Crashes/Errors

| Issue | Tables | Application Impact |
|-------|--------|-------------------|
| **FBRResponseCode type change** | tblSales | FBR tax compliance — app expects varchar, legacy has int |
| **product_batch_no length change** | tblSalesLineItems × 5 variants | Batch/serial number storage — truncation errors |
| **Cust_name type change** | tblSales | Customer name display — Unicode conversion needed |
| **tblCustomerAccountLedger restructure** | tblCustomerAccountLedger | Account ledger reports will crash |
| **tblSalesLineItems new NOT NULL columns** | tblSalesLineItems | PriceAfterDiscount, PriceForDiscount, etc. — INSERT will fail |
| **Missing new tables** | 51 new tables | Restaurant, E-commerce, Manufacturing features unavailable |

### MEDIUM IMPACT — Missing Features

| Issue | Tables | Application Impact |
|-------|--------|-------------------|
| tblDefKDS / tblDefKitchens | Kitchen display | Restaurant KDS feature unavailable |
| tblSalesRestaurant* | Restaurant sales | Restaurant POS unavailable |
| tblOnlineProductAttributeMapping | E-commerce sync | Web store integration unavailable |
| tblMRPO / tblRPO* | Manufacturing | MRP/PO features unavailable |
| tblBirthdayPointsLog / tblDefBirthdayPolicy | Loyalty | Birthday points unavailable |

---

## 5. Migration Plan

### Phase 1: Pre-Migration Safety (REQUIRED)

1. **Backup legacy database** before any changes
2. **Stop all application connections** to legacy database
3. **Validate row counts** on all 491 legacy tables
4. **Check for orphaned data** (no FK enforcement currently)

### Phase 2: Add New Tables (51 tables)

Create all new tables from current schema. **No data migration needed** — these are new feature tables.

### Phase 3: Add New Columns to Existing Tables

Add missing columns with appropriate defaults:

```sql
-- Example pattern for all new nullable columns
ALTER TABLE [dbo].[tblSales] 
ADD [BuyingPurposeID] numeric(10,0) NULL,
    [OrderTypeID] numeric(10,0) NULL,
    [Cust_name_new] nvarchar(500) NULL;  -- staged column
```

### Phase 4: Data Type Changes (CRITICAL ORDER)

**Order matters** — change dependent objects first:

1. **tblSales**: `FBRResponseCode` int → varchar(100)
2. **tblSales**: `Cust_name` varchar(500) → nvarchar(500)
3. **tblSalesLineItems**: `product_batch_no` nvarchar(50) → nvarchar(500)
4. **tblCustomerAccountLedger**: Complete column restructure (float → numeric, varchar → nvarchar)

### Phase 5: Data Migration for Restructured Tables

**tblCustomerAccountLedger** — complete restructure:

Legacy columns: `Balance`(float), `credit_amount`(float), `debit_amount`(float), `description`(varchar), `member_id`(int), `member_name`(varchar), `member_no`(int), `Payment_mode`(char), `Reference`(nvarchar), `voucher_type`(char)

Current columns: `Balance`(numeric), `Credit_amount`(numeric), `Debit_amount`(numeric), `Customer_Code`(varchar NOT NULL), `member_id`(numeric), `member_name`(nvarchar), `member_no`(numeric), `payment_mode`(varchar), `reference`(varchar), `Shop_id`(numeric NOT NULL), `TransactionStoreID`(numeric NOT NULL), `voucher_type`(varchar)

**Migration strategy**:
- Map float → numeric (CAST)
- Map varchar → nvarchar (CAST)
- Map int → numeric (CAST)
- Provide defaults for new NOT NULL columns (Shop_id, TransactionStoreID, Customer_Code)

### Phase 6: Views and Stored Procedures

- Drop and recreate all views (114 current vs 63 legacy)
- Update stored procedures referencing changed columns
- No data migration needed for views/procs

### Phase 7: Post-Migration Validation

- Row count comparison on all 491 legacy tables
- Spot-check data integrity
- Application smoke test

---

## 6. Safe SQL Migration Scripts

### Script 1: Backup Verification (Run First)

```sql
-- Run on legacy database BEFORE migration
SELECT 'tblDefProducts' as TableName, COUNT(*) as RowCount FROM tblDefProducts
UNION ALL SELECT 'tblSales', COUNT(*) FROM tblSales
UNION ALL SELECT 'tblSalesLineItems', COUNT(*) FROM tblSalesLineItems
UNION ALL SELECT 'tblDefShops', COUNT(*) FROM tblDefShops
UNION ALL SELECT 'tblMemberInfo', COUNT(*) FROM tblMemberInfo
UNION ALL SELECT 'tblPurchaseOrders', COUNT(*) FROM tblPurchaseOrders
UNION ALL SELECT 'tblSupplierInvoice', COUNT(*) FROM tblSupplierInvoice
ORDER BY TableName;
```

### Script 2: Add New Columns (Safe — Additive Only)

```sql
-- Use in legacy database to add missing columns
-- All new columns are NULLable to preserve existing data

ALTER TABLE [dbo].[tblSales] ADD 
    [BuyingPurposeID] numeric(10,0) NULL,
    [OrderTypeID] numeric(10,0) NULL,
    [Cust_name_new] nvarchar(500) NULL,
    [CityName] nvarchar(100) NULL,
    [Currency_denomination] numeric(18,4) NULL,
    [Currency_id] numeric(10,0) NULL,
    [CurrencyCode] nvarchar(50) NULL,
    [FBRResponseCode_new] varchar(100) NULL,
    [LPONumber] nvarchar(15) NULL,
    [MajentoId] nvarchar(100) NULL,
    [NTNNumber] nvarchar(18) NULL,
    [OriginalCurrencyPoints] numeric(18,4) NULL,
    [PrivilegedPerson] bit NULL,
    [RegisterName] nvarchar(250) NULL,
    [StoreCode] nvarchar(50) NULL,
    [TaxAccountName] nvarchar(200) NULL;

ALTER TABLE [dbo].[tblSalesLineItems] ADD 
    [IsRelatedItem] bit NULL,
    [RRP] numeric(12,4) NULL,
    [product_batch_no_new] nvarchar(500) NULL;

ALTER TABLE [dbo].[tblDefLineItems] ADD 
    [sort_order_new] numeric(10,0) NULL DEFAULT 0,
    [IsServiceLineItem] bit NULL;

ALTER TABLE [dbo].[tblComputerList] ADD 
    [Sec_BottomMargin] numeric(10,2) NULL,
    [Sec_InvoiceHeight] numeric(10,2) NULL,
    [Sec_InvoicePrinterName] varchar(100) NULL,
    [Sec_InvoiceType] varchar(100) NULL,
    [Sec_InvoiceWidth] numeric(10,2) NULL,
    [Sec_LeftMargin] numeric(10,2) NULL,
    [Sec_RightMargin] numeric(10,2) NULL,
    [Sec_TopMargin] numeric(10,2) NULL;

ALTER TABLE [dbo].[tblDefProducts] ADD 
    [NotForDiscount] bit NULL,
    [OnlineProductId] numeric(18,0) NULL;

ALTER TABLE [dbo].[tblProductItem] ADD 
    [OnlineProductId] numeric(18,0) NULL,
    [OnlineVariantId] numeric(18,0) NULL,
    [ShopifyInventoryItemId] numeric(18,0) NULL,
    [WholeSalePrice] numeric(18,4) NULL;

ALTER TABLE [dbo].[tblDefShops] ADD 
    [TaxInfo] nvarchar(500) NULL;

ALTER TABLE [dbo].[tblPurchaseOrders] ADD 
    [MRPOID] int NULL,
    [MRPOStatus] bit NULL;
```

### Script 3: Data Type Changes (CRITICAL — Run in Order)

```sql
-- STEP 1: tblSales — FBRResponseCode int → varchar(100)
-- First check for data that might be lost
SELECT DISTINCT FBRResponseCode FROM [dbo].[tblSales] WHERE FBRResponseCode IS NOT NULL;

-- Then alter
ALTER TABLE [dbo].[tblSales] ALTER COLUMN [FBRResponseCode] varchar(100) NULL;

-- STEP 2: tblSales — Cust_name varchar(500) → nvarchar(500)
ALTER TABLE [dbo].[tblSales] ALTER COLUMN [Cust_name] nvarchar(500) NULL;

-- STEP 3: tblSalesLineItems — product_batch_no nvarchar(50) → nvarchar(500)
ALTER TABLE [dbo].[tblSalesLineItems] ALTER COLUMN [product_batch_no] nvarchar(500) NULL;

-- Also update other SalesLineItems variants
ALTER TABLE [dbo].[tblSalesLineItemsHistory] ALTER COLUMN [product_batch_no] nvarchar(500) NULL;
ALTER TABLE [dbo].[tblSalesLineItemsHolding] ALTER COLUMN [product_batch_no] nvarchar(500) NULL;
ALTER TABLE [dbo].[tblSalesLineItemsNPTill] ALTER COLUMN [product_batch_no] nvarchar(500) NULL;
ALTER TABLE [dbo].[tblSalesLineItemsTemp] ALTER COLUMN [product_batch_no] nvarchar(500) NULL;
ALTER TABLE [dbo].[tblSalesLineItemsAdvanceOrders] ALTER COLUMN [product_batch_no] nvarchar(500) NULL;
ALTER TABLE [dbo].[tblFBRSalesLineItems] ALTER COLUMN [product_batch_no] nvarchar(500) NULL;
```

### Script 4: tblCustomerAccountLedger Restructure

```sql
-- This table is completely restructured — migrate data carefully
-- Legacy: Balance(float), credit_amount(float), debit_amount(float), description(varchar),
--         member_id(int), member_name(varchar), member_no(int), Payment_mode(char),
--         Reference(nvarchar), voucher_type(char)
-- Current: Balance(numeric), Credit_amount(numeric), Debit_amount(numeric),
--          Customer_Code(varchar NOT NULL), description(nvarchar), member_id(numeric),
--          member_name(nvarchar), member_no(numeric), payment_mode(varchar),
--          reference(varchar), Shop_id(numeric NOT NULL), TransactionStoreID(numeric NOT NULL),
--          voucher_type(varchar)

-- Step 1: Add new columns
ALTER TABLE [dbo].[tblCustomerAccountLedger] ADD
    [Customer_Code] varchar(13) NULL,
    [member_name_new] nvarchar(500) NULL,
    [member_id_new] numeric(10,0) NULL,
    [member_no_new] numeric(10,0) NULL,
    [payment_mode_new] varchar(25) NULL,
    [reference_new] varchar(30) NULL,
    [Shop_id] numeric(10,0) NULL DEFAULT 1,
    [TransactionStoreID] numeric(10,0) NULL DEFAULT 1,
    [voucher_type_new] varchar(8) NULL,
    [Balance_new] numeric(19,4) NULL,
    [Credit_amount_new] numeric(19,4) NULL,
    [Debit_amount_new] numeric(19,4) NULL;

-- Step 2: Migrate data
UPDATE [dbo].[tblCustomerAccountLedger]
SET 
    [Balance_new] = CAST([Balance] AS numeric(19,4)),
    [Credit_amount_new] = CAST([credit_amount] AS numeric(19,4)),
    [Debit_amount_new] = CAST([debit_amount] AS numeric(19,4)),
    [description] = CAST([description] AS nvarchar(250)),
    [member_id_new] = CAST([member_id] AS numeric(10,0)),
    [member_name_new] = CAST([member_name] AS nvarchar(500)),
    [member_no_new] = CAST([member_no] AS numeric(10,0)),
    [payment_mode_new] = CAST([Payment_mode] AS varchar(25)),
    [reference_new] = CAST([Reference] AS varchar(30)),
    [voucher_type_new] = CAST([voucher_type] AS varchar(8));

-- Step 3: Drop old columns and rename new ones (after validation)
-- ALTER TABLE [dbo].[tblCustomerAccountLedger] DROP COLUMN Balance, credit_amount, debit_amount, ...
-- ALTER TABLE [dbo].[tblCustomerAccountLedger] ALTER COLUMN Balance_new NOT NULL; etc.
```

### Script 5: Create New Tables

All 51 new tables should be created using `SELECT INTO` from current database or by scripting their CREATE TABLE from current schema:

```sql
-- Example: Get CREATE TABLE for a new table
SELECT OBJECT_DEFINITION(OBJECT_ID('[dbo].[tblDefKDS]')) FROM Candela_Current_App.sys.objects;

-- Create empty new tables (no data to migrate)
-- Then run application to populate seed data
```

### Script 6: Validation Queries (Run After Migration)

```sql
-- Row count comparison
SELECT 'tblDefProducts' as TableName, COUNT(*) as RowCount FROM [dbo].[tblDefProducts]
UNION ALL SELECT 'tblSales', COUNT(*) FROM [dbo].[tblSales]
UNION ALL SELECT 'tblSalesLineItems', COUNT(*) FROM [dbo].[tblSalesLineItems]
UNION ALL SELECT 'tblDefShops', COUNT(*) FROM [dbo].[tblDefShops]
UNION ALL SELECT 'tblMemberInfo', COUNT(*) FROM [dbo].[tblMemberInfo]
ORDER BY TableName;

-- Check for NULLs in columns that should be NOT NULL
SELECT COUNT(*) as NullCount FROM [dbo].[tblSales] WHERE [sale_id] IS NULL;
SELECT COUNT(*) as NullCount FROM [dbo].[tblSalesLineItems] WHERE [sale_line_item_id] IS NULL;

-- Verify FBR data
SELECT TOP 10 [sale_id], [FBRResponseCode] FROM [dbo].[tblSales] WHERE [FBRResponseCode] IS NOT NULL;

-- Verify batch numbers
SELECT TOP 10 [sale_line_item_id], [product_batch_no] FROM [dbo].[tblSalesLineItems] WHERE [product_batch_no] IS NOT NULL;
```

---

## 7. Risk Assessment

| Risk | Severity | Likelihood | Mitigation |
|------|----------|------------|------------|
| Data loss during column type change | Critical | Medium | Backup before changes, validate after |
| Application crash due to missing new tables | High | High | Create all 51 new tables before app start |
| INSERT failure due to new NOT NULL columns | High | Medium | Add new columns as NULLable first, then populate |
| tblCustomerAccountLedger data loss | Critical | High | Staged migration with validation before dropping old columns |
| Foreign key violations | Medium | Low | No FK constraints exist — low risk |
| Stored procedure failures | Medium | High | Recreate all procs from current schema |

---

## 8. Step-by-Step Execution Instructions

1. **Stop the application** and all database connections
2. **Full backup** of `Candela_Legacy_Prod` database
3. **Run Script 2** (add new nullable columns) — safe, no data impact
4. **Run Script 3** (data type changes) — validate data before each ALTER
5. **Run Script 4** (ledger restructure) — validate row counts before/after
6. **Create new tables** (Script 5 pattern) from current schema
7. **Recreate views and stored procedures** from current database
8. **Run Script 6** (validation queries)
9. **Start application** and test critical workflows (Sales, Inventory, GL, POS)

---

## 9. Remaining Manual Actions for You

| Action | Description |
|--------|-------------|
| Backup legacy database | Full .bak before any migration |
| Stop application connections | Prevent writes during migration |
| Review new NOT NULL defaults | Decide default values for Shop_id, TransactionStoreID, Customer_Code |
| Validate ledger data | Spot-check tblCustomerAccountLedger after migration |
| Test application | Verify Sales, POS, GL, Inventory workflows |
| Contact LumenSoft | For any custom stored procedure updates needed |

---

*Generated from database schema comparison on 2026-12-07. All findings based on direct INFORMATION_SCHEMA queries against both restored databases.*