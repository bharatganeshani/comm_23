-- Phase 2: Add is_popular column to products table
-- Run this in the Supabase SQL Editor after Phase 1 migration

alter table public.products add column if not exists is_popular boolean not null default false;

create index if not exists idx_products_is_popular on public.products(is_popular);

-- Update RLS policy to include is_popular in select (already covered by existing policies)
-- No policy changes needed as the existing policies allow vendors to update all columns
-- and public can view available products of active shops