# Super-Admin Backend Inventory

**Project:** POS Pro v6.1 Nulled — Super-Admin (Laravel backend)
**Path:** `Raw/POS Pro v6.1 Nulled1/Super-Admin`

## 1. Eloquent Models (`app/Models`)

51 models. Key ones:

| Model | Table | Key Fields / Relationships |
|---|---|---|
| User | users | business_id, branch_id, active_branch_id, name, role, email, phone, image, lang, visibility, provider, is_verified; belongsTo Business/Branch; hasOne Affiliate |
| Business | businesses | plan_subscribe_id, business_category_id, companyName, address, phoneNumber, pictureUrl, will_expire, subscriptionDate, remainingShopBalance, shopOpeningBalance, vat_name, vat_no, affiliator_id, email, status, meta; belongsTo PlanSubscribe/BusinessCategory |
| Plan | plans | status, duration, offerPrice, subscriptionName, subscriptionPrice, visibility, features, affiliate_commission, allow_multibranch, addon_domain_limit, subdomain_limit; hasMany PlanSubscribe |
| PlanSubscribe | plan_subscribes | price, notes, plan_id, duration, gateway_id, business_id, payment_status, allow_multibranch, addon_domain_limit, subdomain_limit |
| Gateway | gateways | name, mode, data, image, status, charge, platform, is_manual, namespace, accept_img, manual_data, currency_id, instructions, phone_required; belongsTo Currency |
| Currency | currencies | name, country_name, code, rate, symbol, position, status, is_default |
| Branch | branches | business_id, name, phone, email, is_main, address, description, status, branchOpeningBalance, branchRemainingBalance (soft deletes); hasMany users/sales/purchases |
| Party | parties | type, name, email, phone, due, image, status, address, branch_id, business_id, credit_limit, loyalty_points, wallet, opening_balance, billing_address, shipping_address, meta |
| Product | products | type, productName, business_id, unit_id, brand_id, vat_id, vat_type, vat_amount, profit_percent, category_id, productCode, productPicture, productDealerPrice, productPurchasePrice, productSalePrice, productWholeSalePrice, productStock, alert_qty, expire_date, size, meta, color, weight, capacity, productManufacturer, model_id, warehouse_id, product_type, rack_id, shelf_id, variation_ids, has_serial, warranty_guarantee_info; belongsTo Business/Unit/Brand/Category/Warehouse/Rack/Shelf/ProductModel/Vat |
| Category | categories | categoryName, business_id, variationCapacity/Color/Size/Type/Weight, icon, status |
| Brand | brands | (name, business_id, ...) |
| Unit | units | (unitName, ...) |
| Warehouse | warehouses | (name, business_id, ...) |
| Rack / Shelf | racks, shelves | warehouse_id, name, ... |
| Stock | stocks | business_id, product_id, branch_id, expire_date, productStock, profit_percent, productDealerPrice, productPurchasePrice, productSalePrice, productWholeSalePrice |
| Sale | sales | business_id, party_id, branch_id, user_id, discountAmount, discount_percent, discount_type, shipping_charge, dueAmount, isPaid, vat_amount, vat_percent, vat_id, paidAmount, lossProfit, totalAmount, paymentType, payment_type_id, invoiceNumber, saleDate, image, meta, rounding_option, rounding_amount, actual_total_amount, change_amount, type |
| SaleDetails | sale_details | sale_id, product_id, qty, price, discount, vat, ... |
| SaleReturn / SaleReturnDetails | sale_returns, sale_return_details | sale_id, ... |
| Purchase | purchases | user_id, party_id, business_id, branch_id, discountAmount, discount_percent, discount_type, shipping_charge, dueAmount, paidAmount, totalAmount, invoiceNumber, vat_id, vat_amount, vat_percent, isPaid, paymentType, payment_type_id, purchaseDate, change_amount |
| PurchaseDetails | purchase_details | purchase_id, product_id, ... |
| PurchaseReturn / PurchaseReturnDetails | purchase_returns, purchase_return_details | purchase_id, ... |
| Transfer / TransferProduct | transfers, transfer_products | business_id, from/to branch, product_id, qty |
| Variation | variations | (name, business_id, ...) |
| ProductModel | product_models | (name, ...) |
| ProductSetting | product_settings | (...) |
| ComboProduct | combo_products | product_id, ... |
| Vat | vats | (name, rate, ...) |
| Transaction | transactions | reference_id, platform, amount, type, ... |
| DueCollect | due_collects | party_id, sale/purchase reference, amount |
| Expense / ExpenseCategory | expenses, expense_categories | business_id, amount, date, category_id, ... |
| Income / IncomeCategory | incomes, income_categories | business_id, amount, date, category_id, ... |
| PaymentType | payment_types | (name, ...) |
| Option | options | key, value |
| Notification | notifications | (Laravel standard) |
| Banner | banners | title, image, status, ... |
| Blog / Comment | blogs, comments | title, content, author, ... |
| Feature | features | title, description, icon, ... |
| Testimonial | testimonials | name, quote, image, ... |
| Message | messages | name, email, message, ... |
| Language | languages | name, code, ... |
| PosAppInterface | pos_app_interfaces | (...) |
| CreditRange | credit_ranges | (...) |
| UserCurrency | user_currencies | user_id, currency_id |

## 2. Migrations

75 migration files under `database/migrations`. Tables created/modified (representative):

- plans, business_categories, businesses, currencies, gateways, plan_subscribes, users, password_reset_tokens, failed_jobs, personal_access_tokens, notifications, options, brands, categories, parties, expense_categories, expenses, units, products, purchases, purchase_details, sales, sale_details, banners, due_collects, permission tables, features, pos_app_interfaces, languages, testimonials, blogs, comments, messages, jobs, income_categories, incomes, sale_returns, sale_return_details, purchase_returns, purchase_return_details, user_currencies, vats, payment_types, product_settings, warehouses, transfers, transfer_products, variations, stocks, product_models, shelves, racks, rack_shelf, branches, transactions, combo_products.

Plus alter migrations: modify nullable/unique, add fields to users/categories/brands/products/sales/purchases/businesses/plans/multiple tables, update quantities column type, rounding columns, change_amount, new fields to multiple tables.

## 3. Controllers

**Admin (`app/Http/Controllers/Admin`):** DashboardController, AcnooWebSettingController, AcnooFeatureController, AcnooInterfaceController, AcnooTestimonialController, AcnooTermConditionController, AcnooMessageController, AcnooPrivacyPloicyController, AcnooBlogController, AcnooCommentController, UserController, AcnooBannerController, AcnooPlanController, AcnooBusinessController, AcnooBusinessCategoryController, ProfileController, SubscriptionReport, AcnooSubscriptionController, AcnooAffiliateController, AcnooWithdrawRequestController, AcnooAffiliateReportController, RoleController, PermissionController, AddonController, SettingController, SystemSettingController, AcnooSettingsManagerController, GatewayController, AcnooCurrencyController, NotificationController.

**Api (`app/Http/Controllers/Api`):** Auth/AuthController, Auth/AcnooForgotPasswordController, DefaultLangController, PartyController, AcnooUserController, UnitController, AcnooBrandController, AcnooCategoryController, AcnooProductController, StockController, BusinessController, BusinessCategoryController, PurchaseController, AcnooSaleController, AcnooReportController, SaleReturnController, PurchaseReturnController, AcnooInvoiceController, AcnooDueController, ExpenseCategoryController, AcnooExpenseController, AcnooIncomeCategoryController, AcnooIncomeController, AcnooBannerController, AcnooLanguageController, AcnooProfileController, AcnooSubscriptionsController, AcnooSubscribesController, AcnooCurrencyController, AcnooVatController, PaymentTypeController, ProducModelController, VariationController, RackController, ShelfController, BankController, BankTransactionController, CashController, ChequeController, ProductSettingsController, BulkUploadControler, BusinessInvoiceSettingController, BusinessCurrencySettingController, TransactionController, StatisticsController.

**Web (`app/Http/Controllers`):** WebController, BlogController, AboutController, AcnooBusinessController, PlanController, PaymentController, ContactController, DataDeletionController, TermServiceController, PolicyController.

## 4. Routes

- `routes/web.php` — public site: home, blogs, about, plans, business signup, data deletion, terms, privacy, contact, payments gateways, cache/migrate/update helpers, auth.
- `routes/admin.php` — `/admin` prefix, auth+admin middleware: dashboard, website settings, features, interfaces, testimonials, term-conditions, messages, privacy-policy, blogs, comments, users, banners, plans, business, business-categories, profiles, subscription reports/orders, affiliates/withdrawals/reports, roles/permissions, addons, settings, system-settings, gateways, manage-settings, currencies, notifications.
- `routes/api.php` — `/api/v1` prefix: auth (sign-in, sign-up, otp, password reset), then sanctum-protected CRUD for parties, users, units, brands, categories, products, stocks, business, purchase, sales, returns, invoices, dues, expenses, incomes, banners, lang, profile, plans, subscribes, currencies, vats, payment-types, product-models, variations, racks, shelfs, banks, bank-transactions, cashes, cheques, product-settings, bulk-uploads, transactions, reports, etc.

## 5. Config & Env

Config files: app, auth, broadcasting, cache, cors, database, dompdf, filesystems, hashing, installer, logging, mail, permission, phonepe, queue, report_fields, sanctum, services, session, sms, view.

Notable env keys (from services/sms/phonepe/mail): DB_*, APP_KEY, MAIL_*, SMS gateway credentials, PhonePe, payment gateway keys (PayPal, Stripe, etc.), SANCTUM, QUEUE_CONNECTION, CACHE_DRIVER, FILESYSTEM_DISK, AWS_*, REDIS_*.

## 6. Seeders

`database/seeders`: DatabaseSeeder, DemoSeeder, OptionTableSeeder, PermissionSeeder, UserSeeder, PlanSeeder, PlanSubscribeSeeder, BusinessCategorySeeder, BusinessSeeder, CurrencySeeder, GatewaySeeder, BrandSeeder, CategorySeeder, PartySeeder, ExpenseCategorySeeder, ExpenseSeeder, IncomeCategorySeeder, IncomeSeeder, UnitSeeder, ProductSeeder, PurchaseSeeder, SaleSeeder, PurchaseReturnSeeder, SaleReturnSeeder, ShelfSeeder, StockSeeder, VariationSeeder, VatSeeder, WarehouseSeeder, ProductSettingsSeeder, FeatureSeeder, InterfaceSeeder, LanguageSeeder, TestimonialSeeder, BlogSeeder, AdvertiseSeeder, AffiliateSeeder.

DemoSeeder likely seeds demo business/users/products/sales/purchases for trial.