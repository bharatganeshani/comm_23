-- Phase 2: Create product-images storage bucket and policies
-- Run this in the Supabase SQL Editor after Phase 1 migration

-- Create the storage bucket (public so images can be viewed by customers)
insert into storage.buckets (id, name, public)
values ('product-images', 'product-images', true)
on conflict (id) do nothing;

-- Policy: Vendors can upload product images to their own folder (user_id/timestamp.jpg)
drop policy if exists "Vendors can upload product images" on storage.objects;
create policy "Vendors can upload product images"
  on storage.objects for insert
  to authenticated
  with check (
    bucket_id = 'product-images'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

-- Policy: Vendors can update their own product images
drop policy if exists "Vendors can update own product images" on storage.objects;
create policy "Vendors can update own product images"
  on storage.objects for update
  to authenticated
  using (
    bucket_id = 'product-images'
    and (storage.foldername(name))[1] = auth.uid()::text
  )
  with check (
    bucket_id = 'product-images'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

-- Policy: Vendors can delete their own product images
drop policy if exists "Vendors can delete own product images" on storage.objects;
create policy "Vendors can delete own product images"
  on storage.objects for delete
  to authenticated
  using (
    bucket_id = 'product-images'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

-- Policy: Public can view product images (for customer-facing display)
drop policy if exists "Public can view product images" on storage.objects;
create policy "Public can view product images"
  on storage.objects for select
  to anon, authenticated
  using (bucket_id = 'product-images');