-- Vitrine Encantada: contadores privados por produto
-- Executa este script no Supabase: SQL Editor > New query > Run.

alter table public.products add column if not exists featured boolean not null default false;

create table if not exists public.product_stats (
  product_id uuid primary key references public.products(id) on delete cascade,
  views bigint not null default 0,
  clicks bigint not null default 0,
  updated_at timestamptz not null default now()
);

alter table public.product_stats enable row level security;

drop policy if exists "Admins can read product stats" on public.product_stats;
create policy "Admins can read product stats"
on public.product_stats for select
to authenticated
using ((auth.jwt()->'app_metadata'->>'role') = 'admin');

create or replace function public.increment_product_view(p_product_id uuid)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.product_stats(product_id, views)
  select id, 1 from public.products where id = p_product_id
  on conflict (product_id) do update
    set views = product_stats.views + 1, updated_at = now();
end;
$$;

create or replace function public.increment_product_click(p_product_id uuid)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.product_stats(product_id, clicks)
  select id, 1 from public.products where id = p_product_id
  on conflict (product_id) do update
    set clicks = product_stats.clicks + 1, updated_at = now();
end;
$$;

revoke all on function public.increment_product_view(uuid) from public;
revoke all on function public.increment_product_click(uuid) from public;
grant execute on function public.increment_product_view(uuid) to anon, authenticated;
grant execute on function public.increment_product_click(uuid) to anon, authenticated;
grant select on public.product_stats to authenticated;
