-- Phase 2: Add is_popular column to products table
-- Run this manually in the Supabase SQL Editor after deploying the Dart code

alter table public.products
add column if not exists is_popular boolean not null default false;

-- Optional: Create an index for popular products queries
create index if not exists idx_products_is_popular on public.products(is_popular);
