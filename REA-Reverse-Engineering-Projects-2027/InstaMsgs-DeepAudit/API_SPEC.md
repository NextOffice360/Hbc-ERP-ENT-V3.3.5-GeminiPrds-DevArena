# Instamsgs — API Specification (OpenAPI 3.0)

## 1. Overview
- **Base URL**: `https://api.instamsgs.com/v1` (SaaS) / `https://<self-hosted>/api/v1`
- **Authentication**: Bearer token (API token) or Session cookie (Web)
- **Format**: JSON (request/response)
- **Versioning**: URL path (`/v1/`)
- **Rate Limits**: Per workspace/token (see headers)

## 2. Authentication

### 2.1 API Tokens
```
Authorization: Bearer <token>
```
Tokens created in Developer → API Tokens. Scopes define allowed operations.

### 2.2 Session (Web)
Cookie-based authentication for web app. CSRF protection via `X-CSRF-Token` header.

### 2.3 Webhook Signatures
```http
X-Instamsgs-Signature: sha256=<hmac>
X-Instamsgs-Timestamp: <unix_epoch>
X-Instamsgs-Event: <event_name>
```
Verify: `HMAC-SHA256(signing_secret, timestamp + "." + body)`

---

## 3. Common Headers

| Header | Description |
|--------|-------------|
| `X-Workspace-Id` | Workspace context (optional, defaults to token workspace) |
| `Idempotency-Key` | For idempotent POST/PUT/DELETE (max 24h) |
| `X-Request-Id` | Correlation ID (auto-generated if missing) |
| `Accept-Language` | Response language (en, etc.) |

---

## 4. Error Responses

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Invalid input",
    "details": [
      {"field": "email", "code": "INVALID_EMAIL", "message": "Invalid email format"}
    ],
    "request_id": "req_abc123"
  }
}
```

### Common Error Codes
- `UNAUTHORIZED` (401): Invalid/expired token
- `FORBIDDEN` (403): Insufficient permissions
- `NOT_FOUND` (404): Resource not found
- `VALIDATION_ERROR` (400): Invalid input
- `RATE_LIMITED` (429): Too many requests
- `QUOTA_EXCEEDED` (402): Plan limit reached
- `INTERNAL_ERROR` (500): Server error

---

## 5. Pagination
```
GET /resources?page=1&per_page=50
```
Response:
```json
{
  "data": [...],
  "pagination": {
    "page": 1,
    "per_page": 50,
    "total": 1234,
    "total_pages": 25
  }
}
```

---

## 6. Core Endpoints

### 6.1 Workspaces
```
GET    /workspaces                    # List user's workspaces
POST   /workspaces                    # Create workspace (Admin)
GET    /workspaces/{id}               # Get workspace
PUT    /workspaces/{id}               # Update workspace (Admin)
DELETE /workspaces/{id}               # Soft delete workspace (Admin)
POST   /workspaces/{id}/switch        # Switch active workspace
GET    /workspaces/{id}/usage         # Plan usage stats
```

### 6.2 Channels
```
GET    /workspaces/{workspaceId}/channels
POST   /workspaces/{workspaceId}/channels
GET    /workspaces/{workspaceId}/channels/{id}
PUT    /workspaces/{workspaceId}/channels/{id}
DELETE /workspaces/{workspaceId}/channels/{id}
GET    /workspaces/{workspaceId}/channels/{id}/health
POST   /workspaces/{workspaceId}/channels/{id}/sync
```

### 6.3 Knowledge Base
```
GET    /workspaces/{workspaceId}/knowledge-bases
POST   /workspaces/{workspaceId}/knowledge-bases
GET    /workspaces/{workspaceId}/knowledge-bases/{id}
PUT    /workspaces/{workspaceId}/knowledge-bases/{id}
DELETE /workspaces/{workspaceId}/knowledge-bases/{id}

# Documents
GET    /workspaces/{workspaceId}/knowledge-bases/{kbId}/documents
POST   /workspaces/{workspaceId}/knowledge-bases/{kbId}/documents
    # multipart/form-data: file, or JSON: {type, title, content, url, ...}
GET    /workspaces/{workspaceId}/knowledge-bases/{kbId}/documents/{id}
DELETE /workspaces/{workspaceId}/knowledge-bases/{kbId}/documents/{id}
POST   /workspaces/{workspaceId}/knowledge-bases/{kbId}/documents/{id}/reprocess
```

### 6.4 Assistants
```
GET    /workspaces/{workspaceId}/assistants
POST   /workspaces/{workspaceId}/assistants
GET    /workspaces/{workspaceId}/assistants/{id}
PUT    /workspaces/{workspaceId}/assistants/{id}
DELETE /workspaces/{workspaceId}/assistants/{id}
POST   /workspaces/{workspaceId}/assistants/{id}/test
    # {question: "..."} → {answer, confidence, chunks}
```

### 6.5 Inbox / Conversations
```
GET    /workspaces/{workspaceId}/conversations
    # ?status=open&handler=ai&assignee=me&page=1&per_page=50
POST   /workspaces/{workspaceId}/conversations
GET    /workspaces/{workspaceId}/conversations/{id}
PUT    /workspaces/{workspaceId}/conversations/{id}
    # {handler, status, assignee_id, snoozed_until, labels}
DELETE /workspaces/{workspaceId}/conversations/{id}

# Messages
GET    /workspaces/{workspaceId}/conversations/{id}/messages
POST   /workspaces/{workspaceId}/conversations/{id}/messages
    # {content, content_type, media_id}
GET    /workspaces/{workspaceId}/conversations/{id}/messages/{msgId}

# Labels
POST   /workspaces/{workspaceId}/conversations/{id}/labels
DELETE /workspaces/{workspaceId}/conversations/{id}/labels/{label}

# Notes
POST   /workspaces/{workspaceId}/conversations/{id}/notes
GET    /workspaces/{workspaceId}/conversations/{id}/notes

# Sources (for AI messages)
GET    /workspaces/{workspaceId}/conversations/{id}/messages/{msgId}/sources

# Feedback
POST   /workspaces/{workspaceId}/messages/{msgId}/feedback
    # {rating: "good|bad", note}
```

### 6.6 Escalation
```
GET    /workspaces/{workspaceId}/escalation/settings
PUT    /workspaces/{workspaceId}/escalation/settings
    # {confidence_threshold, handover_words[], repeat_question_enabled}
```

### 6.7 Contacts
```
GET    /workspaces/{workspaceId}/contacts
    # ?search=&channel_id=&group_id=&segment_id=&tag_id=&opted_in=
POST   /workspaces/{workspaceId}/contacts
GET    /workspaces/{workspaceId}/contacts/{id}
PUT    /workspaces/{workspaceId}/contacts/{id}
DELETE /workspaces/{workspaceId}/contacts/{id}

# Bulk
POST   /workspaces/{workspaceId}/contacts/bulk
    # {action: "tag|group|delete|export", contact_ids: [], tag_id, group_id}
POST   /workspaces/{workspaceId}/contacts/import
    # multipart/form-data: file (CSV)

# Groups
GET    /workspaces/{workspaceId}/contact-groups
POST   /workspaces/{workspaceId}/contact-groups
GET    /workspaces/{workspaceId}/contact-groups/{id}
PUT    /workspaces/{workspaceId}/contact-groups/{id}
DELETE /workspaces/{workspaceId}/contact-groups/{id}
POST   /workspaces/{workspaceId}/contact-groups/{id}/members
DELETE /workspaces/{workspaceId}/contact-groups/{id}/members/{contactId}

# Tags
GET    /workspaces/{workspaceId}/tags
POST   /workspaces/{workspaceId}/tags
PUT    /workspaces/{workspaceId}/tags/{id}
DELETE /workspaces/{workspaceId}/tags/{id}

# Custom Fields
GET    /workspaces/{workspaceId}/custom-fields
POST   /workspaces/{workspaceId}/custom-fields
PUT    /workspaces/{workspaceId}/custom-fields/{id}
DELETE /workspaces/{workspaceId}/custom-fields/{id}

# Segments
GET    /workspaces/{workspaceId}/segments
POST   /workspaces/{workspaceId}/segments
GET    /workspaces/{workspaceId}/segments/{id}
PUT    /workspaces/{workspaceId}/segments/{id}
DELETE /workspaces/{workspaceId}/segments/{id}
POST   /workspaces/{workspaceId}/segments/{id}/rebuild
```

### 6.8 Deals
```
GET    /workspaces/{workspaceId}/deals
    # ?pipeline_id=&stage_id=&owner_id=&contact_id=
POST   /workspaces/{workspaceId}/deals
GET    /workspaces/{workspaceId}/deals/{id}
PUT    /workspaces/{workspaceId}/deals/{id}
DELETE /workspaces/{workspaceId}/deals/{id}

# Pipelines
GET    /workspaces/{workspaceId}/pipelines
POST   /workspaces/{workspaceId}/pipelines
GET    /workspaces/{workspaceId}/pipelines/{id}
PUT    /workspaces/{workspaceId}/pipelines/{id}
DELETE /workspaces/{workspaceId}/pipelines/{id}

# Stages
POST   /workspaces/{workspaceId}/pipelines/{pipelineId}/stages
PUT    /workspaces/{workspaceId}/pipelines/{pipelineId}/stages/{id}
DELETE /workspaces/{workspaceId}/pipelines/{pipelineId}/stages/{id}

# Forecast
GET    /workspaces/{workspaceId}/deals/forecast
    # ?pipeline_id=
```

### 6.9 Lead Finder
```
GET    /workspaces/{workspaceId}/lead-finder/searches
POST   /workspaces/{workspaceId}/lead-finder/search
    # {business_type, location, radius_km}
GET    /workspaces/{workspaceId}/lead-finder/searches/{id}
GET    /workspaces/{workspaceId}/lead-finder/searches/{id}/results
POST   /workspaces/{workspaceId}/lead-finder/searches/{id}/import
    # {result_ids: [], channel_id, pipeline_id, stage_id}
GET    /workspaces/{workspaceId}/lead-finder/credits
```

### 6.10 Reports
```
GET    /workspaces/{workspaceId}/reports/inbox-performance
    # ?period=30d&from=&to=
GET    /workspaces/{workspaceId}/reports/campaigns
GET    /workspaces/{workspaceId}/reports/automations
GET    /workspaces/{workspaceId}/reports/usage
GET    /workspaces/{workspaceId}/reports/ask-data
    # POST: {question: "..."} → {answer, based_on: []}
GET    /workspaces/{workspaceId}/reports/exports/{exportId}
    # download CSV
POST   /workspaces/{workspaceId}/reports/exports
    # {report_type, period, format: csv}
```

### 6.11 Notifications
```
GET    /workspaces/{workspaceId}/notifications
    # ?read=false
PUT    /workspaces/{workspaceId}/notifications/{id}/read
PUT    /workspaces/{workspaceId}/notifications/read-all
GET    /workspaces/{workspaceId}/notification-preferences
PUT    /workspaces/{workspaceId}/notification-preferences
```

### 6.12 Settings
```
GET    /workspaces/{workspaceId}/settings
PUT    /workspaces/{workspaceId}/settings
    # {timezone, business_address, alert_wait_minutes, source_in_replies, labels[]}
```

### 6.13 Media Library
```
GET    /workspaces/{workspaceId}/media
    # ?type=image|video|audio|document
POST   /workspaces/{workspaceId}/media
    # multipart/form-data: file
POST   /workspaces/{workspaceId}/media/large-video
    # chunked upload (Tus protocol)
GET    /workspaces/{workspaceId}/media/{id}
DELETE /workspaces/{workspaceId}/media/{id}
GET    /workspaces/{workspaceId}/media/usage
```

### 6.14 WhatsApp Templates
```
GET    /workspaces/{workspaceId}/channels/{channelId}/templates
    # ?status=draft|pending|approved|rejected
POST   /workspaces/{workspaceId}/channels/{channelId}/templates
GET    /workspaces/{workspaceId}/channels/{channelId}/templates/{id}
PUT    /workspaces/{workspaceId}/channels/{channelId}/templates/{id}
DELETE /workspaces/{workspaceId}/channels/{channelId}/templates/{id}
POST   /workspaces/{workspaceId}/channels/{channelId}/templates/{id}/submit
POST   /workspaces/{workspaceId}/channels/{channelId}/templates/sync
```

### 6.15 Broadcast
```
GET    /workspaces/{workspaceId}/campaigns
POST   /workspaces/{workspaceId}/campaigns
GET    /workspaces/{workspaceId}/campaigns/{id}
PUT    /workspaces/{workspaceId}/campaigns/{id}
DELETE /workspaces/{workspaceId}/campaigns/{id}
POST   /workspaces/{workspaceId}/campaigns/{id}/send
POST   /workspaces/{workspaceId}/campaigns/{id}/pause
POST   /workspaces/{workspaceId}/campaigns/{id}/resume
GET    /workspaces/{workspaceId}/campaigns/{id}/report
GET    /workspaces/{workspaceId}/campaigns/{id}/recipients
```

### 6.16 Auto Replies
```
GET    /workspaces/{workspaceId}/auto-replies
POST   /workspaces/{workspaceId}/auto-replies
GET    /workspaces/{workspaceId}/auto-replies/{id}
PUT    /workspaces/{workspaceId}/auto-replies/{id}
DELETE /workspaces/{workspaceId}/auto-replies/{id}
```

### 6.17 Automations
```
GET    /workspaces/{workspaceId}/automations
POST   /workspaces/{workspaceId}/automations
GET    /workspaces/{workspaceId}/automations/{id}
PUT    /workspaces/{workspaceId}/automations/{id}
DELETE /workspaces/{workspaceId}/automations/{id}
POST   /workspaces/{workspaceId}/automations/{id}/toggle
GET    /workspaces/{workspaceId}/automations/{id}/runs
GET    /workspaces/{workspaceId}/automations/{id}/runs/{runId}
POST   /workspaces/{workspaceId}/automations/{id}/trigger
    # {contact_id, conversation_id, variables}
GET    /workspaces/{workspaceId}/automations/templates
```

### 6.18 Lead Forms
```
GET    /workspaces/{workspaceId}/lead-forms
POST   /workspaces/{workspaceId}/lead-forms
GET    /workspaces/{workspaceId}/lead-forms/{id}
PUT    /workspaces/{workspaceId}/lead-forms/{id}
DELETE /workspaces/{workspaceId}/lead-forms/{id}
```

### 6.19 WhatsApp Links
```
GET    /workspaces/{workspaceId}/whatsapp-links
POST   /workspaces/{workspaceId}/whatsapp-links
GET    /workspaces/{workspaceId}/whatsapp-links/{id}
PUT    /workspaces/{workspaceId}/whatsapp-links/{id}
DELETE /workspaces/{workspaceId}/whatsapp-links/{id}
GET    /workspaces/{workspaceId}/whatsapp-links/{id}/qr
```

### 6.20 Meta Lead Ads
```
GET    /workspaces/{workspaceId}/lead-ads
POST   /workspaces/{workspaceId}/lead-ads
GET    /workspaces/{workspaceId}/lead-ads/{id}
PUT    /workspaces/{workspaceId}/lead-ads/{id}
DELETE /workspaces/{workspaceId}/lead-ads/{id}
```

### 6.21 Online Stores
```
GET    /workspaces/{workspaceId}/stores
POST   /workspaces/{workspaceId}/stores
GET    /workspaces/{workspaceId}/stores/{id}
PUT    /workspaces/{workspaceId}/stores/{id}
DELETE /workspaces/{workspaceId}/stores/{id}
POST   /workspaces/{workspaceId}/stores/{id}/sync
POST   /workspaces/{workspaceId}/stores/{id}/webhooks
GET    /workspaces/{workspaceId}/stores/{id}/orders
GET    /workspaces/{workspaceId}/stores/{id}/products
GET    /workspaces/{workspaceId}/stores/{id}/carts
```

### 6.22 Social Media
```
GET    /workspaces/{workspaceId}/social/accounts
POST   /workspaces/{workspaceId}/social/accounts
GET    /workspaces/{workspaceId}/social/posts
POST   /workspaces/{workspaceId}/social/posts
GET    /workspaces/{workspaceId}/social/posts/{id}
PUT    /workspaces/{workspaceId}/social/posts/{id}
DELETE /workspaces/{workspaceId}/social/posts/{id}
GET    /workspaces/{workspaceId}/social/report
```

### 6.23 Webhooks
```
GET    /workspaces/{workspaceId}/webhooks
POST   /workspaces/{workspaceId}/webhooks
GET    /workspaces/{workspaceId}/webhooks/{id}
PUT    /workspaces/{workspaceId}/webhooks/{id}
DELETE /workspaces/{workspaceId}/webhooks/{id}
POST   /workspaces/{workspaceId}/webhooks/{id}/test
    # {event: "message.received"}
GET    /workspaces/{workspaceId}/webhooks/{id}/deliveries
```

### 6.24 API Tokens
```
GET    /workspaces/{workspaceId}/api-tokens
POST   /workspaces/{workspaceId}/api-tokens
    # {name, scopes, expires_at}
GET    /workspaces/{workspaceId}/api-tokens/{id}
DELETE /workspaces/{workspaceId}/api-tokens/{id}
POST   /workspaces/{workspaceId}/api-tokens/{id}/revoke
```

### 6.25 Appointment Booking
```
GET    /workspaces/{workspaceId}/booking/services
POST   /workspaces/{workspaceId}/booking/services
GET    /workspaces/{workspaceId}/booking/calendars
POST   /workspaces/{workspaceId}/booking/calendars
GET    /workspaces/{workspaceId}/booking/calendars/{id}/slots
    # ?from=&to=
POST   /workspaces/{workspaceId}/booking/bookings
    # {calendar_id, service_id, contact_id, start_at}
GET    /workspaces/{workspaceId}/booking/bookings
GET    /workspaces/{workspaceId}/booking/bookings/{id}
PUT    /workspaces/{workspaceId}/booking/bookings/{id}
    # {status: cancelled|rescheduled, new_start_at}
```

### 6.26 Activity Log
```
GET    /workspaces/{workspaceId}/activity-log
    # ?from=&to=&user_id=&action=
```

---

## 7. Webhook Events

### 7.1 Event Payload Structure
```json
{
  "id": "evt_abc123",
  "event": "message.received",
  "timestamp": "2024-01-15T10:30:00Z",
  "workspace_id": "ws_xyz",
  "data": { ... }
}
```

### 7.2 Event Types

| Event | Description | Data |
|-------|-------------|------|
| `message.received` | Inbound message | `{conversation_id, message_id, contact_id, channel_id, content, direction}` |
| `contact.created` | New contact | `{contact_id, channel_id, external_id, name, phone, email}` |
| `conversation.escalated` | AI → Human | `{conversation_id, reason, contact_id}` |
| `conversation.closed` | Conversation closed | `{conversation_id, closed_by, contact_id}` |
| `deal.won` | Deal moved to Won | `{deal_id, value, contact_id, pipeline_id, stage_id}` |
| `deal.lost` | Deal moved to Lost | `{deal_id, lost_reason, contact_id}` |
| `lead_form.completed` | Lead form submitted | `{lead_form_id, contact_id, conversation_id, answers}` |
| `automation.completed` | Automation finished | `{automation_id, run_id, contact_id, status}` |
| `order.placed` | New order from store | `{order_id, contact_id, store_connection_id, total}` |
| `order.shipped` | Order shipped | `{order_id, tracking_url, contact_id}` |
| `booking.created` | New booking | `{booking_id, contact_id, calendar_id, service_id, start_at}` |

### 7.3 Webhook Retry Policy
- Immediate, 5s, 30s, 2m, 10m, 1h, 6h, 24h (exponential backoff)
- Max 8 retries over ~32 hours
- Failed deliveries logged in delivery log

---

## 8. Rate Limits

| Tier | Requests/min | Burst |
|------|-------------|-------|
| Free | 60 | 10 |
| Pro | 300 | 50 |
| Business | 1000 | 200 |
| Enterprise | 5000 | 1000 |

Headers:
```
X-RateLimit-Limit: 300
X-RateLimit-Remaining: 299
X-RateLimit-Reset: 1705320000
Retry-After: 60 (on 429)
```

---

## 9. Idempotency
For POST/PUT/DELETE, include `Idempotency-Key` header (UUID v4 recommended). Response cached for 24h.

---

## 10. Webhooks (Incoming)
For channel webhooks (WhatsApp, Telegram, etc.):
```
POST /webhooks/{channelId}/{provider}
```
Provider-specific payloads. Signature verified by platform.

---

## 11. OpenAPI Document
Full OpenAPI 3.0 spec available at:
- `https://api.instamsgs.com/openapi.json`
- `https://api.instamsgs.com/docs` (Swagger UI)

---

*This specification is generated from code. Update via annotations in service handlers.*
