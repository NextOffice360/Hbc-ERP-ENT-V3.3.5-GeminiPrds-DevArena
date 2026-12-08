# Candela RMS - API Specification (OpenAPI 3.0)

## Overview

This document defines the REST API specification for the modernized Candela RMS platform, derived from the reverse-engineered ASMX web services, stored procedures, and business logic analysis.

**Base URL**: `https://api.candela-rms.com/v1`
**Authentication**: OAuth 2.0 / JWT Bearer Token
**Content-Type**: `application/json`
**Version**: 1.0.0

---

## Authentication

### OAuth 2.0 Flows

| Flow | Use Case |
|------|----------|
| **Authorization Code** | Web applications (Admin Portal, Web POS) |
| **Client Credentials** | Server-to-server (SAP, Web Store, Background Jobs) |
| **Device Code** | KIOSK, Mobile App (Limited Input) |
| **Refresh Token** | Long-lived sessions |

### Token Endpoint

```
POST /oauth/token
Content-Type: application/x-www-form-urlencoded

grant_type=client_credentials&client_id={id}&client_secret={secret}&scope=sales inventory purchasing gl crm
```

### Scopes

| Scope | Description |
|-------|-------------|
| `sales:read` | Read sales, invoices, returns |
| `sales:write` | Create sales, returns, holds |
| `inventory:read` | Read stock levels, movements |
| `inventory:write` | Adjust stock, STR, audit |
| `purchasing:read` | Read POs, GRNs, suppliers |
| `purchasing:write` | Create PO, GRN, payments |
| `gl:read` | Read GL, financial reports |
| `gl:write` | Post vouchers, period close |
| `crm:read` | Read customers, loyalty |
| `crm:write` | Enroll, points, communications |
| `admin:read` | Read users, roles, config |
| `admin:write` | Manage users, roles, config |

---

## Core Endpoints

### 1. Products & Catalog

#### Get Products
```
GET /products
Query Parameters:
  - page (int, default: 1)
  - limit (int, default: 50, max: 200)
  - search (string) - search code, name, barcode
  - category_id (int)
  - subcategory_id (int)
  - line_item_id (int)
  - shop_id (int) - for shop-specific pricing
  - active_only (bool, default: true)
  - sort (string, enum: name, code, price, stock)
  - order (string, enum: asc, desc)
```

**Response 200**:
```json
{
  "data": [
    {
      "id": 12345,
      "code": "PRD-001",
      "name": "Product Name",
      "barcode": "1234567890123",
      "line_item_id": 10,
      "category_id": 5,
      "subcategory_id": 12,
      "product_group_id": 3,
      "season_id": 2,
      "supplier_id": 8,
      "average_cost": 125.50,
      "retail_price": 250.00,
      "sale_tax": 17.00,
      "purchase_tax": 17.00,
      "unit": "PCS",
      "weight": 0.500,
      "active": true,
      "user_price": false,
      "floating_price": false,
      "variables": {
        "variable_1": "Age Group Value",
        "variable_2": "Life Type Value",
        "variable_3": "Packaging Value",
        "variable_4": "Gender Value",
        "variable_5": "Quality Value"
      },
      "sizes": ["S", "M", "L", "XL"],
      "colors": ["Red", "Blue", "Black"],
      "shop_prices": [
        {"shop_id": 1, "price": 250.00, "cost": 125.50},
        {"shop_id": 2, "price": 260.00, "cost": 130.00}
      ],
      "customer_prices": [
        {"customer_type_id": 1, "price": 240.00}
      ],
      "created_at": "2024-01-15T10:30:00Z",
      "updated_at": "2024-11-20T14:45:00Z"
    }
  ],
  "pagination": {
    "page": 1,
    "limit": 50,
    "total": 1250,
    "pages": 25
  }
}
```

#### Get Product by ID
```
GET /products/{id}
```

#### Create Product
```
POST /products
{
  "code": "PRD-001",
  "name": "New Product",
  "line_item_id": 10,
  "category_id": 5,
  "subcategory_id": 12,
  "product_group_id": 3,
  "season_id": 2,
  "supplier_id": 8,
  "average_cost": 125.50,
  "retail_price": 250.00,
  "sale_tax": 17.00,
  "purchase_tax": 17.00,
  "unit": "PCS",
  "weight": 0.500,
  "variables": {
    "variable_1": "Adult",
    "variable_2": "Seasonal",
    "variable_3": "Box",
    "variable_4": "Unisex",
    "variable_5": "Premium"
  },
  "sizes": ["S", "M", "L", "XL"],
  "colors": ["Red", "Blue", "Black"],
  "shop_prices": [
    {"shop_id": 1, "price": 250.00, "cost": 125.50}
  ],
  "customer_prices": [
    {"customer_type_id": 1, "price": 240.00}
  ]
}
```

#### Update Product
```
PUT /products/{id}
```

#### Get Product Stock (Multi-Shop)
```
GET /products/{id}/stock
Query Parameters:
  - shop_id (int, optional) - filter by shop
```

**Response**:
```json
{
  "product_id": 12345,
  "total_stock": 1250,
  "shops": [
    {
      "shop_id": 1,
      "shop_name": "Main Store",
      "qty": 500,
      "min_level": 50,
      "max_level": 1000,
      "reserved": 10,
      "in_transit": 50,
      "available": 440
    },
    {
      "shop_id": 2,
      "shop_name": "Branch A",
      "qty": 750,
      "min_level": 30,
      "max_level": 800,
      "reserved": 5,
      "in_transit": 0,
      "available": 745
    }
  ]
}
```

#### Get Product Prices (Multi-Shop/Customer)
```
GET /products/{id}/prices
Query Parameters:
  - shop_id (int)
  - customer_type_id (int)
```

---

### 2. Sales & POS

#### Create Sale
```
POST /sales
{
  "shop_id": 1,
  "member_id": 12345,
  "employee_id": 101,
  "payment_mode": "CASH", // CASH, CREDIT, CARD, MIXED
  "items": [
    {
      "product_id": 12345,
      "product_code": "PRD-001",
      "qty": 2,
      "unit_price": 250.00,
      "discount": 0,
      "tax_code_id": 1,
      "employee_id": 101
    }
  ],
  "payments": [
    {"mode": "CASH", "amount": 500.00, "reference": "Cash"}
  ],
  "hold": false,
  "hold_id": null,
  "discount": {
    "invoice_discount": 0,
    "adjustment_discount": 0,
    "special_discount": 0
  },
  "customer_discount": 0,
  "notes": "Walk-in sale"
}
```

**Response 201**:
```json
{
  "sale_id": 98765,
  "invoice_no": "INV-2024-001234",
  "sale_date": "2024-12-08T14:30:00Z",
  "shop_id": 1,
  "member_id": 12345,
  "employee_id": 101,
  "subtotal": 500.00,
  "discount": 0,
  "tax": 85.00,
  "total": 585.00,
  "payment_mode": "CASH",
  "payments": [
    {"mode": "CASH", "amount": 600.00, "change": 15.00}
  ],
  "items": [
    {
      "line_id": 555,
      "product_id": 12345,
      "product_code": "PRD-001",
      "qty": 2,
      "unit_price": 250.00,
      "discount": 0,
      "tax": 85.00,
      "line_total": 585.00
    }
  ],
  "points_earned": 50,
  "voucher_id": 5001
}
```

#### Get Sales
```
GET /sales
Query Parameters:
  - page, limit
  - shop_id
  - member_id
  - employee_id
  - date_from, date_to
  - payment_mode
  - is_credit_sale
  - is_voided
  - min_amount, max_amount
```

#### Get Sale by ID
```
GET /sales/{id}
```

#### Process Return
```
POST /sales/{id}/return
{
  "items": [
    {
      "line_id": 555,
      "qty": 1,
      "reason": "Defective",
      "condition": "Damaged"
    }
  ],
  "refund_mode": "ORIGINAL", // ORIGINAL, CASH, CREDIT
  "notes": "Customer returned defective item"
}
```

#### Hold/Recall Invoice
```
POST /sales/hold
{
  "sale_id": 98765,
  "action": "HOLD" // HOLD, RECALL
}
```

#### POS Cash Closing
```
POST /pos/closing
{
  "shop_id": 1,
  "closing_date": "2024-12-08",
  "cash_count": 15000.00,
  "card_count": 25000.00,
  "credit_count": 5000.00,
  "cheque_count": 0.00,
  "opening_cash": 10000.00,
  "notes": "Normal closing"
}
```

---

### 3. Inventory & Stock Transfer

#### Get Stock Levels
```
GET /inventory/stock
Query Parameters:
  - shop_id (required)
  - product_id (optional)
  - category_id (optional)
  - low_stock_only (bool)
  - page, limit
```

#### Adjust Stock
```
POST /inventory/adjust
{
  "shop_id": 1,
  "product_id": 12345,
  "qty_change": 10, // positive or negative
  "reason": "Physical Audit Adjustment",
  "reference": "AUDIT-2024-001",
  "employee_id": 101
}
```

#### Create STR (Stock Transfer)
```
POST /inventory/str
{
  "source_shop_id": 1,
  "dest_shop_id": 2,
  "mode": "ONE_TO_ONE", // ONE_TO_ONE, ONE_TO_MANY, MANY_TO_ONE, SEASON_END
  "str_date": "2024-12-08",
  "items": [
    {
      "product_id": 12345,
      "qty": 10,
      "cost_price": 125.50
    }
  ],
  "template_id": null,
  "auto_process": false,
  "notes": "Seasonal stock transfer"
}
```

#### Process STR (Dispatch/Receive)
```
POST /str/{id}/dispatch
{
  "items": [
    {"str_item_id": 1001, "dispatch_qty": 10}
  ]
}

POST /str/{id}/receive
{
  "items": [
    {"str_item_id": 1001, "receive_qty": 10}
  ]
}
```

#### Physical Audit
```
POST /inventory/audit
{
  "shop_id": 1,
  "audit_date": "2024-12-08",
  "scope": "FULL", // FULL, CATEGORY, LOCATION
  "employee_id": 101,
  "items": [
    {"product_id": 12345, "counted_qty": 95, "system_qty": 100}
  ]
}

POST /audit/{id}/implement
POST /audit/{id}/reverse
```

---

### 4. Purchasing

#### Create Purchase Order
```
POST /purchase-orders
{
  "shop_id": 1,
  "supplier_id": 8,
  "po_date": "2024-12-08",
  "delivery_date": "2024-12-15",
  "payment_terms": "NET30",
  "items": [
    {
      "product_id": 12345,
      "qty": 50,
      "unit_price": 125.50,
      "discount": 0
    }
  ],
  "notes": "Seasonal restock"
}
```

#### Process GRN
```
POST /grn
{
  "shop_id": 1,
  "supplier_id": 8,
  "po_id": 1001,
  "bill_no": "BILL-123",
  "bill_date": "2024-12-08",
  "due_date": "2025-01-07",
  "payment_mode": "CREDIT",
  "items": [
    {
      "product_id": 12345,
      "qty": 50,
      "unit_price": 125.50,
      "batch_no": "BATCH-001",
      "expiry_date": "2025-12-31"
    }
  ],
  "freight_expense": 500.00,
  "loading_expense": 200.00,
  "other_expense": 100.00,
  "adj_amount": 0,
  "sales_tax_pct": 17.00
}
```

#### Supplier Payment
```
POST /suppliers/{id}/payment
{
  "shop_id": 1,
  "amount": 50000.00,
  "payment_mode": "CHEQUE",
  "cheque_no": "CHQ-001",
  "cheque_date": "2024-12-08",
  "bank_name": "Bank ABC",
  "reference": "GRN payment"
}
```

---

### 5. General Ledger

#### Get Chart of Accounts
```
GET /gl/coa
Query Parameters:
  - level (int, 1-4)
  - parent_id (optional)
  - type (ASSET, LIABILITY, EQUITY, INCOME, EXPENSE)
```

#### Create Voucher
```
POST /gl/vouchers
{
  "voucher_type_id": 1,
  "voucher_date": "2024-12-08",
  "narration": "Monthly rent payment",
  "cost_center_id": 5,
  "lines": [
    {"coa_detail_id": 120, "debit": 50000.00, "credit": 0, "narration": "Rent expense"},
    {"coa_detail_id": 85, "debit": 0, "credit": 50000.00, "narration": "Bank payment"}
  ]
}
```

#### Financial Reports
```
GET /gl/reports/balance-sheet
Query Parameters:
  - as_of_date, financial_year_id, shop_id, format (json, pdf, excel)

GET /gl/reports/profit-loss
Query Parameters:
  - from_date, to_date, financial_year_id, shop_id, format

GET /gl/reports/cash-flow
Query Parameters:
  - from_date, to_date, shop_id, format

GET /gl/reports/trial-balance
Query Parameters:
  - as_of_date, financial_year_id, shop_id, format

GET /gl/reports/ageing-payable
Query Parameters:
  - as_of_date, shop_id

GET /gl/reports/ageing-receivable
Query Parameters:
  - as_of_date, shop_id
```

#### Period Close
```
POST /gl/period-close
{
  "financial_year_id": 10,
  "period": 12
}
```

---

### 6. CRM & Loyalty

#### Enroll Member
```
POST /members
{
  "shop_id": 1,
  "member_type_id": 1,
  "member_name": "John Doe",
  "mobile": "03001234567",
  "email": "john@example.com",
  "address": "123 Main St",
  "city_id": 5,
  "city_area_id": 12,
  "member_type_id": 1,
  "credit_limit": 50000,
  "is_credit_customer": false,
  "birthday": "1990-05-15",
  "anniversary": "2015-06-20"
}
```

#### Loyalty Points
```
POST /members/{id}/points/earn
{
  "sale_id": 98765,
  "points": 50,
  "description": "Sale points"
}

POST /members/{id}/points/redeem
{
  "sale_id": 98765,
  "points": 100,
  "description": "Points redemption"
}

GET /members/{id}/points/balance
```

#### Communications
```
POST /members/communications
{
  "type": "SMS", // SMS, EMAIL, LETTER
  "recipients": [12345, 12346],
  "template_id": 5,
  "subject": "Birthday Offer!",
  "content": "Dear {member_name}, enjoy 20% off...",
  "scheduled_at": "2024-12-08T09:00:00Z"
}
```

---

### 7. Reporting

```
GET /reports/{report_code}
Query Parameters:
  - shop_id
  - date_from, date_to
  - format (json, pdf, excel, csv)
  - parameters (JSON)

Report Codes:
  - SALES_SHOP_DAILY
  - SALES_CATEGORY
  - SALES_TREND
  - SALES_PERSON
  - STOCK_SNAPSHOT
  - STOCK_AUDIT
  - STOCK_EXPIRY
  - MOVEMENT_DAILY
  - MOVEMENT_ARTICLE
  - PURCHASE_PO_BALANCE
  - PURCHASE_GRN
  - GL_BALANCE_SHEET
  - GL_PROFIT_LOSS
  - GL_CASH_FLOW
  - GL_TRIAL_BALANCE
  - CUSTOMER_LEDGER
  - SUPPLIER_LEDGER
  - AGEING_PAYABLE
  - AGEING_RECEIVABLE
  - CUSTOMER_GEOGRAPHICAL
  - CUSTOMER_SALES
  - PRODUCT_PRICE_MARGIN
  - PRODUCT_EXPIRY
  - FRANCHISE_SALES
  - FRANCHISE_MOVEMENT
```

---

### 8. Integration Endpoints

#### Web Store Sync
```
POST /integration/webstore/products/sync
POST /integration/webstore/orders/pull
POST /integration/webstore/inventory/push
```

#### SAP Integration
```
POST /integration/sap/export/sales
POST /integration/sap/export/grn
POST /integration/sap/export/inventory
POST /integration/sap/import/master-data
```

#### FBR (Pakistan Tax)
```
POST /integration/fbr/invoice/submit
GET /integration/fbr/invoice/status/{invoice_id}
POST /integration/fbr/gstr/return
```

---

## Error Responses

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Validation failed",
    "details": [
      {"field": "email", "message": "Invalid email format"},
      {"field": "retail_price", "message": "Must be greater than 0"}
    ]
  }
}
```

### Error Codes

| Code | HTTP Status | Description |
|------|-------------|-------------|
| `VALIDATION_ERROR` | 400 | Request validation failed |
| `UNAUTHORIZED` | 401 | Invalid/expired token |
| `FORBIDDEN` | 403 | Insufficient permissions |
| `NOT_FOUND` | 404 | Resource not found |
| `CONFLICT` | 409 | Resource conflict |
| `RATE_LIMITED` | 429 | Too many requests |
| `SERVER_ERROR` | 500 | Internal server error |
| `SERVICE_UNAVAILABLE` | 503 | Maintenance mode |

---

## Rate Limits

| Tier | Requests/Minute | Burst |
|------|-----------------|-------|
| Free | 60 | 10 |
| Standard | 300 | 50 |
| Enterprise | 1000 | 200 |

---

## Webhooks

```
POST /webhooks/register
{
  "url": "https://your-app.com/webhook",
  "events": [
    "sale.created",
    "sale.returned",
    "inventory.low_stock",
    "member.enrolled",
    "purchase_order.created",
    "grn.posted",
    "gl.voucher.posted",
    "member.points_changed"
  ],
  "secret": "webhook_secret_key"
}
```

### Webhook Payload
```json
{
  "event": "sale.created",
  "timestamp": "2024-12-08T14:30:00Z",
  "data": {
    "sale_id": 98765,
    "invoice_no": "INV-2024-001234",
    "total": 585.00
  }
}
```

---

## SDKs & Libraries

| Language | Package | Install |
|----------|---------|---------|
| JavaScript/TypeScript | `@candela-rms/sdk` | `npm install @candela-rms/sdk` |
| Python | `candela-rms-sdk` | `pip install candela-rms-sdk` |
| C#/.NET | `CandelaRms.Sdk` | `dotnet add package CandelaRms.Sdk` |
| Java | `candela-rms-sdk` | Maven/Gradle |
| PHP | `candela/rms-sdk` | `composer require candela/rms-sdk` |

---

*Generated from reverse engineering analysis on 2026-12-08*
*Based on ASMX web services, stored procedures, and business logic analysis*