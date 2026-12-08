# First Extraction — Haseeb Autos ERP Requirements

> **Source:** Raw owner directives, verbatim extraction  
> **Status:** All content preserved exactly as written; formatting enhanced for readability

## Table of Contents

- [PART A — The Owner's Vision & Standing Rules](#part-a)
- [PART B — All 112 Extracted Requirements](#part-b)
  - [T1. Vision & Standing Rules](#t1-vision-standing-rules)
  - [T2. Business Scope, Roles & Terminology](#t2-business-scope-roles-terminology)
  - [T3. Application Shell & Navigation](#t3-application-shell-navigation)
  - [T4. Universal Interaction Standards](#t4-universal-interaction-standards)
  - [T5. Product Master Data & Columns](#t5-product-master-data-columns)
  - [T6. Counter POS](#t6-counter-pos)
  - [T7. Demand, Procurement & GRN](#t7-demand-procurement-grn)
  - [T8. Orders, Warehouse & Fulfilment](#t8-orders-warehouse-fulfilment)
  - [T9. Field Sales, Van & Marketplace Distribution](#t9-field-sales-van-marketplace-distribution)
  - [T10. Portals & E-Commerce](#t10-portals-e-commerce)
  - [T11. Outputs, Studios & Reporting](#t11-outputs-studios-reporting)
  - [T12. Power Panel, Configuration & Business Rules](#t12-power-panel-configuration-business-rules)
  - [T13. AI, Agents & Knowledge](#t13-ai-agents-knowledge)
  - [T14. Security, Backup, PWA & Mobile](#t14-security-backup-pwa-mobile)
- [PART C — Features Each Project Introduced Beyond the Asks](#part-c)
- [Second Extraction — Requirements Extraction (v3.3.5-SOT)](#second-extraction)

---

## PART A — The Owner's Vision & Standing Rules (the constitution)

Division of roles: "I provide the business vision. The AI contributes the product expertise, research, creativity, architecture, and engineering intelligence."
Preserve + Enhance, never remove: "NEVER DELETE, REMOVE, DISABLE, OR SIMPLIFY AN EXISTING FEATURE OR FUNCTIONALITY WITHOUT EXPLICIT AUTHORIZATION FROM THE OWNER" (RAW-15 §13, RAW-21 §2).
Raw log is sacred: every owner prompt kept verbatim, append-only, secrets redacted but decisions kept — "never replace original messages with summaries."
Nothing superficial: every slider/toggle must change real behavior — "a slider displaying a changed value does not mean behavior changed."
Functional ≠ visual completeness: "A resize handle must actually resize a panel… a notification must lead to a relevant action." Status vocabulary: planned / implemented / tested / blocked.
Three-state feature audit: every screen classified Working / Needs Enhancement / Missing-Broken — never "looks done."
Gap analysis before code: every round starts with a gap analysis against all prior requirements; unverified items are never marked complete.
Zero hardcoding: unresolved business choices become configurable policies with safe defaults — the owner answers them in the GUI, not the developer in code.
The product bar: branded like Google / Amazon / Walmart / Shopify / WhatsApp / Instagram / WordPress — Pakistan-first, offline-first, PWA-first, enterprise-grade.

---

## PART B — All 112 Extracted Requirements (by theme, with examples)

### T1. Vision & Standing Rules (8)

Owner-provides-vision / AI-provides-expertise split — ex: the philosophy statement above.
Preserve + enhance, never silent removal — ex: master directive devotes its entire §2 to this.
Append-only verbatim raw input log — ex: 37 directives preserved across two logs, RAW-01…27.
No superficial controls — ex: motion intensity slider must actually change animation intensity.
Three-state feature audit per screen — ex: Arena's FEATURE_AUDIT.md; AiStudio's PRD addenda statuses.
Living product blueprint of 12 documents — ex: PRODUCT_VISION, REQUIREMENTS, GAP_ANALYSIS, MODULE_ARCHITECTURE, SCREEN_INVENTORY, USER_FLOWS, DESIGN_SYSTEM, APPLICATION_SHELL, TECHNICAL_ARCHITECTURE, IMPLEMENTATION_ROADMAP, QA_AUDIT.
Functional vs visual completeness test — ex: mobile nav item must open its corresponding screen.
Gap-first + verify-everything discipline — ex: "A screenshot is not evidence."

### T2. Business Scope, Roles & Terminology (6)

Multi-business, multi-nature, multi-branch platform — ex: "multi businesses, multi nature businesses… zero owner depended of developer."
11 plain-named roles — ex: Owner, Manager, Cashier/Salesman, Accountant, Field Salesman, Warehouse/Storekeeper, Delivery Driver, Support Agent, Supplier/Vendor, Wholesale Dealer, Referral Agent/Mechanic.
Zero cryptic codes — ex: never show OW/MG/CA/AC/WH/SP/DRV/SUP/CUS — plain names only.
Rename-anything terminology — ex: relabel "Khata/Udhaar" or "Rack/Shelf" to the business's own words.
4-mode trilingual — ex: English / Urdu Nastaliq (RTL) / Bilingual side-by-side / Roman Urdu; `<bdi>` + `tabular-nums`.
Zero developer dependency via Power Panel — ex: every rule, threshold, and label editable in the GUI.

### T3. Application Shell & Navigation (9)

4 structural shells — ex: `-HBC-Core-OS` (default desktop/Electron), `-HBC-Classic-Desk` (keyboard-first counter), `-HBC-Touch-Flow` (44px thumb-friendly floor), `-HBC-Focus-Zen` (executive analytics).
8 brandable skins × light/dark = 16 visual modes — ex: Core-Slate, Auto-Carbon, Bazaar-Gold, Aurora-AI, Emerald-Ledger, Industrial-Steel, Midnight-Pro, Minimal-Paper.
Chrome/VS Code-style multi-tabs — ex: tab groups, close others/right/all, reopen closed, drag-rearrange, dirty-state dots.
3 navigation modes — ex: full panel / collapsed rail / fully hidden with edge indicator + hover flyout.
Movable, resizable, dockable panels — ex: split view, right AI/context dock, bottom Sync/Audit/FBR status tray.
Full top command bar — ex: branch switcher, Shop Open/Closed pill, + global quick-create, Ctrl+K command palette, 7-currency indicator, offline pill, 9-dot app switcher, approvals bell, user/role switcher.
Expandable floating bottom tab bar (mobile, optional) — ex: RAW-23 → AiStudio D-96, admin-switchable, classic bar preserved.
WhatsApp-style hover-reveal + ⋮ block menus — ex: hover shows ⌄/⋮; menu: Move Up/Down, Pin, Dock, Pop Out, Show/Hide Fields.
VS Code/Cursor shell conventions throughout.

### T4. Universal Interaction Standards (10)

Instant multi-way search — ex: `/` or a scan focuses search; live-filter by name, SKU, OEM no., fitment, phone, barcode, QR; 20,000 SKUs at p95 ≤ 50ms.
Esc / X / outside-click close triad — ex: only topmost overlay closes; unsaved-changes guard; never break it again (RAW-17…19).
Auto-save & auto-draft everywhere — ex: power loss mid-invoice → work resumes.
Stateful ActionButton — ex: inline spinner + % fill + status label; prevents double-clicks; offline-queued badge.
One-click copy — ex: click any SKU/phone/IBAN/API key → "Copied!" toast; click-to-select whole value.
Contact action popover — ex: Call, WhatsApp auto-prefilled with the active record, SMS, Email, In-App Messenger, Copy — all audit-logged.
Virtualized multi-select dropdowns — ex: 50,000+ SKUs with fuzzy search; transforms into mobile bottom sheet below 768px.
Dedicated continuous bulk scanner — ex: staging grid, duplicate detection, editable qty per item, 1-click Add All, torch/camera switch, photo fallback.
Activity-aware edge animations — ex: subtle shimmer only on activity; 0–100% intensity sliders, per-event toggles, reduced-motion respected.
Collapse/expand persistence — ex: Always Expanded / Always Collapsed / Remember Last, per user + Compact View / Expand Context.

### T5. Product Master Data & Columns (6)

Seed from the owner's real POS exports — ex: 445-SKU catalogue CSV, 445-row barcode/vendor-SKU file, 100-row stock snapshot.
All ~20 legacy POS columns — ex: SKU, Primary Barcode (as text), Alternate Barcodes 1–5, Name, Size/Variant, Brand, Model/Fitment, Category, Subcategory, Group, Origin, Supplier, Rack/Bin, Selling Unit, Available/Reserved/Incoming, Status Badge, Cost (RBAC-hidden), Difference, Profit % (RBAC), Stock Value (RBAC).
14 marketplace price columns — ex: Retail, Wholesale, VIP/Dealer, Own Storefront, Daraz FBM, Daraz FBD, OLX, WooCommerce, Shopify, PakWheels, Amazon FBA/FBM, eBay, Live Competitor Lowest, Net Margin After Fees.
Show/hide columns + saved views + RBAC hiding — ex: cashier never sees cost/margin columns.
Status badges — ex: In Stock / Low / Out on every product row.
Scientific-notation barcode protection — ex: 0345123456789 stored as text, never 3.45E+12.

### T6. Counter POS (12)

Scan-first counter — ex: barcode gun or continuous camera bulk scan.
Last-sold-price pill + 1-click alternate parts — ex: "Last sold PKR 4,500 to Hassan Motors."
Hold/park bill (F6) + recall (F7) — ex: park the walk-in, serve the phone customer, recall.
Promotions, loyalty points, gift card, mechanic referral QR.
Split payment — ex: Cash 2,000 + JazzCash 3,500 + Khata 1,500 on one invoice.
Manager PIN/QR step-up — ex: discount above threshold requires step-up.
80mm thermal receipt + warranty QR + offline TMP- queue — ex: TMP-0001 promoted to a real number on sync.
Up to 8 simultaneous independent carts — ex: Alt+1…8 to switch carts; isolated customer, discount, notes per cart.
Multi-customer batch invoicing — ex: same parts for 3 customers → 3 separate invoices, numbers, payments, histories.
Data-aware payment fields — ex: select Bank → IBAN/Transaction ID; Wallet → provider/phone; Cheque → due date; Cash → denomination breakdown; Khata → live credit limit.
Multi-unit selling — ex: 1 box = 12 pc; scanning a box adds 12 units with auto price math.
Full keyboard map — ex: F2 qty, F3 discount, F4 customer, F5 price-check, F6 hold, F7 recall, F8 charge, F9 note, F10 quick keys, Delete = remove line, 3*CODE+Enter = quantity prefix.

### T7. Demand, Procurement & GRN (10)

Unlimited-item demand forms + unlisted parts + Bayana — ex: customer demands a rare turbo with photo, target price, and a PKR 10,000 advance (Bayana).
4 distinct order categories, never mixed — ex: Customer Demand #CD, Purchase Order #PO, Sales Order #SO, Marketplace Order #MP — "Har Order ek jaisa nahi hota."
AI bulk multi-vendor PO draft — ex: a 40-line demand split into 3 POs grouped by best supplier.
Unified PO→GRN workspace, 100% auto-load — ex: select PO #3042 → all 44 lines pre-filled.
Inline Good/Short/Damaged entry — ex: 48 ordered → 44 good, 1 damaged (quarantine), 3 short with reason code.
WhatsApp arrival alert on GRN post — ex: bilingual "aap ka demand aa gaya hai."
8-step physical GRN with 7 roles — ex: Gate Entry → Receiving Bay → PO Matching → Physical Count → Discrepancy Resolution → Quality Check → Approval → Bin Putaway.
Market-availability intelligence layer — ex: Hot/Market Short, Available, Dead/Slow, Market Unavailable — shared across GRN and Purchasing.
No auto-PO from marketplace orders — ex: OUT_OF_STOCK_EXCEPTION / BACKORDER / CANCELLED instead.
Demand completes only on full delivery — ex: 5 ordered, 3 delivered → remains pending with 2 outstanding.

### T8. Orders, Warehouse & Fulfilment (8)

10-channel unified order hub — ex: POS, Storefront, Wholesale, Field, Daraz, WooCommerce, Shopify, Amazon, PakWheels, OLX.
Full pipeline states — ex: New → Payment/Credit Verified → Stock Allocated → Packed & Labeled → Dispatched → Delivered / RMA; partial deliveries + backorders.
Warehouse 4-step simple flow — ex: Receive & Store → Pick & Collect → Verify/Pack/Label → Dispatch & Ship.
Pick verification gates — ex: two-column expected-vs-picked grid, strict SKU match, over-picking blocked, 100% tally before completion.
GRN shortage auto-routing — ex: 3 units short on submit → auto-routed to the shortage queue with classification.
Immutable fulfilment history — ex: who received, binned, picked, packed, dispatched — timestamps, hash-chained.
AI route-grouped bulk delivery challans — ex: 12 orders → 3 optimized routes → bulk challans.
Bin coordinate system — ex: Aisle-Z / Rack-99 / Shelf-A / Bin-01 with QR putaway.

### T9. Field Sales, Van & Marketplace Distribution (7)

5 logical inventory locations — ex: Main Warehouse, Retail Store, Van/Route Stock, Packing/Dispatch, Returns/Damaged.
Van stock = custody, not sale — ex: Stock Issue Voucher + Delivery Challan + Gate Pass, never a sales record.
Non-silent EOD van settlement — ex: 320 issued − 120 sold + 10 returns − 5 damaged = 205 expected vs 185 counted → 20 units flagged for supervisor sign-off, never silently adjusted.
4 separate return channels — ex: customer returns, unsold van stock, damaged stock, claims.
Offline field-salesman app — ex: route plan, van stock + scanner, wholesale order/demand, khata cash/cheque collection, TMP- bluetooth receipts.
Delivery driver app — ex: route stops, parcel load scan tally, POD photo/signature, COD collection & closing handover.
Marketplace orders fulfilled from existing stock only — ex: no new procurement without an owner decision.

### T10. Portals & E-Commerce (4)

Supplier portal — ex: accept PO or propose new rate/ETA, create ASN/Bilti #, upload invoices with OCR, 3-way match (PO vs ASN vs invoice), isolated chat.
Standalone storefront + customer portal — ex: SURF-STORE and SURF-CUSTOMER surfaces.
My Garage fitment finder + honest stock — ex: pick Toyota Corolla 2014 → only fitting parts; 3-state stock (Available / Made-to-order / Out-of-stock with ETA); guest cart survives login.
Storefront checkout extras — ex: mechanic referral QR, live order tracking, self-service returns, digital cards & khata.

### T11. Outputs, Studios & Reporting (8)

12 editable/printable/shareable output types — ex: membership card, referral card, loyalty card, gift card, digital wallet QR, JazzCash-style QR, barcode label, shelf label, 80mm receipt, quotation, warranty certificate, coupon.
10 shared studio tools — ex: Template Library, AI Template Generator, Card Studio, Label Studio, Receipt Studio, QR/Barcode generators, true-scale print preview, central bulk print queue.
Universal output bar — ex: single/bulk/custom print (copies, 58mm/80mm/A4/A5/label, language, hide sensitive), opt-in auto-print on save, REPRINT # watermark, print audit log.
QR/barcode quick-action strip — ex: shareable link, copy link/code/image, quick share to WhatsApp/SMS/Email/PNG/PDF.
Copy-as-styled-text — ex: any invoice/quote/challan/khata statement → clean ready-to-paste WhatsApp text.
Dashboards — ex: KPI cards, clickable count pills, radial gauges, segmented payment-method bars, khata aging (0-30/31-60/61-90/90+), exception-first owner command cards.
Automated owner reporting + Google Sheets sync — ex: 9pm daily sales summary to the owner's WhatsApp; live spreadsheet auto-sync.
Finance essentials — ex: post-dated cheques with automatic khata reopen on bounce; shift-linked petty cash; serial/warranty tracking; unified approval inbox.

### T12. Power Panel, Configuration & Business Rules (7)

Schema-driven config registry — ex: typed settings, sliders, pickers, conditional visibility, version history.
10 configuration scopes — ex: global → business → branch → module → page → role → user → device → workflow → record.
RBAC + ABAC at row/field/action level — ex: "UI visibility is not security" — enforced server-side.
Custom field builder (11 types) — ex: text, number, currency, date, dropdown, multi-select, checkbox, toggle, file, image, calculated, related-record — wired into tables, search, reports, exports.
Hybrid business decisions configurable, never hardcoded — ex: "what does Wholesale > Retail mean for 133 SKUs?", zero-price SKUs + 23 MSP variants, costing method, live channels/providers.
Draft → Preview → Validate → Publish → Version → Rollback.
Non-destructive visibility toggles — ex: disable the Warehouse module → nav hidden, data preserved; uninstall ≠ delete.

### T13. AI, Agents & Knowledge (8)

Embedded AI across 17 named touchpoints — ex: Inventory, Products, Procurement, Sales, CRM, Support, Accounting, HR, Reports, Studios (+7 more).
Zero-cost offline self-learning bot — ex: local DB + knowledge-base RAG + in-browser/local LLM (PKR 0), owner-governed KB grooming queue; cloud escalation only via the Laravel API so keys never touch the browser.
10 monitoring agents with intervals — ex: Reorder 60min, Price Anomaly 120min, Khata Risk 120min, Stockout Watch 30min, SLA Breach 15min, Competitor Watch 240min, Duplicate SKU 1440min, Dead Stock 1440min, Cash Variance 60min, Fraud Pattern 60min.
AI drafts, never overwrites — ex: Generate → Preview → Compare → Edit → Approve → Apply (or reject/regenerate).
Context-aware assistant — ex: knows the screen, record, selection, permissions; sends minimum-necessary context, never the whole DB.
Self-owned hybrid OCR — ex: supplier bill scan → confidence-highlighted side-by-side draft → manual review queue.
3-mode messenger — ex: ERP module + standalone app + browser extension; # mentions; amber internal notes strictly separated from blue customer replies.
AI-assisted localization — ex: auto-detect untranslated keys, generate EN/Urdu/Roman Urdu, translation memory + glossary, approval workflow.

### T14. Security, Backup, PWA & Mobile (9)

Device fingerprinting + anti-hijack center — ex: device approval, branch IP/geo rules, remote force lock/wipe, immutable threat logs.
Multi-cloud backup hub — ex: manual + scheduled AES-256 backups to Local/NAS, Google Drive, Dropbox, OneDrive, optional S3, with guided restore.
Import/export studio — ex: 5-step wizard, auto column mapping, saved presets, dry-run error fixing, field masking, 1-click batch rollback.
PWA 360px→1920px+, offline-first — ex: installable PWA/Capacitor/Tauri, 3G-optimized, IndexedDB/Dexie.
Native mobile UX — ex: single-handed right-thumb operation, Instagram/WhatsApp-style swipe screens, mobile drawers/bottom sheets, safe-area.
Safe updates — ex: never force a reload mid-transaction; POS carts protected during refresh.
Industry typography floors — ex: ≥16px mobile body, ≥14px desktop, weight ≥450 on mobile, zero sub-400 weights.
Always-current static demo ZIP — ex: standalone single-file demo running from file:// + downloadable zip.
Real-data grounding with owner decisions — ex: 133 SKUs where wholesale > retail, 335 without barcode, 23 orphans, 322 without stock — flagged, never auto-fixed.

---

## PART C — Features Each Project Introduced Beyond the Asks

### AiStudio-introduced (platform/governance layer)

White-label/OEM platform with custom domains.
SaaS plan catalogue + multi-tenancy headroom — ex: 1 tenant now, 100 without redesign.
SLA engine; FX currency widget.
Google Apps Script + Sheets continuity runtime — ex: three-runtime reporting strategy (Node + Apps Script + scheduled worker).
3-engine DB portability — ex: MariaDB + MySQL + PostgreSQL in CI, with banned-pattern linting.
Dual deployment profiles — ex: shared hosting and VPS with zero rewrite.
Vendor Commerce Ecosystem (20 sections) extending the supplier portal.
Offline operating model — ex: 4 offline classes, 5-state failover, fencing tokens, 7-day endurance.
21-record-type master lifecycle under 5 global transition rules.
Industry typography benchmark suite — ex: tested against Material 3, Cloudscape, Polaris, Walmart, WhatsApp, Instagram, WordPress.
ADR institution + 103 numbered decisions (D-01…D-103).
Relational mock-data engine — ex: 53 entities, 8-step pricing chain with audit trail, FEFO batches, knowledge graph.
Exportable token packages v1/v2 with installable themes — ex: theme registry with 11 themes, 8 apps, 7 plugins.
Expandable bottom-tab engine (D-96) — ex: native port of the MIT reference, admin + user overrides.

### Arena-introduced (experience/evidence layer)

Theme Studio v3 — ex: sectioned controls with per-component live previews.
Audio Studio v3 — ex: sound library, per-event volumes, custom uploads, background music.
Status colour system — ex: 8 semantic families × 7 configurable parts (fg/bg/border/icon/opacity/hover/active).
Tabbed simultaneous multi-cart POS — ex: up to 8 carts, Alt+N/Alt+W/Alt+1…8, with unit tests.
Data-aware payment fields per method — ex: bank (IBAN/TID), wallet (provider/phone), cheque (due date), cash denominations, khata limit.
Colourful branded SVG icons with hover zoom — ex: WhatsApp/JazzCash/daraz brand icons in share strips.
Three-state feature audit as a standing document.
Data-quality audit of the owner's real data — ex: the 133/335/23/322 findings register.
Machine-readable QA evidence sets — ex: smoke 32/32, UI 48, soak 49/49, close-triad 20/17/20 across desktop/phone/demo.
Zero-downtime deploy pipeline — ex: dist-next + atomic renames + service-worker stamping.
Static demo build pipeline verified on file:// with e2e.
17-skin engine incl. all 8 owner-named skins + custom WCAG-safe skin builder — ex: `buildSkinFromRamps`.
Continuous replenishment + unknown-scan demand tracking — ex: unknown barcode → demand log entry + agent notification.
Market-availability intelligence layer — ex: Hot/Market Short, Dead/Slow, Market Unavailable.

That's the full extraction: 112 requirements across 14 themes + 28 project-introduced features, every line traceable to a verbatim owner directive. When you're ready, I can turn this into formatted deliverables (the 112-item list already exists as the workbook's Conformance Matrix sheet, and I can generate a clean requirements/feature specification document from this same corpus).

---

# Second Extraction — Requirements Extraction (v3.3.5-SOT)

Sources reviewed: the owner's original brief (v3.3.5), the "2nd prompt" architect mandate, the "Additional instructions" governance directive, two append-only raw chat logs (AiStudio RAW-21→27, Arena RAW-01→23 — every owner message verbatim), the 311-requirement register, product vision, master PRD, 22 user flows, module architecture (permission matrix + entities), 162-surface screen inventory, the 4 module PRDs, governance constitution (5 tiers), shop security boundaries (SSB-01–10), feature/enhancement registries, future backlog, and the owner's real product CSVs. Everything below is extracted from those files — nothing invented.

### 1. Owner Vision & Philosophy

Product: "Haseeb Autos ERP" (v3.3.5-SOT) — an enterprise auto-parts Retail + Wholesale + Warehouse + Sourcing + E-Commerce ERP/POS for Pakistan, multi-branch, multi-business-nature, aiming eventually at SaaS.
Owner's stated division of labor (verbatim intent): "I provide the business vision. The AI contributes the product expertise, research, creativity, architecture, and engineering intelligence."
Core ambition: the Owner must never depend on a developer for routine work — thresholds, fees, labels, columns, animations, permissions, print behavior are all Owner-configurable via a GUI Power Panel.
Final-state expectation (owner's own words): "professional like Microsoft, intuitive like WhatsApp, organized like VS Code, familiar like Chrome and intelligent through its integrated AI capabilities" — while staying "easy enough for ordinary employees and beginners."
Mandate verbs (standing rule): PRESERVE + ENHANCE + EXPAND + COMPLETE + MODERNIZE — and "PRESERVE EVERYTHING. IMPROVE EVERYTHING THAT NEEDS IMPROVEMENT. COMPLETE WHAT IS INCOMPLETE. INTRODUCE WHAT IS MISSING. VERIFY WHAT YOU IMPLEMENT."
Design inspiration named by the owner: Google, Windows 11, Chrome, VS Code, Cursor, WhatsApp, Meta, Linear, Stripe, Amazon, Walmart, Shopify, WordPress — "Do not blindly copy any individual product."

### 2. Business Context (from the real data files, not assumptions)

Catalogue: 422–424 SKUs across 11 product lines (Car Care 229, Ignition/spark plugs 51, Perfumes & fresheners 46, DC wiring 37, LED lighting 25, spray paint 24, gadgets/general).
34 brands (Flamingo, Prato, NGK, Musavir, Formula1, ASP, Unicorn, Denso…), 7 suppliers (Ahsan Traders alone supplies 247 SKUs), origins China/Pakistan/Japan/USA/UAE/UK/Korea.
Price architecture already in use: Cost → Wholesale → Retail; pack sizes 6/12/24; racks A1–A12; barcodes stored as text (6959375198888-style EAN-13) plus up to 5 customer/alternate SKU codes per product.
Data anomaly flags the system must surface (from the CSVs): wholesale > retail on some SKUs, zero-price SKUs, colour variants, missing barcodes.
Channels: counter retail, wholesale dealers (Khata credit), field salesmen, own storefront, Daraz FBM/FBD, WooCommerce, Shopify, Amazon, PakWheels, OLX.

### 3. Business Goals & Success Metrics

Scan-to-receipt counter sale ≤ 20 s median; zero blocked sales when offline.
Stock accuracy ≥ 98% by value after stock take; every stock move has a reason and a user.
Khata aging visible per dealer; 90+ bucket trending down month over month.
Online order cycle New → Dispatched ≤ 24 h; short-pick rate < 1%.
100% of thresholds, labels, fees, columns, skins editable without code.
Cold start ≤ 3 s on 3G after first install; all forms recover drafts after reload; each role completes its core flow on day one with no manual (hints only).
Underlying goals: eliminate scattered screens, kill developer dependency, survive load-shedding/dead zones, keep Pakistan-first plain language.

### 4. Pain Points → Product Principles (owner's own list)

Scattered screens (data across 5–10 pages) → Connected workspace (Item/Order/Customer 360° drawers, PO+GRN in one module, split view, context dock).
Navigation for every step → In-place actions (drawers, modals with live math, expandable rows, popovers, bulk bars).
Instruction walls ("Wikipedia boxes") → Show, don't tell (badges, KPI pills, gauges, counts; guides behind ?/⋮).
One record at a time → Bulk-first (multi-select, continuous scanning into staging grids, bulk edit/print/approve everywhere).
Developer dependency → Zero hardcoding (everything is policy in the Power Panel).
Unreliable power/connectivity → Offline-first (Dexie as local system of record, outbox sync, TMP numbering, auto-draft).
Cryptic codes → Pakistan-first plain language (Owner, Cashier, Khata, GRN, Bayana; Urdu Nastaliq with LTR numerals).

### 5. Mandatory Requirements (Must / P0 — go-live)

#### Platform & shell

360px → 1920px+; PWA + Capacitor 8.6 (mobile) + Tauri 2.12 (desktop); offline-first with IndexedDB/Dexie 4; 3G-optimized (≤350 KB gzip initial).
4 structural shells: `-HBC-Core-OS` (default), `-HBC-Classic-Desk`, `-HBC-Touch-Flow`, `-HBC-Focus-Zen` — movable/resizable panels, Chrome-style multi-tabs + split view + pop-out, 3-state nav rail, right AI/context dock, bottom sync/audit/FBR tray, Ctrl+K palette, `/` search, 9-dot app switcher, notifications bell (deep-links to records), role switcher, branch/warehouse switcher, Shop Open/Closed pill, 7-currency indicator, offline/sync pill with queue count.
4-mode trilingual: English, Urdu Nastaliq RTL, English+Urdu bilingual, Roman Urdu — instant switch; `<bdi dir="ltr">` + `tabular-nums` on every SKU/phone/date/PKR amount; Urdu receipt printing.
Clean History-API URLs (`/app/*`, `/admin/*`, `/pos/*`, `/m/*`, `/apps/*`), typed entity deep links, legacy `#/...` auto-upgrade, fail-closed permission fallback.
5-mode device experience (Desktop/Mobile/Tablet/Kiosk/POS) — device-aware, never hardcoded forcing, admin-configurable.

#### Universal interaction standards

WhatsApp-style hover-reveal ⌄/⋮ on rows/cards/blocks; standard ⋮ menu (Move/Pin/Dock/Pop out/Show-hide fields/Export/Copy styled text/✨AI/💬Discuss/Activity log).
Esc + X + outside-click close on every overlay (LIFO, topmost only), unsaved-changes guard, mobile swipe dismissal; centralized dismissal engine with diagnostics (`__hbcCloseIncidents`).
Auto-save/auto-draft everywhere (survive power loss); stateful `<ActionButton/>` (progress, % fill, double-click lock, 1.5s ✓, "Queued Offline", data kept on error).
1-click copy with "Copied!"; click-to-select inputs; contact popover (Call/WhatsApp prefilled/SMS/Email/Messenger/Copy — all audited); virtualized fuzzy multi-select (50k+ SKUs) → bottom sheet <768px; dedicated continuous bulk camera scanner (staging grid, duplicate detection, torch, photo fallback); activity-aware edge animations, owner/user sliders 0–100%, prefers-reduced-motion.
16px+ mobile body text, 450+ weight mobile/dark, zero sub-400 weights, 44px touch targets, readable floors enforced by the Typography Studio.

#### Design system

8 brandable skins × light/dark (16 visual modes) via runtime CSS variables — styling only, zero logic change; WCAG AA contrast in all modes; live-preview Theme Studio; every visible control must actually control real behavior.

#### Business rules (hard)

Shop/Shift gate: no sales, returns, payouts, Khata collections, dispatch, or stock moves without an OPEN shift — blocked in UI and API (423); opening float denominations; blind close with variance approval; immutable shift log + Z-report.
4 separate order categories (never merged): Customer Demand #CD, Purchase Order #PO (via Requisition #PR), Sales Order #SO/INV, Marketplace Order #MP.
8-step GRN with 7 roles; only Accepted units hit stock; Damaged → quarantine; Short → shortage queue; PO ≠ GRN ≠ Inventory ≠ Supplier invoice.
Custody transfer ≠ sale (van issue); 5 logical stock locations; EOD settlement formula Expected = Issued − Sold + Returns − Damaged — zero silent adjustments, shortage explicitly flagged.
Zero automatic PO creation for marketplace orders (stockout → exception/backorder/cancel).
Single Source of Truth; immutable inventory ledger (`db.movements` with 9 movement types); balanced double-entry (DR=CR); honest 3-state stock (In Stock / On Order / Not Available — never fabricate); TMP provisional numbering with idempotent replay; no page reload mid-transaction; POS carts and drafts survive updates.
Cost/margin/stock-value hidden from Cashier, Field, Warehouse, Driver, Support — hidden, not masked, and enforced server-side too ("UI visibility is not security").
Pakistan compliance surface: FBR fiscal invoice (Tier-1, sandbox until credentials), provincial GST 15/16%, FBR 6A WHT (ATL/Non-ATL), further tax 4% + CNIC/NTN capture, PDC register with bounce → Khata reopen.
Barcode discipline: stored as text, sci-notation protection, EAN-13 checksum, duplicate guard, multi-barcode children, qty prefixes `3*CODE`.

#### Security & continuity

Laravel Sanctum auth, sessions, idle lock, device approval/revocation/remote lock-wipe, IP/geo rules, hash-chained immutable audit log (auth, config, data, PIN use, agents, sync), secrets never in browser storage, AI keys only server-side.
AES-256 encrypted backups (Local/NAS/Drive/Dropbox/OneDrive/S3) with guided restore + verification.
Import/Export Studio: 5-step wizard, auto column mapping, dry-run row-level issues, field masking by RBAC, 1-click rollback — must reproduce the owner's real CSVs exactly.

### 6. Optional / Later Requirements (Should-S, Could-C, backlog, experimental)

Should (first quarter): Raast webhook confirmation; courier integrations (TCS/Leopards/M&P/DEX labels); Google Sheets live sync; scheduled WhatsApp/SMS report delivery; serial/warranty & batch/expiry tracking; category-merge tool; branch comparison reports; GL export; ESC/POS native bridge; hardware profiles live; blind-close handover UI; brand assets per skin.
Could / backlog: in-browser WebGPU LLM; Urdu numerals policy; kits/bundles; putaway rules; number-to-words on invoices; 3-draft B2B baskets; route-optimization manifests; predictive FEFO markdown; standalone messenger app + browser extension; marketplace listing creation.
Future-candidate tier: live Laravel/MariaDB cutover (scaffolded, 179 tables); direct WebUSB/ESC-POS streaming; live ZATCA/FBR cryptographic signing.
Experimental ideas (logged only): AR shelf-tag margin overlay, voice-to-order transcription, autonomous AMR warehouse routing.
Explicit non-goals (owner-approved): full double-entry GL/statutory statements (export instead) · payroll/attendance · manufacturing · multi-company consolidation · native marketplace listing creation · a customer-facing native app beyond PWA portal.

### 7. Modules & Screens

Module tree: Platform (shell, theme, data, security, power) · Master data (products, branches, parties, pricing) · Operations (gate, inventory, pos, khata, demand, purchasing, orders, warehouse, finance) · Engagement (loyalty, studios, print, messenger, reports) · Intelligence (ai, ocr) · Continuity (importexport, backup) · Portals (supplier /vendor, field /field, driver /driver, storefront SURF-STORE, customer SURF-CUSTOMER).
Screen inventory: 162 surfaces (12 shell, 114 ERP, 36 portal/storefront), typed Page/Tab/Drawer/Modal/Sheet/Print, each with roles and status.
15-document traceability chain: #CD → #PR → #PO → #GE → #GRN → #SA → #SI → #DC → #GP (+ SIV, pick list, packing slip, payment receipt, return note, settlement sheet).
12 printable/sharable output types and 10 shared studio tools (Card/Label/Receipt studios, QR/barcode generators, AI template generator, bulk print queue, shareable links).

### 8. User Roles (11 personas — plain-English names, codes never rendered)

Owner · Manager · Cashier/Salesman · Accountant · Field Salesman · Warehouse/Storekeeper · Delivery Driver · Support Agent · Supplier/Vendor · Wholesale Customer/Dealer · Referral Agent/Mechanic.

Permission highlights (from the matrix): only Owner edits Power Panel; cost visibility = Owner/Manager/Accountant only; discount over policy = Manager PIN; stock adjust/transfer = Warehouse (+Owner/Manager); GRN post = Warehouse; supplier pay = Owner/Manager/Accountant; Khata collect broad (incl. Driver COD); external chat replies per-portal self-service only. Mechanic referral commissions have hold + RMA clawback.

### 9. Workflows (5 mandatory + 22 acceptance-tested flows)

A. Demand → verification → PR → PO → GRN → allocation → WhatsApp alert → fulfilment (counter or courier).
B. Marketplace order → verify → reserve → wave pick → QC pack → dispatch → settlement reconciliation.
C. Vendor purchasing → gate entry → bay → count → discrepancy → landed cost → approval/posting → putaway.
D. Warehouse → requisition → pick → SIV/challan/gate pass → van custody → route sales → returns → settlement desk.
E. EOD reconciliation formula with zero-silent-adjustment + cash handover → locked #DS sheet.

Plus tested flows: counter sale offline-safe, wholesale + PDC, hold/recall, RMA with clawback, stock take, adjust/transfer live math, supplier portal acceptance, price change with approval + effective date, marketplace settlement, device approval, backup/restore, storefront with My Garage + referral, messenger with attached record, workspace personalization (drag/resize/tab persistence), legacy import.

### 10. Integrations

Daraz FBM/FBD + Seller API, WooCommerce/Shopify webhooks, Amazon, eBay, PakWheels, OLX · payments Cash/Khata/Card/Raast (dynamic QR)/JazzCash/EasyPaisa/Cheque-PDC/Gift/Advance token · WhatsApp Business API/SMS gateway/Email/In-app · Google Sheets sync · Google Drive/Dropbox/OneDrive/S3 backup · TCS/Leopards/M&P/DEX couriers · FBR fiscalization adapter (sandbox) · ESC/POS + cash drawer + scanner hardware bridges · AI providers OpenAI/Claude/Cohere/OpenRouter/Ollama behind a hybrid local-first router · self-owned hybrid OCR for supplier bills/handwritten chits.

### 11. Hidden & Implied Requirements (between the lines)

Preservation law: never delete/disable/simplify a feature without explicit Owner authorization — only the Owner can deprecate; hide behind config instead.
Visual ≠ functional: a resize handle must actually resize; a slider must actually change the underlying value; "implemented" and "tested" are separate statuses. Three-state audit per screen: Working / Needs enhancement / Missing-Broken (+ planned/implemented/tested/blocked).
Human-in-the-loop everywhere: AI generates drafts only (Generate → Preview → Edit → Compare → Approve → Apply); nothing posts without a human action; customer AI order carries "Nothing is ordered until you submit."
Governance tiers: Tier 1 never-change (stack, tenancy model, URL structure, frontend preservation, financial invariants); Tier 2 may evolve; Tier 3 must be GUI-configurable; Tier 4 needs an ADR (any dependency, Dexie schema, route prefix, migration change); Tier 5 needs a PRD update (new module, pricing/tax formula change, boundary change).
Honesty rules: never bypass anti-bot/robots when researching fees (record URL + date + unverified flag); never expose AI keys; never send full DB to AI (minimum-necessary context); never auto-start tours; never claim completion without verification evidence.
Process discipline: append-only raw input log (verbatim, secrets redacted); every write audited; draft→preview→validate→publish→version→rollback for configuration; standing rule to rebuild the offline demo ZIP after every change; milestone gating — owner reviews before proceeding (M1 only first).
Ergonomic truths: single-handed right-thumb POS on 360px; 16px inputs prevent iOS zoom; nothing under safe areas; no spinner-only quantity inputs (typable numeric required).
Design-scope note: the brief fixes only structure/ergonomics/workflows — visual styling freedom is intentionally open.

### 12. Open Business Decisions (owner chose "configurable, don't hardcode")

Sales-tax registration status/province/Tier-1/NTN-STRN · meaning of the legacy Wholesale column where it exceeds retail · whether 12 zero-price SKUs and 23 colour variants are live stock · branch list + opening stock + costing method (weighted average proposed as default) · which channels/messaging providers/hardware are live day one · khata over-limit mode (default: complete then ask approval).

### 13. Tensions Worth Flagging (contradictions found across sources)

Skins: the brief names 8 skins (-HBC-Core-Slate … -HBC-Minimal-Paper); the AiStudio SOT ships 4 official skins (Atlas/Aurora/Bazaar/Classic-Pro) + 3 experience themes (Enterprise Classic, NextGen, HBC Branded). Reconciliation pending.
Typography history: early Arena build used 13.5px base / 11.5px floor; the owner later mandated industry floors (16px+ mobile body, 450+ mobile weight, zero <400). The newer v3.3.5 floors supersede, but old references still exist in docs.
Shell count: brief says 4 structural shells; SOT tracks 3 experience themes — mapping not yet settled.
F-key map: RAW-16 lists F2–F10 (F2 qty, F3 discount…); blueprint navigation lists F1–F12 slightly differently. Needs a single canonical keymap.
Tenancy: owner vision is one business, but the locked architecture includes multi-tenant SaaS mode (business_id/X-Business-Id) — explicitly a future tier, kept in the constitution.

That completes the extraction. Nothing has been written to files — this is chat-only as instructed. If you want, I can next do a clarification pass (conflict resolution proposals for the flagged tensions) or trace any single requirement to its verbatim source.