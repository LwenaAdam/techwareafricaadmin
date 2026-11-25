# 🗄️ TechWare Africa – Supabase Database Documentation

Comprehensive database documentation for the **TechWare Africa Admin** platform – a multi-product SaaS with centralized control plane and isolated product schemas.

> **Last Updated:** 2026-02-08  
> **Project Ref:** `kzjgdeqfmxkmpmadtbpb`  
> **Region:** EU Central 1 (AWS)  
> **Database Version:** PostgreSQL 17

---

## 🚀 Quick Start: Local Development

### Running Against Local Supabase

```bash
# Start Supabase
supabase start

# Access Studio (GUI)
# Open: http://127.0.0.1:54323
```

**Local endpoints:**
- **API**: `http://127.0.0.1:54321`
- **Studio**: `http://127.0.0.1:54323`
- **Database**: `postgresql://postgres:postgres@127.0.0.1:54322/postgres`
- **Anon Key**: `sb_publishable_ACJWlzQHlZjBrEguHvfOxg_3BJgxAaH`

### Run Flutter App with Local Supabase

```bash
# Web (Chrome)
flutter run -d chrome \
  --dart-define=SUPABASE_URL=http://127.0.0.1:54321 \
  --dart-define=SUPABASE_ANON_KEY=sb_publishable_ACJWlzQHlZjBrEguHvfOxg_3BJgxAaH

# Android (find IP: ip addr show | grep inet)
flutter run -d <device-id> \
  --dart-define=SUPABASE_URL=http://192.168.1.10:54321 \
  --dart-define=SUPABASE_ANON_KEY=sb_publishable_ACJWlzQHlZjBrEguHvfOxg_3BJgxAaH
```

---

## 📊 Architecture Overview

TechWare Africa uses a **multi-tenant, multi-product SaaS architecture** with PostgreSQL schemas for complete data isolation and security.

```
┌──────────────────────────────────────────────────────────────────┐
│                    SUPABASE DATABASE                             │
├──────────────────────────────────────────────────────────────────┤
│  auth.*              │ Supabase built-in authentication           │
├──────────────────────┼──────────────────────────────────────────┤
│  public.*            │ Control plane (clients, products, access) │
├──────────────────────┼──────────────────────────────────────────┤
│  inventorymaster.*   │ Inventory & POS product                   │
├──────────────────────┼──────────────────────────────────────────┤
│  smartmenu.*         │ Restaurant / Digital menu product         │
├──────────────────────┼──────────────────────────────────────────┤
│  sms_gateway.*       │ Bulk SMS API gateway product              │
└──────────────────────┴──────────────────────────────────────────┘
```

### Design Principles
- **Isolation**: Each product in separate schema with own tenants
- **Multi-Tenant**: Tenant-scoped data via `tenant_id` + RLS
- **Scalability**: Central control plane + product-specific data
- **Security**: RLS on all tables; API keys for SMS gateway
- **Auditability**: Audit logs for critical operations

---

## 🔑 Connection Details

| Property | Value |
|----------|-------|
| **Project URL** | `https://kzjgdeqfmxkmpmadtbpb.supabase.co` |
| **Project Ref** | `kzjgdeqfmxkmpmadtbpb` |
| **Database Version** | PostgreSQL 17 |
| **Region** | EU Central 1 (Frankfurt) |

---

## 📁 Schema Structure

### `auth` Schema (Supabase Built-in)
Managed by Supabase – handles user authentication.

| Table | Description |
|-------|-------------|
| `auth.users` | User accounts (email, password, metadata) |

---

### `public` Schema (Control Plane)
Central hub for multi-tenant access control and product management.

| Table | Description |
|-------|-------------|
| `products` | SaaS product catalog (inventorymaster, smartmenu, sms_gateway) |
| `clients` | Organizations/companies |
| `global_users` | All users across all products |
| `product_subscriptions` | Client → Product relationships with plan type |
| `client_product_access` | User → Product access with role/tenant |
| `product_usage_stats` | Usage analytics per product |

**Key Functions:**
- `create_client(...)` – create new organization
- `subscribe_client_to_product(...)` – subscribe client to product
- `add_user_to_client_product(...)` – grant user access
- `get_dashboard_stats()` – admin dashboard metrics

---

### `inventorymaster` Schema
Inventory management and POS system.

| Table | Description |
|-------|-------------|
| `tenants` | Inventory tenant per client subscription |
| `profiles` | User profiles scoped to tenant (linked to auth.users) |
| `users` | User records with contact info and role |
| `inventories` | Products in inventory with SKU, pricing, images |
| `sales` | Sales transactions (POS records) |

**Key Features:**
- SKU-based product tracking
- Customer purchase history
- Receipt generation
- Product visibility control (customer-facing)

---

### `smartmenu` Schema
Restaurant and digital menu management (placeholder for future expansion).

| Table | Description |
|-------|-------------|
| `tenants` | Smart menu tenant per client |
| `profiles` | User profiles scoped to tenant |

---

### `sms_gateway` Schema
Bulk SMS API and messaging platform.

| Table | Description |
|-------|-------------|
| `tenants` | SMS service tenant |
| `tenant_members` | Users in tenant (owner/admin/member) |
| `tenant_settings` | Tenant-wide SMS config (quotas, channels, plan) |
| `users` | User profiles (link to auth.users) |
| `user_settings` | Per-user SMS preferences (channel, theme, notifications) |
| `api_keys` | API key management with rate limiting |
| `api_rate_limits` | Rolling window rate limit tracking |
| `sms_requests` | Queued SMS messages (status: pending/processing/sent/failed) |
| `sms_logs` | SMS delivery history |
| `contacts` | Phone contact book |
| `groups` | Contact groups |
| `group_members` | N:M between groups ↔ contacts |
| `settings_sync_log` | Settings backup/sync audit trail |
| `audit_logs` | Action audit trail |

**Key Features:**
- API key authentication with hash verification
- Rate limiting (100 req/min per key, configurable quotas)
- Scheduled SMS support
- Bulk SMS (up to 1000 per request)
- Settings backup/restore across devices
- Multi-channel support (thisPhone, quickSMS)

---

## 📋 All Tables Reference

### public.products
```sql
CREATE TABLE public.products (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  schema_name TEXT NOT NULL UNIQUE,
  description TEXT,
  is_active BOOLEAN DEFAULT true,
  metadata JSONB DEFAULT '{}',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
```

### public.clients
```sql
CREATE TABLE public.clients (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  slug TEXT NOT NULL UNIQUE,
  email TEXT,
  phone TEXT,
  address TEXT,
  country TEXT,
  owner_id UUID NOT NULL REFERENCES auth.users(id),
  is_active BOOLEAN DEFAULT true,
  metadata JSONB DEFAULT '{}',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
```

### public.global_users
```sql
CREATE TABLE public.global_users (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email TEXT NOT NULL UNIQUE,
  name TEXT,
  client_id UUID REFERENCES public.clients(id) ON DELETE SET NULL,
  role TEXT DEFAULT 'user', -- user, admin, staff, super_admin
  is_client_owner BOOLEAN DEFAULT false,
  metadata JSONB DEFAULT '{}',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
```

### public.product_subscriptions
```sql
CREATE TABLE public.product_subscriptions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  product_id UUID NOT NULL REFERENCES public.products(id),
  client_id UUID NOT NULL REFERENCES public.clients(id),
  tenant_id UUID NOT NULL,
  status TEXT DEFAULT 'active', -- active, suspended, cancelled, expired, trial
  plan_type TEXT DEFAULT 'free', -- free, basic, pro, enterprise
  started_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  expires_at TIMESTAMP WITH TIME ZONE,
  metadata JSONB DEFAULT '{}',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  UNIQUE(product_id, client_id, tenant_id)
);
```

### public.client_product_access
```sql
CREATE TABLE public.client_product_access (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id),
  client_id UUID NOT NULL REFERENCES public.clients(id),
  product_id UUID NOT NULL REFERENCES public.products(id),
  tenant_id UUID NOT NULL,
  role TEXT DEFAULT 'member', -- owner, admin, member, viewer
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  UNIQUE(user_id, client_id, product_id, tenant_id)
);
```

---

## 📋 inventorymaster Tables

### inventorymaster.tenants
```sql
CREATE TABLE inventorymaster.tenants (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  slug TEXT NOT NULL UNIQUE,
  client_id UUID NOT NULL REFERENCES public.clients(id),
  metadata JSONB DEFAULT '{}',
  public_storefront BOOLEAN DEFAULT true,
  show_products_to_customers BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
```

### inventorymaster.profiles
```sql
CREATE TABLE inventorymaster.profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email TEXT,
  name TEXT,
  role TEXT DEFAULT 'user', -- user, admin, staff, super_admin
  tenant_id UUID REFERENCES inventorymaster.tenants(id) ON DELETE CASCADE,
  language TEXT DEFAULT 'en',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
```

### inventorymaster.users
```sql
CREATE TABLE inventorymaster.users (
  id UUID PRIMARY KEY,
  email TEXT,
  full_name TEXT,
  phone TEXT,
  role TEXT DEFAULT 'user',
  metadata JSONB DEFAULT '{}',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
```

### inventorymaster.inventories
```sql
CREATE TABLE inventorymaster.inventories (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id UUID NOT NULL REFERENCES inventorymaster.tenants(id),
  name TEXT NOT NULL,
  sku TEXT,
  category TEXT NOT NULL,
  brand TEXT,
  description TEXT,
  image_url TEXT,
  quantity INTEGER DEFAULT 0,
  buying_price NUMERIC NOT NULL,
  selling_price NUMERIC,
  visible_to_customers BOOLEAN DEFAULT true,
  metadata JSONB DEFAULT '{}',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  UNIQUE(sku, tenant_id)
);
```

### inventorymaster.sales
```sql
CREATE TABLE inventorymaster.sales (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id UUID NOT NULL REFERENCES inventorymaster.tenants(id),
  product_id UUID NOT NULL REFERENCES inventorymaster.inventories(id),
  product_name TEXT NOT NULL,
  quantity INTEGER NOT NULL,
  unit_price NUMERIC NOT NULL,
  total_amount NUMERIC NOT NULL,
  customer_name TEXT NOT NULL,
  customer_phone TEXT NOT NULL,
  receipt_number TEXT,
  business_name TEXT,
  business_address TEXT,
  business_phone NUMERIC,
  business_tin NUMERIC,
  date TIMESTAMP WITH TIME ZONE DEFAULT now(),
  metadata JSONB DEFAULT '{}',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
```

---

## 📋 sms_gateway Tables

### sms_gateway.tenants
```sql
CREATE TABLE sms_gateway.tenants (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  slug TEXT NOT NULL UNIQUE,
  status TEXT DEFAULT 'active', -- active, inactive, suspended
  client_id UUID REFERENCES public.clients(id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);
```

### sms_gateway.tenant_members
```sql
CREATE TABLE sms_gateway.tenant_members (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id UUID NOT NULL REFERENCES sms_gateway.tenants(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  role TEXT DEFAULT 'member', -- owner, admin, member
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  UNIQUE(tenant_id, user_id)
);
```

### sms_gateway.tenant_settings
```sql
CREATE TABLE sms_gateway.tenant_settings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id UUID NOT NULL UNIQUE REFERENCES sms_gateway.tenants(id) ON DELETE CASCADE,
  default_sms_channel TEXT DEFAULT 'thisPhone', -- thisPhone, quickSMS
  default_sms_sender_id TEXT,
  daily_sms_quota INTEGER DEFAULT 10000,
  monthly_sms_quota INTEGER DEFAULT 100000,
  enable_bulk_sms BOOLEAN DEFAULT true,
  enable_scheduled_sms BOOLEAN DEFAULT true,
  enable_sms_groups BOOLEAN DEFAULT true,
  enable_api_access BOOLEAN DEFAULT true,
  api_webhook_url TEXT,
  api_webhook_secret TEXT,
  plan_type TEXT DEFAULT 'basic', -- basic, pro, enterprise
  sms_cost_per_unit NUMERIC(10,4) DEFAULT 0.05,
  advanced_settings JSONB DEFAULT '{}',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  synced_at TIMESTAMP WITH TIME ZONE,
  created_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
  updated_by UUID REFERENCES auth.users(id) ON DELETE SET NULL
);
```

### sms_gateway.users
```sql
CREATE TABLE sms_gateway.users (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email VARCHAR(255) NOT NULL,
  name VARCHAR(255),
  phone_number VARCHAR(20),
  role VARCHAR(50) DEFAULT 'user',
  tenant_id UUID,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

### sms_gateway.user_settings
```sql
CREATE TABLE sms_gateway.user_settings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  tenant_id UUID NOT NULL REFERENCES sms_gateway.tenants(id) ON DELETE CASCADE,
  sms_channel TEXT DEFAULT 'thisPhone', -- thisPhone, quickSMS
  api_queue_auto_start BOOLEAN DEFAULT false,
  theme_mode TEXT DEFAULT 'light', -- light, dark, system
  language TEXT DEFAULT 'en',
  notification_on_sms_sent BOOLEAN DEFAULT true,
  notification_on_sms_failed BOOLEAN DEFAULT true,
  notification_on_quota_warning BOOLEAN DEFAULT true,
  additional_settings JSONB DEFAULT '{}',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  synced_at TIMESTAMP WITH TIME ZONE,
  UNIQUE(user_id, tenant_id)
);
```

### sms_gateway.api_keys
```sql
CREATE TABLE sms_gateway.api_keys (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES sms_gateway.users(id) ON DELETE CASCADE,
  tenant_id UUID NOT NULL,
  name VARCHAR(255) NOT NULL,
  key_hash VARCHAR(255) NOT NULL UNIQUE, -- SHA256 of actual key
  active BOOLEAN DEFAULT true,
  last_used TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

### sms_gateway.sms_requests
```sql
CREATE TABLE sms_gateway.sms_requests (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  tenant_id UUID NOT NULL,
  api_key_id UUID REFERENCES sms_gateway.api_keys(id) ON DELETE CASCADE,
  phone_number VARCHAR(20) NOT NULL,
  message TEXT NOT NULL,
  status VARCHAR(20) DEFAULT 'pending', -- pending, processing, sent, failed, cancelled
  priority INTEGER DEFAULT 0,
  scheduled_at TIMESTAMP WITH TIME ZONE,
  processed_at TIMESTAMP WITH TIME ZONE,
  error_message TEXT,
  external_id VARCHAR(255),
  source VARCHAR(50) DEFAULT 'api', -- api, ui
  metadata JSONB DEFAULT '{}',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  created_by UUID REFERENCES auth.users(id)
);
```

### sms_gateway.sms_logs
```sql
CREATE TABLE sms_gateway.sms_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES sms_gateway.users(id) ON DELETE CASCADE,
  tenant_id UUID NOT NULL,
  contact_id UUID REFERENCES sms_gateway.contacts(id) ON DELETE SET NULL,
  phone_number VARCHAR(20) NOT NULL,
  message TEXT NOT NULL,
  status VARCHAR(50) DEFAULT 'pending',
  sent_at TIMESTAMP WITH TIME ZONE,
  error_message TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
```

### sms_gateway.contacts
```sql
CREATE TABLE sms_gateway.contacts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES sms_gateway.users(id) ON DELETE CASCADE,
  tenant_id UUID NOT NULL,
  name VARCHAR(255) NOT NULL,
  phone_number VARCHAR(20) NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
```

### sms_gateway.groups
```sql
CREATE TABLE sms_gateway.groups (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES sms_gateway.users(id) ON DELETE CASCADE,
  tenant_id UUID NOT NULL,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
```

### sms_gateway.group_members
```sql
CREATE TABLE sms_gateway.group_members (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  group_id UUID NOT NULL REFERENCES sms_gateway.groups(id) ON DELETE CASCADE,
  contact_id UUID NOT NULL REFERENCES sms_gateway.contacts(id) ON DELETE CASCADE,
  tenant_id UUID NOT NULL,
  added_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(group_id, contact_id)
);
```

### sms_gateway.api_rate_limits
```sql
CREATE TABLE sms_gateway.api_rate_limits (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  api_key_id UUID NOT NULL REFERENCES sms_gateway.api_keys(id) ON DELETE CASCADE,
  window_start TIMESTAMP WITH TIME ZONE NOT NULL,
  request_count INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(api_key_id, window_start)
);
```

### sms_gateway.audit_logs
```sql
CREATE TABLE sms_gateway.audit_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES sms_gateway.users(id) ON DELETE CASCADE,
  tenant_id UUID NOT NULL,
  action VARCHAR(100) NOT NULL,
  table_name VARCHAR(100),
  record_id UUID,
  old_values JSONB,
  new_values JSONB,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
```

### sms_gateway.settings_sync_log
```sql
CREATE TABLE sms_gateway.settings_sync_log (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  tenant_id UUID NOT NULL REFERENCES sms_gateway.tenants(id) ON DELETE CASCADE,
  sync_type TEXT NOT NULL, -- user_settings, tenant_settings, both
  direction TEXT NOT NULL, -- local_to_remote, remote_to_local, bidirectional
  status TEXT DEFAULT 'pending', -- pending, success, failed, partial
  error_message TEXT,
  settings_count INTEGER DEFAULT 0,
  synced_fields TEXT[],
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  completed_at TIMESTAMP WITH TIME ZONE
);
```

---

## 🔐 Row Level Security (RLS)

All tables have RLS enabled with policies enforcing:

1. **User Ownership** – Users can only access their own data
2. **Tenant Isolation** – Data filtered by `tenant_id`
3. **Product Access** – Verified via `client_product_access` (public schema)
4. **Role-Based** – Admin/member roles control write access

### RLS Pattern Examples

**Product Scoped (inventorymaster)**
```sql
-- Users can view inventories in their tenant
CREATE POLICY "Users can access inventories in their tenant"
  ON inventorymaster.inventories FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM public.client_product_access cpa
      JOIN public.products p ON cpa.product_id = p.id
      WHERE cpa.user_id = auth.uid()
      AND p.schema_name = 'inventorymaster'
      AND cpa.tenant_id = inventories.tenant_id
    )
  );
```

**Tenant Scoped (sms_gateway)**
```sql
-- Users can view their tenant's SMS requests
CREATE POLICY "Users can view own tenant sms_requests"
  ON sms_gateway.sms_requests FOR SELECT
  USING (
    tenant_id IN (
      SELECT tm.tenant_id FROM sms_gateway.tenant_members tm
      WHERE tm.user_id = auth.uid()
    )
  );
```

---

## 🔄 Multi-Product Flow

### Admin Dashboard Authentication
```
1. User logs in → Supabase Auth confirms login
   ↓
2. Load public.global_users → Get user role (admin/user)
   ↓
3. Load public.clients → Get organizations user owns/manages
   ↓
4. Load public.product_subscriptions → See all products client subscribed to
   ↓
5. If admin → Can access all products across all clients
   If user → See only products they have access to
```

### Product Tenant Access Pattern

When user accesses a product (e.g., inventorymaster):

```
1. Verify user has public.client_product_access record
   → product_id = inventorymaster
   → user has role (owner/admin/member/viewer)
   ↓
2. Get tenant_id from client_product_access
   ↓
3. All queries filter by tenant_id
   ↓
4. RLS enforces: only data for that tenant visible
```

**Query Example (inventorymaster):**
```dart
// Get user's inventory access
final access = await supabase
  .from('public.client_product_access')
  .select('tenant_id, role')
  .eq('user_id', userId)
  .eq('product_id', inventoryProductId)
  .single();

// Now fetch inventory for that tenant
final items = await supabase
  .from('inventorymaster.inventories')
  .select()
  .eq('tenant_id', access['tenant_id']); // RLS automatically applied
```

---

## 🔑 Authentication & Authorization

### Key Concepts

| Term | Description |
|------|-------------|
| **User (auth.users)** | Supabase Auth account |
| **Global User** | Entry in public.global_users (role: user/admin/staff/super_admin) |
| **Client** | Organization (e.g., company, restaurant chain) |
| **Product** | SaaS offering (inventorymaster, smartmenu, sms_gateway) |
| **Tenant** | Product instance per client (e.g., "Restaurant A's Inventory") |
| **Access** | User→Product via client_product_access (with role + tenant_id) |

### Permission Model

1. **Organization Level** - Client owner grants users to client
2. **Product Level** - User has role in product (owner/admin/member/viewer)
3. **Tenant Level** - User accesses specific tenant of product (via tenant_id)

**Example:** User "Alice" has:
- Role: `member` in inventorymaster product
- Tenant: `tenant-uuid-1` (Restaurant A's inventory)
- Can see/edit only Restaurant A's inventory, not other restaurants

---

## 📊 Helper Functions (public schema)

### Client Management
```sql
-- Create organization and set owner
SELECT public.create_client(
  p_owner_id := 'uuid-user',
  p_client_name := 'My Restaurant',
  p_client_slug := 'my-restaurant',
  p_client_email := 'admin@restaurant.com'
);
```

### Product Subscription
```sql
-- Subscribe client to product
SELECT public.subscribe_client_to_product(
  p_client_id := 'uuid-client',
  p_product_schema := 'inventorymaster',
  p_tenant_name := 'Main Branch Inventory',
  p_tenant_slug := 'main-inventory',
  p_plan_type := 'pro'
);
```

### User Access
```sql
-- Grant user access to product
SELECT public.add_user_to_client_product(
  p_user_id := 'uuid-user',
  p_client_id := 'uuid-client',
  p_product_schema := 'inventorymaster',
  p_tenant_id := 'uuid-tenant',
  p_role := 'admin'
);
```

### Analytics
```sql
-- Dashboard statistics
SELECT * FROM public.get_dashboard_stats();
-- Returns: total_products, active_products, total_clients, 
--          total_users, subscriptions, new clients/users this month
```

---

## 🛠️ Supabase CLI Commands

### Link to Remote
```bash
supabase link --project-ref kzjgdeqfmxkmpmadtbpb
```

### View Local Database
```bash
supabase status
```

### Pull Remote Schema
```bash
supabase db pull
# Creates new migration file with remote schema changes
```

### Push Migrations to Remote
```bash
supabase db push
# Applies all local migrations to remote
```

### Create New Migration
```bash
supabase migration new add_column_to_users
# Creates: supabase/migrations/YYYYMMDDHHMMSS_add_column_to_users.sql
```

### List Migrations
```bash
supabase migration list
# Shows: Local | Remote | Time (UTC)
```

### Repair Migration History (if out of sync)
```bash
supabase migration repair --status applied 20260114090750
# Marks migration as applied in remote without running
```

---

## 📁 Migration Files

Located in `supabase/migrations/`:

| File | Description | Date |
|------|-------------|------|
| 20260106231100_remote_schema.sql | Initial schema with sms_gateway schema | 2026-01-06 |
| 20260114090750_remote_schema.sql | Full multi-product schema dump | 2026-01-14 |
| 20260114160000_fix_profiles_rls.sql | RLS policy fixes for profiles | 2026-01-14 |
| 20260114170000_fix_schema_permissions.sql | Schema permission fixes | 2026-01-14 |

---

## ⚠️ Important Notes

### Schema Prefix Required
```dart
// ✅ Correct
.from('inventorymaster.inventories')
.from('sms_gateway.sms_requests')

// ❌ Wrong
.from('inventories')
.from('sms_requests')
```

### Always Include tenant_id
```dart
// ✅ Correct
.eq('tenant_id', tenantId)
.eq('user_id', userId)

// Better: RLS automatically enforces this
```

### Exposed Schemas
In Supabase Dashboard → Settings → API:
- ✅ `public` (default)
- ✅ `inventorymaster`
- ✅ `smartmenu`
- ✅ `sms_gateway`

### RLS Must Be Enabled (Production)
- All tables have RLS enabled by default
- Never disable RLS in production
- Local development can work without but production requires it

---

## 🔍 Verification Queries

### Check All Schemas Exist
```sql
SELECT schema_name FROM information_schema.schemata 
WHERE schema_name IN ('public', 'inventorymaster', 'smartmenu', 'sms_gateway')
ORDER BY schema_name;
```

### Check Tables Have tenant_id
```sql
SELECT table_schema, table_name, column_name 
FROM information_schema.columns 
WHERE column_name = 'tenant_id'
ORDER BY table_schema, table_name;
```

### Check RLS Enabled
```sql
SELECT schemaname, tablename, rowsecurity 
FROM pg_tables 
WHERE schemaname IN ('inventorymaster', 'smartmenu', 'sms_gateway')
ORDER BY schemaname, tablename;
```

### Count Tables per Schema
```sql
SELECT 
  table_schema,
  COUNT(*) as table_count
FROM information_schema.tables
WHERE table_schema IN ('public', 'inventorymaster', 'smartmenu', 'sms_gateway')
GROUP BY table_schema
ORDER BY table_schema;
```

### List All Public Functions
```sql
SELECT 
  routine_schema,
  routine_name,
  routine_type
FROM information_schema.routines
WHERE routine_schema = 'public'
ORDER BY routine_name;
```

---

## 🔗 Related Documentation

See [techwareafricasupabase.md](techwareafricasupabase.md) for:
- **Detailed schema definitions** with all columns, types, indexes
- **View definitions** (v_client_overview, v_product_overview, etc.)
- **RPC function specifications**
- **Trigger definitions**
- **Complete migration history**

---

## 📞 Troubleshooting

### RLS Policy Blocking Queries

**Error:** `new row violates row-level security policy`

**Solution:** Check that `tenant_id` in your query matches the RLS policy. Verify:
- User has entry in `client_product_access` with matching tenant_id
- Query includes `.eq('tenant_id', tenantId)`
- RLS policy isn't too restrictive

### Schema Not Exposed

**Error:** `relation "sms_gateway.sms_requests" does not exist`

**Solution:**
1. Go to Supabase Dashboard → Settings → API
2. Add schema to "Exposed schemas" list
3. Rebuild frontend to refresh introspection cache

### Migrations Out of Sync

**Error:** `remote database's migration history does not match local files`

**Solution:**
```bash
# Check status
supabase migration list

# Repair if needed
supabase migration repair --status applied YYYYMMDDHHMMSS

# Then pull/push
supabase db pull
supabase db push
```

### Connection Pooler Issues

**Note:** Connection pooler disabled locally; uses direct connection.

For remote production, connection pooler details:
- Hostname: `aws-0-eu-central-1.pooler.supabase.com`
- Port: `5432`
- Mode: Transaction pooling

---

## 💡 Best Practices

1. **Always query with tenant_id** – Ensure you get right data
2. **Use batch operations** – Reduce latency on multiple inserts
3. **Cache subscription data** – Don't re-fetch on every request
4. **Implement optimistic updates** – Better mobile experience
5. **Listen to realtime** – Use Supabase subscriptions for live updates
6. **Log sensitive operations** – Use audit tables for compliance
7. **Test RLS locally** – Verify policies before deploying

---

## 📊 Database Stats

- **Schemas:** 4 active (public, inventorymaster, smartmenu, sms_gateway)
- **Tables:** 30+ total
- **Functions:** 15+ helper functions
- **RLS Policies:** 50+
- **Triggers:** Auto-sync updated_at timestamps
- **Storage Buckets:** 1 (product-images)

---

## 🚀 Next Steps

1. **Link Supabase remote:** `supabase link --project-ref kzjgdeqfmxkmpmadtbpb`
2. **Pull schema:** `supabase db pull`
3. **Test locally:** `supabase start`
4. **Start developing** with Flutter/Dart against local instance
5. **Push changes** when ready: `supabase db push`
