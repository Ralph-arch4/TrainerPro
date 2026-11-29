-- 031: Close SECURITY DEFINER functions that do not need to be public.
--
-- Supabase grants EXECUTE to anon and authenticated directly, so the earlier
-- "revoke ... from public" did not remove them (Security Advisor lints
-- 0028/0029). Only these RPCs stay callable from the browser:
--   get_portal_data, upsert_exercise_log, get_demo_data, upsert_demo_log,
--   account_is_active (authenticated only, see 028).
-- service_role keeps every grant, so server routes are unaffected.

-- Internal helpers: called only from the server or from other SECURITY DEFINER functions
revoke execute on function public.check_rate_limit(text, int, int) from public, anon, authenticated;
revoke execute on function public.cleanup_expired_view_tokens() from public, anon, authenticated;
revoke execute on function public.check_scan_upload_quota(uuid, int) from public, anon, authenticated;
revoke execute on function public.demo_owner_ok(uuid) from public, anon, authenticated;
grant execute on function public.check_rate_limit(text, int, int) to service_role;

-- Used by RLS policies on platform_feedback (signed-in users), never by anon
revoke execute on function public.is_platform_admin() from public, anon;

-- Trigger functions: they fire regardless of EXECUTE, no need to expose them as RPC
revoke execute on function public.handle_new_user() from public, anon, authenticated;
revoke execute on function public.enforce_client_limit() from public, anon, authenticated;
revoke execute on function public.guard_demo_link() from public, anon, authenticated;

-- Fixed search_path (lint 0011)
alter function public.check_rate_limit(text, int, int) set search_path = public;
alter function public.cleanup_expired_view_tokens() set search_path = public;
alter function public.check_scan_upload_quota(uuid, int) set search_path = public;
alter function public.protect_profile_plan() set search_path = public;
alter function public.protect_profile_moderation() set search_path = public;
