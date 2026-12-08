# POS Pro v6.1 - Flutter Frontend Inventory

## Project Info
- **Package:** mobile_pos (POSPro)
- **Version:** 1.0.13+14
- **SDK:** Dart >=3.0.0 <4.0.0
- **Total Dart files in lib/:** ~591 (excluding generated intl messages)

## lib/ Directory Structure

| Directory | Files | Purpose |
|---|---|---|
| `lib/` (root) | 6 | main.dart, constant.dart, currency.dart, cusotm_data_table.dart, global_report_filter_bottomshet.dart, invoice_constant.dart |
| `lib/Const/` | 2 | api_config.dart, lalnguage_data.dart |
| `lib/GlobalComponents/` | 11 | shared widgets (barcode scanner, buttons, popups, internet notifier, license verifier) |
| `lib/PDF Invoice/` | 6 | invoice PDF generation (due/purchase/sales/subscription) |
| `lib/Provider/` | 5 | Riverpod/Provider classes (cart, product, profile, shop category, transactions) |
| `lib/Repository/` | 9 | data repos (business info/setup, register, reports, constants) |
| `lib/Screens/` | 344 | screen/page implementations by feature |
| `lib/core/` | 5 | theme, enums, local data keys, thermal receipt widget |
| `lib/http_client/` | 3 | custom HTTP clients (POST/DELETE/upload + GET) |
| `lib/model/` | 19 | data models |
| `lib/pdf_report/` | 45 | report PDF/Excel generators |
| `lib/service/` | 29 | service layer (printing, layout helpers, enums) |
| `lib/thermal priting invoices/` | 13 | thermal invoice printing |
| `lib/widgets/` | 11 | reusable widgets |
| `lib/generated/` | 83 | localization generated code |
| `lib/l10n/` | - | ARB localization files |

## Screens/Pages (lib/Screens/)
Top-level feature categories:
- Authentication (login, signup, forgot password, OTP, change password)
- Currency, Customers, DashBoard
- Due Calculation, Expense, Income, Loss_Profit
- Marketing, Notifications, PDF, Products
- Profile Screen, Purchase, Purchase List, Report, Sales, Sales List
- Settings, Shimmers, SplashScreen, User Roles
- all_transaction, barcode, branch, cash and bank, custom_print
- hrm, invoice return, invoice_details, language, party ledger
- payment getway, pos_sale, product racks, product variation, product_brand
- product_category, product_model, product_unit, shelfs, stock_list
- subscription, vat_&_tax, warehouse

Routes (main.dart) include: `/`, `/onBoard`, `/loginForm`, `/signup`, `/forgotPassword`, `/home`, `/AddProducts`, `/Products`, `/salesCustomer`, `/customPrint`, `/Sales`, `/Parties`, `/Expense`, `/Income`, `/tax`, `/Stock`, `/Purchase`, `/Reports`, `/Due List`, `/Sales List`, `/Purchase List`, `/Loss/Profit`, `/Pos Sale`, `/branch`, `/hrm`, `/ledger`.

## Widgets/Components
- `lib/GlobalComponents/`: barcode scanner widget, button_global, check_subscription, global_popup, internet_connection_notifier, license_verifier, returned_tag_widget, sales_transaction_widget, tab_buttons, url_launcher
- `lib/widgets/`: empty_widget, page_navigation_list, build_date_selector, custom_dotted_border, global_dotted_border, key_values_widget, multi_payment_widget, payment_transaction_model, payment_utils, universal_image, view_modal_bottom_sheet
- `lib/service/`: thermal printing services, layout helpers (_row, _column, _text, _image, etc.), check_user_role_permission_provider

## Models (lib/model/)
add_to_cart_model, balance_sheet_model, bill_wise_loss_profit_report_model, business_category_model, business_info_model, business_info_model_new, cashflow_model, country_model, dashboard_overview_model, lalnguage_model, loss_profit_model, paypal_info_model, product_history_model, product_model, sale_transaction_model, subscription_model, subscription_report_model, tax_report_model, todays_summary_model

## Providers (lib/Provider/ + per-screen Provider/)
- `lib/Provider/`: add_to_cart_purchase, product_provider, profile_provider, shop_category_provider, transactions_provider
- Per-screen providers: currency, customer, due, expense, income, product, hrm, attendance, bank account, payroll, leave, etc.

## Services (lib/service/)
Printing/thermal invoice services, layout utilities, enums, shared types, check_actions_when_no_branch, check_user_role_permission_provider, thermal print service.

## Repositories (lib/Repository/ + per-screen Repo/)
- `lib/Repository/`: business_category_repo, business_info_repo, business_info_update_repo, business_setup_repo, check_addon_providers, constant_functions, future_invoice, register_repo, report_repository
- Per-screen repos: sign-in, sign-up, product, sales, purchase, expense, income, tax, bank, HRM, etc.

## API Client
- `lib/http_client/custome_http_client.dart` - `CustomHttpClient` with POST, DELETE, uploadFile, uploadMultipleFiles. Injects Authorization token (Bearer), checks subscription expiry, permission checks, 401 handling.
- `lib/http_client/customer_http_client_get.dart` - `CustomHttpClientGet` with GET.
- `lib/Const/api_config.dart` - base URL: `https://pospro.acnoo.com/api/v1`
- Auth token stored in SharedPreferences under key `token`.

## Dependencies (pubspec.yaml)
Core: flutter, flutter_localizations, intl
State: flutter_riverpod, provider
HTTP: http
Storage: shared_preferences
UI: cupertino_icons, shimmer, cached_network_image, flutter_svg, iconly, icons_plus, hugeicons, community_material_icon, dropdown_button2, flutter_typeahead, animated_notch_bottom_bar, smooth_page_indicator, pinput, intl_phone_field, mobile_scanner, barcode_widget, barcode, qr_flutter
PDF/Printing: pdf, printing, flutter_pdfview, open_file, path_provider, excel, esc_pos_utils_plus, print_bluetooth_thermal, bluetooth_print_plus, file_picker, file_selector, share_plus, screenshot, flutter_long_screenshot
Media: image_picker, image
Web: webview_flutter, webview_flutter_android
Charts: fl_chart
Utils: nb_utils, url_launcher, permission_handler, restart_app, internet_connection_checker_plus, collection, faker, bijoy_helper, flutter_easyloading, flutter_grid_button, youtube_player_flutter
Dev: flutter_test, flutter_lints, change_app_package_name, icons_launcher

## Platform-Specific Code
All six platforms present: `android/`, `ios/`, `web/`, `windows/`, `linux/`, `macos/`.

- Android: configured in icons_launcher; webview_flutter_android dependency
- iOS: configured
- Windows/Linux/macOS: desktop support enabled
- Web: webview support

## Notes
- State management uses both Riverpod (ProviderScope) and Provider (LanguageChangeProvider).
- Localization via flutter_intl (ARB files in lib/l10n).
- Thermal printing via print_bluetooth_thermal + esc_pos_utils_plus.