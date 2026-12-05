# Haseeb Autos ERP — Clean Aligned Source-of-Truth (SOT) & Design Tokens Package (`v3.3.5-SOT`)

- **Package Name**: `Haseeb-Autos-ERP-SOT-v3.3.5`
- **Generated**: `2026-12-04`
- **Baseline**: `v3.2-SOT` (`184` core reqs, `362` features, `195` screens, `179` tables, `598` API ops, `D-01`–`D-92`) + `v3.3.5-SOT` Owner Modernization Addenda (`PRD-OPP-001`..`PRD-DEMO-009`, `D-93`–`D-98`, `RAW-21`–`RAW-24`)
- **Total Curated Files**: `147` (including this manifest)
- **Clean Scope**: Contains only active, aligned Source-of-Truth governance files, PRDs, 10-pillar documentation, and two screen-free `DESIGN-TOKENS/` packages (`v1-pure-tokens-only` and `v2-tokens-with-mock-data`) — zero archived history, zero superseded drafts, and zero broken archive cross-references.

---

## Included Design Token Packages (`DESIGN-TOKENS/`)

1. **`DESIGN-TOKENS/v1-pure-tokens-only/`** (Individual standalone ZIP: `exports/Haseeb-Autos-ERP-Design-Tokens-v1-Pure-Tokens.zip` · Route: `GET /api/exports/design-tokens-v1`):
   - Pure token engine (`packages/tokens/*`), global CSS variables & small-screen readability guards (`css/index.css`), Live Typography Studio (`typography/typographyStudio.ts` enforcing `16px+` mobile body, `14px+` desktop body, `450+` mobile/dark weights, zero `<400` thin weights), 4 Visual Skins (`hbc-atlas`, `hbc-aurora`, `hbc-bazaar`, `hbc-classic-pro`), and 3 Experience Theme token definitions (`hbc-branded-enterprise`, `nextgen-enterprise`, `enterprise-classic`).
   - **Zero screen components, zero layouts, zero mock data.**
2. **`DESIGN-TOKENS/v2-tokens-with-mock-data/`** (Individual standalone ZIP: `exports/Haseeb-Autos-ERP-Design-Tokens-v2-Tokens-And-Mock-Data.zip` · Route: `GET /api/exports/design-tokens-v2`):
   - Everything in Version 1 **plus** the complete relational ERP seed dataset and pure domain helpers (`mock-data/seed.ts`, `types.ts`, `knowledgeGraph.ts`, `pricing.ts`, `inventory.ts`, `currency.ts`, `platformGovernance.ts`, `security.ts`, `ownerPowerPanel.ts`).
   - **Zero screen components and zero page layouts.**

---

## Recommended Reading Order for Starting a New Project

1. `ROOT-GOVERNANCE/AGENTS.md` & `ROOT-GOVERNANCE/DECISION_HIERARCHY.md` — Onboarding protocol & authority rules.
2. `ROOT-GOVERNANCE/PROJECT_STATUS.md` — Verified current build/test health (`127/127` unit tests) and exact production cutover boundaries.
3. `PRDs/FINAL-UPDATED-PRDs/README.md` + `01-Master-PRD` through `04-Implementation-Specification` — Authoritative product, backend, frontend, and acceptance specs.
4. `DESIGN-TOKENS/README.md` & `DOCS/07-UX-UI/DESIGN_PRINCIPLES.md` — Pure tokens, industry-standard typography floors (Google M3, Amazon Cloudscape, Shopify Polaris, Walmart, WhatsApp/Instagram, WordPress), and V1/V2 token bundles.
5. `DOCS/04-REQUIREMENTS/REQUIREMENTS_MASTER.md`, `FEATURE_REGISTRY.md`, `REQUIREMENTS_TRACEABILITY.md`, and `GAP_ANALYSIS.md` — Complete verified scope plus honest `NEEDS ENHANCEMENT` / `PLANNED` list.
6. `DOCS/06-WORKLOGS/RAW_INPUT_LOG.md` — Verbatim Owner directives (`RAW-21`–`RAW-24`).

---

## Complete Tracked File Inventory

| # | Group | Relative Path Inside Package | Version | Last Updated | Size |
| :---: | :--- | :--- | :---: | :---: | :---: |
| 1 | Root Governance | `ROOT-GOVERNANCE/README.md` | `6.0.0` | `2026-11-21` | 13 KB |
| 2 | Root Governance | `ROOT-GOVERNANCE/PROJECT_STATUS.md` | `6.7.0` | `2026-12-04` | 21 KB |
| 3 | Root Governance | `ROOT-GOVERNANCE/AGENTS.md` | `7.0.0` | `2026-11-21` | 11 KB |
| 4 | Root Governance | `ROOT-GOVERNANCE/AI_RULES.md` | `7.0.0` | `2026-11-21` | 7 KB |
| 5 | Root Governance | `ROOT-GOVERNANCE/DECISION_HIERARCHY.md` | `6.0.0` | `2026-11-21` | 6 KB |
| 6 | Root Governance | `ROOT-GOVERNANCE/VISION.md` | `6.0.0` | `2026-11-21` | 7 KB |
| 7 | Root Governance | `ROOT-GOVERNANCE/CLAUDE.md` | `6.0.0` | `2026-11-21` | 9 KB |
| 8 | Root Governance | `ROOT-GOVERNANCE/COPILOT.md` | `6.0.0` | `2026-11-21` | 6 KB |
| 9 | SOT PRDs | `PRDs/FINAL-UPDATED-PRDs/README.md` | `v3.3.5-SOT` | `2026-12-04` | 5 KB |
| 10 | SOT PRDs | `PRDs/FINAL-UPDATED-PRDs/01-Master-PRD/Haseeb Autos ERP - 01-Comprehensive-PRD-v3.1-SOT-PRD.md` | `v3.3.5-SOT` | `2026-12-04` | 452 KB |
| 11 | SOT PRDs | `PRDs/FINAL-UPDATED-PRDs/02-Backend-PRD/Haseeb Autos ERP - 02-Backend-Technical-PRD-v3.1-SOT-PRD.md` | `v3.3.5-SOT` | `2026-12-04` | 194 KB |
| 12 | SOT PRDs | `PRDs/FINAL-UPDATED-PRDs/03-Frontend-PRD/Haseeb Autos ERP - 03-Frontend-Technical-PRD-v3.1-SOT-PRD.md` | `v3.3.5-SOT` | `2026-12-04` | 266 KB |
| 13 | SOT PRDs | `PRDs/FINAL-UPDATED-PRDs/04-Implementation-Specification/Haseeb Autos ERP - 04-Implementation-Integration-Acceptance-v3.1-SOT-PRD.md` | `v3.3.5-SOT` | `2026-12-04` | 111 KB |
| 14 | DOCS / 00-INDEX | `DOCS/00-INDEX/MASTER_PROJECT_KNOWLEDGE_BASE.md` | `3.8.0` | `2026-12-04` | 15 KB |
| 15 | DOCS / 00-INDEX | `DOCS/00-INDEX/DOCUMENT_REGISTRY.md` | `6.2.0` | `2026-12-04` | 10 KB |
| 16 | DOCS / 00-INDEX | `DOCS/00-INDEX/DOCUMENT_MAP.md` | `3.6.0` | `2026-11-15` | 9 KB |
| 17 | DOCS / 01-GOVERNANCE | `DOCS/01-GOVERNANCE/PRODUCT_VISION_AND_PLATFORM_PRINCIPLES.md` | `3.6.0` | `2026-11-15` | 11 KB |
| 18 | DOCS / 01-GOVERNANCE | `DOCS/01-GOVERNANCE/PROJECT_GOVERNANCE.md` | `3.7.0` | `2026-11-21` | 4 KB |
| 19 | DOCS / 01-GOVERNANCE | `DOCS/01-GOVERNANCE/REQUIREMENTS_GOVERNANCE.md` | `3.1.0` | `2026-11-21` | 4 KB |
| 20 | DOCS / 01-GOVERNANCE | `DOCS/01-GOVERNANCE/DOCUMENTATION_STANDARDS.md` | `3.6.0` | `2026-11-15` | 4 KB |
| 21 | DOCS / 01-GOVERNANCE | `DOCS/01-GOVERNANCE/SHOP_SURFACE_BOUNDARIES.md` | `3.6.0` | `2026-11-15` | 7 KB |
| 22 | DOCS / 02-ARCHITECTURE | `DOCS/02-ARCHITECTURE/ARCHITECTURE_COMPLIANCE_MASTER.md` | `3.7.0` | `2026-11-21` | 9 KB |
| 23 | DOCS / 02-ARCHITECTURE | `DOCS/02-ARCHITECTURE/ARCHITECTURE_DECISION_LOG.md` | `3.7.0` | `2026-11-21` | 6 KB |
| 24 | DOCS / 02-ARCHITECTURE | `DOCS/02-ARCHITECTURE/DEPLOYMENT_STRATEGY.md` | `4.0.0` | `2026-11-21` | 6 KB |
| 25 | DOCS / 02-ARCHITECTURE | `DOCS/02-ARCHITECTURE/DEVICE_STRATEGY.md` | `4.0.0` | `2026-04-12` | 4 KB |
| 26 | DOCS / 02-ARCHITECTURE | `DOCS/02-ARCHITECTURE/SAAS_ACTIVATION_ROADMAP.md` | `3.7.0` | `2026-11-21` | 7 KB |
| 27 | DOCS / 03-ADR | `DOCS/03-ADR/ADR_INDEX.md` | `7.0.0` | `2026-11-21` | 3 KB |
| 28 | DOCS / 03-ADR | `DOCS/03-ADR/ADR-001.md` | `2.0.0` | `2026-11-21` | 5 KB |
| 29 | DOCS / 03-ADR | `DOCS/03-ADR/ADR-002.md` | `1.1.0` | `2026-11-15` | 2 KB |
| 30 | DOCS / 03-ADR | `DOCS/03-ADR/ADR-003.md` | `5.0.0` | `2026-11-21` | 9 KB |
| 31 | DOCS / 03-ADR | `DOCS/03-ADR/ADR-004.md` | `1.1.0` | `2026-11-15` | 3 KB |
| 32 | DOCS / 03-ADR | `DOCS/03-ADR/ADR-005.md` | `1.0.0` | `2026-11-15` | 2 KB |
| 33 | DOCS / 03-ADR | `DOCS/03-ADR/ADR-006.md` | `1.1.0` | `2026-11-21` | 3 KB |
| 34 | DOCS / 03-ADR | `DOCS/03-ADR/ADR-007.md` | `1.0.0` | `2026-11-15` | 2 KB |
| 35 | DOCS / 03-ADR | `DOCS/03-ADR/ADR-008.md` | `2.0.0` | `2026-04-12` | 5 KB |
| 36 | DOCS / 03-ADR | `DOCS/03-ADR/ADR-009.md` | `1.0.0` | `2026-04-12` | 8 KB |
| 37 | DOCS / 04-REQUIREMENTS | `DOCS/04-REQUIREMENTS/REQUIREMENTS_MASTER.md` | `5.2.0` | `2026-12-04` | 17 KB |
| 38 | DOCS / 04-REQUIREMENTS | `DOCS/04-REQUIREMENTS/FEATURE_REGISTRY.md` | `5.3.0` | `2026-12-04` | 8 KB |
| 39 | DOCS / 04-REQUIREMENTS | `DOCS/04-REQUIREMENTS/ENHANCEMENT_REGISTRY.md` | `5.2.0` | `2026-12-04` | 7 KB |
| 40 | DOCS / 04-REQUIREMENTS | `DOCS/04-REQUIREMENTS/REQUIREMENTS_TRACEABILITY.md` | `3.7.0` | `2026-12-04` | 11 KB |
| 41 | DOCS / 04-REQUIREMENTS | `DOCS/04-REQUIREMENTS/GAP_ANALYSIS.md` | `4.3.0` | `2026-12-04` | 13 KB |
| 42 | DOCS / 05-IMPLEMENTATION | `DOCS/05-IMPLEMENTATION/IMPLEMENTATION_STATUS.md` | `3.8.0` | `2026-12-04` | 5 KB |
| 43 | DOCS / 05-IMPLEMENTATION | `DOCS/05-IMPLEMENTATION/MODULE_COMPLETION_MATRIX.md` | `3.6.0` | `2026-11-15` | 5 KB |
| 44 | DOCS / 05-IMPLEMENTATION | `DOCS/05-IMPLEMENTATION/PROJECT_IMPLEMENTATION_TRACKER.md` | `3.7.0` | `2026-12-04` | 7 KB |
| 45 | DOCS / 05-IMPLEMENTATION | `DOCS/05-IMPLEMENTATION/RELEASE_READINESS.md` | `3.8.0` | `2026-12-04` | 4 KB |
| 46 | DOCS / 06-WORKLOGS | `DOCS/06-WORKLOGS/RAW_INPUT_LOG.md` | `1.5.0` | `2026-12-04` | 91 KB |
| 47 | DOCS / 06-WORKLOGS | `DOCS/06-WORKLOGS/WORKLOG.md` | `6.8.0` | `2026-12-05` | 46 KB |
| 48 | DOCS / 06-WORKLOGS | `DOCS/06-WORKLOGS/DECISION_LOG.md` | `3.1.0` | `2026-12-04` | 9 KB |
| 49 | DOCS / 06-WORKLOGS | `DOCS/06-WORKLOGS/CHANGELOG.md` | `6.6.0` | `2026-12-04` | 9 KB |
| 50 | DOCS / 06-WORKLOGS | `DOCS/06-WORKLOGS/MILESTONE_HISTORY.md` | `3.1.0` | `2026-12-04` | 5 KB |
| 51 | DOCS / 07-UX-UI | `DOCS/07-UX-UI/DESIGN.md` | `2.0.0` | `2026-12-04` | 11 KB |
| 52 | DOCS / 07-UX-UI | `DOCS/07-UX-UI/DESIGN_PRINCIPLES.md` | `3.1.0` | `2026-12-04` | 7 KB |
| 53 | DOCS / 07-UX-UI | `DOCS/07-UX-UI/MOBILE_PWA_STRATEGY.md` | `4.0.0` | `2026-12-04` | 7 KB |
| 54 | DOCS / 07-UX-UI | `DOCS/07-UX-UI/UI_UX_DECISION_LOG.md` | `5.2.0` | `2026-12-04` | 10 KB |
| 55 | DOCS / 07-UX-UI | `DOCS/07-UX-UI/WORKFLOW_DECISION_LOG.md` | `2.0.0` | `2026-04-12` | 3 KB |
| 56 | DOCS / 07-UX-UI | `DOCS/07-UX-UI/SCREEN_AUDITS.md` | `2.0.0` | `2026-04-12` | 3 KB |
| 57 | DOCS / 08-PRODUCT | `DOCS/08-PRODUCT/PRODUCT_ROADMAP.md` | `2.3.0` | `2026-12-04` | 4 KB |
| 58 | DOCS / 08-PRODUCT | `DOCS/08-PRODUCT/PLATFORM_CAPABILITIES.md` | `3.0.0` | `2026-12-04` | 5 KB |
| 59 | DOCS / 08-PRODUCT | `DOCS/08-PRODUCT/FUTURE_FEATURE_BACKLOG.md` | `2.1.0` | `2026-11-21` | 3 KB |
| 60 | DOCS / 09-AUDITS | `DOCS/09-AUDITS/SOT_ALIGNMENT_AUDIT.md` | `4.1.0` | `2026-12-04` | 6 KB |
| 61 | DOCS / 09-AUDITS | `DOCS/09-AUDITS/ARCHITECTURE_AUDIT.md` | `3.0.0` | `2026-11-21` | 4 KB |
| 62 | DOCS / 09-AUDITS | `DOCS/09-AUDITS/ROUTING_AUDIT.md` | `4.0.0` | `2026-11-21` | 5 KB |
| 63 | DOCS / 09-AUDITS | `DOCS/09-AUDITS/MULTITENANCY_AUDIT.md` | `3.0.0` | `2026-11-21` | 3 KB |
| 64 | DOCS / 09-AUDITS | `DOCS/09-AUDITS/PRODUCTION_READINESS_AUDIT.md` | `3.0.0` | `2026-11-21` | 3 KB |
| 65 | DESIGN-TOKENS | `DESIGN-TOKENS/README.md` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 66 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/README.md` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 67 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/README.md` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 68 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/src/core/types.ts` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 69 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/packages/tokens/package.json` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 70 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/packages/tokens/package.json` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 71 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/packages/tokens/index.ts` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 72 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/packages/tokens/index.ts` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 73 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/packages/tokens/src/types.ts` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 74 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/packages/tokens/src/types.ts` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 75 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/packages/tokens/src/contrast.ts` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 76 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/packages/tokens/src/contrast.ts` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 77 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/packages/tokens/contrast.test.ts` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 78 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/packages/tokens/contrast.test.ts` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 79 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/css/index.css` | `v3.3.5-SOT` | `2026-12-04` | 23 KB |
| 80 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/css/index.css` | `v3.3.5-SOT` | `2026-12-04` | 23 KB |
| 81 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/typography/typographyStudio.ts` | `v3.3.5-SOT` | `2026-12-04` | 10 KB |
| 82 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/typography/typographyStudio.ts` | `v3.3.5-SOT` | `2026-12-04` | 10 KB |
| 83 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/typography/typographyStudio.test.ts` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 84 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/typography/typographyStudio.test.ts` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 85 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/registry/themePacks.ts` | `v3.3.5-SOT` | `2026-12-04` | 23 KB |
| 86 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/registry/themePacks.ts` | `v3.3.5-SOT` | `2026-12-04` | 23 KB |
| 87 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/skins/hbc-atlas/package.json` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 88 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/skins/hbc-atlas/package.json` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 89 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/skins/hbc-atlas/tokens.json` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 90 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/skins/hbc-atlas/tokens.json` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 91 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/skins/hbc-atlas/theme.css` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 92 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/skins/hbc-atlas/theme.css` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 93 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/skins/hbc-atlas/index.ts` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 94 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/skins/hbc-atlas/index.ts` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 95 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/skins/hbc-aurora/package.json` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 96 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/skins/hbc-aurora/package.json` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 97 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/skins/hbc-aurora/tokens.json` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 98 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/skins/hbc-aurora/tokens.json` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 99 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/skins/hbc-aurora/theme.css` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 100 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/skins/hbc-aurora/theme.css` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 101 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/skins/hbc-aurora/index.ts` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 102 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/skins/hbc-aurora/index.ts` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 103 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/skins/hbc-bazaar/package.json` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 104 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/skins/hbc-bazaar/package.json` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 105 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/skins/hbc-bazaar/tokens.json` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 106 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/skins/hbc-bazaar/tokens.json` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 107 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/skins/hbc-bazaar/theme.css` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 108 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/skins/hbc-bazaar/theme.css` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 109 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/skins/hbc-bazaar/index.ts` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 110 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/skins/hbc-bazaar/index.ts` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 111 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/skins/hbc-classic-pro/package.json` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 112 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/skins/hbc-classic-pro/package.json` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 113 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/skins/hbc-classic-pro/tokens.json` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 114 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/skins/hbc-classic-pro/tokens.json` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 115 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/skins/hbc-classic-pro/theme.css` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 116 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/skins/hbc-classic-pro/theme.css` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 117 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/skins/hbc-classic-pro/index.ts` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 118 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/skins/hbc-classic-pro/index.ts` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 119 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/theme-tokens/hbc-branded-enterprise/tokens.json` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 120 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/theme-tokens/hbc-branded-enterprise/tokens.json` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 121 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/theme-tokens/hbc-branded-enterprise/index.ts` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 122 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/theme-tokens/hbc-branded-enterprise/index.ts` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 123 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/theme-tokens/nextgen-enterprise/manifest.json` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 124 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/theme-tokens/nextgen-enterprise/manifest.json` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 125 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/theme-tokens/nextgen-enterprise/tokens.ts` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 126 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/theme-tokens/nextgen-enterprise/tokens.ts` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 127 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/theme-tokens/nextgen-enterprise/nextgen.css` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 128 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/theme-tokens/nextgen-enterprise/nextgen.css` | `v3.3.5-SOT` | `2026-12-04` | 3 KB |
| 129 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/theme-tokens/enterprise-classic/manifest.json` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 130 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/theme-tokens/enterprise-classic/manifest.json` | `v3.3.5-SOT` | `2026-12-04` | 1 KB |
| 131 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/theme-tokens/enterprise-classic/index.ts` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 132 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/theme-tokens/enterprise-classic/index.ts` | `v3.3.5-SOT` | `2026-12-04` | 2 KB |
| 133 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/docs/DESIGN.md` | `2.0.0` | `2026-12-04` | 11 KB |
| 134 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/docs/DESIGN.md` | `2.0.0` | `2026-12-04` | 11 KB |
| 135 | DESIGN-TOKENS / V1 Pure | `DESIGN-TOKENS/v1-pure-tokens-only/docs/DESIGN_PRINCIPLES.md` | `3.1.0` | `2026-12-04` | 7 KB |
| 136 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/docs/DESIGN_PRINCIPLES.md` | `3.1.0` | `2026-12-04` | 7 KB |
| 137 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/mock-data/types.ts` | `v3.3.5-SOT` | `2026-12-04` | 39 KB |
| 138 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/mock-data/seed.ts` | `v3.3.5-SOT` | `2026-12-04` | 79 KB |
| 139 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/mock-data/platformGovernance.ts` | `v3.3.5-SOT` | `2026-12-04` | 26 KB |
| 140 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/mock-data/security.ts` | `v3.3.5-SOT` | `2026-12-04` | 30 KB |
| 141 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/mock-data/ownerPowerPanel.ts` | `v3.3.5-SOT` | `2026-12-04` | 29 KB |
| 142 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/mock-data/knowledgeGraph.ts` | `v3.3.5-SOT` | `2026-12-04` | 78 KB |
| 143 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/mock-data/currency.ts` | `v3.3.5-SOT` | `2026-12-04` | 4 KB |
| 144 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/mock-data/pricing.ts` | `v3.3.5-SOT` | `2026-12-04` | 7 KB |
| 145 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/mock-data/inventory.ts` | `v3.3.5-SOT` | `2026-12-04` | 6 KB |
| 146 | DESIGN-TOKENS / V2 + Mock Data | `DESIGN-TOKENS/v2-tokens-with-mock-data/mock-data/businessProcessArchitecture.ts` | `v3.3.5-SOT` | `2026-12-04` | 33 KB |
