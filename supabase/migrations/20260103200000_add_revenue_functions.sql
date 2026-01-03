-- Create function to calculate monthly revenue
CREATE OR REPLACE FUNCTION public.calculate_monthly_revenue()
RETURNS NUMERIC AS $$
DECLARE
  v_revenue NUMERIC := 0;
BEGIN
  -- For now, return 0 until transaction table is set up
  -- This will be updated once subscription/billing data exists
  RETURN COALESCE(v_revenue, 0);
END;
$$ LANGUAGE plpgsql STABLE;

-- Create function to get dashboard stats
CREATE OR REPLACE FUNCTION public.get_dashboard_stats()
RETURNS TABLE (
  total_products BIGINT,
  active_products BIGINT,
  total_clients BIGINT,
  active_clients BIGINT,
  total_users BIGINT,
  total_subscriptions BIGINT,
  active_subscriptions BIGINT,
  new_clients_month BIGINT,
  new_users_month BIGINT
) AS $$
DECLARE
  v_month_start TIMESTAMP WITH TIME ZONE;
BEGIN
  v_month_start := DATE_TRUNC('month', NOW());

  RETURN QUERY
  SELECT
    (SELECT COUNT(*) FROM public.products) as total_products,
    (SELECT COUNT(*) FROM public.products WHERE is_active = true) as active_products,
    (SELECT COUNT(*) FROM public.clients) as total_clients,
    (SELECT COUNT(*) FROM public.clients WHERE is_active = true) as active_clients,
    (SELECT COUNT(*) FROM public.global_users) as total_users,
    (SELECT COUNT(*) FROM public.product_subscriptions) as total_subscriptions,
    (SELECT COUNT(*) FROM public.product_subscriptions WHERE status = 'active') as active_subscriptions,
    (SELECT COUNT(*) FROM public.clients WHERE created_at >= v_month_start) as new_clients_month,
    (SELECT COUNT(*) FROM public.global_users WHERE created_at >= v_month_start) as new_users_month;
END;
$$ LANGUAGE plpgsql STABLE;

-- Create view for recent activity combining all actions
CREATE OR REPLACE VIEW public.v_recent_activity AS
SELECT
  id,
  user_id,
  action as type,
  CONCAT(action, ' on ', table_name) as description,
  created_at as timestamp,
  record_id as entity_id,
  table_name as entity_type
FROM sms_gateway.audit_logs
ORDER BY created_at DESC;
