📊 REQUIREMENTS EXTRACTION & DEEP AUDIT REPORT
Haseeb Autos ERP — v3.3.5-SOT (AiStudio SOT + Arena Blueprint)

## 📋 Report Metadata

| Item | Detail |
|------|--------|
| Product | Haseeb Autos ERP (Hbc-ERP-ENT-V3.3.5-Gemini) — auto-parts Retail · Wholesale · Warehouse · Sourcing · E-Commerce ERP/POS, Pakistan-first |
| Projects audited | ① Arena workspace (working web-layer product + blueprint) ② AiStudio SOT (authoritative PRDs + governance) |
| Sources mined | ~60 documents · 4 SOT PRDs (14,197 lines) · 2 append-only owner logs (RAW-01→27, every owner message verbatim) · 311-requirement register · 162-surface screen inventory · 22 user flows · 10 gap-analysis revisions (R1–R10) · 5 audits · 9 ADRs · 4 module PRDs · 3 real business CSVs (424 products) |
| Method | 3 parallel deep-mining agents + direct reads of all owner-verbatim material; every claim below traces to a named source |
| Format | Chat-only extraction (no files created) |

---

## 🔑 Indicator Legend

| Symbol | Meaning |
|--------|---------|
| ✅ | Mandatory / go-live requirement (Must, P0) |
| 🟨 | Should-have — first quarter after go-live (P1) |
| 🔶 | Could-have / backlog (P2–P3) |
| 📌 | Already flagged as gap/missing inside the project docs (ID cited) |
| 🆕 | Newly identified by this audit — not stated in any source |
| ⚠️ | Risk, tension, or unresolved owner decision |
| 🔴🟠🟡 | Priority of a recommendation: Critical / High / Medium |
| 🖥️📱🔒🤖🔌📊🔁🚐🖨️🎨🌐 | Desktop · Mobile · Security · AI · Integration · Reporting · Workflow · Field/Van · Print · Design · Language |

---

# PART A — PRODUCT, OWNER & BUSINESS

## 1. 🎯 Executive Overview

✅ What it is: a multi-branch, multi-location, offline-first ERP + POS + B2B storefront for an auto-parts business selling across counter, dealers (Khata credit), field vans, and 10+ online marketplaces — in English / Urdu / Roman Urdu.

✅ Two master value streams (BUSINESS_PROCESS_ARCHITECTURE §1.2):

- 🔁 **Stream 1**: Customer Demand → Procurement → Warehouse Receiving → Allocation → Fulfilment
- 🚐 **Stream 2**: Vendor Sourcing → Dock GRN → Central Storage → Van Loading → Field Sales & Daily Settlement

✅ Five architectural guardrails (MASTER_PRD §1.2): Single Source of Truth · Strict Document Lineage · Immutable Inventory Ledger · Owner Freedom (zero-code control) · Operational Accountability (session/shift gating).

📈 Where the two projects stand:

- **Arena**: web layer functionally complete — M1–M7 milestones done, 98/98 test suites green, offline demo shipped; blocked items are all external (APIs, credentials, hardware).
- **AiStudio SOT**: PRD baseline locked (184 reqs · 362 features · 195 screens · 179 tables · 598 API ops · decisions D-01→D-103); Laravel/MariaDB backend = 100% structure, ~10% logic (📌 GAP-BE-01..04 — the single blocking gap for production).

## 2. 👑 Owner Vision & Philosophy

✅ Vision statement: a Pakistan-first, offline-first "operating system for an auto-parts business" — one connected workspace, business state shown as badges/pills/gauges (never paragraphs), every task completed in place.

✅ Final-state feel (owner's words): "professional like Microsoft, intuitive like WhatsApp, organized like VS Code, familiar like Chrome, intelligent through integrated AI" — while remaining "easy enough for ordinary employees and beginners."

✅ Division of labor: Owner provides business vision; the AI contributes product expertise, research, architecture, engineering. Owner must never wait on a developer for routine customization (Power Panel does it all).

✅ Standing development law (RAW-15/21 §2, mandatory):

PRESERVE + ENHANCE + EXPAND + COMPLETE + MODERNIZE

Never delete, disable, or simplify any feature without explicit Owner authorization — hide behind config instead.

"PRESERVE EVERYTHING. IMPROVE EVERYTHING THAT NEEDS IMPROVEMENT. COMPLETE WHAT IS INCOMPLETE. INTRODUCE WHAT IS MISSING. VERIFY WHAT YOU IMPLEMENT."

✅ Clean ≠ fewer features: "intelligently organizing rich functionality so users accomplish complicated tasks through simple interactions."

✅ Design freedom note: visual styling intentionally open (Google/Figma/Lovable may propose fresh design); only structure, ergonomics, and workflows are fixed.

## 3. 🏭 Business Context (from real data files — not assumptions)

📦 Catalogue: 422–424 SKUs, 11 lines — Car Care (229), Ignition/spark plugs (51), Perfumes & fresheners (46), DC wiring (37), LED lighting (25), spray paint (24), gadgets/general.

🏷️ 34 brands (Flamingo, Prato, NGK, Musavir, Formula1, ASP, Unicorn, Denso…), 7 suppliers (Ahsan Traders = 247 SKUs), origins: China / Pakistan / Japan / USA / UAE / UK / Korea.

💰 Price architecture in use: Cost → Wholesale → Retail; pack sizes 6/12/24; racks A1–A12; barcodes as text (EAN-13-style) + up to 5 customer/alternate SKU codes per product.

📊 Data-quality facts surfaced by the import audit (DOCUMENT_AUDIT §9):

- 133 SKUs where wholesale > retail · 1 cost > wholesale · 12 zero-price · 23 orphan MSP colour variants · 335 without barcodes · 322 without opening stock · 94-category drift · fitment on only 9 rows.

Rule: data anomalies are flagged, never auto-corrected (raw legacyWholesale preserved; reversible "Apply now").

🛒 Sales channels named: counter retail · wholesale dealers (Khata) · field salesmen · own storefront · Daraz FBM/FBD · WooCommerce · Shopify · Amazon · PakWheels · OLX.

## 4. ✅ Business Goals & Success Metrics

| # | Goal | Target |
|---|------|--------|
| 1 | Counter sale scan → receipt | ✅ ≤ 20 s median (SUC-01) |
| 2 | Stock accuracy | ✅ ≥ 98% by value after stock take |
| 3 | Khata aging | ✅ 90+ bucket trending down monthly |
| 4 | Online order cycle (New → Dispatched) | ✅ ≤ 24 h; short-pick < 1% |
| 5 | Owner self-service | ✅ 100% of thresholds/labels/fees/columns/skins editable without code |
| 6 | Cold start on 3G | ✅ ≤ 3 s; initial bundle ≤ 350 KB gzip (307 KB achieved) |
| 7 | Resilience | ✅ Drafts survive reload; carts survive updates; idempotent replay (zero duplicates) |
| 8 | Demand-to-PO speed | ✅ 3 demands → 1 PO in ≤ 4 clicks (PRD-PUR-006) |
| 9 | Wholesale order-to-cash | ✅ credit-hold + supervisor approval queue (WFL-001/002) |

## 5. 🩹 Pain Points → Product Principles

| Pain point (owner's brief §1) | → Principle | Visible as |
|---|---|---|
| Visible data scattered across 5–10 pages | 🧩 Connected workspace | Item/Order/Customer 360° drawers, PO+GRN one module, split view, docks |
| Navigating away for every step | 🧭 In-place actions | Drawers, modals with live math, expandable rows, bulk bars |
| Instruction walls ("Wikipedia boxes") | 👁️ Show, don't tell | KPI pills, status badges, gauges; guides behind ?/⋮ |
| One record at a time | 📦 Bulk-first | Multi-select everywhere, continuous scanning, bulk edit/print/approve |
| Developer dependency | ⚙️ Zero hardcoding | Every threshold/fee/label/column/animation/permission = Power Panel policy |
| Unreliable power & connectivity | 💾 Offline-first | Dexie local record, outbox sync, TMP numbering, auto-draft |
| Cryptic codes | 🗣️ Pakistan-first plain language | Owner, Cashier, Khata, GRN, Bayana; codes never rendered (OW/MG/CA banned) |

---

# PART B — REQUIREMENTS CATALOG

## 6.1 🖥️ Platform & Application Shell

✅ **-HBC-Core-OS** default shell: movable and resizable panels (drag reorders, resize changes size, layout persists per user+device+shell); 3-state nav rail (expanded / icons 60px / hidden with 3px edge indicator); right dock (AI · Chat · Audit · Approvals · Help, dock/undock blocks); bottom tray 28px (sync, outbox count, last audit, FBR, device, shortcuts).

✅ Chrome-style tabs: open/focus/switch/close/pin/reorder, tab groups (named, Ctrl+1..8), reopen closed (Ctrl+Shift+T, 20-deep), Ctrl+Tab, split view (two live views, ratio persists), pop-out to second window (BroadcastChannel shared state), breadcrumbs, unsaved-draft dots, per-tab error boundaries.

✅ Top command bar (48px): branch/warehouse switcher · Shop Open/Closed gate pill (live across tabs) · + Quick-Create · Ctrl+K palette over real data · 7-currency indicator · Offline/Sync pill (queue count == outbox rows) · 9-dot app switcher · notifications/approvals bell (every item deep-links + inline Approve/Reject) · user/role switcher (live re-eval of hidden fields).

✅ 4 structural shells: Core-OS (default) · Classic-Desk (keyboard-first, dense, 0.94 scale) · Touch-Flow (44px targets, hover-actions always visible) · Focus-Zen (executive, minimal chrome).

✅ Acceptance A1–A15 all tested — resize really resizes & persists, drag really reorders, tabs restore after reload, mobile nav opens real screens, role switch hides cost columns live, gate pill unblocks POS charge without reload.

✅ Desktop login terminal: department-grouped staff (Management / Counter & Sales / Warehouse & Logistics / External Partners), full keyboard PIN entry (numpad, arrows cycle staff), executive branded design.

🟨 Shell extras: WindowChrome (drag/8-edge resize/maximize/fullscreen/minimize-to-tray) on windowed modals; fullscreen toggle; rail drag-reorder with pinning; hover flyouts (260ms); QuickPeek hovercards.

## 6.2 🎨 Design System & Theming

✅ 8 brandable skins × light/dark (16 modes) via runtime CSS variables — zero logic change; +9 palette-derived skins + Owner custom-skin builder (17 total), each contrast-tested by a build-failing test (text 4.5:1, UI 3:1, borders ≥1.2).

✅ 3 experience themes (Enterprise Classic frozen production · NextGen Enterprise v5 · HBC Branded Enterprise — owner-commissioned, independently installable/switchable/reversible, Google+Win11+Chrome+VS Code+WhatsApp+Linear+Stripe DNA, no rainbow defaults).

✅ Token architecture: `--hbc-*` roles (bg/surface/border/text/semantic), brand, ergonomics (radius/row-h/tap/rail-w/font-scale), motion; v2 `ui.*` group; v3 group (borderTone, shadowStrength, focusColor/Style, hoverStrength, selectedTone, disabledOpacity, buttonWeight, inputStyle, surfaceTint, bgGradient, spaceScale, tableHead, stickyHeaders, mobileBreakpoint) — nothing hardcoded; arbitrary px font sizes banned (208 removed by codemod).

✅ Typography floors (industry-standard, RAW-25/D-99): 16px+ mobile body, 16px+ mobile inputs, 14px+ desktop body, ≥450 weight on mobile/dark, zero <400 weights, 11.5px absolute floor (later superseded upward), Inter Variable + Noto Nastaliq Urdu (line-height 1.9), `<Num/>` = `<bdi dir="ltr">` + `tabular-nums` on every SKU/phone/date/amount.

✅ Theme Studio: sectioned live-preview controls for colors, typography, dimensions, borders, shadows, surfaces, interaction states, motion (per-component timing keys), status colors (per-part fg/bg/border/icon + contrast badge), Audio Studio; every control must actually change real behavior ("a slider that only changes its displayed number is a bug").

✅ Motion policy: intensity 0–100 drives halo radius `calc(4px+16px×I)`; 0% disables; single-hue edge shimmer (rainbow banned); only for policy-enabled events; prefers-reduced-motion → all durations 1ms !important; closing transitions capped ≤0.45s.

✅ Z-index ladder (tested): flyout 40 → drawers 50 → modals 70 → popovers 80 → selects 90 → tray 95 → toasts 100 → confirm 110 → context menu 115 → tooltip 120 → lightbox 125 → tours 130.

✅ Component library: DataAwareTable v3, SearchableMultiSelect v2, DedicatedBulkScanner v2, QuickViewDrawer, ActionGuardModal (risk-classified + Undo), ActionButton (progress → ✓ → "Queued Offline"; errors keep data), CopyableValue, ContactActionPopover (brand-colored real icons: WhatsApp #25D366, Facebook #1877F2…), HoverActionTrigger + BlockContextMenu ⋮, QrBarcodeActionBar, DirtyStatusBar (Dexie auto-draft), PopSelect/MasterSelect, ConfirmProvider (type-to-confirm), Tooltip/InfoHint, Tour, Skeletons, ProductPicker/CustomerPicker, KpiStatCard/Gauge/SegmentedBar/Stepper/PrintBar/PinPrompt.

## 6.3 🌐 Language & Localization

✅ 4-mode trilingual: English · Urdu Nastaliq (full RTL) · English+Urdu bilingual · Roman Urdu as an authored locale (never runtime transliteration) — instant switching, ≤300ms cached.

✅ Every string is a translation key (lint-enforced; no user-facing strings in code); fallback chain user → tenant → English → placeholder with gap register; coverage gate per module.

✅ Codes/amounts/part numbers stay LTR inside RTL (bdi), never reshaped; Urdu digit display is a business setting; Urdu receipt printing; printed docs follow customer's language, staff slips follow branch's.

✅ Terminology overrides: rename-anything (Khata/Udhaar, Rack/Shelf, "Bill" for "Invoice") applied to screens + print + reports at once; glossary ≈300 terms + translation memory with confidence.

✅ AI-assisted localization: detect missing keys → suggest EN/UR/RU translations → bulk translate → review/approve → publish; approved translations never silently overwritten; import/export; preview in real components. (📌 GAP-LOC-01: diff-review UI for bulk keys still planned.)

🔶 Language admin screens ×6, bundles ≤90KB (one locale) / ≤150KB (two) (AiStudio spec).

## 6.4 🧭 Universal UX Interaction Standards

✅ Close contract (regression-protected): Esc (top-most only, LIFO) + X + outside/backdrop click on every overlay; capture-phase dismissal layer (src/lib/dismiss.ts) immune to propagation-stopping content; phone drawers leave 32px strip + swipe-close; incident log window.__hbcCloseIncidents; soak + leak suites permanently guard it.

✅ Unsaved guard inline (Discard / Keep editing) — never window.confirm; auto-draft everywhere via Dexie; stateful ActionButton; double-click lock; 1.5s ✓ feedback.

✅ WhatsApp-style hover-reveal ⌄/⋮ on rows/cards/blocks; floating row-action cluster (hover/keyboard/long-press) — permanent action column off by default, optional per table; right-click + long-press context menus app-wide.

✅ Selection discipline: single-select enforced on transactional entities (customer on invoice, supplier on PO, payment method, tax, city, branch, role); multi-select only for genuine collections.

✅ Keyboard map: Ctrl+K, / search, Esc, F2 qty · F3 discount · F4 customer · F5 price-check · F6 hold · F7 recall · F8 pay · F9 note · F10 quick keys · 3*CODE scan-prefix · Alt+N/W/1-8 cart tabs · Alt+1..9 tabs · Ctrl+\ split · Ctrl+B rail · F6 hold. ⚠️ Two F-key maps exist across docs — needs one canonical table (see §9).

✅ Data-aware forms: selecting supplier/product/category/branch/marketplace/vehicle auto-populates dependent fields; city→province; payment method drives its own fields (Bank: IBAN/TID · Wallet: 03xx provider · Card: terminal+last4 · Cheque: due date+bank · Cash: denomination chips+tendered+change · Khata: live limit/balance/limit-% warnings).

✅ Number inputs v3: hybrid policy matrix (spinners/steppers/keypad per device), wheel guard, thousands separators, precision per kind, clamp on blur/Enter, no spinner-only quantities (typable required), 56px keypad keys on mobile.

✅ Scanning: continuous multi-scan staging grid, duplicate detection, unknown-code actions (Create product / Add to demand / Match), scan log, qty prefixes, keyboard-vs-scanner input separation, torch, photo fallback, sfx.scan() + haptics.

✅ Copy-to-clipboard with "Copied!"; contact popover (Call/WhatsApp prefilled/SMS/Email/Messenger — all audited); 1-click export CSV-BOM; styled-text copy.

## 6.5 🧩 Modules & Features (complete catalog)

### 🛒 POS / Counter (17 features, FR-POS-01–17)

✅ Grid/list/category tiles with configurable density, images, last-sold price, stock indicators; branch-specific product visibility; recently-viewed/frequent chips; search suggestions.

✅ Quick keys per branch (Owner/Manager pinned, drag-order, groups/search/images — 📌 groups still missing per FEATURE_AUDIT).

✅ Up to 8 simultaneous independent carts (Alt+N/W/1-8) — isolated customer/discounts/notes/salesperson/exchange credit; switching never mixes.

✅ Multi-customer batch invoicing — identical items → each customer gets own invoice number, own payment, own ledger; atomic; batch print/WhatsApp receipt.

✅ Discounts: amount/%; thresholds; mandatory reasons; Manager PIN step-up; margin floors; below-cost policy; promotions kept separate from manual discounts (PIN rule sees manual only); salesperson attribution; complete audit trail.

✅ Payments: Cash (denomination chips, tendered/change/rounding persisted) · Khata (live limit; over-limit policy: approval default / block / allow) · Card · Raast static+dynamic QR · Cheque/PDC · Split Payment · Exchange (return → gift credit → auto-applied) · Return-to-credit.

✅ Hold/park (F6, survives reload) & recall; quotations; returns with per-line qty/condition/reason; returns capped by previously returned; voids reverse loyalty/gift/commission/fiscal queue; receipt 58/80mm + A4 with QR + REPRINT watermark; FBR fiscal fields when on; zero-stock blocked at add-time with guidance; offline sale → TMP-MAIN-… + provisional receipt; F-keys; drawer kick; touch keypad; POS Options ⋮ menu; Clear Cart.

### 📦 Inventory & Catalogue (FR-CAT, FR-INV)

✅ Product master: SKU natural key, barcodes (multi, text-safe), alternates, fitment, OEM refs (planned), images (≤256KB + lightbox), tags, groups, substitutes/alternatives engine (scored with reasons), custom fields, description + revision lifecycle (AI draft → review → approve → persist).

✅ Item 360° drawer: Overview · Branches · Movements · Alternates · Prices · Labels/QR · Chat & Audit.

✅ 5 logical locations: wh · main · van-01..N · packing/staging · defect quarantine; bin grid Aisle-Rack-Shelf-Bin (A-04-B-12).

✅ Immutable movements ledger — 9 types: opening · grn · adjust · transfer_out · transfer_in · van_issue · dispatch · return · scrap (each with mandatory references).

✅ Adjust (live math, reason, Manager approval) · Transfer (non-defaulted destination, two-sided posting, in-transit state) · Stock take (blind count, freeze, variance posts, rack-by-rack plan) · Stock ledger · Fee/Tax/Margin calculator · Replenishment engine (weighted 30/90-day velocity, lead days, safety stock, reorder point, netting, human-readable reason) · one-click quickDemand / draftPOFor · dead-stock insights · market availability layer shared GRN↔Purchasing (Hot/Market Short · Available · Dead/Slow).

✅ Price lists with effective dates + change approval; bulk reprice previewable/rollbackable; promotions engine (line/basket/buy-x-get-y, scopes, stacking policy).

🔶 Serial/batch/expiry + FEFO quarantine (✅ spec'd in PRD with lots/serials tables + FEFO-directed picking; 🟨 first-quarter build), kits/bundles, putaway rules, HS codes, OEM cross-refs.

### 🚚 Procurement & GRN (FR-PUR)

✅ PO ≠ GRN ≠ Inventory ≠ Supplier Invoice (enforced distinction).

✅ 8-step receiving with 7 separated roles (Procurement Officer · Vendor · Gate/Security · Receiving Officer · Quality Inspector · Warehouse Supervisor · Inventory System): Gate Entry #GE → Receiving Bay → PO matching (Bilti/ASN) → Physical counting + barcode scan → Discrepancy classification (Good / Damaged / Short / Excess-Wrong) with reason codes (market_short · vendor_stockout · transit_damage · backordered) → GRN draft (landed cost allocated by qty/value policy; OCR bill capture with confidence) → Supervisor approval & atomic posting → Bin putaway (scan bin QR).

✅ Canonical math: Accepted → stock; Damaged → quarantine + supplier claim; Short → shortage queue (auto-routing); weighted-average recost; linked demands auto-update + WhatsApp arrival alert; PO → received/partial.

✅ Supplier bills + 3-way match (±2% tolerance) · supplier payments · debit notes · supplier portal (/vendor with acceptance flows) · supplier 360° · payables ledger.

✅ Worked audit example enforced: PO 180 → Recv 175 → Accepted 170 → Damaged 5 → payable accrues only for 44/45 accepted in the 48-line example — payables never include damaged units.

### 📑 Orders & Demand (FR-DEM, ORD)

✅ 4 separate order categories (never merged): Customer Demand #CD (Bayana advance, zero stock movement) · Purchase Order #PO via Requisition #PR (incoming) · Sales Order #SO/INV (deducts) · Marketplace Order #MP (reserves; zero auto-PO on stockout → OUT_OF_STOCK_EXCEPTION/BACKORDER/CANCELLED).

✅ Demand lifecycle: capture (counter/WhatsApp/portal; unlisted parts with OEM/photo/target price; Bayana booked as Khata liability) → verification (Available / Partially / Market Short across all warehouses) → PR → PO carrying demandIds → GRN → strict allocation/reservation → bilingual WhatsApp arrival alert → dual fulfilment (counter collection | pick list → packing → shipping label → challan → courier → POD).

✅ Demand closes only at deliveredQty ≥ requiredQty — partial stays PARTIALLY_DELIVERED.

✅ Order Hub: All Orders (channel origin badges [Daraz Online] [Shopify Web] [Counter POS] [WhatsApp]) · Demands · Wholesale (credit approval + challan) · Marketplace (SLA timers) · Backorders & Exceptions · Warehouse Stock tab (physical/reserved/free per wh/main/van + bin + Ready/Short tags); row actions (Verify & Pick, Allocate, Customer 360°, Advance Stage); 4-point Order Verification checklist (Customer · Destination · Payment safety · Stock readiness).

✅ RMA / Return & Inspection: per-line qty/condition/reason → credit note (refund method or Khata credit) → resaleable restock / damaged → supplier claim queue; referral commission hold + clawback; fiscal credit note.

✅ Reservation rules: owner + record link + expiry (default 7 days) + audited override (PRD-INV-003).

### 🏬 Warehouse / WMS

✅ 4-stage floor flow: ① Wave allocation ("Load All"/row load, container assignment, rack-walk sequencing) → ② Two-column split verification grid — Expected (read-only slate) vs Picker Verification (starts completely empty; strict SKU match; wrong/other-order scan → red banner + error audio + blocked; over-pick blocked; "Pick All" bypass removed) → ③ Pack & QC bench (box S/M/L/XL/Flyer, scale weight capture, packing slip + challan, seal) → ④ Dispatch dock (CN barcode scan, gated shift check, atomic dispatch movement, reservation release, tracking link to customer).

✅ COD: collected cash → auto cod_handover movement into cashier shift drawer; POD signature/photo; order → delivered.

✅ Free-to-sell = Physical − Reserved; Incoming tracked from open POs.

### 🚐 Field Distribution & Van Sales (FR-FLD)

✅ Van = mobile stock location (van-01..N); custody transfer ≠ sale (0 revenue at issue).

✅ 8-step issue: route planning (territory, shops, targets) → salesman requisition #SR → warehouse reservation & picking → Stock Issue Voucher #SIV + Delivery Challan #DC + Gate Pass #GP → loading & digital custody sign-off → van inventory active.

✅ Field ops: cash sales (58mm Bluetooth thermal) · credit/Udhaar sales (credit-limit validated) · field collections (Khata dues + PDC capture) · customer returns (enter van custody).

✅ EOD Settlement (zero-silent-adjustment): Expected Remaining = Issued − Sold + Customer Returns − Damaged (worked case: 320 − 120 + 10 − 5 = 205 vs 185 physical = 20-unit shortage explicitly flagged, supervisor sign-off, charged to deposit/investigation ledger); immutable #DS Daily Settlement Sheet; cash reconciliation (Rs 85,000 + 15,000 recovery = 100,000 desk handover).

✅ Feature register: Salesman Directory · Van Fleet Registry (reg, driver, capacity kg/volume) · Route Sequencer (geo-mapped visit frequency) · Stock Requisition · Van Stock Ledger · Field Invoicing · Khata Collection · Returns & Claims (4 segregated channels) · Daily Settlement Desk.

### 💰 Finance, Khata & Compliance

✅ Customers & Khata CRM: 360°, FIFO aging buckets (0-30/31-60/61-90/90+), collections, PDC register (pending → presented → cleared/bounced with reopen), statements (styled text/print), reminders, merge tool, credit limits, customer vehicles, tier pricing (Retail/Wholesale/VIP/Distributor + volume breaks).

✅ Finance: approvals inbox + matrix (type × amount band → approver roles) · credit/debit notes · cash & bank book · petty cash/staff advance vouchers · expenses · COA + auto-journals (locked posting map; missing mapping blocks posting — never suspense) · period close (refuses posting; reopen permissioned+audited) · GL export (🟨) · tax ledger.

✅ Pakistan compliance surface: FBR fiscal invoice adapter (off/sandbox/live; sandbox simulates 18-digit number; exception console; 72-hour amendment window; pre-submission field validation NTN/STRN/CNIC/HS/UoM) · provincial GST 15/16% · 6A WHT 1% digital / 2% COD (final tax, not filer-dependent) · further tax 4% + CNIC/NTN capture · Third Schedule MRP mode · e-commerce final tax blended by COD share.

✅ Double-entry invariant DR===CR; rounding once at invoice level with visible rounding line; one base currency (PKR) + document currency with stored rate.

### 🤝 Engagement (loyalty, messenger, studios)

✅ Loyalty points · gift cards · memberships · referral commissions (3% policy, 7-day hold, RMA clawback) · campaigns (PRD).

✅ Messenger: 3-mode (WhatsApp link / in-app / queue), helpdesk SLA timers, notification centre (grouped, unread counts, snooze/mute per type, actionable inline approve).

✅ Studios: Card/Label/Receipt studios · QR & barcode generators (EAN-13 checksum, duplicate guard, multi-barcode children) · templates + bulk print queue · WYSIWYG Document & Print Designer (Invoices, POs, GRNs, Challans, Gate Passes, SIVs, Receipts — OF-02) · shareable links.

✅ Print: PrintBar on every document (print/PDF/copy styled text/WhatsApp/email/download/share); server-rendered templates (identical across devices/languages); per-branch defaults + per-customer override; versioned/rollbackable; print-failure queue never unwinds a posted sale; Local Device Agent for silent ESC/POS + drawer kick + scanner over localhost.

### 📊 Dashboards & Reports

✅ Owner Dashboard: KPI cards, exception pills, charts, gauges, aging, top items, approvals, data health; block layout settings (order/hide/collapse); print/export (planned).

✅ Reports (all DataAwareTable): Detailed Invoices · Line/Category Profitability · Top Items (Item-360° click-through) · Khata Aging (Customer-360° links) · CSV export; Z-report by salesperson; BI table toggle (D-83 accessible fallback); interactive analytics (stacked bars, %/absolute, ranked legends, drill-down to filtered records, OpenRouter-inspired).

### 🤖 AI & Agents

✅ 10 rule-based agents with intervals, thresholds, scopes, history, retries, overlap guard: Reorder (60m) · Price Anomaly (120m) · Khata Risk (120m) · Stockout Watch (30m) · SLA Breach (15m) · Competitor Watch (240m) · Duplicate SKU (1440m) · Dead Stock (1440m) · Cash Variance (60m) · Fraud Pattern (60m) + kbGroomer.

✅ Context-aware AI assistant: 11 local tasks (description, specs→tags, fitment, category, channel pricing, inventory analysis, sales summary, table summary, label translation, security digest, customer insight); provider router local → Ollama → cloud only via Laravel (keys server-side); usage caps per day; privacy whitelist (no ledgers/phones/CNIC/costs); honest failure; human-in-the-loop workflow Generate → Preview → Edit → Compare → Approve → Apply/Reject/Regenerate.

✅ Hybrid OCR for supplier bills/receipts/chits: classification, field extraction, confidence scoring, mandatory manual review, correction workflow.

✅ Knowledge Base with self-grooming (discovery, dedupe, outdated/contradiction detection, sources, confidence, review, versions, scheduled refresh).

### 🔐 Security, Devices & Audit

✅ PIN auth (salted SHA-256 + rotation + lockout shared budget), idle lock, session records, device registry (approve/revoke/rename/forget/trust expiry), Manager PIN step-up (audited), IP/CIDR rules (client-validated, server-enforced), hash-chained audit (FNV-1a local → SHA-256 server) covering auth/config/data/PIN/agents/sync, verify/purge/export, 24h summary + AI digest, screen lock on events (drawer close, sale complete).

✅ PRD-level additions: Sanctum __Host- cookies (tokens never in browser storage), passkeys/WebAuthn + biometric unlock, TOTP 2FA, risk-classified ActionGuard + Undo, separation of duties (creator ≠ sole approver), permission simulator, 7-level config precedence test (platform→capability→preset→jurisdiction→tenant→branch→user).

### 💾 Import/Export & Backup

✅ 5-step import wizard (upload → map → validate → dry-run row-level issues → commit) with auto column mapping, field masking by RBAC, 1-click rollback; must reproduce owner's real CSVs exactly; exports with masked sensitive fields.

✅ AES-256-GCM encrypted backups to Local/NAS/Drive/Dropbox/OneDrive/S3 + guided restore + verification; restore drill inside RTO ≤30 min (PRD).

## 6.6 🔒 Business Rules & Invariants (hard law)

✅ No sales/returns/payouts/collections/dispatch/stock moves without an OPEN shift — blocked in UI and API (423 GateClosedError); blind close; variance approval; immutable shift log + Z-report.

✅ Every stock change = db.movements entry with reason + user; zero silent adjustments (van settlement shortage explicitly flagged).

✅ Append-only ledgers (sales, khata, movements, audit, payment events, posted documents) — corrections are reversing entries, never edits.

✅ TMP provisional numbering offline → final numbers on sync with movement/khata/fiscal ref rewriting; idempotency key kind:recordId + Idempotency-Key header; same-key-different-body → 409.

✅ UI visibility is NOT security — sensitive-field masking (cost, margin, credit limit, tax breakdown, audit logs, stock value) enforced server-side too; forbidden fields absent from JSON/PDF/webhook/AI context.

✅ Marketplace orders never auto-create POs; demand never becomes a PO silently; GRN never posts unaccepted units; custody transfer books zero revenue.

✅ Money DECIMAL(18,4) / integer minor units — never binary floats; calculation trace stored on every priced line.

✅ Gapless fiscal numbering per branch+fiscal year; offline number blocks; cancelled numbers retained as CANCELLED.

✅ Feature disable/uninstall never deletes historical transactions (package lifecycle: Install/Enable/Update/Uninstall*/Delete*/Version History with 10-field manifest).

✅ Eight non-configurable invariants (append-only audit, immutable posted docs, idempotency, tenant scoping, retention floors, legal obligations) enforced by 4 build gates (hardcode linter, undefined-setting test, precedence test, fourth-industry test).

## 6.7 👥 User Roles & Permissions

✅ 11 owner-named personas: Owner · Manager · Cashier/Salesman · Accountant · Field Salesman · Warehouse/Storekeeper · Delivery Driver · Support Agent · Supplier/Vendor · Wholesale Customer/Dealer · Referral Agent/Mechanic.

✅ PRD full set adds 8 operational roles: Tenant Admin · Auditor (read-only everywhere) · Senior Cashier/Counter Supervisor · Order Taker · Recovery Officer · Purchasing Officer · Marketing · Platform Operator (no tenant data without recorded scoped authorization).

✅ Sensitive-field defaults: cost/margin hidden from Cashier, Field, Warehouse, Driver, Support; driver sees COD amount only; peers' staff performance hidden from non-managers; supplier bank/CNIC/commission gated.

✅ Model: permissions are data (<module>.<object>.<action>); effective = union minus denials; scope to branch/warehouse; AI permissions are a separate layer (ai.read/suggest/draft/execute/autonomous.<scope>, default View-Only, Level-4 Owner-only); role-driven landing (cashier→POS, salesman→Field, storekeeper→Warehouse); device approval required; AgentScheduler runs Owner/Manager main-window only.

✅ Approval matrix: Owner+Manager default; type×amount policies; step-up re-auth + reason + audit for void/refund/over-limit/price-override/credit-override/adjust-posting/journal/permission-change/restore/bulk-export.

## 6.8 🖼️ Screens & Surfaces

✅ 162 Arena surfaces (12 shell · 114 ERP · 36 portal/storefront) — every surface typed Page/Tab/Drawer/Modal/Sheet/Print with roles + status.

✅ 195 PRD screens across 10 surfaces: /app/* (59 workspaces + settings 30+ incl. workflows/builder, custom-fields, data-quality, sync/conflicts, ai/governance, domains, sla, whitelabel) · /admin/* · /pos/* (9) · /m/* (12–15 persona routes) · /m/shop · /vendor · /driver · /field/* (7) · /msg · /ext (browser extension = 10th surface).

✅ VCE (Vendor Commerce Ecosystem) 16 screens: portal, permissions, three-way ownership, fulfilment models, product governance, pricing, settlements, performance, compliance, tower, app-builder, policies.

✅ Every screen declares roles, field visibility, loading/empty/error/offline/stale/permission states, and is verified at 6 widths (360/768/1024/1280/1440/1920) with keyboard parity.

## 6.9 🔁 Workflows & User Journeys

✅ 5 mandatory operational workflows: (A) Demand→Procurement→GRN→Allocation→Fulfilment; (B) Marketplace order→verify→reserve→wave-pick→QC pack→dispatch→settlement; (C) Vendor purchasing→gate→bay→count→discrepancy→landed cost→approval→posting→putaway; (D) Warehouse→requisition→pick→SIV/challan/gate-pass→van custody→route sales→returns→settlement desk; (E) EOD reconciliation formula + cash handover → locked #DS.

✅ 22 acceptance-tested user flows (Arena): shift gate · offline-safe counter sale · wholesale+PDC · hold/recall · RMA+clawback · demand→AI-PO-draft→GRN→WhatsApp · stock take · adjust/transfer · supplier portal acceptance · price change w/ approval+effective date · marketplace settlement · device approval · backup/restore · storefront w/ My Garage + referral · messenger w/ attached record · workspace personalization · legacy import.

✅ PRD 18 gate journeys (J-01…J-18) incl. counter sale, offline drill (full trading day network-off, zero duplicates/lost sales), demand find-it/order-it/arrival/cannot-arrange, customer scan-to-order — "a screenshot is not evidence."

✅ 15-document traceable chain: #CD → #PR → #PO → #GE → #GRN → #SA → #PKL → #PKS → #SI → #DC → #GP → #POD → #DS (+ #SIV, #STR, #RTN, #STL).

✅ 6 named state machines (WFL-001..006): Multi-UOM order-to-cash · Credit-limit override (reason code mandatory) · Procure-to-pay & GRN (batch/lot mandatory before ledger increment on perishables) · Wave picking & bin dispatch · POS shift lifecycle (cash drop → Z reconciled) · Field van sales & debt collection.

## 6.10 📱 Mobile / PWA / Device Strategy

✅ Mandate (owner + ADR-005 + DOC-UX-005): mobile is NOT a resized desktop — /m/* is a complete dedicated Mobile ERP.

✅ 5-mode device experience: Desktop · Mobile · Tablet (user-selectable) · Kiosk (/m/shop?mode=kiosk, /pos/kiosk) · POS — device-aware, preference-aware, no hardcoded forcing; multi-signal hardware classifier (pointer/hover/touch/aspect/display-mode) across 8 hardware classes; SmartExperienceBanner with persistent per-user choice.

✅ Dedicated /m/* persona routes: dashboard · shop (B2B) · orders · customers · sales · inventory · delivery · warehouse (+receiving/picking/stocktake/transfers) · profile · settings.

✅ Two admin-switchable bottom bars: Classic Fixed (preserved 100%, safe-area inset) & Expandable Floating Tab Bar (ported from an MIT React-Native reference to pure React 19 + motion + lucide — zero RN dependencies; frosted/solid; drag scrubbing; integrated Shift drawer); switchable in Admin Panel / Theme Studio / /m/settings (when allowUserOverride).

✅ Mobile ergonomics: bottom nav = first 5 rail items by role; drawers→sheets; sticky header+bottom chrome ≤15% viewport (verified 12.7% at 390×844, 0px overflow); 44px targets; thumb-zone primary actions; single-handed right-hand flows; off-canvas edge indicator instead of FAB; standalone full-screen scanner (reticle, torch, camera switch, haptics, beep, staged queue, one-tap add); keyboard-aware layouts; swipe gestures "like Instagram/WhatsApp".

✅ PWA: installable, manifest shortcuts, offline-first (vite-plugin-pwa 2.0), registerType:'prompt' Safe-Update Guard — SW updates never wipe active POS carts/unsaved forms; reload deferred until transactions settle; iOS manual install path; update-now/later; forced only for security fixes after outbox flush.

✅ Wrappers: Capacitor 8.6 (Android/iOS) + Tauri 2.12 (Win/macOS) — same build; native bridge (ESC/POS BT/USB/network, drawer kick, scanner, share, haptics) with browser fallbacks; store distribution Phase 2 (Play/App/Amazon/Huawei).

✅ Device provisioning (PRD): owner-issued activation code, device identity proof, server-signed policy, scoped data package (20k SKUs ≤25MB no images / ≤120MB with thumbs); revoked device sync → 403 with queued work retained.

## 6.11 💾 Offline, Sync & Continuity

✅ Dexie 4 = local system of record (44 stores); outbox flush (start · every 15–20s · on online · 400ms after write; 5 retries → failed with retry button); server-wins masters, append-only ledgers (conflicts impossible by design), TMP reconciliation.

✅ Offline class per module (PRD): FULL (POS sale, field order, visit, collection, count capture) · CAPTURE (GRN, expense approval, journal) · READ (reports, ledger, settings) · ONLINE (provider payments, channel sync, restore).

✅ Offline policy: effective policy computed server-side + signed + cached; grace 2/7/30 days; clock-rollback >5min forces revalidation; queued work never deleted by expiry/logout/revocation and is exportable; per-transaction states saved→sending→accepted→needs-review→failed; storage guard warns at 80%; conflict-rate kill switch (>2% in 24h disables offline for device/module); offline sale blocked if cached available < requested.

✅ Sync: dependency-ordered exactly-once replay; server idempotency replays stored responses; change feed with monotonic cursor + tombstones + re-bootstrap; 5 configurable conflict policies (LWW · Highest-Role · Approval-Wins · Manual Review · Field Merge); writer epoch + fencing tokens; idle-day payload <20KB; 50 ops <30s on 3G.

✅ Continuity fallback (D-33): Google Apps Script + Sheets mirror normally, restricted writer in failover (sales capture/customer/payment/expense/demand/visit only — never stock reconciliation, journals, pricing); promotion only on two independent signals + 90-second decision; recovery gate; failback explicit only; user always sees writer authority/epoch/queue depth.

✅ Zero-downtime deploys: dist-next + stamped SW + atomic publish keeping one prior generation; stale-chunk guarded auto-reload (never twice in 10s, max 3 per 2min); Dexie versionchange closes/reloads older tabs; auto-refresh only in first 30s after load — never mid-shift (owner decision).

✅ Standalone static demo: self-contained file:// HTML + CRC-verified ZIP (5.7MB) — standing rule: rebuilt after every change (RAW-26).

## 6.12 🔐 Governance & Architecture

✅ 5-tier change governance: (1) never-change constitution (stack, tenancy, URLs, frontend preservation, financial invariants) · (2) may evolve (UX/workflow, logged) · (3) must be GUI-configurable · (4) needs ADR (any dependency/Dexie schema/route-prefix/migration change) · (5) needs PRD update (new module, pricing/tax formula, boundary change).

✅ 9 ADRs locked: ADR-001 Laravel 13 modular monolith at repo root /app/Modules/* (15 modules, 598 OpenAPI ops) + MariaDB 3-engine CI portability · ADR-002 sole tenant discriminator business_id / X-Business-Id (3 modes: single-tenant-multi-branch / SaaS / hybrid) · ADR-003 clean History URLs + legacy auto-upgrade · ADR-004 .env secrets vs 6-step onboarding wizard (never web-based .env installers) · ADR-005 dedicated /m/* + multi-signal device detection · ADR-006 Zero-Frontend-Rewrite + Dexie/SQLite outbox + no tokens in browser · ADR-007 documentation governance (10-pillar DOCS, metadata headers) · ADR-008 platform composition (Apps ≠ Modules ≠ Plugins ≠ Themes ≠ Skins ≠ Templates) · ADR-009 skins change colour only; Themes are installable experience/layout layers with marketplace lifecycle; Templates are installable document layouts.

✅ Owner Power Panel — 10-scope inheritance: GLOBAL > BUSINESS > BRANCH > MODULE > PAGE_COMPONENT > ROLE > USER > DEVICE > WORKFLOW > RECORD; typed settings, sliders, color/gradient pickers, conditional dependencies, validation, live previews, Draft→Validate→Diff→Publish→Version→Rollback; custom field builder (6/9 types done — 📌 file/image/calculated planned); delegated admin control (Owner decides what branch managers may touch).

✅ Deployment: Profile 1 shared hosting (cron-driven DB queue, no daemons) → Profile 2 VPS (Redis/Horizon/Meilisearch/Reverb — pure .env flips, zero rewrite) → Phase 3 SaaS (quota gates, custom domains, Super-Admin console); Google fallback D-33; 3-engine CI gate on every migration.

## 6.13 🔌 Integrations Catalog

| Domain | Status |
|--------|--------|
| ✅ In-app/manual | POS · Storefront · Wholesale · Field · Daraz · WooCommerce · Shopify · Amazon · PakWheels · OLX channels (enable/disable, markup, commission %, gateway fee, fixed PKR fees, shipping, COD share, provincial tax on fees, auto province detection + manual override) |
| ✅ Working | wa.me WhatsApp links · Raast static+dynamic QR payload · wallet TID capture · Ollama local LLM · ESC/POS via CSS print · Google Sheets (structure) |
| 🟨 Planned (🟨) | Raast webhook confirmation · WhatsApp Business Cloud API/BSP + SMS + SMTP · Google OAuth/Sheets live sync · scheduled report delivery (5 channels) |
| 📌 Blocked on credentials/SDK | FBR live via PRAL (POS-16) · marketplace seller APIs (ORD-08) · courier labels TCS/Leopards/M&P/DEX · Google OAuth (DSH-05) · native binaries (no SDK/Rust in sandbox) |
| 🔶 Backlog | WebUSB/Bluetooth ESC-POS streaming (BKL-002) · live ZATCA/FBR cryptographic signing (BKL-004) · route optimization (BKL-005) · predictive FEFO markdown (BKL-006) · multi-draft B2B baskets (BKL-003) · Amazon/Etsy/Noon/Alibaba/Walmart (PRD) · Meta catalogue feed only (D-60; scraping prohibited) |
| ✅ PRD-specified | Webhooks (HMAC-SHA256, backoff+jitter, DLQ, replay, dedup) · events 64 types/13 families · SSE/polling (never PHP-FPM workers) · WebSocket VPS-only · SDKs Phase 2/3 (JS/PHP → Python/Flutter/.NET) |

## 6.14 🗃️ Data Model Highlights

✅ 179 tables / 1,971 columns (SQL 2% authored — 3 of 179; 📌 GAP-BE-01) · every business row: ULID id, version, updated_at, deleted_at, origin_node + business_id scope · soft delete + tombstone in change feed · line snapshots of price/tax/description · stock movements point at documents, never users · demand links product+customer+promise→PO/GRN/sale · channel order↔sale one-to-one (import idempotency is a data constraint).

✅ Catalogue: products(29 cols) + barcodes + fitments + product_suppliers + price_levels + prices + price_history + product_costs + product_alt_codes · inventory: stock_levels, movements(12), adjustments, transfers, counts, lots, serials, reservations(10) · sales: carts, sales_invoices(31), quotations, orders(20)+timeline, returns, deliveries(16), delivery_routes, customer_demands(13), sales_visits, consignments · finance: payments, cheques, cash_sessions, journals, reconciliation_sessions, fiscal_submissions(15) · growth: leads, deals, campaigns, loyalty_ledger · platform: saved_views, dashboards, report_schedules, imports, merges, settings, offline_selling_policy, audit_log, outbox, idempotency_keys, sync_operations/conflicts/cursors, device_data_packages, backups · AI: ai_providers, ai_usage, agents/agent_runs/agent_tools/agent_approvals/agent_memory, knowledge_sources/chunks, custom_fields(+values) · v3.2: domains(+dns/ssl/health), sla_policies/timers, workflow_definitions/instances, vendors(18)/vendor_plans/commission_rules/listings/settlements/performance_metrics/compliance_documents, inventory_ownership_records(11 three-way ownership), fx_rates, whitelabel_settings, pwa_installations, abandoned_carts, return_inspections/dispositions · i18n adds 9 tables.

---

# PART C — HIDDEN & IMPLIED REQUIREMENTS 🕵️💡

## 7. 🕵️ Hidden Requirements (binding, but stated between the lines)

🔒 Preservation law is absolute — the strongest recurring implicit rule: zero frontend rewrites across backend cutover; frozen Classic theme untouched; non-destructive PRD addenda preserving 100% of v3.2 baseline counts; historical decisions never overwritten without recorded rationale; legacy #/... bookmarks and printed QR codes must work forever via auto-upgrade.

🔒 Every client-side mask needs a server twin — RBAC masking implemented "symmetrically" in server.ts must be mirrored in Laravel; quota gates server-side; TenantScopeMiddleware is the isolation authority; cross-tenant leak in any layer = release blocker.

🔒 Permission change must purge restricted data from memory AND DOM (stripEntityContext: true), not just redirect.

💾 Transaction-aware updates — SW update may only apply when carts/forms settle; a cashier's cart must never be lost to a deploy; an open tab keeps the old build until reload (support guidance documented).

💾 Idempotency everywhere — retries after offline flush must never double-post; TMP→final renumbering must rewrite every reference; failover replay must produce zero duplicate financial documents (NFR-DR-04).

⚖️ Honesty as a requirement — offline pill must equal outbox rows; fee defaults labelled "unverified" until Owner confirms; zero-inflation rule (unbuilt items listed NEEDS ENHANCEMENT/PLANNED, never counted done); "implemented" and "tested" are separate statuses; a screenshot is not evidence.

🧪 Regression gate — test-count trajectory (37→119→122→127→135, "0 failing, 0 skipped") tracked in every audit; every fixed defect gets a permanent regression test; assertions never weakened to pass.

🧩 Bulk convenience may never defeat a control gate — "Pick All" bypass removed; verification starts empty; over-pick blocked.

🧩 Financial workflows never merge transactions — batch invoicing = per-customer atomic transaction, unique number, separate ledger.

🧩 Config > hardcode for unresolved business questions — when a fact is unknown, make it a setting with a safe default and flag the assumption (never invent business facts).

📄 Append-only history — raw owner prompts preserved verbatim (secrets redacted), separate from interpretation/decision/implementation records; the raw log is the historical record, implementation docs the technical record.

🎨 Accessibility implied by audits: zero unlabelled icon buttons, contrast test fails the build, RTL logical properties, mobile sheets bound to visualViewport, kbd hints have their own size floor.

🚀 Deliverable continuity — rebuild static demo ZIP + SOT export packs after every change (RAW-26 standing rule).

🧪 Functional verification protocol (RAW-21 §26): every setting tested across 12 steps (change→display→behavior→preview→min→max→mid→save→reopen→persist→inheritance→role); every business calculation consistent across screens; AI tested for privacy boundaries; cross-device matrix desktop/tablet/mobile/PWA/browsers/demo.

## 8. 💡 Implied Business Needs (read from decisions, not statements)

🏪 The business runs on trust credit (Khata) — aging, PDC discipline, and bounced-cheque handling are as critical as the sale itself.

🚐 Van distribution is a control problem, not just logistics — the EOD settlement formula exists because stock and cash walk out the door daily with one person.

📱 Staff are field-mobile first — salesmen, drivers, and storekeepers work on phones in 3G/dead zones; desktop is for Owner/Manager/Accountant.

🧾 Pakistan regulatory reality — FBR fiscalization is treated as an adapter (off until registered), WHT 6A and provincial taxes are modeled per-channel, CNIC/NTN capture at thresholds: the system must evidence obligations, never claim compliance (D-48).

🛒 Marketplace operations need platform SLAs (Daraz 24–48h) — hence reservation-on-import and the no-auto-PO rule.

👥 Multi-tenant ambition is real but deferred — codebase already carries business_id scoping, quota entities, subscription UI: the owner intends SaaS eventually (Horizon 3).

🤖 AI must be cheap first — local engines → Ollama → paid cloud only via server; cost visibility per provider; zero unnecessary paid dependencies.

📦 Pack-size commerce — spark plugs/bulbs/filters sold as pcs/box/carton with conversion discounts (5% box, 10% carton): pricing math must be unit-aware everywhere.

🏬 Catalogue is messy in reality — the product must survive 133 wholesale>retail rows, missing barcodes, and orphan variants without breaking (draft-first import).

## 9. ⚠️ Open Decisions & Contradictions (need owner adjudication)

⚠️ Skin naming conflict: brief names 8 skins (-HBC-Core-Slate…-HBC-Minimal-Paper); Arena ships 17 contrast-tested skins with different names; AiStudio tracks 3 experience themes. Mapping never finalized.

⚠️ Typography history: early Arena build used 13.5px base / 11.5px floor; owner later mandated industry floors (16px+ mobile). Newer floors supersede — old references still exist in docs.

⚠️ Shell count: brief says 4 structural shells; SOT tracks 3 experience themes — mapping unsettled.

⚠️ Two F-key maps (RAW-16 F2–F10 vs blueprint F1–F12 variants) — one canonical keymap needed.

⚠️ Role naming: owner persona list (11) vs PRD operational roles (19) — the merged RBAC matrix needs one authoritative table.

⚠️ TanStack Table v8 (owner lock) vs v9 (decision D-98 keep v9) — formally reconciled as D-98 but contradicts the owner's literal stack list.

⚠️ Multi-tenancy: owner vision = one business; constitution = SaaS-ready 3 modes. Intentional (future tier) but must stay invisible until activated.

⚠️ Auto-refresh window (30s) vs stale chunks — residual known limitation, owner-accepted.

⚠️ Unresolved hybrid business decisions (configurable, awaiting Owner): tax registration/province/Tier-1/NTN-STRN · meaning of legacy Wholesale column · 12 zero-price SKUs & 23 colour variants live-or-drafts · branch list + opening stock · marketplace fee defaults (research values flagged unverified) · commission rate (3% set as default) · khata over-limit mode (approval default).

---

# PART D — 🔍 DEEP MISSING AUDIT

📌 = already documented as missing inside the project · 🆕 = newly identified by this audit · 🔴🟠🟡 = urgency

## 10.1 🔁 Missing Workflows

📌 🔴 Laravel/MariaDB production cutover (GAP-BE-01..04): 176/179 tables, 598 API controllers, Sanctum DB auth, Pest 4 suite — the product cannot go live on the preview adapter.

📌 🔴 Marketplace live sync (ORD-08): Daraz Seller Center, Shopify/Woo webhooks, tracking upload, settlement import.

📌 🔴 Messaging providers (MSG-05): WhatsApp BSP, SMS gateway, SMTP — wa.me links only today; automated demand-arrival alerts depend on it.

📌 🔴 FBR live fiscalization (POS-16): PRAL credentials; exception console exists, transmission does not.

📌 🟠 Quotation → SO → Invoice → Challan chain — quotations exist, the full conversion chain is only partially wired.

📌 🟠 Serial/batch/expiry + FEFO quarantine lifecycle — spec'd (lots/serials tables, FEFO-directed picking) but not built in the web layer.

📌 🟠 Kits/bundles & putaway rules — identified in R1 gaps, still open.

📌 🟡 Drafts/reviews offline queue; scheduled price-change auto-application; GL export; AI route-grouped challans; storefront as public SEO entry with self-service returns.

🆕 🟠 Supplier claim-to-credit closure loop — damaged → quarantine → claim exists; the return journey (credit note received → payable adjusted → claim closed with evidence) has no defined end-state workflow.

🆕 🟠 Inter-branch stock request workflow — transfers exist, but a branch requesting stock from another branch (request → approve → transfer → receive) is not modeled.

🆕 🟠 Shift handover between cashiers — blind close exists; mid-day handover with float verification (G-OPS-1 multi-till/handover) is only a gap ID.

🆕 🟠 Standing/recurring orders — workshops buy weekly; no recurring-order or auto-replenishment subscription workflow for dealers.

🆕 🟡 Warranty claim lifecycle — warranty screen exists; claim registration → supplier warranty recovery → customer replacement flow undefined.

🆕 🟡 Layaway / installment plans (G-SAL-2 identified, never designed) — common in Pakistani wholesale.

🆕 🟡 Stocktake variance investigation — variance posts to ledger; a follow-up investigation → adjustment-approval → root-cause loop is thin.

🆕 🟡 WhatsApp ordering bot — customers already order via WhatsApp; message → demand draft → staff confirm flow missing.

🆕 🟡 Nightly auto-reconciliation — cash drawer vs ledger vs bank statement auto-match with exception list.

## 10.2 🗃️ Missing Entities & Relationships

📌 🔴 176/179 SQL tables (SQL layer at 2%) · 24 OpenAPI operations for new capabilities not yet in contract · 5 unsectioned tables (B-01) · custom-field types file/image/calculated backend (GAP-CF-01).

📌 🟠 HS codes per product, OEM cross-refs, competitor price history as a first-class entity (Competitor Watch agent has no price-history table in Arena Dexie).

🆕 🟠 Salesman security-deposit ledger — settlement controls charge shortages to "the salesman's security deposit," but no deposit/ledger entity exists in Arena's Dexie schema.

🆕 🟠 Shortage investigation case entity (linking #DS discrepancy → supervisor sign-off → resolution record).

🆕 🟡 Approval delegation entity (PRD workflow engine names delegation; no table/UI in Arena).

🆕 🟡 Push subscription entity (needs Laravel/web push; notification centre is in-app only).

🆕 🟡 Vehicle documents for van fleet (registration, insurance expiry alerts) — fleet registry covers capacity/driver only.

🆕 🟡 Supplier contract documents + fee re-verification calendar (fee registry stores URL/date/unverified flag; no scheduled re-check job).

🆕 🟡 Label/print batch history (which barcode batch was printed when, for recall scenarios).

## 10.3 🖼️ Missing Screens & Modules

📌 🟠 195 PRD screens vs 162 Arena surfaces — union gap includes: report builder (/app/reports/builder), workflow builder + monitor, CRM leads/deals pipeline, tasks, campaigns, abandoned carts, SLA monitor, document intake/OCR hub, domains/white-label screens, VCE 16 screens, browser-extension surface, 6 language admin screens, sync-conflicts console, data-quality dashboard.

📌 🟠 POS quick-key groups (FEATURE_AUDIT: the only "Missing" row).

🆕 🟠 Bin/rack floor-map visualization — bin coordinate system defined (A-04-B-12) but no visual map screen for putaway/picking guidance.

🆕 🟠 Geo route planner map — Route Sequencer is geo-mapped in the van PRD register; no map UI exists in Arena screens.

🆕 🟡 Permission simulator screen ("what can this person do and see" — PRD §15.1, not built).

🆕 🟡 Demand conversion analytics view (win-rate, sourcing time per demand).

🆕 🟡 Owner daily-brief screen (one-glance mobile "what needs me today" — exception pills exist on desktop dashboard only).

🆕 🟡 Customer-facing order tracking page (tracking link exists in dispatch; no public tracking surface beyond portal order list).

## 10.4 👥 Missing Roles & Permissions

📌 🟠 PRD's 8 extra roles (Tenant Admin, Auditor, Senior Cashier, Order Taker, Recovery Officer, Purchasing Officer, Marketing, Platform Operator) absent from Arena's role set.

📌 🟠 Separation of duties (creator cannot be sole approver of PO/expense/journal/credit override) — spec'd in PRD-AUTH-006, not enforced in Arena.

🆕 🟠 Approver delegation / out-of-office — approval matrix has no delegation path; queues stall when the approver is absent.

🆕 🟡 Time-bound permissions (e.g., Acting Manager for a day); role expirations for seasonal staff.

🆕 🟡 Record-level co-editing locks (two staff opening the same PO for edit — last-writer wins silently today).

🆕 🟡 Customer-portal sub-users (a dealer's accountant vs purchaser seeing different prices/documents).

## 10.5 ⚙️ Missing Automation Opportunities

📌 🔴 Server-side agent cron (GAP-AGT-01): 10 agents run as preview simulation; need Laravel Horizon/Schedule.

📌 🟠 Auto-send PO to supplier (email/WhatsApp) after approval; auto price/stock publish to channels; auto khata reminders on aging thresholds; auto quarantine transfer for near-expiry batches; scheduled backup-restore verification drill.

🆕 🟠 Auto data-quality scans — the 94-category drift / wholesale>retail detection runs only at import; make it a scheduled agent with an ops queue.

🆕 🟠 Demand→PO auto-draft on GRN shortfall — shortage queue exists; auto-generating the replacement PO draft (with approval) is manual today.

🆕 🟡 Dynamic agent intervals (increase Stockout Watch frequency when market-short spikes); agent cross-correlation (one root-cause card merging related findings); auto-apply safe agent actions with Undo.

🆕 🟡 Auto FX-rate refresh for the 7-currency indicator (manual rates today).

🆕 🟡 Auto-archival of closed shifts/demands beyond retention with restore-from-archive flow.

## 10.6 🔌 Missing Integrations

📌 🔴 All "blocked" rows in §6.13 (marketplaces, WhatsApp BSP/SMS/SMTP, FBR live, Google OAuth, courier labels, Raast webhook, WebUSB printing, native binaries).

🆕 🟠 Bank statement feeds / e-statement import for auto-reconciliation (manual bank book today).

🆕 🟠 Accounting export targets — QuickBooks-style GL export is listed, but a defined chart-of-accounts mapping UI + scheduled export is missing.

🆕 🟠 Channel availability publishing — push stock counts/lead-times to storefront/marketplaces (currently import-only).

🆕 🟡 SMS OTP provider for customer portal login (OTP is spec'd, no provider wired).

🆕 🟡 Vehicle fitment data source (VIN/plate decode API) to enrich the 9-row fitment dataset.

🆕 🟡 Online card gateway (Stripe/Tap/local PSP) — card payments are terminal-capture only.

🆕 🟡 Inventory/price syndication to Google Business / WhatsApp Catalog for counter discovery.

## 10.7 📊 Missing Reporting & Analytics

📌 🟠 Report builder (PRD FR-RPT: user-defined reports/schedules — Arena has fixed reports only); scheduled delivery via 5 channels; GL export; Google Sheets live sync.

🆕 🟠 Supplier scorecard — on-time-delivery %, defect %, price stability (PRD has vendor performance_metrics entity; no report).

🆕 🟠 Realized vs projected channel profitability — the reverse-pricing engine projects; no report closes the loop with actual marketplace settlements.

🆕 🟠 Cash-flow forecast from PDC dates + khata aging + payables due.

🆕 🟡 Demand conversion funnel & sourcing-time report; stock turnover/dead-stock valuation report; staff performance leaderboard (role-gated); tax liability summary per period; margin-erosion alert report (price vs cost drift over time).

🆕 🟡 Basket/market-basket analysis (which parts sell together — feeds alternatives engine); dealer retention cohorts; price-elasticity experiments.

🆕 📱 Mobile KPI widget set (owner glances at phone: today's cash, top exceptions, shift status — dashboard is desktop-first).

## 10.8 🤖 Missing AI & Agent Capabilities

📌 🔴 Cloud-LLM refinement endpoint (needs Laravel POST /ai/generate); server-side agent cron; AI translation diff-review UI; custom-field calculated-type intelligence.

📌 🔶 Experimental (logged, not built): voice-to-order transcription · AR shelf-tag margin overlay · autonomous AMR warehouse routing.

🆕 🟠 Photo → part identification (snap a photo of an unknown part → candidate SKUs via image search/fitment) — high-value for counter staff facing unlisted parts.

🆕 🟠 Agentic multi-step workflows with approval chains — agents currently detect + suggest one action; chains (detect low stock → draft PO → route to approver → notify supplier) need the PRD workflow engine wired to agents.

🆕 🟠 Role copilots — the AI modal is generic; a Cashier copilot (find part, check price rules), Accountant copilot (reconcile, aging narrative), Owner copilot (daily exception narrative) would match the persona model.

🆕 🟡 Urdu/Roman-Urdu voice search & quantity entry (PRD names it L-xx voice input; not built).

🆕 🟡 AI negotiation brief per supplier (price history, volumes, alternatives → talking points); AI-generated listing content per marketplace channel (Daraz/Shopify-specific copy); AI chart Q&A on the BI toggle; agent autonomy levels alignment (PRD's 4+ levels vs Arena's staged AI).

## 10.9 🏭 Missing Operational Processes

📌 🟠 Staff onboarding checklist (G-OPS-4); data-retention enforcement schedule; hardware profile testing for native print (PRN-05/06 blocked on hardware list).

🆕 🟠 Fee re-verification ritual — marketplace fee registry stores unverified research values; no scheduled re-check + owner confirmation workflow exists.

🆕 🟠 Cycle-count calendar — stock take works; no scheduled per-bin/per-category counting plan with coverage tracking.

🆕 🟡 Branch daily opening/closing checklist (gate open → float verify → tray check → close → Z reconcile) as a guided flow.

🆕 🟡 Marketplace SLA breach escalation path (SLA Breach agent exists; the human escalation chain — who gets notified at what threshold — undefined).

🆕 🟡 Seasonal demand planning ritual (summer coolant/winter batteries) — replenishment engine is reactive only.

🆕 🟡 Go-live runbooks exist for deploy; add incident runbooks (sync failure, printer down, device lost) keyed to the support guidance already written.

---

# PART E — 🚀 RECOMMENDED MISSING FEATURES & ENHANCEMENTS

Evaluation frame: modern Business OS · ERP · AI-first platform · mobile-first ecosystem. Each item: what → why → priority. Nothing here contradicts the owner's preservation law — all additive.

## 11.1 📱 Mobile-First Architecture (dedicated, never resized desktop)

🔴 Dedicated mobile module suites per persona — extend /m/* beyond dashboard/orders/inventory: a Cashier mobile POS mode (full cart + pay flow thumb-optimized), a Purchaser mobile GRN (scan-receive at the dock, not a desktop table), an Accountant mobile approvals (approve PO/payments from phone). Why: today mobile covers manager/field/warehouse personas; three in-building roles still depend on desktop.

🔴 Offline-first mobile data strategy — prefetch route data (customers + last 30 prices + stock snapshot) to the device before the van leaves; package sizing already spec'd (≤25MB/20k SKUs) but not wired per-route.

🟠 Home-screen widgets / quick actions (PWA shortcuts exist; add OS-level quick tiles: New Sale, Scan, Approvals, Today's Cash).

🟠 Mobile-native biometric unlock (fingerprint via Capacitor) for POS login + Manager step-up — PIN entry at a busy counter is friction.

🟡 Adaptive offline banner with "last sync 4m ago" and per-module online/offline chips so staff always know what will queue.

## 11.2 💾 Offline-First & Sync-First PWA

🔴 Sync-conflicts console (route spec'd /app/sync/conflicts, not built) — surface conflicts with the 5 resolution policies (LWW/Approval/Manual/Field-merge) as a reviewable queue.

🔴 Queue priority + dependency visualization — show the outbox as an ordered, dependency-aware list (sale → its payment), with per-item retry/inspect; staff currently see only a count.

🟠 Conflict-rate telemetry dashboard (the PRD kill-switch needs a visible metric: conflicts/24h per device/module).

🟠 Background sync via Background Sync API + periodic SW sync where supported (queue drains even when tab is closed).

🟡 Storage guard UX (warn at 80%, read-only floor — spec'd, needs implementation) + one-tap "archive old shifts/demands" cleanup.

## 11.3 👆 Native Mobile UX Patterns

🟠 Gesture layer — swipe between cart tabs, pull-to-refresh lists, long-press bulk-select, edge-swipe back (Instagram/WhatsApp parity the owner named in RAW-22).

🟠 Sticky contextual action bar per mobile screen (primary action always in thumb zone: Charge / Receive / Approve) — currently per-screen and inconsistent.

🟡 Number pad everywhere money is typed on mobile (keypad component exists in POS; extend to discounts, collections, expenses).

🟡 Camera-first entity creation — product photo → AI-suggested category/brand/specs → one-confirm save (ties to 10.8 photo identification).

## 11.4 🚐 Field Operations Workflows

🔴 Live route tracking + visit check-in — GPS check-in at customer (geo-verified), auto-visit log, beat deviation alerts; PRD has delivery_routes + geofence POD spec'd but unbuilt.

🔴 Van EOD settlement on mobile — the settlement desk flow should run from the van (count-by-scan → formula auto-computed → shortage flagged → supervisor e-sign) instead of returning to the warehouse first.

🟠 Offline challan & gate-pass printing via Bluetooth thermal from the van (SIV/DC/GP already document-types; mobile print path needs the native bridge build).

🟠 Route-plan optimizer (light) — sequence stops by geography/visit-frequency (BKL-005 is full optimization; a simple nearest-stop ordering delivers 80% value now).

🟡 Salesman scorecard in-app (own sales, collections, shortage history — self-service, role-scoped).

## 11.5 🔄 Cross-Device Continuity & Zero-Context-Loss

🔴 "Continue where you left" universal resume — a session-scoped context (last record, drawer, filters, cart) that follows the user across devices (phone → desktop) via the account, not just per-device Dexie.

🟠 Cart/draft handoff — push the current POS cart or half-filled PO to another device/tab with one tap ("continue on desktop").

🟠 Cross-tab co-editing locks (from 10.4) — presence indicator + soft lock + take-over, so two staff never silently overwrite one PO.

🟡 Deep-link everything from notifications (already done in-app) — extend to WhatsApp/SMS outbound messages carrying deep links back into the exact record.

## 11.6 🤖 AI Copilots & Agents

🔴 Ship the agent cron + agent action-chains (10.5 + 10.8): detect → draft → route for approval → notify, with the PRD autonomy levels (default Suggest, Execute-with-Approval for money/stock).

🟠 Photo part-identification (10.8) — the highest-leverage AI feature for an auto-parts counter.

🟠 Owner daily brief — one narrative digest (yesterday's cash vs expected, aging movement, stockouts, fee anomalies, agent findings) generated locally at open, on mobile.

🟠 AI copilot inside the Power Panel — "explain this setting's scope and blast radius" + "what changes did my manager make this week" (config diff narratives).

🟡 Voice order capture (Urdu/Roman Urdu) — record a customer's phone order → structured demand draft with confirm-before-save (EXP-001 upgraded from experimental to planned).

🟡 Seasonal demand-forecast agent — extend Reorder with festival/season signals (ramadan/rainy-season coolant patterns from own history).

## 11.7 ⚡ Workflow Automation

🔴 Visual workflow builder — PRD ships workflow_definitions + /app/settings/workflows/builder spec; Arena has approval matrices only. Build the rule UI (trigger → condition → action → approval → SLA) — this is the Power Panel's natural sibling for process (not just settings).

🟠 Auto-demand consolidation → PO on schedule (nightly): open demand lines + reorder points → grouped draft POs per supplier, awaiting one Owner/Manager approval.

🟠 Event webhooks outbound (HMAC-signed, spec'd) so the owner can later plug accounting/BI tools without bespoke work.

🟡 Rule-based price floors per channel — auto-flag (not auto-change) any channel price that would breach margin floor after fee changes.

## 11.8 👥 Collaboration Capabilities

🟠 @mentions + record-thread chat — threads exist per record; add @staff mentions with notification-center routing and read receipts for internal coordination (e.g., "verify this GRN line @Warehouse").

🟠 Shared views & dashboards — saved views are per-user; add team-shared saved views/filters (Owner publishes a "Morning Exceptions" view to Managers).

🟡 Presence — who else has this record open / is on shift (small avatar cluster in the top bar).

🟡 Shift-annotated activity feed — the Activity Dashboard timeline (exists) with staff notes pinned to events.

## 11.9 🏢 Enterprise Scalability

🔴 Execute the backend cutover plan (GAP-BE-01..04) with the 3-engine CI gate — this is the scalability milestone; everything else in this section assumes it.

🟠 Read-model/search split — Meilisearch for catalogue search at 50k+ SKUs (Profile 2 flip exists); keep Dexie for offline.

🟠 Data volume readiness — the PRD's synthetic capacity fixtures (50k products / 100k customers / 500k documents) should become a standing perf suite before SaaS.

🟡 Multi-warehouse reservation arbitration — reservations expire (7d default); add fair allocation policy when two channels (POS vs marketplace) contend for the last units (first-reserve-wins with audited override exists; contention alerting doesn't).

🟡 SaaS onboarding pilot — run one pilot tenant in hybrid mode to validate business_id isolation end-to-end before Horizon 3.

## 11.10 🔒 Security & Governance

🟠 Passkeys/TOTP + biometric unlock (PRD-spec'd, Arena missing) — bring the PRD identity spec into the web layer with the cutover.

🟠 Permission simulator screen (10.4) — governance without it is guesswork for the Owner.

🟠 Audit-log anomaly view — hash chain exists; add a weekly integrity attestation + tamper alert surfaced to Owner (not just a verify button).

🟡 Data-retention automation per the PRD schedule (business 7y / fiscal 6y / security 12m / AI 90d) as a scheduled job with an Owner-visible report.

🟡 Secrets rotation calendar — AI keys, BSP tokens, FBR credentials with expiry alerts (credentials live server-side already; the calendar doesn't exist).

## 11.11 ⚡ Performance & Usability

🟠 50k-row fixture suite (QA backlog item) — virtualization is implemented; prove it at design capacity with budgets (POS post 250ms p95, LCP ≤2.0s, INP ≤200ms).

🟠 Offline search index — catalogue search currently queries Dexie; prebuilt trigram index for sub-50ms search of 50k SKUs offline.

🟡 Per-asset SW cache strategies (F-03 scheduled) — module chunks get stale-while-revalidate, seed data cache-first.

🟡 Print-preview at true paper size in-app (PRD-spec'd mm-accurate preview exists in AiStudio Print Studio; unify into Arena studios).

🟡 Reduce first-load further — 307KB gz today; code-split the shell's rarely-used docks (Audio Studio, Theme Studio) behind first interaction.

---

📎 CLOSING NOTE — What this audit did NOT find

No requirement in any source conflicts with the preservation law; every 🚀 recommendation above is additive.

The single production blocker remains the Laravel/MariaDB cutover (GAP-BE-01..04) plus the credential-gated integrations (FBR, marketplaces, WhatsApp BSP, couriers) — all explicitly blocked items with owners identified, not silent gaps.

The strongest hidden pattern across 27 raw directives: the owner trusts nothing until it is verified against real behavior — every audit state (Working / Needs enhancement / Missing-Broken), test gate, and "unverified" flag exists because of that. Any future work should keep evidence-per-feature as the definition of done.