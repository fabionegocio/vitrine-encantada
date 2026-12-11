-- Vitrine Encantada: histórico diário de visualizações e cliques
-- Executar no Supabase SQL Editor depois de integrar a melhoria no GitHub.

create table if not exists public.product_stats_daily (
  product_id uuid not null references public.products(id) on delete cascade,
  stat_date date not null default (now() at time zone 'UTC')::date,
  views bigint not null default 0,
  clicks bigint not null default 0,
  updated_at timestamptz not null default now(),
  primary key (product_id, stat_date)
);

alter table public.product_stats_daily enable row level security;

drop policy if exists "Admins can read daily product stats" on public.product_stats_daily;
create policy "Admins can read daily product stats"
on public.product_stats_daily for select
to authenticated
using ((auth.jwt()->'app_metadata'->>'role') = 'admin');

grant select on public.product_stats_daily to authenticated;

create or replace function public.increment_product_view(p_product_id uuid)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if not exists (select 1 from public.products where id = p_product_id) then
    return;
  end if;

  insert into public.product_stats(product_id, views)
  values (p_product_id, 1)
  on conflict (product_id) do update
    set views = product_stats.views + 1, updated_at = now();

  insert into public.product_stats_daily(product_id, stat_date, views)
  values (p_product_id, (now() at time zone 'UTC')::date, 1)
  on conflict (product_id, stat_date) do update
    set views = product_stats_daily.views + 1, updated_at = now();
end;
$$;

create or replace function public.increment_product_click(p_product_id uuid)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if not exists (select 1 from public.products where id = p_product_id) then
    return;
  end if;

  insert into public.product_stats(product_id, clicks)
  values (p_product_id, 1)
  on conflict (product_id) do update
    set clicks = product_stats.clicks + 1, updated_at = now();

  insert into public.product_stats_daily(product_id, stat_date, clicks)
  values (p_product_id, (now() at time zone 'UTC')::date, 1)
  on conflict (product_id, stat_date) do update
    set clicks = product_stats_daily.clicks + 1, updated_at = now();
end;
$$;

revoke all on function public.increment_product_view(uuid) from public;
revoke all on function public.increment_product_click(uuid) from public;
grant execute on function public.increment_product_view(uuid) to anon, authenticated;
grant execute on function public.increment_product_click(uuid) to anon, authenticated;
