-- =====================================================================
-- 自動アクセス用の小さな関数（一時停止を防ぐため）
-- Supabase の「SQL Editor」に全部貼り付けて「Run」を押す（1回だけ）
-- 今の時刻を返すだけで、査定データは読めない・書けない
-- =====================================================================
create or replace function public.keep_alive()
returns timestamptz
language sql
security invoker
set search_path = ''
as $$ select pg_catalog.now() $$;

revoke all on function public.keep_alive() from public;
grant execute on function public.keep_alive() to anon, authenticated;

notify pgrst, 'reload schema';
