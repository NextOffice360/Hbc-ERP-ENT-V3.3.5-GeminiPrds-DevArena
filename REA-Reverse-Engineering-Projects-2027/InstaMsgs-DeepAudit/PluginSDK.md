# Instamsgs — Plugin SDK Specification

## 1. Plugin Architecture Overview
The platform uses a plugin-based module system. Every feature (Knowledge Base, Inbox, Deals, etc.) is a plugin. Plugins register:
- Routes (frontend + API)
- Database entities (migrations)
- Event listeners (inbound events)
- Actions (outbound invocations)
- Settings schema
- Permissions
- UI components (slots)
- Background jobs
- Webhooks

## 2. Plugin Manifest (plugin.json)

```json
{
  "name": "deals",
  "version": "1.0.0",
  "displayName": "Deals",
  "description": "Sales pipeline management",
  "author": "Instamsgs",
  "license": "MIT",
  "category": "sales",
  "core": true,
  "dependencies": ["contacts", "inbox"],
  "permissions": ["deals:read", "deals:write", "deals:delete"],
  "events": {
    "emits": ["deal.created", "deal.updated", "deal.won", "deal.lost", "deal.stage_changed"],
    "listens": ["contact.created", "conversation.closed"]
  },
  "settings": {
    "schema": {
      "type": "object",
      "properties": {
        "defaultPipelineName": {"type": "string", "default": "Sales"},
        "defaultStages": {"type": "array", "items": {"type": "string"}, "default": ["New Lead","Qualified","Proposal","Negotiation","Won","Lost"]}
      }
    }
  },
  "frontend": {
    "routes": [
      {"path": "/deals", "component": "DealsBoard", "layout": "app", "permission": "deals:read"},
      {"path": "/deals/settings", "component": "PipelineSettings", "layout": "app", "permission": "deals:write"}
    ],
    "menuItems": [
      {"group": "sales", "label": "Deals", "icon": "briefcase", "permission": "deals:read"}
    ],
    "slots": {
      "conversation.contact_panel": "DealWidget",
      "contact.profile.sidebar": "DealHistoryWidget"
    }
  },
  "backend": {
    "entities": ["pipelines", "stages", "deals"],
    "migrations": "./migrations/*.sql",
    "services": ["DealService", "PipelineService", "ForecastService"],
    "jobs": [
      {"name": "deal_reminder", "schedule": "0 9 * * *", "handler": "sendDealReminders"},
      {"name": "forecast_recompute", "schedule": "0 */6 * * *", "handler": "recomputeForecasts"}
    ],
    "webhooks": ["deal.won", "deal.lost"]
  },
  "api": {
    "base": "/api/v1/deals",
    "endpoints": [
      {"method": "GET", "path": "/", "handler": "listDeals", "permission": "deals:read"},
      {"method": "POST", "path": "/", "handler": "createDeal", "permission": "deals:write"},
      {"method": "GET", "path": "/:id", "handler": "getDeal", "permission": "deals:read"},
      {"method": "PUT", "path": "/:id", "handler": "updateDeal", "permission": "deals:write"},
      {"method": "DELETE", "path": "/:id", "handler": "deleteDeal", "permission": "deals:delete"},
      {"method": "GET", "path": "/pipelines", "handler": "listPipelines", "permission": "deals:read"},
      {"method": "POST", "path": "/pipelines", "handler": "createPipeline", "permission": "deals:write"},
      {"method": "GET", "path": "/forecast", "handler": "getForecast", "permission": "deals:read"}
    ]
  }
}
```

## 3. Plugin Lifecycle

### 3.1 Hooks
- `onInstall(workspaceId)`: first-time setup (default data, configs)
- `onActivate(workspaceId)`: enable plugin for workspace
- `onDeactivate(workspaceId)`: disable (keep data)
- `onUninstall(workspaceId, purge)`: remove (optionally purge data)
- `onUpgrade(fromVersion, toVersion)`: migration

### 3.2 Events
Plugins communicate via an event bus:
```typescript
// Emit
eventBus.emit('deal.won', { workspaceId, dealId, value, contactId });

// Listen
eventBus.on('contact.created', async (event) => {
  // Handle
});
```

### 3.3 Actions (RPC)
Plugins expose actions callable by other plugins:
```typescript
pluginRegistry.registerAction('deals', 'createDeal', async (workspaceId, params) => {
  // Implementation
  return deal;
});

// Caller
const deal = await pluginRegistry.invoke('deals', 'createDeal', workspaceId, params);
```

### 3.4 Settings
```typescript
// Read
const settings = await pluginSettings.get('deals', workspaceId);

// Write
await pluginSettings.set('deals', workspaceId, { defaultPipelineName: 'Sales' });

// Schema validation (JSON Schema)
```

### 3.5 UI Slots
Named injection points where plugins render components:
- `conversation.contact_panel`
- `contact.profile.sidebar`
- `dashboard.widget`
- `settings.tab`
- `inbox.message_actions`
- `channel.card_actions`

### 3.6 Permissions
```typescript
// Define
permissions.register('deals', [
  { name: 'deals:read', description: 'View deals and pipelines' },
  { name: 'deals:write', description: 'Create and edit deals' },
  { name: 'deals:delete', description: 'Delete deals' },
  { name: 'deals:admin', description: 'Manage pipelines and stages' }
]);

// Check
if (await rbac.check(userId, workspaceId, 'deals:write')) { ... }
```

### 3.7 Background Jobs
```typescript
jobQueue.register('deals', {
  name: 'deal_reminder',
  schedule: '0 9 * * *',
  handler: async (workspaceId) => { ... },
  retries: 3,
  timeout: 30000
});
```

### 3.8 Webhooks
```typescript
webhookRegistry.register('deals', [
  { event: 'deal.won', payload: DealWonPayload },
  { event: 'deal.lost', payload: DealLostPayload }
]);
```

## 4. Plugin SDK API

### 4.1 Core SDK (`@instamsgs/plugin-sdk`)

```typescript
import { definePlugin, PluginContext } from '@instamsgs/plugin-sdk';

export default definePlugin({
  name: 'my-plugin',
  version: '1.0.0',
  
  async activate(ctx: PluginContext) {
    // ctx provides:
    // ctx.workspaceId
    // ctx.db (workspace-scoped DB client)
    // ctx.eventBus (emit/listen)
    // ctx.pluginRegistry (invoke actions)
    // ctx.settings (get/set)
    // ctx.permissions (check)
    // ctx.jobQueue (schedule jobs)
    // ctx.webhookRegistry (register webhooks)
    // ctx.uiSlots (register components)
    // ctx.api (register endpoints)
    // ctx.logger
    // ctx.cache (Redis)
    // ctx.storage (S3)
    
    // Register routes
    ctx.api.register({
      method: 'GET',
      path: '/my-plugin/items',
      handler: async (req, res) => { ... }
    });
    
    // Listen to events
    ctx.eventBus.on('contact.created', async (event) => { ... });
    
    // Schedule job
    ctx.jobQueue.schedule('daily_report', '0 8 * * *', async () => { ... });
    
    // Register UI slot
    ctx.uiSlots.register('dashboard.widget', 'MyWidget');
  },
  
  async deactivate(ctx: PluginContext) {
    // Cleanup
  }
});
```

### 4.2 Frontend SDK (`@instamsgs/plugin-sdk-frontend`)

```typescript
import { definePluginUI, useWorkspace, usePermissions } from '@instamsgs/plugin-sdk-frontend';

export default definePluginUI({
  name: 'my-plugin',
  
  routes: [
    { path: '/my-plugin', component: MyPage, permission: 'my-plugin:read' }
  ],
  
  menuItems: [
    { group: 'workspace', label: 'My Plugin', icon: 'puzzle', permission: 'my-plugin:read' }
  ],
  
  slots: {
    'dashboard.widget': MyWidget
  }
});
```

## 5. Plugin Boundaries

### 5.1 Core Plugins (always enabled)
- Identity & Workspace Management
- Channel Management
- Knowledge Base
- Assistants
- Inbox
- Escalation
- Contacts & Segments
- Notifications
- Workspace Settings
- Data & Security
- Media Library
- Languages

### 5.2 Optional Plugins (plan-gated)
- Deals
- Lead Finder
- Reports
- Ask Your Data
- WhatsApp Templates
- Broadcast
- Auto Replies
- Automations
- Lead Forms
- WhatsApp Links
- Meta Lead Ads
- Online Stores
- Social Media
- Webhooks
- Integrations & API
- HubSpot
- Appointment Booking
- Plans & Billing (self-hosted: license management)

### 5.3 Extension Plugins (marketplace)
- Third-party integrations
- Custom widgets
- Industry-specific modules (e.g., real estate CRM, healthcare)

## 6. Plugin Marketplace

### 6.1 Marketplace API
- `GET /api/v1/marketplace/plugins` — List available plugins
- `GET /api/v1/marketplace/plugins/:id` — Plugin details
- `POST /api/v1/workspaces/:id/plugins/:pluginId/install` — Install
- `DELETE /api/v1/workspaces/:id/plugins/:pluginId` — Uninstall
- `GET /api/v1/workspaces/:id/plugins` — Installed plugins

### 6.2 Plugin Distribution
- NPM package: `@instamsgs/plugin-<name>`
- Registry: `registry.instamsgs.com`
- Versioning: SemVer
- Sandboxing: Plugins run in isolated worker threads (Node.js) with resource limits
- Code signing: Plugins signed by publisher, verified on install

### 6.3 Plugin Review Process
1. Developer submits plugin to marketplace
2. Automated security scan (Snyk, CodeQL)
3. Manual review (Instamsgs team)
4. Published to marketplace
5. Users install via workspace settings

## 7. Plugin Dependencies & Ordering
- Dependency resolution: topological sort
- Circular dependencies: rejected at install time
- Version conflicts: semantic versioning, multiple versions not allowed (workspace-level)
- Core plugins cannot be uninstalled

## 8. Plugin Data Isolation
- Each plugin has its own schema namespace (PostgreSQL schema per plugin)
- Cross-plugin data access only via plugin actions/events
- Plugin data purged on uninstall (if `purge: true`)

## 9. Plugin Sandboxing (Self-Hosted / Enterprise)
- Plugins run in isolated Docker containers or gVisor sandboxes
- Resource limits: CPU, memory, network
- Filesystem: read-only except designated volume
- Network: egress via proxy (allowlist)
- Secrets: injected via Vault sidecar
