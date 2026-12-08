# Instamsgs — Database Design Document (DDD)

## 1. Overview
PostgreSQL 15+ with pgvector for embeddings. Multi-tenant via `workspace_id` + Row Level Security (RLS). All tables have audit columns (created_at, updated_at, deleted_at for soft delete where applicable).

## 2. ERD (Mermaid)

```mermaid
graph TB
    USER --> WORKSPACE_MEMBERSHIP |"has"|
    WORKSPACE --> WORKSPACE_MEMBERSHIP |"has"|
    WORKSPACE --> CHANNEL |"has"|
    WORKSPACE --> KNOWLEDGE_BASE |"has"|
    WORKSPACE --> CONTACT |"has"|
    WORKSPACE --> CONVERSATION |"has"|
    WORKSPACE --> DEAL |"has"|
    WORKSPACE --> PIPELINE |"has"|
    WORKSPACE --> AUTOMATION |"has"|
    WORKSPACE --> CAMPAIGN |"has"|
    WORKSPACE --> WEBHOOK_ENDPOINT |"has"|
    WORKSPACE --> API_TOKEN |"has"|
    WORKSPACE --> MEDIA_FILE |"has"|
    WORKSPACE --> STORE_CONNECTION |"has"|
    WORKSPACE --> SOCIAL_ACCOUNT |"has"|
    WORKSPACE --> BOOKING_SERVICE |"has"|
    WORKSPACE --> BOOKING_CALENDAR |"has"|

    CHANNEL --> CONVERSATION |"has"|
    CHANNEL --> ASSISTANT |"uses"|
    CHANNEL --> AUTO_REPLY |"has"|
    CHANNEL --> LEAD_FORM |"attached_to"|
    CHANNEL --> STORE_CONNECTION |"linked_to"|

    KNOWLEDGE_BASE --> DOCUMENT |"has"|
    KNOWLEDGE_BASE --> ASSISTANT |"used_by"|
    KNOWLEDGE_BASE --> LEAD_FORM |"attached_to"|

    DOCUMENT --> CHUNK |"has"|
    CHUNK --> EMBEDDING |"has"|

    CONTACT --> CONVERSATION |"has"|
    CONTACT --> DEAL |"has"|
    CONTACT --> TAG |"tagged_with"|
    CONTACT --> CONTACT_GROUP |"belongs_to"|
    CONTACT --> CONTACT_FIELD_VALUE |"has"|
    CONTACT --> ORDER |"has"|
    CONTACT --> BOOKING |"has"|

    CONVERSATION --> MESSAGE |"has"|
    CONVERSATION --> CONVERSATION_LABEL |"has"|
    CONVERSATION --> DEAL |"linked_to"|

    MESSAGE --> MESSAGE_FEEDBACK |"has"|
    MESSAGE --> MESSAGE_SOURCE |"has"|

    PIPELINE --> STAGE |"has"|
    STAGE --> DEAL |"contains"|

    DEAL --> DEAL_ACTIVITY |"has"|

    AUTOMATION --> AUTOMATION_RUN |"has"|
    AUTOMATION_RUN --> AUTOMATION_STEP_STATE |"has"|

    CAMPAIGN --> CAMPAIGN_RECIPIENT |"has"|
    CAMPAIGN --> CAMPAIGN_DELIVERY |"has"|

    WEBHOOK_ENDPOINT --> WEBHOOK_DELIVERY |"has"|
    WEBHOOK_ENDPOINT --> WEBHOOK_SUBSCRIPTION |"has"|

    BOOKING_CALENDAR --> BOOKING |"has"|
    BOOKING_SERVICE --> BOOKING |"has"|

    SEGMENT --> SEGMENT_RULE |"has"|
```

## 3. Normalized Schema (PostgreSQL)

### 3.1 Identity & Workspace

```sql
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    name VARCHAR(100),
    designation VARCHAR(100),
    email_verified BOOLEAN DEFAULT FALSE,
    mfa_enabled BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted_at TIMESTAMPTZ
);

CREATE TABLE workspaces (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(100) UNIQUE NOT NULL,
    owner_user_id UUID REFERENCES users(id),
    subscription_workspace_id UUID REFERENCES workspaces(id), -- holds the plan
    plan_id UUID REFERENCES plans(id),
    timezone VARCHAR(50) DEFAULT 'UTC',
    business_address TEXT,
    alert_wait_minutes INTEGER DEFAULT 0,
    source_in_replies BOOLEAN DEFAULT FALSE,
    language VARCHAR(10) DEFAULT 'en',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted_at TIMESTAMPTZ
);

CREATE TABLE workspace_memberships (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    role VARCHAR(20) NOT NULL CHECK (role IN ('admin','agent')),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(user_id, workspace_id)
);

CREATE TABLE plans (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD',
    billing_interval VARCHAR(20) DEFAULT 'monthly',
    limits JSONB NOT NULL, -- {agents, channels, contacts, automations, ai_spend, conversations, workspaces, campaigns_per_month, sms_per_month, emails_per_month, media_storage_mb, lead_credits}
    features JSONB NOT NULL, -- {deals, lead_finder, broadcast, automation, lead_forms, whatsapp_links, lead_ads, stores, social, webhooks, api, booking, ask_your_data, hubspot}
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE subscriptions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    plan_id UUID NOT NULL REFERENCES plans(id),
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active','cancelled','past_due','trial')),
    current_period_start TIMESTAMPTZ,
    current_period_end TIMESTAMPTZ,
    cancel_at_period_end BOOLEAN DEFAULT FALSE,
    promo_code VARCHAR(50),
    tax_rate DECIMAL(5,4) DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

### 3.2 Channels

```sql
CREATE TABLE channels (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    type VARCHAR(30) NOT NULL CHECK (type IN ('whatsapp','telegram','instagram','messenger','wechat','tiktok','sms','email','website_widget')),
    name VARCHAR(100),
    config JSONB NOT NULL, -- provider-specific credentials, webhook secret, etc.
    business_hours JSONB, -- {mon: [{start,end}], ...}
    assistant_id UUID REFERENCES assistants(id),
    health_status VARCHAR(20) DEFAULT 'unknown' CHECK (health_status IN ('healthy','degraded','down','unknown')),
    health_checked_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted_at TIMESTAMPTZ
);

CREATE INDEX idx_channels_workspace ON channels(workspace_id) WHERE deleted_at IS NULL;
```

### 3.3 Knowledge Base & RAG

```sql
CREATE TABLE knowledge_bases (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted_at TIMESTAMPTZ
);

CREATE TABLE documents (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    knowledge_base_id UUID NOT NULL REFERENCES knowledge_bases(id),
    type VARCHAR(20) NOT NULL CHECK (type IN ('file','text','qa','url','sitemap','photo','table')),
    title VARCHAR(255),
    source VARCHAR(500), -- file path, URL, etc.
    content TEXT, -- raw text
    metadata JSONB, -- {file_type, size, url, etc.}
    status VARCHAR(20) DEFAULT 'processing' CHECK (status IN ('processing','ready','failed')),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted_at TIMESTAMPTZ
);

CREATE TABLE chunks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    document_id UUID NOT NULL REFERENCES documents(id),
    knowledge_base_id UUID NOT NULL REFERENCES knowledge_bases(id),
    content TEXT NOT NULL,
    position INTEGER NOT NULL,
    token_count INTEGER,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE embeddings (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    chunk_id UUID NOT NULL REFERENCES chunks(id),
    embedding vector(1536), -- pgvector, OpenAI ada-002 dimension
    model VARCHAR(50) DEFAULT 'text-embedding-3-small',
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_embeddings_vector ON embeddings USING ivfflat (embedding vector_cosine_ops) WITH (lists = 100);
```

### 3.4 Assistants

```sql
CREATE TABLE assistants (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    name VARCHAR(100) NOT NULL,
    knowledge_base_id UUID REFERENCES knowledge_bases(id),
    tone VARCHAR(50) DEFAULT 'friendly',
    extra_instructions TEXT,
    fallback_reply TEXT,
    reply_language VARCHAR(10),
    passages_per_answer INTEGER DEFAULT 5,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted_at TIMESTAMPTZ
);
```

### 3.5 Contacts

```sql
CREATE TABLE contacts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    channel_id UUID NOT NULL REFERENCES channels(id),
    external_id VARCHAR(255), -- phone number, email, account ID
    name VARCHAR(100),
    email VARCHAR(255),
    phone VARCHAR(30),
    country VARCHAR(2),
    language VARCHAR(10),
    source VARCHAR(50), -- 'whatsapp','import','lead_finder','store','lead_ads'
    opted_in_whatsapp BOOLEAN DEFAULT FALSE,
    opted_in_sms BOOLEAN DEFAULT FALSE,
    opted_in_email BOOLEAN DEFAULT FALSE,
    whatsapp_reachable BOOLEAN DEFAULT TRUE,
    last_seen_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted_at TIMESTAMPTZ
);

CREATE INDEX idx_contacts_workspace ON contacts(workspace_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_contacts_external ON contacts(channel_id, external_id);

CREATE TABLE contact_groups (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE contact_group_members (
    contact_id UUID NOT NULL REFERENCES contacts(id),
    group_id UUID NOT NULL REFERENCES contact_groups(id),
    PRIMARY KEY (contact_id, group_id)
);

CREATE TABLE tags (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    name VARCHAR(50) NOT NULL,
    color VARCHAR(7),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(workspace_id, name)
);

CREATE TABLE contact_tags (
    contact_id UUID NOT NULL REFERENCES contacts(id),
    tag_id UUID NOT NULL REFERENCES tags(id),
    PRIMARY KEY (contact_id, tag_id)
);

CREATE TABLE custom_fields (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    name VARCHAR(100) NOT NULL,
    type VARCHAR(20) NOT NULL CHECK (type IN ('text','number','date','boolean','select','multiselect')),
    options JSONB, -- for select types
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE contact_field_values (
    contact_id UUID NOT NULL REFERENCES contacts(id),
    field_id UUID NOT NULL REFERENCES custom_fields(id),
    value TEXT,
    PRIMARY KEY (contact_id, field_id)
);

CREATE TABLE segments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    name VARCHAR(100) NOT NULL,
    rules JSONB NOT NULL, -- {combinator: 'and'|'or', rules: [{field, operator, value}]}
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

### 3.6 Inbox & Conversations

```sql
CREATE TABLE conversations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    channel_id UUID NOT NULL REFERENCES channels(id),
    contact_id UUID NOT NULL REFERENCES contacts(id),
    handler VARCHAR(20) NOT NULL DEFAULT 'ai' CHECK (handler IN ('ai','human','closed')),
    status VARCHAR(20) NOT NULL DEFAULT 'open' CHECK (status IN ('open','pending','resolved','snoozed')),
    snoozed_until TIMESTAMPTZ,
    assigned_to UUID REFERENCES users(id),
    escalation_reason VARCHAR(50),
    whatsapp_link_id UUID REFERENCES whatsapp_links(id),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted_at TIMESTAMPTZ
);

CREATE INDEX idx_conversations_workspace_status ON conversations(workspace_id, status, handler) WHERE deleted_at IS NULL;
CREATE INDEX idx_conversations_assignee ON conversations(assigned_to) WHERE deleted_at IS NULL;

CREATE TABLE messages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    conversation_id UUID NOT NULL REFERENCES conversations(id),
    direction VARCHAR(10) NOT NULL CHECK (direction IN ('inbound','outbound')),
    content TEXT NOT NULL,
    content_type VARCHAR(20) DEFAULT 'text' CHECK (content_type IN ('text','image','video','audio','document','template','location','sticker')),
    media_url VARCHAR(500),
    handler VARCHAR(20), -- who sent it: 'ai','human','automation','system'
    metadata JSONB,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_messages_conversation ON messages(conversation_id, created_at);

CREATE TABLE conversation_labels (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    conversation_id UUID NOT NULL REFERENCES conversations(id),
    label VARCHAR(50) NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE saved_replies (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    title VARCHAR(100) NOT NULL,
    content TEXT NOT NULL,
    shortcut VARCHAR(20),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE message_feedback (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    message_id UUID NOT NULL REFERENCES messages(id),
    user_id UUID NOT NULL REFERENCES users(id),
    rating VARCHAR(10) NOT NULL CHECK (rating IN ('good','bad')),
    note TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE message_sources (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    message_id UUID NOT NULL REFERENCES messages(id),
    chunk_id UUID NOT NULL REFERENCES chunks(id),
    relevance_score DECIMAL(5,4),
    created_at TIMESTAMPTZ DEFAULT NOW()
);
```

### 3.7 Deals & Pipeline

```sql
CREATE TABLE pipelines (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    name VARCHAR(100) NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE stages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    pipeline_id UUID NOT NULL REFERENCES pipelines(id),
    name VARCHAR(50) NOT NULL,
    position INTEGER NOT NULL,
    default_win_chance DECIMAL(5,2) NOT NULL DEFAULT 0,
    is_won BOOLEAN DEFAULT FALSE,
    is_lost BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(pipeline_id, position)
);

CREATE TABLE deals (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    pipeline_id UUID NOT NULL REFERENCES pipelines(id),
    stage_id UUID NOT NULL REFERENCES stages(id),
    title VARCHAR(255) NOT NULL,
    value DECIMAL(15,2) DEFAULT 0,
    currency VARCHAR(3) DEFAULT 'USD',
    win_chance DECIMAL(5,2),
    expected_close_date DATE,
    owner_id UUID REFERENCES users(id),
    contact_id UUID REFERENCES contacts(id),
    conversation_id UUID REFERENCES conversations(id),
    whatsapp_link_id UUID REFERENCES whatsapp_links(id),
    lost_reason VARCHAR(255),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted_at TIMESTAMPTZ
);

CREATE INDEX idx_deals_workspace_stage ON deals(workspace_id, stage_id) WHERE deleted_at IS NULL;
CREATE INDEX idx_deals_owner ON deals(owner_id) WHERE deleted_at IS NULL;
```

### 3.8 Automations & Workflow

```sql
CREATE TABLE automations (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    name VARCHAR(100) NOT NULL,
    definition JSONB NOT NULL, -- canvas: {triggers, steps, conditions}
    active BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    deleted_at TIMESTAMPTZ
);

CREATE TABLE automation_runs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    automation_id UUID NOT NULL REFERENCES automations(id),
    contact_id UUID REFERENCES contacts(id),
    conversation_id UUID REFERENCES conversations(id),
    status VARCHAR(20) NOT NULL DEFAULT 'running' CHECK (status IN ('running','paused','completed','failed','cancelled')),
    current_step VARCHAR(100),
    state JSONB, -- run variables/context
    started_at TIMESTAMPTZ DEFAULT NOW(),
    completed_at TIMESTAMPTZ,
    error TEXT
);

CREATE INDEX idx_automation_runs_status ON automation_runs(status) WHERE status IN ('running','paused');
```

### 3.9 Broadcast & Campaigns

```sql
CREATE TABLE campaigns (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    channel_id UUID NOT NULL REFERENCES channels(id),
    name VARCHAR(100) NOT NULL,
    type VARCHAR(20) NOT NULL CHECK (type IN ('whatsapp','sms','email','telegram')),
    template_id UUID REFERENCES whatsapp_templates(id),
    message_content TEXT,
    subject VARCHAR(255), -- email
    audience_type VARCHAR(20) NOT NULL CHECK (audience_type IN ('all','segment','groups','tags')),
    audience_filter JSONB,
    schedule_at TIMESTAMPTZ,
    status VARCHAR(20) DEFAULT 'draft' CHECK (status IN ('draft','scheduled','sending','completed','paused','failed')),
    stats JSONB DEFAULT '{}', -- {sent, delivered, read, failed}
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE campaign_recipients (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    campaign_id UUID NOT NULL REFERENCES campaigns(id),
    contact_id UUID NOT NULL REFERENCES contacts(id),
    status VARCHAR(20) DEFAULT 'pending' CHECK (status IN ('pending','sent','delivered','read','failed')),
    error_code VARCHAR(20),
    error_message TEXT,
    sent_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    read_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_campaign_recipients_campaign ON campaign_recipients(campaign_id, status);
```

### 3.10 WhatsApp Templates

```sql
CREATE TABLE whatsapp_templates (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    channel_id UUID NOT NULL REFERENCES channels(id),
    name VARCHAR(100) NOT NULL,
    category VARCHAR(20) NOT NULL CHECK (category IN ('marketing','utility','authentication')),
    language VARCHAR(10) NOT NULL,
    status VARCHAR(20) DEFAULT 'draft' CHECK (status IN ('draft','pending','approved','rejected')),
    header_type VARCHAR(20) CHECK (header_type IN ('text','image','video','document')),
    header_content TEXT,
    body TEXT NOT NULL,
    footer TEXT,
    buttons JSONB,
    meta_template_id VARCHAR(100),
    rejection_reason TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

### 3.11 Webhooks

```sql
CREATE TABLE webhook_endpoints (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    url VARCHAR(500) NOT NULL,
    signing_secret VARCHAR(255) NOT NULL,
    events TEXT[] NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE webhook_subscriptions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    endpoint_id UUID NOT NULL REFERENCES webhook_endpoints(id),
    event VARCHAR(50) NOT NULL,
    UNIQUE(endpoint_id, event)
);

CREATE TABLE webhook_deliveries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    endpoint_id UUID NOT NULL REFERENCES webhook_endpoints(id),
    event VARCHAR(50) NOT NULL,
    payload JSONB NOT NULL,
    response_status INTEGER,
    response_body TEXT,
    attempt INTEGER DEFAULT 1,
    is_test BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    delivered_at TIMESTAMPTZ
);

CREATE INDEX idx_webhook_deliveries_endpoint ON webhook_deliveries(endpoint_id, created_at);
```

### 3.12 API Tokens

```sql
CREATE TABLE api_tokens (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    name VARCHAR(100) NOT NULL,
    token_hash VARCHAR(255) NOT NULL UNIQUE,
    scopes TEXT[] NOT NULL,
    expires_at TIMESTAMPTZ,
    revoked BOOLEAN DEFAULT FALSE,
    last_used_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW()
);
```

### 3.13 Media Library

```sql
CREATE TABLE media_files (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    type VARCHAR(20) NOT NULL CHECK (type IN ('image','video','audio','document')),
    name VARCHAR(255) NOT NULL,
    url VARCHAR(500) NOT NULL,
    size_bytes BIGINT NOT NULL,
    mime_type VARCHAR(100),
    storage_key VARCHAR(500),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    deleted_at TIMESTAMPTZ
);

CREATE INDEX idx_media_files_workspace ON media_files(workspace_id, type) WHERE deleted_at IS NULL;
```

### 3.14 Online Stores

```sql
CREATE TABLE store_connections (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    platform VARCHAR(30) NOT NULL CHECK (platform IN ('shopify','woocommerce','bigcommerce','easy_digital_downloads')),
    name VARCHAR(100),
    config JSONB NOT NULL, -- encrypted credentials
    sync_status VARCHAR(20) DEFAULT 'pending',
    last_synced_at TIMESTAMPTZ,
    webhook_url VARCHAR(500),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE store_orders (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    store_connection_id UUID NOT NULL REFERENCES store_connections(id),
    external_order_id VARCHAR(100) NOT NULL,
    contact_id UUID REFERENCES contacts(id),
    status VARCHAR(30),
    currency VARCHAR(3),
    total DECIMAL(15,2),
    payment_status VARCHAR(30),
    fulfillment_status VARCHAR(30),
    tracking_url VARCHAR(500),
    metadata JSONB,
    placed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(store_connection_id, external_order_id)
);

CREATE TABLE store_products (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    store_connection_id UUID NOT NULL REFERENCES store_connections(id),
    external_product_id VARCHAR(100) NOT NULL,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(15,2),
    currency VARCHAR(3),
    image_url VARCHAR(500),
    stock INTEGER,
    metadata JSONB,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(store_connection_id, external_product_id)
);

CREATE TABLE store_carts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    store_connection_id UUID NOT NULL REFERENCES store_connections(id),
    external_cart_id VARCHAR(100) NOT NULL,
    contact_id UUID REFERENCES contacts(id),
    items JSONB NOT NULL,
    total DECIMAL(15,2),
    abandoned BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

### 3.15 Social Media

```sql
CREATE TABLE social_accounts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    platform VARCHAR(20) NOT NULL CHECK (platform IN ('facebook','instagram','linkedin','tiktok','x')),
    account_name VARCHAR(100),
    access_token TEXT NOT NULL, -- encrypted
    refresh_token TEXT,
    expires_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE social_posts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    content TEXT NOT NULL,
    media_urls TEXT[],
    platforms TEXT[] NOT NULL,
    account_ids UUID[] NOT NULL,
    schedule_at TIMESTAMPTZ,
    status VARCHAR(20) DEFAULT 'draft' CHECK (status IN ('draft','scheduled','published','failed')),
    published_at TIMESTAMPTZ,
    stats JSONB,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

### 3.16 Appointment Booking

```sql
CREATE TABLE booking_services (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    name VARCHAR(100) NOT NULL,
    duration_minutes INTEGER NOT NULL,
    buffer_before INTEGER DEFAULT 0,
    buffer_after INTEGER DEFAULT 0,
    price DECIMAL(10,2),
    currency VARCHAR(3),
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE booking_calendars (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    name VARCHAR(100) NOT NULL,
    timezone VARCHAR(50) NOT NULL,
    opening_hours JSONB NOT NULL, -- {mon: [{start,end}], ...}
    slot_interval_minutes INTEGER DEFAULT 30,
    min_notice_minutes INTEGER DEFAULT 60,
    max_days_ahead INTEGER DEFAULT 30,
    service_ids UUID[] NOT NULL,
    team_member_id UUID REFERENCES users(id),
    google_calendar_id VARCHAR(255),
    google_access_token TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE bookings (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    calendar_id UUID NOT NULL REFERENCES booking_calendars(id),
    service_id UUID NOT NULL REFERENCES booking_services(id),
    contact_id UUID NOT NULL REFERENCES contacts(id),
    conversation_id UUID REFERENCES conversations(id),
    start_at TIMESTAMPTZ NOT NULL,
    end_at TIMESTAMPTZ NOT NULL,
    status VARCHAR(20) DEFAULT 'confirmed' CHECK (status IN ('confirmed','cancelled','completed','no_show')),
    reminder_sent BOOLEAN DEFAULT FALSE,
    google_event_id VARCHAR(255),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_bookings_calendar_time ON bookings(calendar_id, start_at);
```

### 3.17 WhatsApp Links

```sql
CREATE TABLE whatsapp_links (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    channel_id UUID NOT NULL REFERENCES channels(id),
    name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(30) NOT NULL,
    message TEXT,
    ref_code VARCHAR(10) UNIQUE NOT NULL,
    clicks INTEGER DEFAULT 0,
    conversations INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

### 3.18 Lead Forms

```sql
CREATE TABLE lead_forms (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    title VARCHAR(100) NOT NULL,
    fields JSONB NOT NULL, -- [{label, type|"text"||phone|email, position}]
    attach_to_type VARCHAR(20) NOT NULL CHECK (attach_to_type IN ('knowledge_base','channel')),
    attach_to_id UUID NOT NULL,
    whatsapp_flow BOOLEAN DEFAULT FALSE,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE lead_form_submissions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    lead_form_id UUID NOT NULL REFERENCES lead_forms(id),
    contact_id UUID NOT NULL REFERENCES contacts(id),
    conversation_id UUID NOT NULL REFERENCES conversations(id),
    answers JSONB NOT NULL, -- {field_id|"value"|}
    created_at TIMESTAMPTZ DEFAULT NOW()
);
```

### 3.19 Auto Replies

```sql
CREATE TABLE auto_replies (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    channel_id UUID REFERENCES channels(id), -- null = all channels
    name VARCHAR(100) NOT NULL,
    trigger_type VARCHAR(20) NOT NULL CHECK (trigger_type IN ('keyword','welcome','out_of_hours')),
    trigger_config JSONB NOT NULL, -- {keywords, match_type, hours}
    reply_type VARCHAR(20) NOT NULL CHECK (reply_type IN ('text','image')),
    reply_content TEXT NOT NULL,
    reply_media_id UUID REFERENCES media_files(id),
    priority INTEGER DEFAULT 100,
    stop_ai BOOLEAN DEFAULT TRUE,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

### 3.20 Meta Lead Ads

```sql
CREATE TABLE meta_lead_ad_configs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    meta_page_id VARCHAR(100) NOT NULL,
    meta_form_id VARCHAR(100) NOT NULL,
    channel_id UUID NOT NULL REFERENCES channels(id),
    group_id UUID REFERENCES contact_groups(id),
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

### 3.21 Notifications

```sql
CREATE TABLE notifications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    type VARCHAR(50) NOT NULL,
    title VARCHAR(255) NOT NULL,
    body TEXT,
    entity_type VARCHAR(50),
    entity_id UUID,
    read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_notifications_user_unread ON notifications(user_id, read) WHERE read = FALSE;

CREATE TABLE notification_preferences (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    type VARCHAR(50) NOT NULL,
    email BOOLEAN DEFAULT FALSE,
    push BOOLEAN DEFAULT FALSE,
    in_app BOOLEAN DEFAULT TRUE,
    UNIQUE(user_id, workspace_id, type)
);
```

### 3.22 Activity Log

```sql
CREATE TABLE activity_log (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    user_id UUID REFERENCES users(id),
    action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(50),
    entity_id UUID,
    metadata JSONB,
    ip_address INET,
    user_agent TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_activity_log_workspace ON activity_log(workspace_id, created_at);
```

### 3.23 HubSpot

```sql
CREATE TABLE hubspot_connections (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    workspace_id UUID NOT NULL REFERENCES workspaces(id),
    access_token TEXT NOT NULL,
    refresh_token TEXT NOT NULL,
    expires_at TIMESTAMPTZ,
    sync_contacts BOOLEAN DEFAULT TRUE,
    sync_deals BOOLEAN DEFAULT TRUE,
    last_synced_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

### 3.24 Row Level Security

```sql
-- Enable RLS on all workspace-scoped tables
ALTER TABLE channels ENABLE ROW LEVEL SECURITY;
ALTER TABLE knowledge_bases ENABLE ROW LEVEL SECURITY;
ALTER TABLE contacts ENABLE ROW LEVEL SECURITY;
ALTER TABLE conversations ENABLE ROW LEVEL SECURITY;
ALTER TABLE messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE deals ENABLE ROW LEVEL SECURITY;
ALTER TABLE automations ENABLE ROW LEVEL SECURITY;
ALTER TABLE campaigns ENABLE ROW LEVEL SECURITY;
ALTER TABLE webhook_endpoints ENABLE ROW LEVEL SECURITY;
ALTER TABLE api_tokens ENABLE ROW LEVEL SECURITY;
ALTER TABLE media_files ENABLE ROW LEVEL SECURITY;
ALTER TABLE store_connections ENABLE ROW LEVEL SECURITY;
ALTER TABLE social_accounts ENABLE ROW LEVEL SECURITY;
ALTER TABLE booking_services ENABLE ROW LEVEL SECURITY;
ALTER TABLE booking_calendars ENABLE ROW LEVEL SECURITY;
ALTER TABLE bookings ENABLE ROW LEVEL SECURITY;
ALTER TABLE whatsapp_links ENABLE ROW LEVEL SECURITY;
ALTER TABLE lead_forms ENABLE ROW LEVEL SECURITY;
ALTER TABLE auto_replies ENABLE ROW LEVEL SECURITY;
ALTER TABLE notifications ENABLE ROW LEVEL SECURITY;
ALTER TABLE activity_log ENABLE ROW LEVEL SECURITY;

-- Example RLS policy
CREATE POLICY workspace_isolation ON channels
    USING (workspace_id = current_setting('app.current_workspace'):|"uuid"|);

-- Middleware sets|"SET"| LOCAL app.current_workspace = 'workspace-uuid';
```

## 4. Indexing Strategy

| Table | Index | Type | Purpose |
|-------|-------|------|---------|
| contacts | (workspace_id, channel_id, external_id) | B-tree | Lookup by channel identity |
| conversations | (workspace_id, status, handler) | B-tree | Inbox filtering |
| conversations | (assigned_to) | B-tree | "Mine" filter |
| messages | (conversation_id, created_at) | B-tree | Message history |
| chunks | (knowledge_base_id) | B-tree | Chunk lookup |
| embeddings | (embedding) | IVFFlat (cosine) | Vector ANN search |
| deals | (workspace_id, stage_id) | B-tree | Board view |
| deals | (owner_id) | B-tree | Owner filter |
| bookings | (calendar_id, start_at) | B-tree | Slot availability |
| notifications | (user_id, read) | B-tree | Unread count |
| activity_log | (workspace_id, created_at) | B-tree | Audit trail |
| campaign_recipients | (campaign_id, status) | B-tree | Campaign stats |
| webhook_deliveries | (endpoint_id, created_at) | B-tree | Delivery log |

## 5. Partitioning Strategy

| Table | Partition By | Reason |
|-------|-------------|--------|
| messages | created_at (monthly) | High volume, time-range queries |
| activity_log | created_at (monthly) | Audit trail, retention policy |
| webhook_deliveries | created_at (monthly) | Delivery log, retention |
| campaign_recipients | campaign_id (hash) | Per-campaign isolation |
| automation_runs | started_at (monthly) | Run history, retention |

## 6. Soft Delete Strategy
- Tables with user-facing data: `deleted_at TIMESTAMPTZ` column
- Soft delete on|"workspaces"|, channels, contacts, conversations, deals, automations, media_files, knowledge_bases, documents
- Hard delete|"messages"| (immutable), activity_log (immutable), audit entries
- Workspace deletion|"cascades"| to all workspace data after 30-day restore window

## 7. Versioning Strategy
- Automation definitions|"versioned"| in `automations.definition` (JSONB) with `version` field
- Knowledge base|"documents"| versioned via `document_versions` table (optional)
- API|"versioned"| via URL path (`/api/v1/...`)

## 8. Audit Fields
All mutable entities include:
- `created_at TIMESTAMPTZ DEFAULT NOW()`
- `updated_at TIMESTAMPTZ DEFAULT NOW()` (auto-updated via trigger)
- `created_by UUID REFERENCES users(id)` (where applicable)
- `updated_by UUID REFERENCES users(id)` (where applicable)
- `deleted_at TIMESTAMPTZ` (soft delete)

## 9. Tenant Isolation
- **Strategy**|"Shared"| schema, row-level security via `workspace_id`
- **Enforcement**|"Every"| request sets `SET LOCAL app.current_workspace = '<uuid>'`
- **Bypass**|"Admin"| endpoints use `SET LOCAL app.admin_bypass = 'true'` (audited)
- **Testing**|"Integration"| tests verify cross-workspace isolation

## 10. Backup & Recovery
- **Primary**|"CloudNativePG"| with 3 replicas (HA)
- **Backups**|"Daily"| base backup + WAL archiving (PITR)
- **Retention**: 30 days backups, 7 days WAL
- **Cross-region**|"Read"| replica in secondary region
- **RPO**: < 1 minute (synchronous replication)
- **RTO**: < 15 minutes (automated failover)
