# Instamsgs — Multi-Platform Architecture Blueprint

## 1. Platform Targets

| Platform | Technology | Distribution | Offline Support |
|----------|------------|--------------|-----------------|
| Web App | React + TypeScript + Vite + PWA | HTTPS, auto-update | Service Worker (read-only) |
| Windows Desktop | Tauri v2 + Rust + React | MSIX / Store / GitHub Releases | Full (SQLite + sync) |
| macOS Desktop | Tauri v2 + Rust + React | DMG / Store / GitHub Releases | Full (SQLite + sync) |
| Android | React Native (Expo) + TypeScript | Play Store / Direct APK | Full (SQLite + sync) |
| iOS | React Native (Expo) + TypeScript | App Store / TestFlight | Full (SQLite + sync) |
| Chrome Extension | Manifest V3 + React + TypeScript | Chrome Web Store | Limited (cache only) |
| Firefox Extension | Manifest V3 + React + TypeScript | AMO | Limited (cache only) |

## 2. Shared Architecture

### 2.1 Code Organization (Monorepo)

```
instamsgs-platform/
├── apps/
│   ├── web/                 # React SPA (Vite)
│   ├── desktop/             # Tauri app (shared React + Rust)
│   ├── mobile/              # React Native (Expo)
│   ├── extension-chrome/    # Chrome MV3
│   └── extension-firefox/   # Firefox MV3
├── packages/
│   ├── core/                # Shared business logic, types, API client
│   ├── ui/                  # Shared React components (Radix + Tailwind)
│   ├── ui-rn/               # Shared React Native components
│   ├── state/               # State management (TanStack Query + Zustand)
│   ├── sync/                # Offline sync engine (Yjs / Automerge / custom)
│   ├── crypto/              # Encryption, key management
│   ├── notifications/       # Push notification abstraction
│   ├── storage/             # Storage abstraction (IndexedDB, SQLite, MMKV)
│   ├── auth/                # Auth flows (PKCE, token refresh)
│   └── telemetry/           # Analytics, error tracking
├── plugins/
│   ├── deals/
│   ├── inbox/
│   ├── contacts/
│   └── ...
└── tooling/
    ├── eslint-config/
    ├── tsconfig/
    └── build-scripts/
```

### 2.2 Shared Services (Core Package)

```typescript
// packages/core/src/api/client.ts
export class ApiClient {
  constructor(private config: { baseUrl: string; getToken: () => Promise<string> }) {}
  
  async request<T>(method: string, path: string, body?: unknown): Promise<T> {
    const token = await this.config.getToken();
    const res = await fetch(`${this.config.baseUrl}${path}`, {
      method,
      headers: {
        'Authorization': `Bearer ${token}`,
        'Content-Type': 'application/json',
        'Idempotency-Key': crypto.randomUUID()
      },
      body: body ? JSON.stringify(body) : undefined
    });
    if (!res.ok) throw new ApiError(await res.json());
    return res.json();
  }
}

// packages/core/src/sync/engine.ts
export class SyncEngine {
  constructor(
    private db: LocalDatabase,
    private api: ApiClient,
    private conflictResolver: ConflictResolver
  ) {}
  
  async sync(): Promise<SyncResult> {
    // 1. Pull changes from server (since last sync)
    // 2. Apply to local DB with conflict resolution
    // 3. Push local changes to server
    // 4. Update last sync timestamp
  }
  
  async onOnline(): Promise<void> { /* queue sync */ }
}

// packages/core/src/storage/adapter.ts
export interface StorageAdapter {
  get<T>(key: string): Promise<T | null>;
  set<T>(key: string, value: T): Promise<void>;
  delete(key: string): Promise<void>;
  query<T>(prefix: string): Promise<T[]>;
}

// Implementations:
// - Web: IndexedDB (idb)
// - Desktop: SQLite (sql.js / better-sqlite3 via Tauri)
// - Mobile: SQLite (expo-sqlite / op-sqlite)
// - Extension: chrome.storage / browser.storage
```

## 3. Platform-Specific Details

### 3.1 Web App (PWA)
```typescript
// apps/web/vite.config.ts
export default defineConfig({
  plugins: [
    react(),
    VitePWA({
      registerType: 'autoUpdate',
      manifest: {
        name: 'Instamsgs',
        short_name: 'Instamsgs',
        display: 'standalone',
        background_color: '#ffffff',
        theme_color: '#2563eb',
        icons: [...]
      },
      workbox: {
        globPatterns: ['**/*.{js,css,html,ico,png,svg,woff2}'],
        runtimeCaching: [
          { urlPattern: /^https:\/\/api\./, handler: 'NetworkFirst', options: { cacheName: 'api-cache', expiration: { maxEntries: 100, maxAgeSeconds: 86400 } } }
        ]
      }
    })
  ]
});
```

**Capabilities**: Full feature set, real-time via WebSocket, push notifications (Web Push API), file upload, clipboard access, share API.

### 3.2 Desktop (Tauri v2)
```rust
// apps/desktop/src-tauri/src/main.rs
fn main() {
  tauri::Builder::default()
    .plugin(tauri_plugin_sql::Builder::new().build())
    .plugin(tauri_plugin_fs::init())
    .plugin(tauri_plugin_shell::init())
    .plugin(tauri_plugin_updater::Builder::new().build())
    .plugin(tauri_plugin_notification::init())
    .plugin(tauri_plugin_global_shortcut::Builder::new().build())
    .setup(|app| {
      // Initialize sync engine
      // Register global shortcuts (Ctrl+Shift+I for inbox)
      // Setup system tray
      Ok(())
    })
    .run(tauri::generate_context!())
    .expect("error running app");
}
```

**Capabilities**: 
- Native menus, system tray, global shortcuts
- File system access (import/export)
- Native notifications with actions
- Auto-updater (GitHub Releases / custom)
- SQLite for offline-first (100k+ conversations)
- Background sync when app closed (if permitted)
- Deep linking (`instamsgs://conversation/123`)

### 3.3 Mobile (React Native + Expo)
```typescript
// apps/mobile/app.config.js
export default {
  expo: {
    name: 'Instamsgs',
    slug: 'instamsgs',
    version: '1.0.0',
    orientation: 'portrait',
    icon: './assets/icon.png',
    userInterfaceStyle: 'automatic',
    splash: { image: './assets/splash.png', resizeMode: 'contain', backgroundColor: '#ffffff' },
    updates: { fallbackToCacheTimeout: 0 },
    assetBundlePatterns: ['**/*'],
    ios: { supportsTablet: true, bundleIdentifier: 'com.instamsgs.app', infoPlist: { NSCameraUsageDescription: '...', NSPhotoLibraryUsageDescription: '...' } },
    android: { adaptiveIcon: { foregroundImage: './assets/adaptive-icon.png', backgroundColor: '#ffffff' }, package: 'com.instamsgs.app', permissions: ['CAMERA', 'READ_EXTERNAL_STORAGE', 'RECORD_AUDIO', 'VIBRATE', 'FOREGROUND_SERVICE'] },
    plugins: [
      'expo-notifications',
      'expo-background-fetch',
      'expo-task-manager',
      ['expo-sqlite', { enableFTS: true, useSQLCipher: true }],
      ['expo-file-system', { bundledAssets: ['assets/fonts/'] }]
    ]
  };
};
```

**Capabilities**:
- Push notifications (FCM/APNs via Expo)
- Background fetch for sync
- Camera/photo library for media
- Biometric auth (FaceID/TouchID)
- Share extension (share to Instamsgs)
- Deep linking + Universal Links
- Offline SQLite (SQLCipher encrypted)
- Background audio for voice messages

### 3.4 Browser Extensions (Manifest V3)
```json
// apps/extension-chrome/manifest.json
{
  "manifest_version": 3,
  "name": "Instamsgs",
  "version": "1.0.0",
  "description": "Quick access to Instamsgs Inbox",
  "permissions": ["storage", "alarms", "notifications", "contextMenus", "scripting", "activeTab"],
  "host_permissions": ["https://api.instamsgs.com/*", "https://*.instamsgs.com/*"],
  "background": { "service_worker": "background.js", "type": "module" },
  "action": { "default_popup": "popup.html", "default_icon": { "16": "icon-16.png", "32": "icon-32.png", "48": "icon-48.png", "128": "icon-128.png" } },
  "icons": { "16": "icon-16.png", "32": "icon-32.png", "48": "icon-48.png", "128": "icon-128.png" },
  "content_scripts": [{ "matches": ["<all_urls>"], "js": ["content.js"], "run_at": "document_idle" }],
  "commands": { "open-inbox": { "suggested_key": { "default": "Ctrl+Shift+I" }, "description": "Open Inbox" } }
}
```

**Capabilities**:
- Popup UI (React) for quick Inbox access
- Context menu: "Reply via Instamsgs"
- Content script: detect phone numbers, add click-to-chat
- Background service worker: sync, notifications
- Alarms for periodic sync
- Notifications API (rich, with actions)
- Limited offline: cached conversations only

## 4. Offline Support & Sync Engine

### 4.1 Sync Architecture
```
┌─────────────────────────────────────────────────────────────┐
│                    Sync Engine (per platform)               │
├─────────────────────────────────────────────────────────────┤
│  Local DB (SQLite/IndexedDB)  ◄──►  Sync Engine  ◄──►  API  │
│       │                              │                      │
│       ▼                              ▼                      │
│  Mutation Log                  Conflict Resolver           │
│  (outbox table)                (LWW / CRDT / custom)       │
└─────────────────────────────────────────────────────────────┘
```

### 4.2 Data Model for Sync
```sql
-- Local tables mirror server but with sync metadata
CREATE TABLE conversations_local (
  id UUID PRIMARY KEY,
  workspace_id UUID NOT NULL,
  channel_id UUID NOT NULL,
  contact_id UUID NOT NULL,
  handler TEXT NOT NULL,
  status TEXT NOT NULL,
  assigned_to UUID,
  server_updated_at TIMESTAMPTZ,  -- for conflict detection
  local_updated_at TIMESTAMPTZ DEFAULT NOW(),
  sync_status TEXT DEFAULT 'synced', -- 'synced' | 'pending' | 'conflict'
  deleted BOOLEAN DEFAULT FALSE
);

CREATE TABLE sync_outbox (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  entity_type TEXT NOT NULL, -- 'conversation', 'message', 'contact', 'deal'
  entity_id UUID NOT NULL,
  operation TEXT NOT NULL, -- 'create' | 'update' | 'delete'
  payload JSONB NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  retries INTEGER DEFAULT 0
);
```

### 4.3 Conflict Resolution Strategies

| Entity | Strategy | Rationale |
|--------|----------|-----------|
| Conversations | Server wins (last-write-wins on status) | Status transitions are authoritative |
| Messages | Append-only, no conflicts | Immutable |
| Contacts | Field-level merge (local wins on name, server on opt-in) | User edits name locally, consent is server-authoritative |
| Deals | Server wins on stage/value, local wins on notes | Pipeline integrity |
| Draft messages | Local only until sent | No conflict |

### 4.4 Sync Triggers
- App foreground / online event
- Periodic (every 30s when online, 5min background)
- User pull-to-refresh
- After local mutation (optimistic UI)

### 4.5 Sync Protocol
```
Client                          Server
  │                                │
  ├─ GET /sync/changes?since=ts ───►│
  │◄─── {changes: [], cursor: ts}──┤
  │                                │
  ├─ POST /sync/push ─────────────►│
  │   {mutations: [...]}           │
  │◄─── {applied: [], conflicts: []}┤
  │                                │
  ├─ POST /sync/resolve ──────────►│
  │   {conflict_id, resolution}    │
  │◄─── {ok: true}                 │
```

## 5. Authentication Architecture

### 5.1 Unified Auth Flow (PKCE + Refresh Tokens)
```
┌─────────┐     ┌─────────┐     ┌─────────┐     ┌─────────┐
│  App    │────►│Keycloak │────►│  App    │────►│  API    │
│         │     │ (Auth)  │     │         │     │ Gateway │
└─────────┘     └─────────┘     └─────────┘     └─────────┘
     │                                        │
     ▼                                        ▼
  Browser                              Validate
  / WebView                            JWT
```

### 5.2 Token Storage
| Platform | Access Token | Refresh Token |
|----------|--------------|---------------|
| Web | Memory (JS variable) | HttpOnly Secure Cookie |
| Desktop | OS Keychain (Keytar) | OS Keychain |
| Mobile | SecureStore (Expo) | SecureStore |
| Extension | chrome.storage.session | chrome.storage.local (encrypted) |

### 5.3 Session Management
- Access token: 15 min (JWT)
- Refresh token: 30 days (rotating)
- Silent refresh: 5 min before expiry
- Multi-device: each device gets own refresh token family
- Revocation: on password change, security settings, admin action

## 6. Notification Architecture

### 6.1 Notification Types
| Type | Web | Desktop | Mobile | Extension |
|------|-----|---------|--------|-----------|
| In-app (bell) | ✓ | ✓ | ✓ | ✓ |
| Push (FCM/APNs/Web Push) | ✓ | ✓ | ✓ | ✗ |
| Native (OS) | ✗ | ✓ | ✓ | ✗ |
| Email | ✓ | ✓ | ✓ | ✓ |
| Badge count | ✓ | ✓ | ✓ | ✓ |

### 6.2 Push Infrastructure
```
Notification Engine
       │
       ├─► Web Push (VAPID) ──────► Service Worker ──────► Browser
       │
       ├─► FCM ──────────────────► Android App
       │
       ├─► APNs ─────────────────► iOS App
       │
       ├─► Tauri Notifications ──► Desktop (Windows/macOS)
       │
       └─► Email (SendGrid/SES) ──► SMTP
```

### 6.3 Notification Payload
```json
{
  "id": "notif_abc",
  "type": "conversation.escalated",
  "title": "Conversation escalated",
  "body": "Customer needs help with refund",
  "data": {
    "conversation_id": "conv_123",
    "workspace_id": "ws_456",
    "deep_link": "instamsgs://conversation/conv_123"
  },
  "actions": [
    {"id": "open", "title": "Open"},
    {"id": "dismiss", "title": "Dismiss"}
  ],
  "priority": "high",
  "timestamp": "2024-01-15T10:30:00Z"
}
```

## 7. Messaging Architecture (Real-time)

### 7.1 WebSocket Connection
- **Web**: Native WebSocket (auto-reconnect, exponential backoff)
- **Desktop/Mobile**: Same, via platform WebSocket API
- **Extension**: Not real-time (polling via alarms)

### 7.2 Channels
```
ws://api.instamsgs.com/ws?token=<access_token>
```
Subscribe to:
- `workspace:{id}` — workspace events
- `conversation:{id}` — message updates
- `user:{id}` — personal notifications

### 7.3 Message Types
```typescript
type WSMessage =
  | { type: 'conversation.created', payload: Conversation }
  | { type: 'conversation.updated', payload: { id, changes } }
  | { type: 'message.new', payload: Message }
  | { type: 'message.updated', payload: { id, changes } }
  | { type: 'notification', payload: Notification }
  | { type: 'typing.start', payload: { conversation_id, user_id } }
  | { type: 'typing.stop', payload: { conversation_id, user_id } }
  | { type: 'presence', payload: { user_id, status: 'online'|'away'|'offline' } }
  | { type: 'sync.required', payload: { cursor } };
```

## 8. Cache Architecture

### 8.1 Multi-Layer Cache
```
┌────────────────────────────────────────┐
│           Request                      │
└───────────────┬────────────────────────┘
                ▼
┌────────────────────────────────────────┐
│  L1: In-Memory (React Query / Zustand) │  ← 30s-5min TTL
└───────────────┬────────────────────────┘
                ▼ (miss)
┌────────────────────────────────────────┐
│  L2: Local DB (SQLite/IndexedDB)       │  ← Persistent, offline-first
└───────────────┬────────────────────────┘
                ▼ (miss/stale)
┌────────────────────────────────────────┐
│  L3: API (Network)                     │
└───────────────┬────────────────────────┘
                ▼
         Update L2 → Update L1
```

### 8.2 Cache Invalidation
- WebSocket events → invalidate affected queries
- Mutation → optimistic update + server sync
- Periodic refetch (stale-while-revalidate)

## 9. Conflict Resolution Strategy (Detailed)

### 9.1 Conflict Types
| Type | Example | Resolution |
|------|---------|------------|
| Concurrent edit | Two agents change deal value | Server wins (authoritative) |
| Offline edit vs server | Agent edits contact name offline, server updated consent | Field-level merge |
| Delete vs update | Local delete contact, server updated contact | Server wins (restore) |
| Schema migration | Old app version creates entity | Migration on sync |

### 9.2 CRDT Consideration
For high-collaboration entities (shared notes, collaborative drafting), use Yjs/Automerge. For Instamsgs, most entities are single-writer (owner), so LWW + field-level merge suffices.

## 10. Build & Release Pipeline

### 10.1 Monorepo CI (GitHub Actions)
```yaml
# .github/workflows/ci.yml
jobs:
  typecheck:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
      - run: pnpm install --frozen-lockfile
      - run: pnpm turbo run typecheck
  
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: pnpm install --frozen-lockfile
      - run: pnpm turbo run test
  
  build-web:
    needs: [typecheck, test]
    runs-on: ubuntu-latest
    steps:
      - run: pnpm turbo run build --filter=web
      - uses: actions/upload-artifact@v4
        with: { name: web-dist, path: apps/web/dist }
  
  build-desktop:
    needs: [typecheck, test]
    strategy:
      matrix: { os: [windows-latest, macos-latest] }
    runs-on: ${{ matrix.os }}
    steps:
      - run: pnpm turbo run build --filter=desktop
      - uses: tauri-apps/tauri-action@v0
        env: { GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }} }
  
  build-mobile:
    needs: [typecheck, test]
    runs-on: macos-latest
    steps:
      - run: pnpm turbo run build --filter=mobile
      - run: eas build --platform all --profile production
  
  build-extension:
    needs: [typecheck, test]
    runs-on: ubuntu-latest
    steps:
      - run: pnpm turbo run build --filter=extension-chrome --filter=extension-firefox
      - uses: actions/upload-artifact@v4
        with: { name: extensions, path: apps/extension-*/dist }
```

### 10.2 Versioning & Release
- **Monorepo version**: Single version for all apps (e.g., `1.4.0`)
- **Release tags**: `v1.4.0`, `v1.4.0-web`, `v1.4.0-desktop`, etc.
- **Changelog**: Auto-generated from conventional commits
- **Rollout**: Phased (5% → 25% → 100%) via updater channels

## 11. Security by Platform

| Concern | Web | Desktop | Mobile | Extension |
|---------|-----|---------|--------|-----------|
| Code integrity | CSP, Subresource Integrity | Code signing (Apple/Windows), ASAR integrity | App Store review, code signing | Store review, CSP |
| Storage encryption | IndexedDB (browser) | SQLCipher (SQLite) | SQLCipher (SQLite) | Encrypted storage (libsodium) |
| Network | HTTPS only, HSTS | HTTPS only, cert pinning | HTTPS only, cert pinning | HTTPS only |
| Biometric | WebAuthn | OS APIs (Windows Hello, TouchID) | FaceID/TouchID | N/A |
| Auto-update | SW auto-update | Tauri updater (signed) | Expo Updates / Store | Store auto-update |

## 12. Feature Parity Matrix

| Feature | Web | Win | Mac | Android | iOS | Chrome | Firefox |
|---------|-----|-----|-----|---------|-----|--------|---------|
| Inbox (full) | ✓ | ✓ | ✓ | ✓ | ✓ | Limited | Limited |
| Conversations | ✓ | ✓ | ✓ | ✓ | ✓ | Recent only | Recent only |
| Contacts | ✓ | ✓ | ✓ | ✓ | ✓ | Search only | Search only |
| Deals | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ | ✗ |
| Knowledge Base | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ | ✗ |
| Automations | ✓ | ✓ | ✓ | View only | View only | ✗ | ✗ |
| Broadcast | ✓ | ✓ | ✓ | ✗ | ✗ | ✗ | ✗ |
| Reports | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ | ✗ |
| Settings | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ | ✗ |
| Push notifications | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| Offline mode | Read-only | Full | Full | Full | Full | Cache only | Cache only |
| File upload | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ | ✗ |
| Camera/Voice | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ | ✗ |
| Deep links | ✓ | ✓ | ✓ | ✓ | ✓ | ✗ | ✗ |
| Global shortcut | ✗ | ✓ | ✓ | ✗ | ✗ | Cmd+Shift+I | Cmd+Shift+I |
| System tray | ✗ | ✓ | ✓ | ✗ | ✗ | ✗ | ✗ |
| Share extension | Web Share API | ✗ | ✗ | ✓ | ✓ | ✗ | ✗ |

---

*This blueprint guides implementation. Platform-specific details in each app's README.*
