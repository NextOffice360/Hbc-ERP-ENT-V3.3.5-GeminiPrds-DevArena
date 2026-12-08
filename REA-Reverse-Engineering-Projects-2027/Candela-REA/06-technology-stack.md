# Candela RMS - Technology Stack Analysis

## Current Technology Stack

### 1. Application Layer

| Component | Technology | Version | Status | Notes |
|-----------|------------|---------|--------|-------|
| **Runtime** | .NET Framework | 4.5.1 | ⚠️ End of Life (Jan 2026) | In-process only, no LTS |
| **Language** | Visual Basic .NET | 10.0+ | Legacy | Primary language (MyGroupCollectionAttribute, OptionTextAttribute) |
| **Language** | C# | 4.0+ | Minor | Some assemblies (Utility, EncryptionClassLibrary) |
| **UI Framework** | Windows Forms | 4.5.1 | Legacy | MDI architecture, no DPI awareness |
| **Architecture** | 32-bit (x86) | Mandatory | ⚠️ Constraint | "32-bit-required" CLI flag, PE32 |

### 2. UI Component Libraries

| Library | Version | Purpose | Licensing | Modern Alternative |
|---------|---------|---------|-----------|-------------------|
| **Janus.Windows.GridEX.v3** | 3.x | Advanced grids, grouping, export | Commercial | Syncfusion, DevExpress, Telerik, AG Grid |
| **Janus.Windows.UI.v3** | 3.x | Docking, tabs, ribbon, calendar | Commercial | Same vendors |
| **Janus.Windows.Common.v3** | 3.x | Shared utilities | Commercial | - |
| **C1.Win.C1Input.2** | 2.x | Input controls (masked, numeric, date) | Commercial (GrapeCity) | Same, or native |
| **C1.Win.C1TrueDBGrid.2** | 2.x | True DB Grid | Commercial (GrapeCity) | Same vendors |

### 3. Reporting Stack

| Component | Version | Purpose | Licensing | Modern Alternative |
|-----------|---------|---------|-----------|-------------------|
| **Crystal Reports Runtime** | 13.x (CR for VS 2010) | 70+ reports, complex formatting | Commercial (SAP) | **Major Cost** - $495+/dev + runtime |
| **CrystalDecisions.* DLLs** | Multiple | Report engine, viewer, web | Commercial | - |
| **Microsoft.ReportViewer.WinForms** | 10/11/12/14/15 | SSRS local reports | Free (with SQL Server) | SSRS, Power BI, custom |
| **Microsoft.ReportViewer.WebForms** | - | Web report viewing | Free | - |

### 4. Data Access Layer

| Component | Technology | Pattern | Modern Alternative |
|-----------|------------|---------|-------------------|
| **DAL.DLL** | Custom VB.NET | DataSet/DataTable, Stored Proc wrappers | Entity Framework Core, Dapper, NHibernate |
| **ADO.NET** | SqlClient | Connected/Disconnected | Same, with async/await |
| **XML Serialization** | XmlSerializer | Config, data exchange | System.Text.Json, Newtonsoft.Json |
| **No ORM** | - | Manual mapping | EF Core (Code First) |

### 5. Database

| Component | Version | Status | Notes |
|-----------|---------|--------|-------|
| **SQL Server** | 2008 R2 → 2019 | Supported (2019 mainstream until 2025) | Compatibility level 100→150 |
| **Service Broker** | Native | Complex, fragile | Replace with message queue (RabbitMQ, Azure Service Bus, Kafka) |
| **Replication** | SSB-based | HO↔Shop async sync | CDC + Debezium, or custom CDC |
| **CLR Integration** | Possible | Not observed | Avoid in modern |

### 6. Serialization & Data Exchange

| Library | Version | Purpose | Modern Alternative |
|---------|---------|---------|-------------------|
| **Newtonsoft.Json** | 12.0.0 | JSON (primary) | System.Text.Json (built-in .NET 6+) |
| **JsonFx.Json** | 1.4.1003 | Legacy JSON | Remove - consolidate |
| **XmlSerializer** | Built-in | Config, legacy | System.Text.Json with XML support |

### 7. Encryption & Security

| Component | Technology | Status |
|-----------|------------|--------|
| **EncryptionClassLibrary.dll** | Custom (likely Rijndael/AES) | ⚠️ Custom crypto - risk |
| **Connection Strings** | Encrypted in config | Custom encryption |
| **Password Storage** | Unknown (likely custom hash) | ⚠️ Verify |
| **Authentication** | Forms-based, custom | No ASP.NET Identity |
| **Authorization** | Form/Control level (DB-driven) | Custom RBAC |

### 8. POS Hardware Integration

| Component | Technology | Standard |
|-----------|------------|----------|
| **Microsoft.PointOfService** | 1.14+ | OPOS/UPOS |
| **Cash Drawer** | Serial/USB (Key: CashDrawerPort) | OPOS |
| **Customer Display** | Serial/USB (Key: DisplayUnitPort) | OPOS |
| **Barcode Scanner** | Keyboard wedge / OPOS | OPOS |
| **RFID Reader** | Phychips.RCP.dll | Proprietary |
| **Scale/Weight** | Barcode pattern parsing | Custom |

### 9. Barcode & Label Printing

| Library | Purpose | Modern Alternative |
|---------|---------|-------------------|
| **Neodynamic.SDK.Barcode** | 4.0.2000 - Barcode generation (1D/2D) | Commercial - ZXing.NET (free), SkiaSharp |
| **MessagingToolkit.QRCode** | QR Code generation | ZXing.NET, QRCoder |
| **itextsharp** | 5.x - PDF generation | iText 7 (AGPL/commercial), PdfSharp, QuestPDF |

### 10. Communication & Integration

| Component | Technology | Protocol | Modern Alternative |
|-----------|------------|----------|-------------------|
| **ASMX Web Services** | Web References | SOAP/XML | ASP.NET Core Web API, gRPC |
| **SMS** | VisionOn.Branded.SMS, SMSUtility | HTTP/SMPP | Twilio, Plivo, Vonage, local providers |
| **Email** | System.Net.Mail | SMTP | SendGrid, Mailgun, SMTP |
| **FTP** | Custom (ftpUpload, ftpDownload procs) | FTP | SFTP (SSH.NET), S3/Blob storage |
| **SAP** | RFC/BAPI/IDoc (SPExportSAPTransactions) | SAP PI/PO | SAP Cloud Connector, OData |
| **FBR (Pakistan Tax)** | Custom procedures | Government portal | Government API |

### 11. Logging & Diagnostics

| Component | Technology | Modern Alternative |
|-----------|------------|-------------------|
| **log4net** | 2.x | Serilog, NLog, Microsoft.Extensions.Logging |
| **Custom Activity Log** | tblActivityLog, tblGLActivityLog | Structured logging + Seq/ELK |
| **EventLog** | Configured but commented | Same |

### 12. Deployment & Installation

| Component | Technology | Modern Alternative |
|-----------|------------|-------------------|
| **InstallShield** | setup.exe, .cab files | MSIX, ClickOnce, Docker, Winget |
| **ClickOnce** | .manifest, .vshost.exe | MSIX, Web deployment |
| **SQL Scripts** | .bat, .sql files | EF Core Migrations, DbUp, Flyway |
| **Prerequisites** | SQL Express, Crystal, ReportViewer | Containerized, self-contained |

### 13. Development & Build

| Artifact | Evidence |
|----------|----------|
| **Visual Studio** | .vshost.exe, .pdb files, .xml docs |
| **Version** | VS 2015/2017 era (Framework 4.5.1) |
| **Source Control** | dt_* procedures (Visual SourceSafe/VSTS legacy) |
| **Testing** | Microsoft.QualityTools.Testing.Fakes (present, unused) |
| **Code Generation** | GeneratedCodeAttribute (DataSet designers, My.Group) |

---

## Technology Debt Assessment

### Critical (Blocking Modernization)
| Item | Risk | Effort to Fix |
|------|------|---------------|
| .NET Framework 4.5.1 EOL | No security patches, no support | **High** - Full retarget to .NET 8+ |
| 32-bit Only | Memory limit (2GB), no 64-bit OS optimization | **High** - AnyCPU + native deps |
| VB.NET Primary | Developer scarcity, no new features | **Medium** - Gradual C# migration |
| Crystal Reports Dependency | $500+/dev/yr, runtime distribution hell | **High** - Replace reporting |
| Custom DAL (No ORM) | Maintenance burden, no LINQ, SQL injection risk | **High** - EF Core / Dapper |
| Custom Encryption | Crypto implementation risk | **Medium** - Use .NET DataProtection |
| Service Broker Replication | Complex, SQL-specific, hard to debug | **High** - Replace with message bus |

### High (Architectural Constraints)
| Item | Risk | Effort to Fix |
|------|------|---------------|
| WinForms UI | No web/mobile, desktop only | **Very High** - Complete rewrite |
| MDI Architecture | Outdated UX pattern | **High** - Modern shell (tabs, docking) |
| No API Layer | Cannot integrate, no headless | **High** - ASP.NET Core Web API |
| Sparse FK Constraints | Data integrity in app only | **Medium** - Add FKs, fix orphans |
| Wide Tables (346 cols) | Performance, maintenance | **Medium** - Normalize / vertical partition |
| No Automated Tests | Regression risk | **Medium** - Add xUnit, integration tests |
| Mixed Verticals in One DB | Schema pollution, upgrade risk | **Medium** - Schema separation |

### Medium (Technical Debt)
| Item | Risk | Effort to Fix |
|------|------|---------------|
| Dual JSON Libraries | Confusion, bundle size | **Low** - Consolidate to System.Text.Json |
| InstallShield | Legacy installer | **Low** - MSIX / Winget |
| DataSet/DataTable | Memory overhead, no strong typing | **Medium** - POCOs with Dapper/EF |
| Custom RBAC | Hard to audit, extend | **Medium** - ASP.NET Core Identity + Policies |
| Hard-coded Business Logic | In SPs and VB code | **High** - Domain-driven design |
| No DI Container | Tight coupling | **Low** - Built-in .NET DI |

---

## Recommended Modern Technology Stack

### Option A: Full Modernization (Greenfield Rebuild) ⭐ RECOMMENDED

| Layer | Technology | Rationale |
|-------|------------|-----------|
| **Backend API** | **ASP.NET Core 8+ (C#)** | LTS, cross-platform, high performance, cloud-native |
| **Frontend (Web)** | **Blazor Server / WebAssembly** or **React/TypeScript + Vite** | Single language (C#) or industry standard |
| **Frontend (Mobile)** | **MAUI** or **React Native** | Code sharing with Blazor/React |
| **Desktop (Legacy Transition)** | **Blazor Hybrid (WebView2)** or **WPF/WinUI 3** | Gradual migration path |
| **Database** | **PostgreSQL 16+** or **SQL Server 2022** | PostgreSQL: free, advanced JSON, partitioning. SQL Server: compatibility |
| **ORM** | **Entity Framework Core 8** | LINQ, migrations, change tracking, performance |
| **Micro-ORM** | **Dapper** | High-performance reads, SP mapping |
| **Reporting** | **QuestPDF** (code-based) + **Blazor Reports** or **Power BI Embedded** | No Crystal license, programmable |
| **Message Bus** | **RabbitMQ** or **Azure Service Bus** / **MassTransit** | Reliable replication replacement |
| **Caching** | **Redis** (StackExchange.Redis) | Session, product catalog, rates |
| **Auth** | **ASP.NET Core Identity** + **Duende IdentityServer** (if multi-app) | Standards-based, OIDC/OAuth2 |
| **API Docs** | **Swagger/OpenAPI** (Swashbuckle) | Contract-first development |
| **Logging** | **Serilog** + **Seq** / **ELK** | Structured, searchable |
| **Monitoring** | **OpenTelemetry** + **Prometheus/Grafana** or **Azure Monitor** | Observability |
| **CI/CD** | **GitHub Actions** / **Azure DevOps** | Modern pipeline |
| **Containerization** | **Docker** + **Kubernetes** (AKS/EKS/GKE) or **Container Apps** | Cloud-agnostic deployment |
| **Secrets** | **Azure Key Vault** / **HashiCorp Vault** / **Docker Secrets** | No encrypted config files |
| **Feature Flags** | **LaunchDarkly** / **FeatBit** / **Azure App Configuration** | Safe rollouts |
| **Background Jobs** | **Hangfire** / **Quartz.NET** / **MassTransit Sagas** | Reliable scheduling |
| **File Storage** | **Azure Blob** / **S3** / **MinIO** | Scalable, CDN-ready |
| **Search** | **Elasticsearch** / **Meilisearch** / **PostgreSQL FTS** | Product search |

### Option B: Brownfield Migration (Strangler Fig Pattern)

| Phase | Approach | Technologies |
|-------|----------|--------------|
| **1. API Facade** | Wrap existing DAL with ASP.NET Core Web API | ASP.NET Core, Dapper (read existing SPs) |
| **2. Database Hardening** | Add FKs, indexes, clean orphans | SQL scripts, EF Core reverse engineer |
| **3. Module Extraction** | Extract vertical modules as microservices | ASP.NET Core, separate DBs/schemas |
| **4. UI Rewrite** | New Blazor/React app consuming API | Blazor Server (easiest WinForms transition) |
| **5. Reporting Rewrite** | Replace Crystal with QuestPDF/Blazor | QuestPDF, SkiaSharp |
| **6. Replication Replacement** | CDC → Message Bus → Consumers | Debezium + Kafka/RabbitMQ |
| **7. Full Cutover** | Decommission WinForms | - |

### Option C: Minimal Viable Modernization (Extend Life)

| Change | Effort | Impact |
|--------|--------|--------|
| Retarget to .NET 4.8.1 | Low | Security patches until 2029 |
| Enable 64-bit (remove 32-bit flag) | Low | Memory headroom |
| Add EF Core alongside DAL | Medium | New features in C# |
| Web API for integrations | Medium | Headless capability |
| Replace Crystal with QuestPDF | High | Remove $ license |
| Containerize for deployment | Medium | Easier ops |

---

## Migration Complexity Matrix

| Component | Lines of Code (Est.) | Business Logic Complexity | Migration Risk | Recommended Approach |
|-----------|---------------------|--------------------------|----------------|---------------------|
| **Sales/POS Core** | ~50,000 | Very High (discounts, tax, holds, payments) | Critical | Rewrite with domain model |
| **Inventory/STR** | ~30,000 | High (multi-shop, in-transit, audit) | High | Rewrite |
| **Purchasing/GRN** | ~25,000 | High (matrix, batch, posting) | High | Rewrite |
| **GL/Accounting** | ~20,000 | Very High (4-level COA, vouchers, close) | Critical | Rewrite + validate |
| **Reporting (70+)** | ~40,000 | Medium (mostly data formatting) | Medium | Template migration |
| **Security/RBAC** | ~10,000 | Medium | Low | Map to ASP.NET Core Identity |
| **Replication/SSB** | ~15,000 | High (distributed, conflict resolution) | Critical | Replace architecture |
| **Manufacturing** | ~25,000 | Very High (costing, routing, WIP) | High | Separate module |
| **Restaurant/Tourism** | ~15,000 | Medium | Medium | Separate modules |
| **Configuration/Keys** | ~5,000 | Low | Low | Feature flags service |

---

## Cost Comparison (5-Year TCO Estimate)

| Cost Category | Current (Maintain) | Option A (Greenfield) | Option B (Brownfield) | Option C (Minimal) |
|---------------|-------------------|----------------------|----------------------|-------------------|
| **License Fees/yr** | $15K (Crystal, Janus, ComponentOne) | $0 (OSS) | $5K (some Janus) | $15K |
| **Dev Team (FTE)** | 3-4 (VB.NET scarce) | 5-6 (C# abundant) | 4-5 | 3-4 |
| **Infrastructure/yr** | $5K (on-prem SQL) | $20K (cloud) | $15K (hybrid) | $5K |
| **Modernization Effort** | N/A | 18-24 months | 24-36 months | 3-6 months |
| **Risk** | High (tech debt) | Medium (new) | Medium-High | Low (short term) |
| **5-Year Total** | ~$1.2M + risk | ~$2.5M | ~$2.0M | ~$1.0M + high risk |
| **Business Value** | Declining | High (web, mobile, cloud) | Medium-High | Low |

---

## Recommendation

**Primary: Option A (Greenfield Rebuild with Domain-Driven Design)**

Rationale:
1. **Technical Debt Too High** - 32-bit VB.NET, custom DAL, Crystal, SSB are architectural dead ends
2. **Business Need** - Web/mobile POS, cloud, multi-tenant, API-first are strategic requirements
3. **Team Scaling** - C#/React/Blazor talent pool 10x larger than VB.NET/WinForms
4. **License Savings** - $15K/yr eliminates Crystal + Janus + ComponentOne
5. **Future-Proof** - .NET 8 LTS (Nov 2026), cloud-native, containerizable

**Phased Approach (18-24 months):**
- Months 1-3: Domain modeling, API design, infrastructure setup
- Months 4-9: Core modules (Product, Inventory, Sales, Purchase)
- Months 10-15: GL, Reporting, Security, Multi-shop
- Months 16-21: Vertical modules (Manufacturing, Restaurant, Pharmacy)
- Months 22-24: Migration, parallel run, cutover

**Risk Mitigation:**
- Run parallel for 3 months
- Automated data comparison (source vs target)
- Feature flags for gradual rollout
- Comprehensive integration test suite

---

*Generated from binary analysis, configuration review, and architecture assessment on 2026-12-07*