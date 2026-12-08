# Instamsgs — ERP Module Breakdown

## 1. Module Catalog

Each discovered feature maps to an ERP module. Modules are organized by business domain.

| Module ID | Module Name | Category | Core/Optional/Extension | Dependencies | Complexity |
|-----------|-------------|----------|------------------------|--------------|------------|
| MOD-001 | Workspace Management | Foundation | Core | - | Low |
| MOD-002 | Identity & Access (RBAC/ABAC) | Foundation | Core | MOD-001 | Medium |
| MOD-003 | Subscription & Billing | Foundation | Core | MOD-001 | High |
| MOD-004 | Channel Management | Communication | Core | MOD-001, MOD-002 | High |
| MOD-005 | WhatsApp Business | Communication | Core | MOD-004 | Extreme |
| MOD-006 | Telegram Bot | Communication | Core | MOD-004 | Medium |
| MOD-007 | Instagram/Messenger | Communication | Core | MOD-004 | High |
| MOD-008 | SMS Gateway | Communication | Optional | MOD-004 | Medium |
| MOD-009 | Email Gateway | Communication | Optional | MOD-004 | Medium |
| MOD-010 | Website Widget | Communication | Core | MOD-004 | Medium |
| MOD-011 | Knowledge Base (RAG) | AI | Core | MOD-001 | Extreme |
| MOD-012 | Document Processing | AI | Core | MOD-011 | High |
| MOD-013 | Vector Search | AI | Core | MOD-011 | Extreme |
| MOD-014 | Assistants | AI | Core | MOD-011 | High |
| MOD-015 | Playground | AI | Core | MOD-011, MOD-014 | Medium |
| MOD-016 | Inbox | Operations | Core | MOD-004, MOD-011 | High |
| MOD-017 | Conversation Management | Operations | Core | MOD-016 | High |
| MOD-018 | Escalation Engine | Operations | Core | MOD-016, MOD-011 | High |
| MOD-019 | Contacts & Segmentation | CRM | Core | MOD-001 | High |
| MOD-020 | Groups & Tags | CRM | Core | MOD-019 | Medium |
| MOD-021 | Custom Fields | CRM | Core | MOD-019 | Medium |
| MOD-022 | Rule-based Segments | CRM | Core | MOD-019 | High |
| MOD-023 | Consent Management | CRM | Core | MOD-019 | High |
| MOD-024 | Deals Pipeline | Sales | Optional | MOD-019 | High |
| MOD-025 | Lead Finder | Sales | Optional | MOD-019, MOD-001 | Extreme |
| MOD-026 | Lead Forms | Sales | Optional | MOD-019, MOD-018 | High |
| MOD-027 | WhatsApp Links | Marketing | Optional | MOD-005 | Medium |
| MOD-028 | Meta Lead Ads | Marketing | Optional | MOD-005, MOD-007 | High |
| MOD-029 | Broadcast Campaigns | Marketing | Optional | MOD-004, MOD-019 | High |
| MOD-030 | WhatsApp Templates | Marketing | Core | MOD-005 | High |
| MOD-031 | Auto Replies | Automation | Core | MOD-004 | Medium |
| MOD-032 | Visual Automations | Automation | Optional | MOD-004, MOD-016, MOD-019 | Extreme |
| MOD-033 | Workflow Engine | Automation | Core | MOD-032 | Extreme |
| MOD-034 | Online Stores Sync | E-commerce | Optional | MOD-019, MOD-024 | Extreme |
| MOD-035 | Social Media Management | Marketing | Optional | MOD-001 | Extreme |
| MOD-036 | Appointment Booking | Operations | Optional | MOD-019, MOD-024 | High |
| MOD-037 | Webhooks | Integration | Optional | MOD-001 | High |
| MOD-038 | REST API | Integration | Optional | MOD-002 | High |
| MOD-039 | HubSpot Integration | Integration | Optional | MOD-038 | High |
| MOD-040 | Reports & Analytics | Analytics | Core | MOD-001 | High |
| MOD-041 | Ask Your Data (NLQ) | Analytics | Optional | MOD-040 | Extreme |
| MOD-042 | Media Library | Content | Core | MOD-001 | Medium |
| MOD-043 | Notifications | Communication | Core | MOD-001 | Medium |
| MOD-044 | Activity Log / Audit | Compliance | Core | MOD-001 | Medium |
| MOD-045 | Data Export / GDPR | Compliance | Core | MOD-001 | Medium |
| MOD-046 | Plugin Engine | Platform | Core | MOD-001 | Extreme |
| MOD-047 | Marketplace | Platform | Extension | MOD-046 | Extreme |
| MOD-048 | Multi-language | Platform | Core | MOD-001 | Medium |

## 2. Module Specifications

### 2.1 MOD-001: Workspace Management
```yaml
Module: Workspace Management
Category: Foundation
Type: Core
Description: Multi-tenant workspace isolation, switching, creation, deletion
Events Emitted:
  - workspace.created
  - workspace.updated
  - workspace.deleted
  - workspace.restored
  - workspace.plan_changed
Events Consumed: none
Hooks:
  - onWorkspaceCreate: initialize default data (pipeline, labels, etc.)
  - onWorkspaceDelete: schedule purge after 30 days
  - onWorkspaceSwitch: update user context
Actions:
  - createWorkspace(name, planId)
  - switchWorkspace(workspaceId)
  - renameWorkspace(workspaceId, name)
  - deleteWorkspace(workspaceId)
  - restoreWorkspace(workspaceId)
Settings:
  - defaultTimezone
  - defaultLanguage
  - allowAgentWorkspaceCreation
Permissions:
  - workspace:read
  - workspace:write
  - workspace:delete
  - workspace:admin
Database Entities: workspaces, workspace_memberships, plans, subscriptions
Frontend Components: WorkspaceSwitcher, WorkspaceSettings, WorkspaceList
Background Jobs:
  - purgeDeletedWorkspaces (daily)
  - enforceWorkspaceLimits (hourly)
Queues: workspace.operations
Webhooks: workspace.created, workspace.deleted
Audit: All workspace mutations logged
```

### 2.2 MOD-011: Knowledge Base (RAG)
```yaml
Module: Knowledge Base (RAG)
Category: AI
Type: Core
Description: Document ingestion, chunking, embedding, vector search, RAG retrieval
Events Emitted:
  - kb.document.uploaded
  - kb.document.processed
  - kb.document.failed
  - kb.chunk.created
  - kb.embedding.generated
Events Consumed: none
Hooks:
  - onDocumentUpload: validate, queue processing
  - onChunkCreate: generate embedding
  - onQuery: retrieve chunks, return to Assistant
Actions:
  - createKnowledgeBase(name, description)
  - uploadDocument(kbId, file, type)
  - addText(kbId, text)
  - addQA(kbId, pairs[])
  - addUrl(kbId, url)
  - importSitemap(kbId, sitemapUrl)
  - deleteDocument(kbId, docId)
  - searchChunks(kbId, query, topK, threshold)
Settings:
  - chunkSize (default: 500 tokens)
  - chunkOverlap (default: 50 tokens)
  - embeddingModel (default: text-embedding-3-small)
  - defaultTopK (default: 5)
  - confidenceThreshold (default: 0.7)
Permissions:
  - kb:read
  - kb:write
  - kb:admin
Database Entities: knowledge_bases, documents, chunks, embeddings
Frontend Components: KnowledgeBaseList, DocumentUploader, DocumentEditor, ChunkViewer
Background Jobs:
  - processDocumentQueue (continuous)
  - generateEmbeddings (continuous)
  - reprocessFailedDocuments (hourly)
  - cleanupOrphanedChunks (daily)
Queues: kb.documents, kb.embeddings
Webhooks: none (internal)
Audit: Document uploads, deletions, searches
```

### 2.3 MOD-016: Inbox
```yaml
Module: Inbox
Category: Operations
Type: Core
Description: Unified conversation view across all channels, real-time updates
Events Emitted:
  - conversation.created
  - conversation.updated
  - conversation.handler_changed
  - conversation.status_changed
  - conversation.escalated
  - conversation.closed
  - message.received
  - message.sent
  - message.feedback
Events Consumed:
  - channel.message.inbound
  - automation.trigger
  - escalation.trigger
Hooks:
  - onMessageReceive: create conversation/contact, index, trigger AI/automation
  - onHandlerChange: notify assignee, update metrics
  - onStatusChange: update timestamps, trigger automations
  - onEscalation: notify team, log reason
Actions:
  - listConversations(filters, pagination)
  - getConversation(id)
  - updateConversation(id, {handler, status, assignee, snoozed_until, labels})
  - sendMessage(conversationId, content, type, mediaId)
  - addNote(conversationId, note)
  - addLabel(conversationId, label)
  - snoozeConversation(conversationId, until)
  - closeConversation(conversationId)
  - createDealFromConversation(conversationId, dealData)
Settings:
  - autoCloseAfterDays
  - maxSnoozeDays
  - pollingIntervalSeconds
Permissions:
  - inbox:read
  - inbox:write
  - inbox:admin (assign, close, snooze)
Database Entities: conversations, messages, conversation_labels, saved_replies, message_feedback, message_sources
Frontend Components: ConversationList, ConversationView, MessageComposer, ContactPanel, LabelManager, SnoozePicker
Background Jobs:
  - pollChannels (every 5s per channel)
  - autoCloseStaleConversations (daily)
  - updateConversationMetrics (every 5min)
  - cleanupOldSnoozed (hourly)
Queues: inbox.messages, inbox.notifications
Webhooks: conversation.escalated, conversation.closed, message.received
Audit: All conversation mutations, message sends, handler changes
```

### 2.4 MOD-032: Visual Automations + MOD-033: Workflow Engine
```yaml
Module: Visual Automations
Category: Automation
Type: Optional (plan-gated)
Description: Canvas-based automation builder, triggers, steps, conditions, runs
Events Emitted:
  - automation.created
  - automation.updated
  - automation.toggled
  - automation.run.started
  - automation.run.completed
  - automation.run.failed
  - automation.run.paused
  - automation.step.executed
Events Consumed:
  - conversation.created
  - conversation.escalated
  - deal.won
  - deal.lost
  - lead_form.completed
  - contact.created
  - tag.added
  - message.received
  - order.placed
  - order.shipped
  - booking.created
  - webhook.received
  - schedule.trigger
Hooks:
  - onAutomationSave: validate canvas, compile to executable graph
  - onTrigger: create run, evaluate filters, enqueue first step
  - onStepComplete: evaluate conditions, enqueue next step(s)
  - onWait: schedule resume
  - onQuestion: pause run, wait for reply
Actions:
  - createAutomation(name, definition)
  - updateAutomation(id, definition)
  - toggleAutomation(id, active)
  - triggerAutomation(id, contactId, variables)
  - getRuns(automationId, filters)
  - getRun(id)
  - cancelRun(runId)
  - retryRun(runId)
Settings:
  - maxConcurrentRunsPerContact
  - defaultWaitTimeout
  - maxRunDuration
  - enableAIDrafting
Permissions:
  - automation:read
  - automation:write
  - automation:execute
  - automation:admin
Database Entities: automations, automation_runs, automation_step_states
Frontend Components: AutomationCanvas, AutomationList, RunTimeline, TriggerSelector, StepPalette, ConditionBuilder
Background Jobs:
  - processAutomationQueue (continuous)
  - resumeWaitSteps (every 30s)
  - timeoutStaleRuns (every 5min)
  - cleanupCompletedRuns (daily, retain 90 days)
Queues: automation.triggers, automation.steps, automation.scheduled
Webhooks: automation.completed (configurable per automation)
Audit: Automation creates/updates, runs, step executions, variable changes
```

### 2.5 MOD-046: Plugin Engine + MOD-047: Marketplace
```yaml
Module: Plugin Engine
Category: Platform
Type: Core
Description: Module lifecycle, hooks, events, actions, settings, UI slots, permissions
Events Emitted:
  - plugin.installed
  - plugin.activated
  - plugin.deactivated
  - plugin.uninstalled
  - plugin.upgraded
Events Consumed: all platform events (for routing to plugins)
Hooks:
  - onPluginInstall: run migrations, register routes, register UI slots
  - onPluginActivate: enable routes, start jobs, register webhooks
  - onPluginDeactivate: disable routes, stop jobs, unregister webhooks
  - onPluginUninstall: run cleanup, optionally purge data
  - onPluginUpgrade: run migration scripts
Actions:
  - installPlugin(workspaceId, pluginId, version)
  - activatePlugin(workspaceId, pluginId)
  - deactivatePlugin(workspaceId, pluginId)
  - uninstallPlugin(workspaceId, pluginId, purge)
  - getInstalledPlugins(workspaceId)
  - getPluginManifest(pluginId)
  - invokeAction(pluginId, actionName, params)
Settings:
  - allowCustomPlugins (self-hosted)
  - pluginRepositoryUrl
  - autoUpdatePlugins
Permissions:
  - plugin:read
  - plugin:write
  - plugin:admin
Database Entities: plugin_installations, plugin_settings, plugin_migrations
Frontend Components: PluginManager, PluginMarketplace, PluginSettings
Background Jobs:
  - checkPluginUpdates (daily)
  - runPluginMigrations (on install/upgrade)
Queues: plugin.operations
Webhooks: plugin.installed, plugin.uninstalled
Audit: All plugin lifecycle operations
---
Module: Marketplace
Category: Platform
Type: Extension
Description: Plugin discovery, installation, reviews, ratings, publishing
Dependencies: MOD-046
Events Emitted:
  - marketplace.plugin.published
  - marketplace.plugin.updated
  - marketplace.review.created
Events Consumed: none
Hooks:
  - onPluginSubmit: security scan, review queue
  - onPluginApprove: publish to registry
Actions:
  - listMarketplacePlugins(filters)
  - getPluginDetails(pluginId)
  - submitPlugin(manifest, package)
  - reviewPlugin(pluginId, decision, notes)
Settings:
  - requireReview
  - allowedCategories
Permissions:
  - marketplace:read
  - marketplace:publish
  - marketplace:admin
Database Entities: marketplace_plugins, marketplace_versions, marketplace_reviews
Frontend Components: MarketplaceBrowser, PluginDetail, PublisherDashboard
Background Jobs:
  - securityScanQueue (continuous)
  - updatePluginMetrics (hourly)
Queues: marketplace.operations
Webhooks: none
Audit: Submissions, reviews, publications, installs
```

## 3. Module Interaction Matrix

```
                    │ WS  │ ID  │ BILL│ CHAN│ KB  │ AST │ INB │ ESC │ CNT │ SEG │ DL  │ LF  │ BC  │ WT  │ AR  │ AUTO│ STO │ SOC │ BK  │ WH  │ API │ HS  │ REP │ NLQ │ MED │ NOT │ AUD │ PLUG│ MKT │ LANG
────────────────────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────┼─────
Workspace Mgmt      │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Identity & Access   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Billing             │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Channel Mgmt        │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Knowledge Base      │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Assistants          │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Inbox               │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Escalation          │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Contacts            │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Segments            │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Deals               │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Lead Finder         │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Broadcast           │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
WhatsApp Templates  │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Auto Replies        │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Automations         │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Online Stores       │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Social Media        │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Booking             │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Webhooks            │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
API                 │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
HubSpot             │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Reports             │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
NLQ                 │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Media Library       │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○
Notifications       │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○   │ ○
Audit               │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○   │ ○
Plugin Engine       │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○   │ ○
Marketplace         │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●   │ ○   │ ○
Languages           │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ○   │ ●
```

Legend: ● = owns/produces, ○ = consumes/depends

## 4. Plugin Boundaries Summary

| Boundary | Modules Included | Rationale |
|----------|-----------------|-----------|
| Foundation | Workspace, Identity, Billing | Cross-cutting, required by all |
| Communication | Channels (WhatsApp, Telegram, IG, SMS, Email, Widget) | Channel adapters, unified interface |
| AI | Knowledge Base, Assistants, Playground, Answer Review | RAG pipeline, AI configuration |
| Operations | Inbox, Escalation, Contacts, Segments, Media, Notifications | Day-to-day agent work |
| Sales | Deals, Lead Finder, Lead Forms, WhatsApp Links, Meta Lead Ads | Revenue generation |
| Marketing | Broadcast, WhatsApp Templates, Auto Replies, Social Media | Outbound engagement |
| Automation | Automations, Workflow Engine | Business process automation |
| E-commerce | Online Stores Sync | Order/product integration |
| Integration | Webhooks, REST API, HubSpot | External connectivity |
| Analytics | Reports, Ask Your Data | Insights, BI |
| Compliance | Activity Log, Data Export | Governance |
| Platform | Plugin Engine, Marketplace, Languages | Extensibility, i18n |

## 5. Implementation Priority (Phased)

### Phase 1: MVP (Core Platform)
1. Workspace Management
2. Identity & Access
3. Channel Management (WhatsApp, Widget)
4. Knowledge Base (basic RAG)
5. Assistants
6. Inbox (conversations, messages)
7. Escalation (basic)
8. Contacts (basic)
9. Media Library
10. Notifications (in-app)
11. Plugin Engine (core)

### Phase 2: Growth (Sales + Marketing)
12. Deals Pipeline
13. Lead Forms
14. WhatsApp Templates
15. Broadcast
16. Auto Replies
17. Webhooks
18. REST API
19. Reports (basic)
20. Subscription & Billing

### Phase 3: Enterprise
21. Lead Finder
22. Meta Lead Ads
23. Visual Automations + Workflow Engine
24. Online Stores Sync
25. Social Media
26. Appointment Booking
27. HubSpot
28. Ask Your Data (NLQ)
29. Advanced Segments
30. Custom Fields
31. Activity Log / Audit
32. Data Export / GDPR
33. Multi-language

### Phase 4: Marketplace
34. Plugin Marketplace
35. Third-party plugin SDK
36. Plugin review pipeline
37. Revenue sharing

### Phase 5: Ecosystem
38. Mobile apps (iOS/Android)
39. Desktop apps (Win/Mac)
40. Browser extensions
41. Self-hosted Enterprise Edition
42. White-label
43. Partner integrations
44. AI model marketplace
