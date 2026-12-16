create table if not exists public.enquiries (
  id uuid primary key default gen_random_uuid(),
  shop_id uuid not null references public.shops(id) on delete cascade,
  product_id uuid references public.products(id) on delete set null,
  customer_id uuid not null references public.profiles(id) on delete cascade,
  vendor_id uuid not null references public.profiles(id) on delete cascade,
  message text not null check (char_length(message) between 10 and 500),
  status text not null default 'open' check (status in ('open', 'replied')),
  created_at timestamptz not null default now()
);

create index if not exists enquiries_customer_created_idx
  on public.enquiries (customer_id, created_at desc);
create index if not exists enquiries_vendor_created_idx
  on public.enquiries (vendor_id, created_at desc);

create table if not exists public.enquiry_replies (
  id uuid primary key default gen_random_uuid(),
  enquiry_id uuid not null references public.enquiries(id) on delete cascade,
  vendor_id uuid not null references public.profiles(id) on delete cascade,
  message text not null check (char_length(message) between 1 and 500),
  created_at timestamptz not null default now()
);

create index if not exists enquiry_replies_enquiry_created_idx
  on public.enquiry_replies (enquiry_id, created_at);

grant select, insert, update on public.enquiries to authenticated;
grant select, insert on public.enquiry_replies to authenticated;

alter table public.enquiries enable row level security;
alter table public.enquiry_replies enable row level security;

drop policy if exists "Customers can create enquiries" on public.enquiries;
drop policy if exists "Customers and addressed vendors can view enquiries" on public.enquiries;
drop policy if exists "Addressed vendors can update enquiry status" on public.enquiries;
drop policy if exists "ShopShot enquiry participants can read" on public.enquiries;
create policy "ShopShot enquiry participants can read"
  on public.enquiries for select to authenticated
  using (customer_id = auth.uid() or vendor_id = auth.uid());

drop policy if exists "ShopShot customers can send shop enquiries" on public.enquiries;
create policy "ShopShot customers can send shop enquiries"
  on public.enquiries for insert to authenticated
  with check (
    customer_id = auth.uid()
    and exists (
      select 1
      from public.shops s
      where s.id = enquiries.shop_id
        and s.owner_id = enquiries.vendor_id
        and s.is_active = true
    )
    and (
      enquiries.product_id is null
      or exists (
        select 1
        from public.products p
        where p.id = enquiries.product_id
          and p.shop_id = enquiries.shop_id
      )
    )
  );

drop policy if exists "ShopShot vendors can update their enquiry status" on public.enquiries;
create policy "ShopShot vendors can update their enquiry status"
  on public.enquiries for update to authenticated
  using (vendor_id = auth.uid())
  with check (vendor_id = auth.uid() and status in ('open', 'replied'));

drop policy if exists "ShopShot vendors can reply to their enquiries" on public.enquiry_replies;
create policy "ShopShot vendors can reply to their enquiries"
  on public.enquiry_replies for insert to authenticated
  with check (
    vendor_id = auth.uid()
    and exists (
      select 1
      from public.enquiries e
      where e.id = enquiry_replies.enquiry_id
        and e.vendor_id = auth.uid()
    )
  );

drop policy if exists "ShopShot participants can read enquiry replies" on public.enquiry_replies;
drop policy if exists "vendor adds reply to own enquiry" on public.enquiry_replies;
drop policy if exists "customer or vendor reads replies" on public.enquiry_replies;
create policy "ShopShot participants can read enquiry replies"
  on public.enquiry_replies for select to authenticated
  using (
    exists (
      select 1
      from public.enquiries e
      where e.id = enquiry_replies.enquiry_id
        and (e.customer_id = auth.uid() or e.vendor_id = auth.uid())
    )
  );

do $$
begin
  if exists (select 1 from pg_publication where pubname = 'supabase_realtime') then
    if not exists (
      select 1 from pg_publication_tables
      where pubname = 'supabase_realtime'
        and schemaname = 'public'
        and tablename = 'enquiries'
    ) then
      alter publication supabase_realtime add table public.enquiries;
    end if;
    if not exists (
      select 1 from pg_publication_tables
      where pubname = 'supabase_realtime'
        and schemaname = 'public'
        and tablename = 'enquiry_replies'
    ) then
      alter publication supabase_realtime add table public.enquiry_replies;
    end if;
  end if;
end
$$;