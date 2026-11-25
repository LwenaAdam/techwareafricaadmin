# TechWare Africa – Supabase Database Documentation

> **Last synced:** 2026-01-14  
> **Project ref:** `kzjgdeqfmxkmpmadtbpb`  
> **Region:** EU Central 1 (Frankfurt)

---

## Overview

TechWare Africa Admin is a **multi-product SaaS platform** with:

- **Central administration** (`public` schema) – clients, global users, products, subscriptions
- **Product schemas** – each product has its own isolated schema
  - `inventorymaster` – inventory & POS
  - `smartmenu` – restaurant / digital menu (stub)
  - `sms_gateway` – bulk SMS API gateway

The platform uses **Row Level Security (RLS)** everywhere and follows a **multi-tenant** design where each client can subscribe to multiple products, each with its own tenant within the product schema.

---

## Schemas

| Schema            | Purpose                                  |
| ----------------- | ---------------------------------------- |
| `public`          | Global entities – clients, users, products, subscriptions |
| `inventorymaster` | Inventory management / POS product       |
| `smartmenu`       | Restaurant digital menu (placeholder)    |
| `sms_gateway`     | Bulk SMS API gateway                     |
| `auth`            | Supabase Auth (managed)                  |
| `storage`         | Supabase Storage (managed)               |

---

## public schema

### Tables

#### `products`
Central registry of TechWare products.

| Column       | Type      | Nullable | Default       | Notes                            |
| ------------ | --------- | -------- | ------------- | -------------------------------- |
| id           | uuid PK   | no       | gen_random_uuid() |                                  |
| name         | text      | no       |               |                                  |
| schema_name  | text      | no       |               | Must match `^[a-z_][a-z0-9_]*$`  |
| description  | text      | yes      |               |                                  |
| is_active    | boolean   | yes      | true          |                                  |
| metadata     | jsonb     | yes      | `{}`          |                                  |
| created_at   | timestamptz | no     | now()         |                                  |
| updated_at   | timestamptz | no     | now()         |                                  |

**Unique:** `schema_name`

---

#### `clients`
Organisations that subscribe to products.

| Column     | Type      | Nullable | Default          | Notes                   |
| ---------- | --------- | -------- | ---------------- | ----------------------- |
| id         | uuid PK   | no       | gen_random_uuid()|                         |
| name       | text      | no       |                  |                         |
| slug       | text      | no       |                  | URL-friendly identifier |
| email      | text      | yes      |                  |                         |
| phone      | text      | yes      |                  |                         |
| address    | text      | yes      |                  |                         |
| country    | text      | yes      |                  |                         |
| owner_id   | uuid FK   | no       | → `auth.users`   |                         |
| is_active  | boolean   | yes      | true             |                         |
| metadata   | jsonb     | yes      | `{}`             |                         |
| created_at | timestamptz | no     | now()            |                         |
| updated_at | timestamptz | no     | now()            |                         |

**Unique:** `slug`

---

#### `global_users`
All platform users, linked to Supabase Auth.

| Column          | Type      | Nullable | Default | Notes                                     |
| --------------- | --------- | -------- | ------- | ----------------------------------------- |
| id              | uuid PK   | no       | → `auth.users` |                                     |
| email           | text      | no       |         | Unique                                    |
| name            | text      | yes      |         |                                           |
| client_id       | uuid FK   | yes      | → `clients` | NULL until assigned to a client      |
| role            | text      | no       | `user`  | `user`, `admin`, `staff`, `super_admin`   |
| is_client_owner | boolean   | yes      | false   |                                           |
| metadata        | jsonb     | yes      | `{}`    |                                           |
| created_at      | timestamptz | yes    | now()   |                                           |
| updated_at      | timestamptz | yes    | now()   |                                           |

**Trigger:** `on_auth_user_created` → auto-inserts row via `create_global_user_on_signup()`.

---

#### `product_subscriptions`
Links clients to products.

| Column      | Type      | Nullable | Default          | Notes                                            |
| ----------- | --------- | -------- | ---------------- | ------------------------------------------------ |
| id          | uuid PK   | no       | gen_random_uuid()|                                                  |
| product_id  | uuid FK   | no       | → `products`     |                                                  |
| client_id   | uuid FK   | no       | → `clients`      |                                                  |
| tenant_id   | uuid      | no       |                  | UUID of tenant record in product schema          |
| status      | text      | no       | `active`         | `active`, `suspended`, `cancelled`, `expired`, `trial` |
| plan_type   | text      | yes      | `free`           | `free`, `basic`, `pro`, `enterprise`             |
| started_at  | timestamptz | no     | now()            |                                                  |
| expires_at  | timestamptz | yes    |                  |                                                  |
| metadata    | jsonb     | yes      | `{}`             |                                                  |
| created_at  | timestamptz | yes    | now()            |                                                  |
| updated_at  | timestamptz | yes    | now()            |                                                  |

**Unique:** `(product_id, client_id, tenant_id)`

---

#### `client_product_access`
Per-user access to a product within a client.

| Column     | Type    | Nullable | Default          | Notes                              |
| ---------- | ------- | -------- | ---------------- | ---------------------------------- |
| id         | uuid PK | no       | gen_random_uuid()|                                    |
| user_id    | uuid FK | no       | → `auth.users`   |                                    |
| client_id  | uuid FK | no       | → `clients`      |                                    |
| product_id | uuid FK | no       | → `products`     |                                    |
| tenant_id  | uuid    | no       |                  | Tenant in product schema           |
| role       | text    | no       | `member`         | `owner`, `admin`, `member`, `viewer` |
| created_at | timestamptz | yes  | now()            |                                    |
| updated_at | timestamptz | yes  | now()            |                                    |

**Unique:** `(user_id, client_id, product_id, tenant_id)`

---

#### `product_usage_stats`
Usage/analytics per product per tenant.

| Column       | Type        | Nullable | Default           | Notes |
| ------------ | ----------- | -------- | ----------------- | ----- |
| id           | uuid PK     | no       | gen_random_uuid() |       |
| product_id   | uuid FK     | no       | → `products`      |       |
| client_id    | uuid FK     | no       | → `clients`       |       |
| tenant_id    | uuid        | no       |                   |       |
| metric_name  | text        | no       |                   |       |
| metric_value | numeric     | no       | 0                 |       |
| recorded_at  | timestamptz | no       | now()             |       |
| metadata     | jsonb       | yes      | `{}`              |       |

---

### Views

| View                    | Purpose                                            |
| ----------------------- | -------------------------------------------------- |
| `v_client_overview`     | Clients + owner + product count + user count       |
| `v_product_overview`    | Products + client/user/subscription counts         |
| `v_subscription_summary`| Product ↔ client subscription listing              |
| `v_user_access_overview`| Global users + product access details              |
| `v_recent_activity`     | Recent audit logs (from `sms_gateway.audit_logs`)  |

---

### Helper Functions

| Function                        | Purpose                                                       |
| ------------------------------- | ------------------------------------------------------------- |
| `create_client(…)`              | Create client + mark owner in `global_users`                  |
| `subscribe_client_to_product(…)`| Create subscription + tenant row in product schema            |
| `add_user_to_client_product(…)` | Grant user access, create profile in product schema           |
| `track_product_usage(…)`        | Insert usage stat                                             |
| `log_usage(…)`                  | Convenience wrapper                                           |
| `get_dashboard_stats()`         | Aggregate stats for admin dashboard                           |
| `is_admin(uuid)`                | Check if user is admin/super_admin                            |
| `is_super_admin(uuid)`          | Check if user is super_admin (in public.profiles if exists)   |
| `promote_to_super_admin(email)` | Promote any user to super_admin                               |
| `trigger_set_timestamp()`       | Generic `updated_at` trigger                                  |

---

## inventorymaster schema

### Tables

#### `tenants`
| Column                    | Type        | Default           |
| ------------------------- | ----------- | ----------------- |
| id                        | uuid PK     | gen_random_uuid() |
| name                      | text        |                   |
| slug                      | text        | UNIQUE            |
| client_id                 | uuid FK     | → `public.clients`|
| metadata                  | jsonb       | `{}`              |
| public_storefront         | boolean     | true              |
| show_products_to_customers| boolean     | true              |
| created_at / updated_at   | timestamptz |                   |

#### `profiles`
| Column     | Type        | Notes                                  |
| ---------- | ----------- | -------------------------------------- |
| id         | uuid PK     | → `auth.users`                         |
| email      | text        |                                        |
| name       | text        |                                        |
| role       | text        | `user`, `admin`, `staff`, `super_admin`|
| tenant_id  | uuid FK     | → `tenants`                            |
| language   | text        | default `en`                           |
| created_at / updated_at | timestamptz |                        |

#### `inventories`
| Column               | Type    | Notes                                 |
| -------------------- | ------- | ------------------------------------- |
| id                   | uuid PK |                                       |
| tenant_id            | uuid FK | → `tenants`                           |
| name                 | text    |                                       |
| sku                  | text    | UNIQUE per tenant                     |
| category             | text    |                                       |
| brand                | text    |                                       |
| description          | text    |                                       |
| image_url            | text    |                                       |
| quantity             | int     | default 0                             |
| buying_price         | numeric |                                       |
| selling_price        | numeric |                                       |
| visible_to_customers | boolean | default true                          |
| metadata             | jsonb   | `{}`                                  |
| created_at / updated_at | timestamptz |                               |

#### `sales`
| Column           | Type        | Notes                  |
| ---------------- | ----------- | ---------------------- |
| id               | uuid PK     |                        |
| tenant_id        | uuid FK     | → `tenants`            |
| product_id       | uuid FK     | → `inventories`        |
| product_name     | text        |                        |
| quantity         | int         |                        |
| unit_price       | numeric     |                        |
| total_amount     | numeric     |                        |
| customer_name    | text        |                        |
| customer_phone   | text        |                        |
| receipt_number   | text        |                        |
| business_name    | text        |                        |
| business_address | text        |                        |
| business_phone   | numeric     |                        |
| business_tin     | numeric     |                        |
| date             | timestamptz | default now()          |
| metadata         | jsonb       | `{}`                   |
| created_at / updated_at | timestamptz |                  |

---

## smartmenu schema

Placeholder for restaurant/digital menu product.

| Table     | Columns                                     |
| --------- | ------------------------------------------- |
| tenants   | id, name, slug, client_id, metadata, timestamps |
| profiles  | id, email, name, role, tenant_id, timestamps    |

(No additional tables yet.)

---

## sms_gateway schema

Full-featured SMS bulk API product.

### Core Tables

| Table             | Purpose                                        |
| ----------------- | ---------------------------------------------- |
| `tenants`         | SMS service tenants (linked to `public.clients`) |
| `tenant_members`  | Users belonging to a tenant (role: owner/admin/member) |
| `users`           | Legacy user mirror (id → `auth.users`)         |
| `tenant_settings` | Per-tenant SMS settings (quotas, channels, webhooks) |
| `user_settings`   | Per-user preferences (theme, notifications)    |

### SMS Tables

| Table           | Purpose                                  |
| --------------- | ---------------------------------------- |
| `sms_requests`  | Queued SMS messages (API + UI)           |
| `sms_logs`      | Historical SMS delivery logs             |
| `contacts`      | User's contact book                      |
| `groups`        | Contact groups                           |
| `group_members` | N:M between groups ↔ contacts            |

### API Tables

| Table            | Purpose                        |
| ---------------- | ------------------------------ |
| `api_keys`       | Hashed API keys per user       |
| `api_rate_limits`| Rolling window rate limit data |

### Other

| Table              | Purpose                         |
| ------------------ | ------------------------------- |
| `settings`         | Legacy user key/value settings  |
| `settings_sync_log`| Sync audit between local/remote |
| `audit_logs`       | Action audit trail              |

---

### sms_gateway Functions

| Function                           | Purpose                                      |
| ---------------------------------- | -------------------------------------------- |
| `validate_api_key(key)`            | Hash & lookup key, return user/tenant/valid  |
| `submit_sms_request(…)`            | Single SMS via API                           |
| `submit_bulk_sms_request(…)`       | Bulk SMS via API (max 1000)                  |
| `get_sms_request_status(key, id)`  | Check delivery status                        |
| `get_tenant_settings(tenant_id)`   | Fetch tenant settings                        |
| `get_user_settings(…)`             | Fetch user settings                          |
| `update_user_settings(…)`          | Upsert user settings                         |
| `log_settings_sync(…)`             | Log settings sync event                      |
| `complete_settings_sync(…)`        | Mark sync complete                           |

---

## Row Level Security Summary

All tables have **RLS enabled**. Key patterns:

| Schema            | Pattern                                                                 |
| ----------------- | ----------------------------------------------------------------------- |
| `public`          | Admins/super_admins can manage; users see own records via `global_users` |
| `inventorymaster` | Tenant-scoped via `client_product_access` join; profiles.tenant_id subquery |
| `sms_gateway`     | Tenant-scoped via `tenant_members`; API keys scoped to user_id          |
| `storage`         | Bucket `product-images` open; others authenticated insert               |

---

## Storage Buckets

| Bucket          | Access                              |
| --------------- | ----------------------------------- |
| `product-images`| Public read; authenticated write/delete (owner) |

---

## Auth Hooks & Triggers

| Event                     | Action                                            |
| ------------------------- | ------------------------------------------------- |
| `auth.users INSERT`       | `create_global_user_on_signup()` → inserts `global_users` row |
| `sms_gateway.tenant_settings UPDATE` | `update_tenant_settings_updated_at()` |
| `sms_gateway.user_settings UPDATE`   | `update_user_settings_updated_at()`   |

---

## Quick Reference – Common Queries

```sql
-- Get all products a user can access
SELECT p.name, cpa.role, cpa.tenant_id
FROM public.client_product_access cpa
JOIN public.products p ON cpa.product_id = p.id
WHERE cpa.user_id = auth.uid();

-- Dashboard stats
SELECT * FROM public.get_dashboard_stats();

-- Submit SMS via API (server-side / service_role)
SELECT public.submit_sms_request(
  'api_key_here',
  '+255700000000',
  'Hello World!'
);
```

---

## Migration History

| Version            | Description             |
| ------------------ | ----------------------- |
| 20260106231100     | Initial remote schema   |
| 20260114090750     | Full schema sync        |

---

## Notes

- **Database version:** PostgreSQL 17
- **Pooler:** Disabled locally; uses `aws-0-eu-central-1.pooler.supabase.com` remotely
- **Extensions:** `pgcrypto`, `extensions.digest` for API key hashing
