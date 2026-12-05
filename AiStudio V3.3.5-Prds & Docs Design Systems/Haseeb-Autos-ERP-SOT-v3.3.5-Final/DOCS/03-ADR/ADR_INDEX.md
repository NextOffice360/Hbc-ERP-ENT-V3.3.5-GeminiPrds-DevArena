# Document Metadata
Document ID: DOC-ADR-000
Title: Architecture Decision Records (ADR) Master Index (ADR-001 through ADR-009)
Category: Architecture Decision Records (ADR)
Owner: Chief Enterprise Architect
Status: Active
Version: 7.0.0
Created Date: 2026-04-12
Last Updated: 2026-11-21
Related Documents: DOC-ADR-001, DOC-ADR-002, DOC-ADR-003, DOC-ADR-004, DOC-ADR-005, DOC-ADR-006, DOC-ADR-007, DOC-ADR-008, DOC-ADR-009
Source Documents: /DOCS/03-ADR/ADR-001.md .. ADR-009.md, /PRDs/FINAL-UPDATED-PRDs/ (v3.2-SOT)

---

# Architecture Decision Records (ADR) Master Index

This index registers all binding Architecture Decision Records (`ADR-001` through `ADR-009`) governing **Haseeb Autos ERP**. Under [`/DECISION_HIERARCHY.md`](../../DECISION_HIERARCHY.md), ADRs hold **Priority Rank 2** immediately below the authoritative **`v3.2-SOT` PRDs** in `/PRDs/FINAL-UPDATED-PRDs/`.

---

## 1. Authoritative ADR Registry

| ADR ID | Canonical File | Title | Status | Last Updated |
| :--- | :--- | :--- | :--- | :--- |
| **ADR-001** | [`ADR-001.md`](./ADR-001.md) | Primary Backend (`Laravel 13.x` + `PHP 8.4`), Database (`MariaDB 10.11.19` + 3-Engine Portability) & Continuity Fallback (`D-33`) vs. AI Studio Preview Runtime (`server.ts`) | Approved & Locked | `2026-11-21` |
| **ADR-002** | [`ADR-002.md`](./ADR-002.md) | Authoritative Tenancy Discriminator Column (`business_id`) & Multi-Mode Tenancy (`D-35`) | Approved & Enforced | `2026-11-15` |
| **ADR-003** | [`ADR-003.md`](./ADR-003.md) | Canonical Production URL Format, Typed Deep Links, Contextual Query State & Legacy Redirects | Accepted (v5.0) | `2026-11-21` |
| **ADR-004** | [`ADR-004.md`](./ADR-004.md) | Separation of `.env` Secrets (`D-49`) from First-Time GUI Business Onboarding Wizard (`/app/onboarding`) | Approved & Active | `2026-11-15` |
| **ADR-005** | [`ADR-005.md`](./ADR-005.md) | Dedicated Native-Style Mobile Application Ecosystem (`/m/*`) & Multi-Signal Smart Experience Switching | Approved & Active | `2026-11-15` |
| **ADR-006** | [`ADR-006.md`](./ADR-006.md) | Zero-Frontend-Rewrite Decoupled State Store (`ErpContext` + Dexie `4`/SQLite) & Offline Static Build Preservation | Approved & Locked | `2026-11-21` |
| **ADR-007** | [`ADR-007.md`](./ADR-007.md) | Enterprise Documentation Governance & 10-Pillar Repository Hierarchy (`DOCS/00-INDEX`..`09-AUDITS`) | Approved & Enforced | `2026-11-15` |
| **ADR-008** | [`ADR-008.md`](./ADR-008.md) | Platform Composition Strategy (`Apps`, `Modules`, `Plugins`, `Themes`, `Skins`, `Templates`, `Surfaces`, `Services`) & 5-Mode Device Experience | Accepted & Enforced | `2026-04-12` |
| **ADR-009** | [`ADR-009.md`](./ADR-009.md) | Platform Composition & Enterprise Theming Architecture (`Apps ≠ Modules ≠ Plugins ≠ Themes ≠ Skins ≠ Templates`) | Accepted & Enforced | `2026-04-12` |

---

## Revision History

| Version | Date | Author | Summary of Changes |
| :--- | :--- | :--- | :--- |
| `1.0.0` | `2026-04-12` | Chief Enterprise Architect | Initial ADR index covering `ADR-001` through `ADR-007`. |
| `5.0.0` | `2026-04-12` | Chief Enterprise Architect | Added `ADR-008`. |
| `6.0.0` | `2026-04-12` | Chief Enterprise Architect | Updated `ADR-003` and `ADR-008` for `/apps/*` Platform Composition and added `ADR-009`. |
| `7.0.0` | `2026-11-21` | Principal Architect | Synchronized all 9 ADR titles with actual `ADR-001.md`..`ADR-009.md` files and reconciled against `/PRDs/FINAL-UPDATED-PRDs/` (`v3.2-SOT`, Laravel `13.x` + PHP `8.4` + MariaDB `10.11.19`). |
