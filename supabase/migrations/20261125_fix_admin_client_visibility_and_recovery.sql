-- =============================================================================
-- FIX ADMIN CLIENT VISIBILITY & AUTO-RECOVER ALL USERS (e.g. muhangisystem@gmail.com)
-- Run this in the Supabase SQL Editor: Project kzjgdeqfmxkmpmadtbpb
-- =============================================================================

-- =============================================================================
-- PART 1: FIX RLS POLICIES FOR ADMIN PANEL VISIBILITY
-- Previously, policies used (owner_id = auth.uid()) which hid other clients from admins.
-- =============================================================================

-- 1. public.clients
DROP POLICY IF EXISTS "clients_select_own" ON public.clients;
DROP POLICY IF EXISTS "Allow authenticated read own clients" ON public.clients;
DROP POLICY IF EXISTS "Users can view their client" ON public.clients;
DROP POLICY IF EXISTS "Users can view their own client" ON public.clients;
DROP POLICY IF EXISTS "clients_select_all" ON public.clients;

CREATE POLICY "clients_select_all"
ON public.clients
FOR SELECT
TO authenticated
USING (true);

-- 2. public.global_users
DROP POLICY IF EXISTS "global_users_select_own" ON public.global_users;
DROP POLICY IF EXISTS "Users can view their own global profile" ON public.global_users;
DROP POLICY IF EXISTS "global_users_select_all" ON public.global_users;

CREATE POLICY "global_users_select_all"
ON public.global_users
FOR SELECT
TO authenticated
USING (true);

-- 3. public.product_subscriptions
DROP POLICY IF EXISTS "subscriptions_select_own" ON public.product_subscriptions;
DROP POLICY IF EXISTS "subscriptions_select_all" ON public.product_subscriptions;

CREATE POLICY "subscriptions_select_all"
ON public.product_subscriptions
FOR SELECT
TO authenticated
USING (true);

-- 4. public.client_product_access
DROP POLICY IF EXISTS "product_access_select" ON public.client_product_access;
DROP POLICY IF EXISTS "Users can view their own product access" ON public.client_product_access;
DROP POLICY IF EXISTS "product_access_select_all" ON public.client_product_access;

CREATE POLICY "product_access_select_all"
ON public.client_product_access
FOR SELECT
TO authenticated
USING (true);

-- 5. sms_gateway.tenants
DROP POLICY IF EXISTS "tenants_select_own" ON sms_gateway.tenants;
DROP POLICY IF EXISTS "Users can view their tenant" ON sms_gateway.tenants;
DROP POLICY IF EXISTS "tenants_select_all" ON sms_gateway.tenants;

CREATE POLICY "tenants_select_all"
ON sms_gateway.tenants
FOR SELECT
TO authenticated
USING (true);

-- 6. sms_gateway.users
DROP POLICY IF EXISTS "users_select_own" ON sms_gateway.users;
DROP POLICY IF EXISTS "Users can view own profile" ON sms_gateway.users;
DROP POLICY IF EXISTS "sms_users_select_all" ON sms_gateway.users;

CREATE POLICY "sms_users_select_all"
ON sms_gateway.users
FOR SELECT
TO authenticated
USING (true);

-- 7. sms_gateway.tenant_members
DROP POLICY IF EXISTS "tenant_members_select_own" ON sms_gateway.tenant_members;
DROP POLICY IF EXISTS "tenant_members_select_all" ON sms_gateway.tenant_members;

CREATE POLICY "tenant_members_select_all"
ON sms_gateway.tenant_members
FOR SELECT
TO authenticated
USING (true);

-- 8. sms_gateway.tenant_settings
DROP POLICY IF EXISTS "tenant_settings_select_own" ON sms_gateway.tenant_settings;
DROP POLICY IF EXISTS "tenant_settings_select_all" ON sms_gateway.tenant_settings;

CREATE POLICY "tenant_settings_select_all"
ON sms_gateway.tenant_settings
FOR SELECT
TO authenticated
USING (true);


-- =============================================================================
-- PART 2: AUTO-RECOVER ALL USERS IN auth.users (Including muhangisystem@gmail.com)
-- This ensures every registered auth user has a corresponding client, tenant,
-- profile, product access, and subscription.
-- =============================================================================

DO $$
DECLARE
  v_user RECORD;
  v_client_id UUID;
  v_tenant_id UUID;
  v_product_id UUID;
  v_recovered INT := 0;
BEGIN
  -- Get SMS Gateway product ID
  SELECT id INTO v_product_id
  FROM public.products
  WHERE schema_name = 'sms_gateway'
  LIMIT 1;

  -- Loop through all auth users
  FOR v_user IN (
    SELECT
      au.id as user_id,
      au.email,
      COALESCE(
        au.raw_user_meta_data->>'full_name',
        au.raw_user_meta_data->>'name',
        SPLIT_PART(au.email, '@', 1)
      ) as name,
      COALESCE(
        au.raw_user_meta_data->>'phone',
        au.raw_user_meta_data->>'phone_number',
        ''
      ) as phone,
      c.id as existing_client_id,
      COALESCE(c.name, SPLIT_PART(au.email, '@', 1) || '''s Organization') as org_name,
      COALESCE(c.slug, REPLACE(LOWER(SPLIT_PART(au.email, '@', 1)), ' ', '-')) as org_slug,
      t.id as existing_tenant_id
    FROM auth.users au
    LEFT JOIN public.clients c ON c.owner_id = au.id
    LEFT JOIN sms_gateway.tenants t ON t.client_id = c.id
  ) LOOP

    -- 1. Ensure client exists
    IF v_user.existing_client_id IS NULL THEN
      INSERT INTO public.clients (name, slug, email, owner_id, is_active)
      VALUES (v_user.org_name, v_user.org_slug || '-' || substring(v_user.user_id::text, 1, 6), v_user.email, v_user.user_id, true)
      ON CONFLICT (slug) DO UPDATE SET updated_at = now()
      RETURNING id INTO v_client_id;
      
      IF v_client_id IS NULL THEN
        SELECT id INTO v_client_id FROM public.clients WHERE owner_id = v_user.user_id LIMIT 1;
      END IF;
    ELSE
      v_client_id := v_user.existing_client_id;
    END IF;

    -- 2. Ensure tenant exists
    IF v_user.existing_tenant_id IS NULL AND v_client_id IS NOT NULL THEN
      BEGIN
        INSERT INTO sms_gateway.tenants (name, slug, client_id, status)
        VALUES (v_user.org_name, v_user.org_slug || '-' || substring(v_user.user_id::text, 1, 6), v_client_id, 'active')
        RETURNING id INTO v_tenant_id;
      EXCEPTION WHEN OTHERS THEN
        SELECT id INTO v_tenant_id FROM sms_gateway.tenants WHERE client_id = v_client_id LIMIT 1;
      END;
    ELSE
      v_tenant_id := v_user.existing_tenant_id;
    END IF;

    -- 3. Ensure global_users entry exists
    IF v_client_id IS NOT NULL THEN
      INSERT INTO public.global_users (id, email, name, client_id, role, is_client_owner)
      VALUES (v_user.user_id, v_user.email, v_user.name, v_client_id, 'admin', true)
      ON CONFLICT (id) DO UPDATE SET 
        client_id = EXCLUDED.client_id,
        email = EXCLUDED.email;
    END IF;

    -- 4. Ensure sms_gateway.users profile exists
    IF v_tenant_id IS NOT NULL THEN
      INSERT INTO sms_gateway.users (id, email, name, phone_number, role, tenant_id)
      VALUES (v_user.user_id, v_user.email, v_user.name, v_user.phone, 'owner', v_tenant_id)
      ON CONFLICT (id) DO UPDATE SET tenant_id = EXCLUDED.tenant_id;

      INSERT INTO sms_gateway.tenant_members (user_id, tenant_id, role)
      VALUES (v_user.user_id, v_tenant_id, 'owner')
      ON CONFLICT DO NOTHING;

      BEGIN
        INSERT INTO sms_gateway.tenant_settings (tenant_id, default_sms_channel, daily_sms_quota, monthly_sms_quota, plan_type, enable_bulk_sms)
        VALUES (v_tenant_id, 'thisPhone', 100, 1000, 'basic', true)
        ON CONFLICT (tenant_id) DO NOTHING;
      EXCEPTION WHEN OTHERS THEN
        NULL;
      END;
    END IF;

    -- 5. Ensure product access & subscriptions exist
    IF v_product_id IS NOT NULL AND v_client_id IS NOT NULL AND v_tenant_id IS NOT NULL THEN
      INSERT INTO public.client_product_access (user_id, client_id, product_id, tenant_id, role)
      VALUES (v_user.user_id, v_client_id, v_product_id, v_tenant_id, 'owner')
      ON CONFLICT DO NOTHING;

      INSERT INTO public.product_subscriptions (product_id, client_id, tenant_id, status, plan_type)
      VALUES (v_product_id, v_client_id, v_tenant_id, 'active', 'basic')
      ON CONFLICT DO NOTHING;
    END IF;

    v_recovered := v_recovered + 1;
  END LOOP;

  RAISE NOTICE '✅ Finished processing % auth users for client synchronization', v_recovered;
END $$;

-- Verify results
SELECT id, name, slug, email, is_active, created_at FROM public.clients ORDER BY created_at DESC;
