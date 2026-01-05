-- Add comprehensive RLS policies for admin operations on all tables

-- ============= CLIENTS TABLE =============
-- Allow admins to insert clients
CREATE POLICY "Admins can create clients" ON "public"."clients" FOR INSERT 
TO "authenticated" 
WITH CHECK ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)));

-- Allow admins to update clients
CREATE POLICY "Admins can update clients" ON "public"."clients" FOR UPDATE 
TO "authenticated" 
USING ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)))
WITH CHECK ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)));

-- Allow admins to delete clients
CREATE POLICY "Admins can delete clients" ON "public"."clients" FOR DELETE 
TO "authenticated" 
USING ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)));

-- ============= GLOBAL_USERS TABLE =============
-- Allow admins to insert users
CREATE POLICY "Admins can create users" ON "public"."global_users" FOR INSERT 
TO "authenticated" 
WITH CHECK ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)));

-- Allow admins to update users
CREATE POLICY "Admins can update users" ON "public"."global_users" FOR UPDATE 
TO "authenticated" 
USING ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)))
WITH CHECK ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)));

-- Allow admins to delete users
CREATE POLICY "Admins can delete users" ON "public"."global_users" FOR DELETE 
TO "authenticated" 
USING ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)));

-- ============= PRODUCT_SUBSCRIPTIONS TABLE =============
-- Allow admins to insert subscriptions
CREATE POLICY "Admins can create subscriptions" ON "public"."product_subscriptions" FOR INSERT 
TO "authenticated" 
WITH CHECK ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)));

-- Allow admins to update subscriptions
CREATE POLICY "Admins can update subscriptions" ON "public"."product_subscriptions" FOR UPDATE 
TO "authenticated" 
USING ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)))
WITH CHECK ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)));

-- Allow admins to delete subscriptions
CREATE POLICY "Admins can delete subscriptions" ON "public"."product_subscriptions" FOR DELETE 
TO "authenticated" 
USING ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)));

-- ============= CLIENT_PRODUCT_ACCESS TABLE =============
-- Allow admins to manage access
CREATE POLICY "Admins can manage access" ON "public"."client_product_access" FOR UPDATE 
TO "authenticated" 
USING ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)))
WITH CHECK ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)));

-- Allow admins to delete access
CREATE POLICY "Admins can delete access" ON "public"."client_product_access" FOR DELETE 
TO "authenticated" 
USING ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)));
