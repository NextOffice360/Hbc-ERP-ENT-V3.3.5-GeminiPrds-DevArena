# Instamsgs — Software Architecture Document (SAD)

## 1. Architecture Overview

### 1.1 High-Level Style
Multi-tenant SaaS with plugin architecture. Core platform + extensible modules.
- Frontend: React SPA (Web), Tauri/Electron (Desktop), React Native (Mobile), Manifest V3 (Extensions)
- Backend: Microservices (Node.js/TypeScript + Go for high-throughput)
- API Gateway: Kong / Traefik / AWS API Gateway
- Auth: OIDC provider (Keycloak / Auth0 / custom)
- Data: PostgreSQL (primary), Redis (cache/sessions/queues), pgvector/Pinecone (embeddings), S3 (objects), ClickHouse (analytics)

### 1.2 C4 Level 1 — System Context
```mermaid
graph TB
title System Context — Instamsgs Platform

customer(["Customer<br/>End user messaging the business"])
agent(["Agent<br/>Team member answering conversations"])
admin(["Admin<br/>Business owner configuring workspace"])
dev(["Developer<br/>Building integrations via API/Webhooks"])

subgraph platform["Instamsgs Platform"]
    web["Web App<br/>React SPA"]
    desktop["Desktop Apps<br/>Windows/macOS via Tauri"]
    mobile["Mobile Apps<br/>iOS/Android via React Native"]
    ext["Browser Extensions<br/>Chrome/Firefox MV3"]
    api_gw["API Gateway<br/>Kong/Traefik"]
    auth["Identity Provider<br/>OIDC (Keycloak)"]
    core["Core Services<br/>Microservices"]
    plugin["Plugin Engine<br/>Module marketplace"]
    wf["Workflow Engine<br/>Automations"]
    notif["Notification Engine<br/>Email/Push/In-app"]
    search["Search Engine<br/>Full-text + Vector"]
    queue["Queue System<br/>RabbitMQ/Kafka"]
    storage["File Storage<br/>S3/GCS"]
    analytics["Analytics Engine<br/>ClickHouse"]
    audit["Audit Engine<br/>Immutable logs"]
end

meta[("Meta (WhatsApp/IG/FB)<br/>Graph API")]
telegram[("Telegram<br/>Bot API")]
twilio[("SMS Providers<br/>Twilio/Plivo")]
email[("Email Providers<br/>IMAP/SMTP")]
google[("Google<br/>Places API, Calendar, OAuth")]
shopify[("Shopify<br/>Admin API")]
woocommerce[("WooCommerce<br/>REST API")]
bigcommerce[("BigCommerce<br/>API")]
social[("Social Platforms<br/>FB/IG/LI/TikTok/X APIs")]
hubspot[("HubSpot<br/>OAuth API")]
webhook_targets[("Webhook Consumers<br/>Zapier, Make, n8n, custom")]

customer -->|"Messages via channels"| web
agent -->|"Works in Inbox"| web
admin -->|"Configures workspace"| web
dev -->|"REST API / Webhooks"| api_gw
web -->|"HTTPS"| api_gw
desktop -->|"HTTPS"| api_gw
mobile -->|"HTTPS"| api_gw
ext -->|"HTTPS"| api_gw
api_gw -->|"Token validation"| auth
api_gw -->|"Routes requests"| core
core -->|"Loads modules"| plugin
core -->|"Executes automations"| wf
core -->|"Sends notifications"| notif
core -->|"Indexes/queries"| search
core -->|"Async jobs"| queue
core -->|"Files"| storage
core -->|"Events"| analytics
core -->|"Logs"| audit
core -->|"WhatsApp/IG/FB"| meta
core -->|"Bot API"| telegram
core -->|"SMS"| twilio
core -->|"IMAP/SMTP"| email
core -->|"Places/Calendar"| google
core -->|"Orders/Products"| shopify
core -->|"Orders/Products"| woocommerce
core -->|"Orders/Products"| bigcommerce
core -->|"Posting"| social
core -->|"Sync"| hubspot
wf -->|"Webhooks"| webhook_targets
notif -->|"Webhooks"| webhook_targets
```

### 1.3 C4 Level 2 — Containers
```mermaid
graph TB
title Container Diagram — Instamsgs Platform

subgraph frontend["Frontend Applications"]
    web_app["Web App<br/>React, TypeScript, Vite, TanStack Query<br/>SPA, PWA"]
    win_app["Windows App<br/>Tauri, Rust, React<br/>Native desktop"]
    mac_app["macOS App<br/>Tauri, Rust, React<br/>Native desktop"]
    android_app["Android App<br/>React Native, Kotlin<br/>Play Store"]
    ios_app["iOS App<br/>React Native, Swift<br/>App Store"]
    chrome_ext["Chrome Extension<br/>Manifest V3, React<br/>Chrome Web Store"]
    firefox_ext["Firefox Extension<br/>Manifest V3, React<br/>AMO"]
end

subgraph gateway["API Gateway"]
    kong["Kong Gateway<br/>Lua/Go<br/>Auth, Rate limit, Routing, SSL termination"]
end

subgraph identity["Identity"]
    keycloak["Keycloak<br/>Java<br/>OIDC, SSO, MFA, User federation"]
end

subgraph core_svcs["Core Microservices"]
    svc_workspace["Workspace Service<br/>Node.js/TS<br/>Workspaces, memberships, plans"]
    svc_channel["Channel Service<br/>Node.js/TS<br/>Channel configs, health, webhooks"]
    svc_kb["Knowledge Base Service<br/>Node.js/TS + Python<br/>Docs, chunks, embeddings, RAG"]
    svc_assistant["Assistant Service<br/>Node.js/TS<br/>Assistants, tones, fallback"]
    svc_inbox["Inbox Service<br/>Node.js/TS<br/>Conversations, messages, handlers"]
    svc_escalation["Escalation Service<br/>Node.js/TS<br/>Rules, thresholds, notifications"]
    svc_contacts["Contacts Service<br/>Node.js/TS<br/>Contacts, groups, tags, fields, segments"]
    svc_deals["Deals Service<br/>Node.js/TS<br/>Pipelines, stages, deals, forecasts"]
    svc_leadfinder["Lead Finder Service<br/>Node.js/TS<br/>Google Places, scoring, credits"]
    svc_reports["Reports Service<br/>Node.js/TS + ClickHouse<br/>Aggregations, exports"]
    svc_askdata["Ask Your Data Service<br/>Node.js/TS + Python<br/>NL → SQL/summaries"]
    svc_notifications["Notifications Service<br/>Node.js/TS<br/>Bell, email, push"]
    svc_settings["Settings Service<br/>Node.js/TS<br/>Workspace settings, labels, alerts"]
    svc_media["Media Service<br/>Node.js/TS<br/>Upload, storage, picker, CDN"]
    svc_templates["WhatsApp Templates Service<br/>Node.js/TS<br/>Draft, submit, sync, approval"]
    svc_broadcast["Broadcast Service<br/>Node.js/TS<br/>Campaigns, audiences, sending"]
    svc_autoreply["Auto Reply Service<br/>Node.js/TS<br/>Keyword, welcome, OOH rules"]
    svc_automation["Automation Service<br/>Node.js/TS + Go<br/>Canvas, triggers, steps, runs"]
    svc_leadforms["Lead Forms Service<br/>Node.js/TS<br/>Forms, WhatsApp Flows"]
    svc_whatsapp_links["WhatsApp Links Service<br/>Node.js/TS<br/>Links, QR, tracking"]
    svc_leadads["Meta Lead Ads Service<br/>Node.js/TS<br/>FB/IG lead → contact"]
    svc_stores["Online Stores Service<br/>Node.js/TS<br/>Shopify/Woo/BigCommerce/EDD sync"]
    svc_social["Social Media Service<br/>Node.js/TS<br/>Multi-platform posting, calendar"]
    svc_webhooks["Webhooks Service<br/>Node.js/TS<br/>Endpoints, events, delivery, retry"]
    svc_api["API Gateway Service<br/>Node.js/TS<br/>Token management, abilities, OpenAPI"]
    svc_hubspot["HubSpot Service<br/>Node.js/TS<br/>OAuth, contact/deal sync"]
    svc_booking["Booking Service<br/>Node.js/TS<br/>Services, calendars, slots, reminders"]
end

subgraph platform_infra["Platform Infrastructure"]
    plugin_engine["Plugin Engine<br/>Node.js/TS<br/>Module lifecycle, hooks, events, marketplace"]
    workflow_engine["Workflow Engine<br/>Go<br/>Automation execution, scheduling, state machine"]
    notification_engine["Notification Engine<br/>Node.js/TS<br/>Templates, providers, batching"]
    search_engine["Search Engine<br/>Node.js/TS + MeiliSearch<br/>Full-text, filters, facets"]
    vector_db["Vector Database<br/>pgvector / Pinecone<br/>Embeddings storage & ANN search"]
    queue["Message Queue<br/>RabbitMQ / Kafka<br/>Async jobs, event bus"]
    cache["Cache<br/>Redis Cluster<br/>Sessions, rate limits, transient data"]
    object_storage["Object Storage<br/>S3 / GCS<br/>Files, media, exports"]
    analytics_db["Analytics DB<br/>ClickHouse<br/>Events, metrics, reports"]
    audit_log["Audit Log<br/>PostgreSQL + Immutable<br/>Append-only activity log"]
    primary_db["Primary Database<br/>PostgreSQL 15+<br/>Transactional data, multi-tenant"]
end

web_app -->|"HTTPS/REST"| kong
win_app -->|"HTTPS/REST"| kong
mac_app -->|"HTTPS/REST"| kong
android_app -->|"HTTPS/REST"| kong
ios_app -->|"HTTPS/REST"| kong
chrome_ext -->|"HTTPS/REST"| kong
firefox_ext -->|"HTTPS/REST"| kong
kong -->|"OIDC"| keycloak
kong -->|"gRPC/REST"| svc_workspace
kong -->|"gRPC/REST"| svc_channel
kong -->|"gRPC/REST"| svc_kb
kong -->|"gRPC/REST"| svc_assistant
kong -->|"gRPC/REST"| svc_inbox
kong -->|"gRPC/REST"| svc_escalation
kong -->|"gRPC/REST"| svc_contacts
kong -->|"gRPC/REST"| svc_deals
kong -->|"gRPC/REST"| svc_leadfinder
kong -->|"gRPC/REST"| svc_reports
kong -->|"gRPC/REST"| svc_askdata
kong -->|"gRPC/REST"| svc_notifications
kong -->|"gRPC/REST"| svc_settings
kong -->|"gRPC/REST"| svc_media
kong -->|"gRPC/REST"| svc_templates
kong -->|"gRPC/REST"| svc_broadcast
kong -->|"gRPC/REST"| svc_autoreply
kong -->|"gRPC/REST"| svc_automation
kong -->|"gRPC/REST"| svc_leadforms
kong -->|"gRPC/REST"| svc_whatsapp_links
kong -->|"gRPC/REST"| svc_leadads
kong -->|"gRPC/REST"| svc_stores
kong -->|"gRPC/REST"| svc_social
kong -->|"gRPC/REST"| svc_webhooks
kong -->|"gRPC/REST"| svc_api
kong -->|"gRPC/REST"| svc_hubspot
kong -->|"gRPC/REST"| svc_booking

svc_kb -->|"pgvector/Pinecone"| vector_db
svc_kb -->|"S3"| object_storage
svc_automation -->|"gRPC"| workflow_engine
svc_broadcast -->|"gRPC"| notification_engine
svc_notifications -->|"gRPC"| notification_engine
svc_webhooks -->|"AMQP"| queue
svc_automation -->|"AMQP"| queue
svc_inbox -->|"gRPC"| search_engine
svc_contacts -->|"gRPC"| search_engine
svc_reports -->|"SQL"| analytics_db
svc_askdata -->|"SQL"| analytics_db
plugin_engine -->|"SQL"| primary_db
workflow_engine -->|"SQL"| primary_db
notification_engine -->|"SQL"| primary_db
search_engine -->|"SQL"| primary_db
vector_db -->|"SQL"| primary_db
queue -->|"SQL"| primary_db
cache -->|"SQL"| primary_db
object_storage -->|"SQL"| primary_db
analytics_db -->|"SQL"| primary_db
audit_log -->|"SQL"| primary_db

svc_channel -->|"HTTPS/Graph API"| meta
svc_channel -->|"HTTPS/Bot API"| telegram
svc_channel -->|"HTTPS/REST"| twilio
svc_channel -->|"IMAP/SMTP"| email
svc_leadfinder -->|"HTTPS/Places API"| google
svc_booking -->|"HTTPS/Calendar API"| google
svc_stores -->|"HTTPS/Admin API"| shopify
svc_stores -->|"HTTPS/REST"| woocommerce
svc_stores -->|"HTTPS/REST"| bigcommerce
svc_social -->|"HTTPS/OAuth"| social
svc_hubspot -->|"HTTPS/OAuth"| hubspot
svc_webhooks -->|"HTTPS/POST"| webhook_targets
workflow_engine -->|"HTTPS/POST"| webhook_targets
```

### 1.4 C4 Level 3 — Components (example: Inbox Service)
```mermaid
graph TB
title Component Diagram — Inbox Service

subgraph inbox_svc["Inbox Service"]
    Component(api, "REST/gRPC API", "Fastify", "Endpoints: conversations, messages, handlers, status, labels, snooze, notes, templates")
    Component(conv_mgr, "Conversation Manager", "TypeScript", "Lifecycle: create, assign, handover, close, reopen")
    Component(msg_processor, "Message Processor", "TypeScript", "Ingest inbound, normalize, persist, index, trigger automation")
    Component(handler_fsm, "Handler FSM", "TypeScript", "AI ↔ Human ↔ Closed transitions")
    Component(status_fsm, "Status FSM", "TypeScript", "Open ↔ Pending ↔ Resolved ↔ Snoozed")
    Component(escalation_hook, "Escalation Hook", "TypeScript", "Calls Escalation Service on AI reply")
    Component(automation_trigger, "Automation Trigger", "TypeScript", "Emits events to Workflow Engine")
    Component(search_indexer, "Search Indexer", "TypeScript", "Indexes conversations/messages to Search Engine")
    Component(contact_linker, "Contact Linker", "TypeScript", "Links conversation to contact, creates if new")
    Component(deal_linker, "Deal Linker", "TypeScript", "Creates/links deals from conversations")
    Component(media_handler, "Media Handler", "TypeScript", "Attachments from Media Library")
    Component(ws_gateway, "WebSocket Gateway", "Socket.io", "Real-time updates to frontend")
    Component(poller, "Channel Poller", "TypeScript", "Fallback polling for channels without webhooks")
end

api -->|"Calls"| conv_mgr
api -->|"Calls"| msg_processor
api -->|"Calls"| handler_fsm
api -->|"Calls"| status_fsm
msg_processor -->|"Updates"| conv_mgr
msg_processor -->|"Links"| contact_linker
msg_processor -->|"Emits event"| automation_trigger
msg_processor -->|"Indexes"| search_indexer
msg_processor -->|"Handles attachments"| media_handler
conv_mgr -->|"Transitions"| handler_fsm
conv_mgr -->|"Transitions"| status_fsm
conv_mgr -->|"Checks rules"| escalation_hook
conv_mgr -->|"Links deals"| deal_linker
conv_mgr -->|"Broadcasts updates"| ws_gateway
ws_gateway -->|"Subscriptions"| api
```

## 2. Key Architectural Decisions

| ID | Decision | Rationale |
|----|----------|-----------|
| AD-001 | Multi-tenant via workspace_id column + RLS | Simplicity, row-level security, single schema |
| AD-002 | Event-driven async via message queue | Decoupling, retry, scaling, observability |
| AD-003 | Outbox pattern for reliability | Exactly-once semantics for external calls |
| AD-004 | Vector DB separate from primary DB | ANN search performance, independent scaling |
| AD-005 | Plugin engine as separate service | Isolation, marketplace, versioning, sandboxing |
| AD-006 | Workflow engine in Go | Performance for high-volume automation runs |
| AD-007 | ClickHouse for analytics | Columnar, fast aggregations, time-series |
| AD-008 | Tauri for desktop (not Electron) | Smaller bundle, Rust backend, system access |
| AD-009 | React Native for mobile (not Flutter) | Code sharing with web, Expo ecosystem |
| AD-010 | Manifest V3 extensions | Future-proof, Chrome/Firefox parity |
| AD-011 | Kong API Gateway | Plugin ecosystem, rate limiting, auth |
| AD-012 | Keycloak for Identity | OIDC standard, SSO, MFA, user federation |
| AD-013 | pgvector first, Pinecone fallback | Cost control, PostgreSQL integration |
| AD-014 | CDC (Debezium) for analytics sync | Real-time, no dual-write |
| AD-015 | Immutable audit log (append-only) | Compliance, tamper-evidence |

## 3. Data Flow — Core Scenarios

### 3.1 Inbound Message (WhatsApp)
```mermaid
sequenceDiagram
    participant Customer
    participant Meta
    participant Webhook as Channel Webhook
    participant Queue
    participant InboxSvc as Inbox Service
    participant ContactSvc as Contacts Service
    participant KBSvc as Knowledge Base Service
    participant AssistantSvc as Assistant Service
    participant WorkflowEng as Workflow Engine
    participant SearchEng as Search Engine
    participant WS as WebSocket Gateway
    participant AgentUI as Agent UI

    Customer->>Meta: Sends WhatsApp message
    Meta->>Webhook: POST /webhook/whatsapp
    Webhook->>Queue: Enqueue message.raw (outbox)
    Queue->>InboxSvc: Process message
    InboxSvc->>ContactSvc: Find/create contact
    InboxSvc->>InboxSvc: Create conversation/message
    InboxSvc->>SearchEng: Index message
    InboxSvc->>AssistantSvc: Get assistant for channel
    AssistantSvc->>KBSvc: Retrieve chunks (vector search)
    KBSvc->>AssistantSvc: Top-K chunks + confidence
    AssistantSvc->>InboxSvc: AI reply (or escalation)
    alt AI answers
        InboxSvc->>Meta: Send reply via Graph API
        InboxSvc->>WS: Broadcast update
        WS->>AgentUI: Real-time update
    else Escalation
        InboxSvc->>WorkflowEng: Trigger escalation automation
        InboxSvc->>NotificationEng: Notify agents
        InboxSvc->>WS: Broadcast update
    end
```

### 3.2 Automation Execution
```mermaid
sequenceDiagram
    participant Trigger as Event Source
    participant Queue
    participant WorkflowEng as Workflow Engine
    participant AutomationSvc as Automation Service
    participant InboxSvc as Inbox Service
    participant ContactSvc as Contacts Service
    participant Channel as Channel Adapter
    participant WebhookTarget as External Webhook

    Trigger->>Queue: automation.trigger event
    Queue->>WorkflowEng: Start run
    WorkflowEng->>AutomationSvc: Load automation definition
    loop For each step
        WorkflowEng->>WorkflowEng: Evaluate conditions
        alt Send Message
            WorkflowEng->>InboxSvc: Create outbound message
            InboxSvc->>Channel: Deliver via channel
        else Wait
            WorkflowEng->>WorkflowEng: Schedule resume (timer)
        else Ask Question
            WorkflowEng->>InboxSvc: Set conversation awaiting reply
            Note right of WorkflowEng: Pauses run until reply
        else Webhook
            WorkflowEng->>WebhookTarget: POST with payload + signature
        else Update Contact/Deal
            WorkflowEng->>ContactSvc: Update fields/tags
        end
    end
    WorkflowEng->>AutomationSvc: Mark run completed/failed
```

### 3.3 Broadcast Campaign Send
```mermaid
sequenceDiagram
    participant Admin
    participant BroadcastSvc as Broadcast Service
    participant Queue
    participant NotificationEng as Notification Engine
    participant Channel as Channel Adapter (WhatsApp/SMS/Email)
    participant ContactSvc as Contacts Service
    participant ReportsSvc as Reports Service

    Admin->>BroadcastSvc: Create campaign (audience, message, schedule)
    BroadcastSvc->>ContactSvc: Resolve audience (segments/groups/tags + consent)
    ContactSvc-->>BroadcastSvc: Contact list
    BroadcastSvc->>Queue: Enqueue campaign.send (batched)
    loop For each batch
        Queue->>NotificationEng: Process batch
        NotificationEng->>Channel: Send via provider API
        Channel-->>NotificationEng: Delivery receipt
        NotificationEng->>ReportsSvc: Record sent/delivered/failed
        NotificationEng->>Queue: Schedule next batch (throttle)
    end
    BroadcastSvc->>ReportsSvc: Campaign summary
```

## 4. Cross-Cutting Concerns

### 4.1 Multi-Tenancy
- **Strategy**: Shared database, shared schema, `workspace_id` on all tables + PostgreSQL Row Level Security (RLS)
- **Enforcement**: Middleware extracts `workspace_id` from JWT/session, sets `SET LOCAL app.current_workspace = '...'` for RLS
- **Isolation**: No cross-workspace queries possible without explicit admin bypass (audited)

### 4.2 Authentication & Authorization
- **AuthN**: OIDC via Keycloak. Access tokens (JWT, 15min) + Refresh tokens (rotation, 30d)
- **AuthZ**: RBAC (Admin/Agent) + ABAC (resource ownership, plan limits)
- **API Tokens**: Opaque tokens (hash stored), scoped abilities, expiry, revocation
- **Webhooks**: HMAC-SHA256 signing secret per endpoint

### 4.3 Rate Limiting
- **Per IP**: Kong plugin (1000 req/min)
- **Per Workspace**: Redis sliding window (configurable per plan)
- **Per API Token**: Token bucket (abilities-aware)
- **Per Channel**: Provider limits respected (WhatsApp 80msg/s, etc.)

### 4.4 Caching Strategy
- **L1**: In-memory (Node.js LRU, TTL 30s) for hot config
- **L2**: Redis Cluster for sessions, rate limits, transient computed data
- **Cache Invalidation**: Pub/Sub on entity change + TTL fallback

### 4.5 Observability
- **Logs**: Structured JSON (pino), correlation IDs, sampling
- **Metrics**: Prometheus (RED per service), Grafana dashboards
- **Traces**: OpenTelemetry (Jaeger/Tempo), W3C traceparent propagation
- **Alerting**: Alertmanager, PagerDuty/Slack

### 4.6 Secrets Management
- **Vault**: HashiCorp Vault / AWS Secrets Manager
- **Rotation**: Automated for DB creds, provider keys
- **Injection**: Sidecar or CSI driver at pod start

### 4.7 Disaster Recovery
- **RPO**: < 1min (synchronous PG replication)
- **RTO**: < 15min (k8s failover, automated)
- **Backups**: Daily PG basebackup + WAL archiving, point-in-time recovery
- **Cross-region**: Read replica in secondary region

## 5. Deployment Architecture

```mermaid
graph TB
title Deployment Diagram — Instamsgs Platform (AWS example)

subgraph aws["AWS Account<br/>Cloud Provider"]
    subgraph vpc["VPC (Multi-AZ)<br/>"]
        subgraph eks["EKS Cluster<br/>Kubernetes 1.28+"]
            Container(ingress, "ALB Ingress Controller", "Kubernetes")
            Container(cert_manager, "cert-manager", "Kubernetes")
            Container(external_dns, "ExternalDNS", "Kubernetes")
            
            subgraph system_ns["system namespace<br/>"]
                Container(kong, "Kong Gateway", "Deployment, HPA")
                Container(keycloak, "Keycloak", "StatefulSet, PG")
                Container(redis, "Redis Cluster", "Operator, 6 nodes")
                Container(rabbitmq, "RabbitMQ", "Operator, quorum queues")
                Container(clickhouse, "ClickHouse", "StatefulSet, Keeper")
                Container(minio, "MinIO / S3", "Operator, erasure coding")
end
            
            subgraph data_ns["data namespace<br/>"]
                Container(pg_primary, "PostgreSQL Primary", "CloudNativePG, 3 replicas")
                Container(pg_replica, "PostgreSQL Replica", "Read pool")
                Container(pgvector, "pgvector Extension", "On primary")
                Container(debezium, "Debezium Connect", "CDC to ClickHouse")
end
            
            subgraph app_ns["app namespace<br/>"]
                Container(workspace_svc, "Workspace Service", "Deployment, HPA")
                Container(channel_svc, "Channel Service", "Deployment, HPA")
                Container(kb_svc, "Knowledge Base Service", "Deployment, HPA")
                Container(assistant_svc, "Assistant Service", "Deployment, HPA")
                Container(inbox_svc, "Inbox Service", "Deployment, HPA")
                Container(contacts_svc, "Contacts Service", "Deployment, HPA")
                Container(deals_svc, "Deals Service", "Deployment, HPA")
                Container(reports_svc, "Reports Service", "Deployment, HPA")
                Container(automation_svc, "Automation Service", "Deployment, HPA")
                Container(broadcast_svc, "Broadcast Service", "Deployment, HPA")
                Container(media_svc, "Media Service", "Deployment, HPA")
                Container(plugin_engine, "Plugin Engine", "Deployment, HPA")
                Container(workflow_eng, "Workflow Engine (Go)", "Deployment, HPA")
                Container(notification_eng, "Notification Engine", "Deployment, HPA")
                Container(search_eng, "Search Engine (MeiliSearch)", "StatefulSet")
                Container(vector_db, "Pinecone (optional)", "Managed service")
end
end
        
        Deployment_Node(rds, "RDS (Backup/DR)", "Cross-region read replica")
        Deployment_Node(s3, "S3 (Objects)", "Standard + IA + Glacier")
        Deployment_Node(cloudfront, "CloudFront CDN", "Static assets, media")
        Deployment_Node(waf, "WAF", "Rate limiting, bot protection")
        Deployment_Node(route53, "Route 53", "DNS, health checks")
end
end

Deployment_Node(github, "GitHub", "CI/CD, Actions")
Deployment_Node(argo, "ArgoCD", "GitOps deployment")
Deployment_Node(datadog, "Datadog / Grafana Cloud", "Observability")
Deployment_Node(pagerduty, "PagerDuty", "Alerting")
```

## 6. Technology Stack Summary

| Layer | Technology | Version |
|-------|------------|---------|
| Frontend Web | React, TypeScript, Vite, TanStack Query, Tailwind, Radix UI | 18 / 5 / 5 / 5 / 3 / 1 |
| Desktop | Tauri v2, Rust, React | 2 / 1.78 / 18 |
| Mobile | React Native (Expo), TypeScript | 0.74 / 5 |
| Extensions | Manifest V3, React, TypeScript, webextension-polyfill | 3 / 18 / 5 |
| API Gateway | Kong | 3.4 |
| Identity | Keycloak | 24 |
| Core Services | Node.js 20 LTS, Fastify, TypeScript, Effect-TS | 20 / 4 / 5 |
| Workflow Engine | Go 1.22, Temporal.io (or custom) | 1.22 |
| Primary DB | PostgreSQL 15, pgvector 0.7 | 15 / 0.7 |
| Vector DB | pgvector (primary), Pinecone (fallback) | - |
| Cache | Redis 7 Cluster | 7 |
| Queue | RabbitMQ 3.13 (quorum) / Kafka 3.6 | - |
| Object Storage | S3 / MinIO / GCS | - |
| Analytics | ClickHouse 23.8 | 23.8 |
| Search | MeiliSearch 1.8 | 1.8 |
| CDC | Debezium 2.5 | 2.5 |
| Orchestration | Kubernetes 1.28 (EKS/GKE/AKS) | 1.28 |
| GitOps | ArgoCD | 2.9 |
| CI/CD | GitHub Actions | - |
| Observability | OpenTelemetry, Prometheus, Grafana, Tempo, Loki | - |
| Secrets | HashiCorp Vault / AWS Secrets Manager | - |

## 7. Scalability Targets

| Metric | Target |
|--------|--------|
| Concurrent workspaces | 100,000+ |
| Messages/day | 50M+ |
| API req/sec | 100,000+ |
| Automation runs/day | 10M+ |
| Broadcast messages/day | 100M+ |
| Vector search QPS | 10,000+ |
| Webhook deliveries/day | 50M+ |
| P99 API latency | < 500ms |
| P99 RAG latency | < 3s |

## 8. Security Architecture

```mermaid
graph TB
    subgraph "Edge"
        WAF[WAF + DDoS]
        ALB[ALB + TLS 1.3]
    end
    
    subgraph "Gateway"
        Kong[Kong + mTLS]
        RateLimit[Rate Limiting]
        Auth[OIDC Introspection]
    end
    
    subgraph "Services"
        Svc[Microservices]
        RLS[PostgreSQL RLS]
        Vault[Vault Secrets]
    end
    
    subgraph "Data"
        PG[(PostgreSQL)]
        Redis[(Redis)]
        CH[(ClickHouse)]
        S3[(S3 + SSE-KMS)]
    end
    
    WAF --> ALB
    ALB --> Kong
    Kong --> RateLimit
    Kong --> Auth
    Auth --> Svc
    Svc --> RLS
    Svc --> Vault
    Svc --> PG
    Svc --> Redis
    Svc --> CH
    Svc --> S3
```

---

*This SAD is a living document. Update with each architectural decision (ADR).*
