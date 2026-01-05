-- Add RLS policies for products table to allow admin operations

-- Allow super admins to insert products
CREATE POLICY "Admins can create products" ON "public"."products" FOR INSERT 
TO "authenticated" 
WITH CHECK ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)));

-- Allow admins to update products
CREATE POLICY "Admins can update products" ON "public"."products" FOR UPDATE 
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

-- Allow admins to delete products
CREATE POLICY "Admins can delete products" ON "public"."products" FOR DELETE 
TO "authenticated" 
USING ((EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)));

-- Update the SELECT policy to include all authenticated users
-- Drop the old one first
DROP POLICY IF EXISTS "Anyone can view active products" ON "public"."products";

-- Create new SELECT policy - admins can see all, others see active
CREATE POLICY "View products" ON "public"."products" FOR SELECT 
TO "authenticated", "anon"
USING (("is_active" = true OR EXISTS (
  SELECT 1 FROM "public"."global_users" 
  WHERE "global_users"."id" = auth.uid() 
  AND "global_users"."role" IN ('admin', 'super_admin')
)));
