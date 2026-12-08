# Instamsgs — System Requirements Specification (SRS)

## 1. Functional Requirements

### 1.1 Identity & Workspace Management
| ID | Requirement | Priority |
|----|-------------|----------|
| F-001 | User registration with email/password | MUST |
| F-002 | Email verification | MUST |
| F-003 | Password reset via email | MUST |
| F-004 | Multi-workspace support per user | MUST |
| F-005 | Workspace switcher in sidebar | MUST |
| F-006 | Role per workspace (Admin, Agent) | MUST |
| F-007 | Admin can create workspaces under same plan | MUST |
| F-008 | Workspace rename | SHOULD |
| F-009 | Workspace soft-delete (30-day restore) | MUST |
| F-010 | Workspace hard-delete after 30 days | MUST |
| F-011 | Plan limits per workspace (channels, agents, contacts, etc.) | MUST |
| F-012 | Invite existing Instamsgs user by email | MUST |
| F-013 | Cross-workspace team member visibility (marked) | SHOULD |

### 1.2 Channel Management
| ID | Requirement | Priority |
|----|-------------|----------|
| F-014 | WhatsApp Business API connection via Meta App | MUST |
| F-015 | Telegram Bot connection | MUST |
| F-016 | Instagram Business connection via Meta | MUST |
| F-017 | Messenger connection via Meta | MUST |
| F-018 | WeChat connection | SHOULD |
| F-019 | TikTok connection | SHOULD |
| F-020 | SMS (Twilio/Plivo/etc) connection | SHOULD |
| F-021 | Email (IMAP/SMTP) connection | SHOULD |
| F-022 | Website Widget (JavaScript embed) | MUST |
| F-023 | Channel health status cards | MUST |
| F-024 | Business hours per channel | MUST |
| F-025 | Assistant assignment per channel | MUST |

### 1.3 Knowledge Base (RAG)
| ID | Requirement | Priority |
|----|-------------|----------|
| F-026 | Create multiple knowledge bases per workspace | MUST |
| F-027 | Upload files: PDF, DOCX, TXT, MD (20MB, 20 files/batch) | MUST |
| F-028 | Paste text (~20k chars) | MUST |
| F-029 | Add Q&A pairs (100/batch) | MUST |
| F-030 | Add single URL (20MB fetched) | MUST |
| F-031 | Import from sitemap (50 pages) | MUST |
| F-032 | Add photo / table | SHOULD |
| F-033 | Chunk documents (~few paragraphs, edge overlap) | MUST |
| F-034 | Generate embeddings per chunk | MUST |
| F-035 | Vector similarity search (top-K, default 5) | MUST |
| F-036 | RAG answer generation with source citations | MUST |
| F-037 | Confidence score 0-1 per answer | MUST |
| F-038 | Passages per answer configurable per Assistant | MUST |

### 1.4 Assistants
| ID | Requirement | Priority |
|----|-------------|----------|
| F-039 | Create named Assistants | MUST |
| F-040 | Assign Knowledge Base to Assistant | MUST |
| F-041 | Set Tone (Friendly/Professional/etc) | MUST |
| F-042 | Extra instructions (free text) | MUST |
| F-043 | Fallback reply when no answer | MUST |
| F-044 | Reply language when unclear | MUST |
| F-045 | Passages per answer | MUST |
| F-046 | Active/Inactive toggle | MUST |
| F-047 | Test button → opens Playground | MUST |

### 1.5 Inbox
| ID | Requirement | Priority |
|----|-------------|----------|
| F-048 | Unified conversation list across all channels | MUST |
| F-049 | Handler states: AI, Human, Closed | MUST |
| F-050 | Status states: Open, Pending, Resolved, Snoozed | MUST |
| F-051 | Auto-transition: new message → Open | MUST |
| F-052 | Filter tabs: All, AI-handled, Needs human, Waiting, Mine | MUST |
| F-053 | Search conversations | MUST |
| F-054 | Labels | MUST |
| F-055 | Snooze with time picker | MUST |
| F-056 | Notes (internal) | MUST |
| F-057 | Saved replies (templates) | MUST |
| F-058 | Attach from Media Library | MUST |
| F-059 | Create Deal from conversation | MUST |
| F-060 | Contact panel with profile | MUST |
| F-061 | Source attribution in AI replies (optional) | SHOULD |
| F-062 | Polling for new messages (few seconds) | MUST |

### 1.6 Escalation (Hand-over)
| ID | Requirement | Priority |
|----|-------------|----------|
| F-063 | Trigger: AI does not know | MUST |
| F-064 | Trigger: Low confidence (< threshold) | MUST |
| F-065 | Trigger: Customer asks for person | MUST |
| F-066 | Trigger: Hand-over words list | MUST |
| F-067 | Trigger: Customer repeats question | MUST |
| F-068 | Configurable confidence threshold (0-1) | MUST |
| F-069 | Hand-over words list (one per line, case-insensitive) | MUST |
| F-070 | Notification: email + optional Telegram | MUST |
| F-071 | Reason shown in conversation and notification | MUST |

### 1.7 Contacts & Segments
| ID | Requirement | Priority |
|----|-------------|----------|
| F-072 | Auto-create contact on first message | MUST |
| F-073 | Manual add (single + bulk import) | MUST |
| F-074 | Channel-scoped identity (WhatsApp vs Telegram = separate) | MUST |
| F-075 | Match by phone/email/account | MUST |
| F-076 | Groups (manual lists) | MUST |
| F-077 | Tags (labels) | MUST |
| F-078 | Custom Fields | MUST |
| F-079 | Segments (rule-based, auto-evaluated) | MUST |
| F-080 | Consent tracking per channel (WhatsApp, SMS, Email) | MUST |
| F-081 | Opt-out / STOP handling | MUST |
| F-082 | Bulk actions (tag, group, delete, export) | MUST |
| F-083 | Contact profile: Details, Consent, Lists, Conversations, Deals, Orders | MUST |

### 1.8 Deals (Pipeline)
| ID | Requirement | Priority |
|----|-------------|----------|
| F-084 | Multiple pipelines per workspace | SHOULD |
| F-085 | Stages with default win chance | MUST |
| F-086 | Drag-and-drop board | MUST |
| F-087 | Deal fields: Title, Value, Win chance, Expected close, Owner, Contact | MUST |
| F-088 | Pipeline metrics: Open pipeline, Weighted forecast, Won this month, Win rate | MUST |
| F-089 | Filters: Owner, Source, Pipeline | MUST |
| F-090 | Create deal from conversation (auto-linked) | MUST |
| F-091 | Deal history per contact | MUST |

### 1.9 Lead Finder
| ID | Requirement | Priority |
|----|-------------|----------|
| F-092 | Google Places search (business type + location + radius 1-50km) | MUST |
| F-093 | Score 0-100 per result | MUST |
| F-094 | Select → create Contact + optional Deal | MUST |
| F-095 | Lead credits per month (plan limit) | MUST |
| F-096 | BYO Google Cloud key (Places API New) OR platform key | MUST |
| F-097 | Key stored encrypted | MUST |

### 1.10 Reports
| ID | Requirement | Priority |
|----|-------------|----------|
| F-098 | Period picker: 7/30/90 days + custom range (up to 1 year) | MUST |
| F-099 | Comparison with prior period | MUST |
| F-100 | Inbox Performance: first reply median, human first reply, resolve time, opened/resolved, reply target met | MUST |
| F-101 | Campaigns: recipients, sent, delivered%, read%, failed | MUST |
| F-102 | Automations: runs, success rate, failed, cancelled, waiting, runs per automation | MUST |
| F-103 | Usage Report: AI cost, tokens, by feature | MUST |
| F-104 | Export CSV (formula-safe) | MUST |
| F-105 | Export logged in Activity Log | MUST |

### 1.11 Ask Your Data
| ID | Requirement | Priority |
|----|-------------|----------|
| F-106 | Natural language questions → read-only summaries | MUST |
| F-107 | Topics: Conversations, Right now, Team, Contacts, Deals, Bookings, Store orders, Campaigns, Lead forms | MUST |
| F-108 | Follow-up context (last few questions) | MUST |
| F-109 | Show "Based on" sources | MUST |
| F-110 | Plan limit on questions/month | MUST |

### 1.12 Notifications
| ID | Requirement | Priority |
|----|-------------|----------|
| F-111 | Bell icon with new count | MUST |
| F-112 | Types: mentioned, assigned, escalated, waited too long, campaign finished, automation failed, number quality, AI provider issue | MUST |
| F-113 | Click → navigate to item | MUST |
| F-114 | Email subscription per type (Settings → Notifications) | MUST |

### 1.13 Workspace Settings
| ID | Requirement | Priority |
|----|-------------|----------|
| F-115 | Time zone | MUST |
| F-116 | Business address | SHOULD |
| F-117 | Alert when customer waited X minutes | MUST |
| F-118 | Custom labels | MUST |
| F-119 | Name source in AI replies | SHOULD |

### 1.14 Data & Security
| ID | Requirement | Priority |
|----|-------------|----------|
| F-120 | Password change | MUST |
| F-121 | Active devices list | MUST |
| F-122 | Activity log (audit trail) | MUST |
| F-123 | Export my data (GDPR) | MUST |

### 1.15 Media Library
| ID | Requirement | Priority |
|----|-------------|----------|
| F-124 | Upload: Images (JPG/PNG/WebP/GIF), Video (MP4/3GP), Audio (MP3/OGG/AAC/M4A/AMR), PDF | MUST |
| F-125 | 16MB/file, 10 files/batch | MUST |
| F-126 | Large video upload (500MB MP4, chunked, resumable) | SHOULD |
| F-127 | Storage usage vs plan limit | MUST |
| F-128 | Picker in: WhatsApp templates, Inbox, Automations, Auto replies, Social posts | MUST |
| F-129 | Copy link | MUST |
| F-130 | Delete with usage warning | MUST |

### 1.16 WhatsApp Templates
| ID | Requirement | Priority |
|----|-------------|----------|
| F-131 | Create draft with name, category (Marketing/Utility/Authentication), language | MUST |
| F-132 | Variables {{1}}, {{2}}... | MUST |
| F-133 | Header (text/image/video/document) | MUST |
| F-134 | Body with variables | MUST |
| F-135 | Footer | SHOULD |
| F-136 | Buttons (quick reply / URL / phone / copy code / catalog) | MUST |
| F-137 | Live preview | MUST |
| F-138 | Submit to Meta → Pending → Approved/Rejected | MUST |
| F-139 | Sync from Meta | MUST |
| F-140 | Status tabs: All, Draft, Pending, Approved, Rejected | MUST |

### 1.17 Broadcast
| ID | Requirement | Priority |
|----|-------------|----------|
| F-141 | Campaign wizard: Channel → Audience → Message → Schedule → Review | MUST |
| F-142 | Channels: WhatsApp (template), SMS, Email, Telegram | MUST |
| F-143 | Audience: all opted-in, segment, groups, tags | MUST |
| F-144 | Consent enforcement | MUST |
| F-145 | 24-hour rule: template required outside window | MUST |
| F-146 | Throttled sending (safe speed) | MUST |
| F-147 | Campaign report: sent/delivered/read/failed | MUST |
| F-148 | Number check on import (format) | MUST |
| F-149 | Post-send "not reachable" flag (error 131026) | MUST |
| F-150 | Plan limits: campaigns/month, SMS/month, email/month | MUST |

### 1.18 Auto Replies
| ID | Requirement | Priority |
|----|-------------|----------|
| F-151 | Keyword trigger (exact / contains / regex) | MUST |
| F-152 | Welcome trigger (first message) | MUST |
| F-153 | Out-of-hours trigger (business hours) | MUST |
| F-154 | Priority number (lower = tried first) | MUST |
| F-155 | Stop AI from also answering | MUST |
| F-156 | Reply types: text, image from Media Library | MUST |
| F-157 | Per-channel or All channels | MUST |

### 1.19 Automations
| ID | Requirement | Priority |
|----|-------------|----------|
| F-158 | Visual canvas builder | MUST |
| F-159 | Triggers: message received, conversation escalated, deal won, lead form completed, contact created, tag added, webhook received, schedule, cart abandoned, order placed, order shipped, booking created | MUST |
| F-160 | Filters: channel, tags, groups, custom fields | MUST |
| F-161 | Steps: Send message, Send template, Ask question, Wait (time), Wait for reply, Add tag, Remove tag, Set field, Create deal, Update deal, Assign conversation, Start automation, Call webhook, Send email, Send notification, AI answer with Assistant | MUST |
| F-162 | Branching (conditions) | MUST |
| F-163 | Run lifecycle: paused on wait/question, resume later | MUST |
| F-164 | Active/Inactive toggle | MUST |
| F-165 | Ready-made templates | MUST |
| F-166 | AI draft from description | SHOULD |

### 1.20 Lead Forms
| ID | Requirement | Priority |
|----|-------------|----------|
| F-167 | Create form with ordered fields (label + type: Text/Phone/Email) | MUST |
| F-168 | Attach to Knowledge Base OR Channel | MUST |
| F-169 | Trigger: on escalation | MUST |
| F-170 | One question per message (chat) | MUST |
| F-171 | WhatsApp Flow mode (single message with form) | MUST |
| F-172 | Once per customer per form | MUST |
| F-173 | Email capture → updates contact email | MUST |

### 1.21 WhatsApp Links
| ID | Requirement | Priority |
|----|-------------|----------|
| F-174 | Create link: name, WhatsApp channel, phone number, pre-filled message | MUST |
| F-175 | Short URL + QR code (download) | MUST |
| F-176 | Reference code appended (ref XXXXXX) | MUST |
| F-177 | Click tracking | MUST |
| F-178 | Conversation attribution (via ref code) | MUST |
| F-179 | Source shown in Inbox + Deals | MUST |
| F-180 | Edit preserves URL/QR | MUST |

### 1.22 Meta Lead Ads
| ID | Requirement | Priority |
|----|-------------|----------|
| F-181 | Connect Meta ad account | MUST |
| F-182 | Map lead form → WhatsApp channel | MUST |
| F-183 | Auto-create contact with tag `lead-ads` | MUST |
| F-184 | Optional group assignment | MUST |
| F-185 | Trigger automation on new lead | MUST |

### 1.23 Online Stores
| ID | Requirement | Priority |
|----|-------------|----------|
| F-186 | Shopify: custom app (read orders/products/customers/checkouts, write webhooks) | MUST |
| F-187 | WooCommerce: REST API key (Read/Write) | MUST |
| F-188 | BigCommerce: store-level API account | MUST |
| F-189 | Easy Digital Downloads: API key (Shop Manager/Admin) | SHOULD |
| F-190 | Sync: initial full copy (paged), then 15-min + webhooks | MUST |
| F-191 | Match orders/carts to contacts by phone → email | MUST |
| F-192 | Retroactive matching when contact added later | MUST |
| F-193 | Data visible in Inbox, Automations, AI | MUST |
| F-194 | Store card: Test, Sync now, Sync everything, Set up webhooks | MUST |

### 1.24 Social Media
| ID | Requirement | Priority |
|----|-------------|----------|
| F-195 | Connect: Facebook, Instagram, LinkedIn, TikTok, X | MUST |
| F-196 | Composer: single post → multi-platform | MUST |
| F-197 | Calendar view | MUST |
| F-198 | AI planner | SHOULD |
| F-199 | Media Library picker | MUST |
| F-200 | Report under Social → Report | MUST |

### 1.25 Webhooks
| ID | Requirement | Priority |
|----|-------------|----------|
| F-201 | Add endpoint (URL) | MUST |
| F-202 | Select events per endpoint | MUST |
| F-203 | Signing secret (shown once) | MUST |
| F-204 | Send test (with `"test": true`) | MUST |
| F-205 | Delivery log | MUST |
| F-206 | Events: message.received, contact.created, conversation.escalated, conversation.closed, deal.won, lead_form.completed, automation.completed, order.placed, order.shipped, booking.created | MUST |

### 1.26 Integrations & API
| ID | Requirement | Priority |
|----|-------------|----------|
| F-207 | API tokens with name + expiry (up to 5 years) | MUST |
| F-208 | Scopes (abilities): messages:send, contacts:read/write, conversations:read/write, campaigns:read/write, templates:read/write, automations:trigger, webhooks:write, ai:read/write | MUST |
| F-209 | Full access toggle | MUST |
| F-210 | Revoke token | MUST |
| F-211 | Token last-used tracking | MUST |
| F-212 | REST API reference in-app | MUST |

### 1.27 HubSpot
| ID | Requirement | Priority |
|----|-------------|----------|
| F-213 | OAuth connect | MUST |
| F-214 | Sync contacts | MUST |
| F-215 | Sync deals | MUST |

### 1.28 Appointment Booking
| ID | Requirement | Priority |
|----|-------------|----------|
| F-216 | Services: name, length, buffer, price | MUST |
| F-217 | Calendars: person/resource, timezone, opening hours, slot interval, min notice, max days ahead, services offered, team member for notifications | MUST |
| F-218 | Customer booking flow in chat: pick service → day → time → confirm | MUST |
| F-219 | Week calendar view for team | MUST |
| F-220 | Auto reminders: Confirm/Cancel/Reschedule buttons | MUST |
| F-221 | Google Calendar sync | MUST |

### 1.29 Plans & Billing
| ID | Requirement | Priority |
|----|-------------|----------|
| F-222 | Plan selection / upgrade / downgrade | MUST |
| F-223 | Promo codes | SHOULD |
| F-224 | Tax handling | MUST |
| F-225 | Invoices | MUST |
| F-226 | Usage meters: agents, channels, contacts, automations, AI spend, conversations, workspaces | MUST |
| F-227 | Cancel plan → workspaces locked (not deleted) | MUST |

### 1.30 Languages
| ID | Requirement | Priority |
|----|-------------|----------|
| F-228 | Workspace default language | MUST |
| F-229 | Per-contact language detection | SHOULD |
| F-230 | AI reply in customer language | MUST |

---

## 2. Non-Functional Requirements

| ID | Requirement | Target |
|----|-------------|--------|
| NF-001 | Availability | 99.9% monthly |
| NF-002 | API latency (p50) | < 200ms |
| NF-003 | Inbox message delivery (poll) | < 5s |
| NF-004 | RAG answer latency (p95) | < 3s |
| NF-005 | Broadcast send rate | Safe per-channel limits |
| NF-006 | Data encryption at rest | AES-256 |
| NF-007 | Data encryption in transit | TLS 1.3 |
| NF-008 | GDPR compliance (export, delete) | MUST |
| NF-009 | SOC 2 Type II | SHOULD |
| NF-010 | Multi-region deployment | SHOULD |
| NF-011 | Horizontal scaling (stateless services) | MUST |
| NF-012 | Webhook delivery retry (exponential backoff) | MUST |
| NF-013 | Idempotency keys for API | MUST |
| NF-014 | Rate limiting per workspace/token | MUST |
| NF-015 | Audit log retention | 1 year minimum |

---

## 3. System Interfaces

| Interface | Protocol | Auth | Notes |
|-----------|----------|------|-------|
| Web App | HTTPS | Session cookie + CSRF | SPA |
| REST API | HTTPS | Bearer token (scoped) | OpenAPI 3.0 |
| Webhooks | HTTPS POST | HMAC-SHA256 (signing secret) | JSON payload |
| WhatsApp | Meta Graph API | App access token | Cloud API |
| Telegram | Bot API | Bot token | Long polling / webhook |
| Instagram/Messenger | Meta Graph API | Page access token | |
| SMS | Provider API (Twilio/Plivo) | Account SID + Auth Token | |
| Email | IMAP/SMTP | Password / OAuth | |
| Google Places | REST | API Key | Places API (New) |
| Shopify/WooCommerce/BigCommerce/EDD | REST | OAuth / API keys | |
| Facebook/IG/LinkedIn/TikTok/X | OAuth 2.0 | Access tokens | |

---

## 4. Data Model (logical)

### 4.1 Core Entities
- User
- Workspace
- WorkspaceMembership (User ↔ Workspace, role)
- Plan / Subscription
- Channel (WhatsApp, Telegram, Instagram, Messenger, WeChat, TikTok, SMS, Email, Widget)
- KnowledgeBase
- Document (file, text, url, sitemap, qa, photo, table)
- Chunk (text, embedding, document FK)
- Assistant (knowledgeBase, tone, instructions, fallback, language, passages, active)
- Conversation (channel, contact, handler, status, assignee)
- Message (conversation, direction, content, handler, metadata)
- Contact (channel, identifier, profile, consent, tags, groups, fields, segments)
- Group (manual list of contacts)
- Tag
- CustomField
- Segment (rule AST)
- Deal (pipeline, stage, value, winChance, expectedClose, owner, contact)
- Pipeline (stages with defaultWinChance)
- LeadForm (fields[], attachedTo KB/Channel)
- WhatsAppLink (name, channel, phone, message, refCode, clicks, conversations)
- Automation (canvas JSON, triggers[], active)
- AutomationRun (automation, contact, state, currentStep, pausedAt)
- Campaign (channel, audience, message, schedule, stats)
- WebhookEndpoint (url, events[], secret)
- WebhookDelivery (endpoint, event, payload, response, retries)
- APIToken (name, scopes, expiry, lastUsed, revoked)
- MediaFile (type, url, size, storageUsed)
- StoreConnection (platform, credentials, syncStatus)
- Order / Product / Cart / Customer (from stores)
- SocialAccount (platform, accessToken)
- SocialPost (accounts[], content, schedule, status)
- BookingService / BookingCalendar / Booking (customer, service, calendar, start, end, status)
- ActivityLog (workspace, user, action, entity, metadata, timestamp)
- Notification (user, type, entity, read, timestamp)

---

## 5. Security Requirements
- All passwords: bcrypt/scrypt/argon2
- JWT for API tokens (short-lived) or opaque tokens with hash storage
- Webhook signatures verified by receiver
- Rate limiting: per IP, per workspace, per token
- CORS restricted to app domain
- CSP, HSTS, Secure cookies, SameSite=Strict
- Input validation + output encoding
- SQL injection prevention (parameterized queries)
- File upload: type validation, size limits, virus scan
- Secrets in vault (HashiCorp/AWS Secrets Manager)
- Audit log immutable append-only

---

## 6. Observability
- Structured JSON logging
- Metrics: RED (Rate, Errors, Duration) per endpoint
- Distributed tracing (OpenTelemetry)
- Alerting: error rate > 1%, latency p99 > 5s, queue depth > threshold
- Health endpoints: /healthz (liveness), /readyz (readiness)

---

## 7. Deployment Requirements
- Containerized (Docker)
- Kubernetes (EKS/GKE/AKS) or equivalent
- PostgreSQL 15+ (primary)
- Redis (cache, sessions, queues)
- Vector DB (pgvector / Pinecone / Weaviate) for embeddings
- Object storage (S3/GCS) for media/files
- Message queue (RabbitMQ / Kafka / Redis Streams) for async
- CDN for static assets
- Blue/green or rolling deployments
- Database migrations (versioned, reversible)
