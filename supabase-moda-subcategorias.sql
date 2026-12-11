-- Subcategorias da categoria Moda
-- Executar no Supabase SQL Editor antes de guardar novos produtos com subcategoria.

alter table public.products
  add column if not exists subcategory text;

alter table public.products
  drop constraint if exists products_subcategory_check;

alter table public.products
  add constraint products_subcategory_check
  check (
    subcategory is null
    or subcategory in ('mulher', 'homem')
  );
