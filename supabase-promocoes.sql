-- Vitrine Encantada: preços promocionais
-- Executar no Supabase SQL Editor antes de utilizar o novo campo na administração.
alter table public.products
add column if not exists sale_price numeric(10,2);

-- O preço promocional é opcional. A aplicação só apresenta desconto
-- quando sale_price é positivo e inferior ao preço habitual (price).
