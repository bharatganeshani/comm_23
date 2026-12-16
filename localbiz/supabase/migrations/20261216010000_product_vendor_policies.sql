-- Vendors can manage products only in shops they own. Customers can read
-- available listings, and vendors can still read their own unavailable items.
alter table public.products enable row level security;

grant select on public.products to anon, authenticated;
grant insert, update, delete on public.products to authenticated;

drop policy if exists "ShopShot customers and shop owners can read products"
  on public.products;
create policy "ShopShot customers and shop owners can read products"
  on public.products
  for select to anon, authenticated
  using (
    is_available = true
    or exists (
      select 1
      from public.shops s
      where s.id = shop_id
        and s.owner_id = (select auth.uid())
    )
  );

drop policy if exists "ShopShot vendors can add products to their shops"
  on public.products;
create policy "ShopShot vendors can add products to their shops"
  on public.products
  for insert to authenticated
  with check (
    exists (
      select 1
      from public.shops s
      where s.id = shop_id
        and s.owner_id = (select auth.uid())
    )
  );

drop policy if exists "ShopShot vendors can update their products"
  on public.products;
create policy "ShopShot vendors can update their products"
  on public.products
  for update to authenticated
  using (
    exists (
      select 1
      from public.shops s
      where s.id = shop_id
        and s.owner_id = (select auth.uid())
    )
  )
  with check (
    exists (
      select 1
      from public.shops s
      where s.id = shop_id
        and s.owner_id = (select auth.uid())
    )
  );

drop policy if exists "ShopShot vendors can delete their products"
  on public.products;
create policy "ShopShot vendors can delete their products"
  on public.products
  for delete to authenticated
  using (
    exists (
      select 1
      from public.shops s
      where s.id = shop_id
        and s.owner_id = (select auth.uid())
    )
  );
