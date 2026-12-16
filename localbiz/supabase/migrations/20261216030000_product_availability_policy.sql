-- Keep the customer product visibility policy aligned with the existing
-- products.is_available column on databases that already applied the prior
-- product vendor policy migration.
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
