# Stakeholder Review & Static UI Reference Exports (`/exports/`)

Governed by [`/DOCS/01-GOVERNANCE/STATIC_PROTOTYPE_PRESERVATION.md`](../DOCS/01-GOVERNANCE/STATIC_PROTOTYPE_PRESERVATION.md).

## Purpose
Stores portable **HTML / CSS / JS / PDF / Print Studio** static exports for:
- Stakeholder offline review packages
- Thermal (`80mm`), A4 Tax Invoice, Delivery Note, Picklist, and Barcode Label HTML exports
- Frozen visual reference baselines prior to frontend evolutions
- **Clean Aligned Source-of-Truth (SOT) & Design Tokens Package**:
  - Master Folder: `exports/Haseeb-Autos-ERP-SOT-v3.3.5/` (includes `ROOT-GOVERNANCE/`, `PRDs/FINAL-UPDATED-PRDs/`, `DOCS/00-INDEX..09-AUDITS/`, and `DESIGN-TOKENS/`)
  - Master ZIP: `exports/Haseeb-Autos-ERP-SOT-v3.3.5.zip` (`GET /api/exports/sot-pack`)
  - **Version 1 (Pure Design Tokens Only — Zero Screens, Zero Layouts, Zero Mock Data)**:
    - Folder: `exports/Haseeb-Autos-ERP-SOT-v3.3.5/DESIGN-TOKENS/v1-pure-tokens-only/` (and `exports/Haseeb-Autos-ERP-Design-Tokens-v1-Pure-Tokens/`)
    - Downloadable ZIP: `exports/Haseeb-Autos-ERP-Design-Tokens-v1-Pure-Tokens.zip` (`GET /api/exports/design-tokens-v1`)
  - **Version 2 (Pure Design Tokens + Relational ERP Mock Data — Zero Screens, Zero Layouts)**:
    - Folder: `exports/Haseeb-Autos-ERP-SOT-v3.3.5/DESIGN-TOKENS/v2-tokens-with-mock-data/` (and `exports/Haseeb-Autos-ERP-Design-Tokens-v2-Tokens-And-Mock-Data/`)
    - Downloadable ZIP: `exports/Haseeb-Autos-ERP-Design-Tokens-v2-Tokens-And-Mock-Data.zip` (`GET /api/exports/design-tokens-v2`)
  - Regenerate anytime via `node scripts/build-sot-pack.mjs`

