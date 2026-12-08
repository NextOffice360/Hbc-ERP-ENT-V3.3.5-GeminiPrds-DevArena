# Instamsgs — Product Requirements Document (PRD)

## 1. Product Overview
Instamsgs is a multi-channel AI customer-support platform. Customers converse on WhatsApp, Telegram, Instagram, Messenger, WeChat, SMS, email and a website widget. The platform ingests these messages into a unified Inbox, answers from a user-provided knowledge base using retrieval-augmented generation (RAG), and escalates to human agents when uncertain or when the customer requests a person. It layers sales (Deals, Lead Finder), marketing (Broadcast, Social), operations (Online Stores, Appointment Booking), analytics (Reports, Ask your data), and automation (Auto replies, Automations, Lead Forms, Webhooks, API).

## 2. Target Users
- Admin: runs a business (workspace). Full access.
- Agent: answers customers. Limited access (Inbox, Knowledge, Answer review, Playground, Deals, Lead finder, Orders, Products, Posts, Report, Guide).

## 3. Multi-tenancy
- Workspace = one business. One login can belong to many workspaces. Role is per workspace.
- Subscription (plan) held by one workspace; created workspaces inherit its limits. Each workspace gets plan limits to itself; only workspace count is shared.
- Soft-delete 30 days; restore available.

## 4. Core Capabilities (modules)
1. Identity & Workspace Management
2. Channel Management (WhatsApp, Telegram, Instagram, Messenger, WeChat, TikTok, SMS, Email, Website Widget)
3. Knowledge Base (RAG): files, text, Q&A, URL, sitemap, photo, table; chunking + embeddings
4. Assistants (per-channel AI persona)
5. Inbox (conversations, status, snooze, labels, notes, templates)
6. Escalation (5 reasons, confidence threshold, hand-over words, repeat-question)
7. Contacts & Segments (groups, tags, fields, rule-based segments, consent)
8. Deals (pipeline, stages, win chance, forecast)
9. Lead Finder (Google Places search, scoring, credits)
10. Reports (Inbox perf, Campaigns, Automations, Usage) + Ask your data
11. Notifications (bell + email)
12. Workspace Settings (timezone, address, alerts, labels)
13. Data & Security (password, devices, activity log, export)
14. Languages
15. Media Library (images, video, audio, PDF; storage limits; large video upload)
16. WhatsApp Templates (Meta approval workflow)
17. Broadcast (campaigns: WhatsApp/SMS/email/Telegram)
18. Auto Replies (keyword/welcome/out-of-hours)
19. Automations (visual canvas, triggers, steps, waits, branches)
20. Lead Forms (chat-based forms, WhatsApp Flows)
21. WhatsApp Links (short links + QR, click/conversation tracking)
22. Meta Lead Ads (FB/IG lead → contact)
23. Online Stores (Shopify, WooCommerce, BigCommerce, EDD)
24. Social Media (FB, IG, LinkedIn, TikTok, X; calendar; AI planner)
25. Webhooks (event subscriptions, signing secret, test delivery)
26. Integrations & API (scoped tokens, abilities, REST reference)
27. HubSpot
28. Appointment Booking (services, calendars, slots, reminders, Google Calendar)
29. Plans & Billing
30. Support / Troubleshooting / Glossary

## 5. Navigation (sidebar groups)
Overview, Inbox, Contacts, Messaging, Broadcast, Automations, AI, Sales, Store, Social, Reports, Developer, Workspace.

## 6. Search
Global Ctrl/Cmd+K: pages, contacts, conversations, campaigns, templates, automations. Workspace-scoped.

## 7. Notifications (bell)
Mentioned in note, assigned, escalated, customer waited too long, campaign finished, automation failed, number quality dropped, AI provider problem.

## 8. Knowledge base limits
- Upload file: PDF/DOCX/TXT/MD, 20MB/file, 20 files at a time
- Paste text: ~20k chars
- Q&A: up to 100 pairs
- Add URL: one page, 20MB
- Sitemap: up to 50 pages
- Photo, table

## 9. RAG mechanics
- Chunking: short passages ~few paragraphs, overlap at edges
- Embeddings: vector per chunk
- Retrieval: cosine similarity top-K (default 5 passages per answer)
- Answer: LLM given chunks + question, instructed to answer only from them
- Confidence 0-1: Strong/Partial/Weak match
- Escalation threshold configurable

## 10. Success metrics
- Resolved by AI rate
- First response median
- Time to resolve
- Campaign delivery/read rates
- Automation success rate
- AI cost per workspace
