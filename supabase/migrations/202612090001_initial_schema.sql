-- LocalBiz Phase 1: Initial Database Schema & Row Level Security
-- Non-destructive migration: creates tables, indexes, triggers, and RLS policies.

create extension if not exists pgcrypto;

-- 1. PROFILES
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '',
  email text not null,
  phone text not null default '',
  role text not null default 'customer' check (role in ('customer', 'vendor')),
  created_at timestamptz not null default now()
);

create index if not exists idx_profiles_role on public.profiles(role);

alter table public.profiles enable row level security;

drop policy if exists "Users can view own profile" on public.profiles;
create policy "Users can view own profile"
  on public.profiles
  for select
  to authenticated
  using (auth.uid() = id);

drop policy if exists "Users can insert own profile" on public.profiles;
create policy "Users can insert own profile"
  on public.profiles
  for insert
  to authenticated
  with check (auth.uid() = id);

drop policy if exists "Users can update own profile without changing role" on public.profiles;
create policy "Users can update own profile without changing role"
  on public.profiles
  for update
  to authenticated
  using (auth.uid() = id)
  with check (
    auth.uid() = id
    and role = (select p.role from public.profiles p where p.id = auth.uid())
  );

-- Automatically create profile on auth.users signup (works even when email verification is enabled)
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  v_role text;
begin
  v_role := coalesce(new.raw_user_meta_data ->> 'role', 'customer');
  if v_role not in ('customer', 'vendor') then
    v_role := 'customer';
  end if;

  insert into public.profiles (id, full_name, email, phone, role)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'full_name', ''),
    coalesce(new.email, ''),
    coalesce(new.raw_user_meta_data ->> 'phone', ''),
    v_role
  )
  on conflict (id) do nothing;

  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- 2. SHOPS
create table if not exists public.shops (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references public.profiles(id) on delete cascade,
  shop_name text not null,
  category text not null,
  description text not null default '',
  address text not null default '',
  latitude double precision,
  longitude double precision,
  contact_number text not null default '',
  image_url text,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create index if not exists idx_shops_owner_id on public.shops(owner_id);
create index if not exists idx_shops_category on public.shops(category);
create index if not exists idx_shops_is_active on public.shops(is_active);

alter table public.shops enable row level security;

drop policy if exists "Public can view active shops and owners view own" on public.shops;
create policy "Public can view active shops and owners view own"
  on public.shops
  for select
  to anon, authenticated
  using (is_active = true or owner_id = auth.uid());

drop policy if exists "Vendors can create own shops" on public.shops;
create policy "Vendors can create own shops"
  on public.shops
  for insert
  to authenticated
  with check (
    owner_id = auth.uid()
    and exists (
      select 1 from public.profiles p
      where p.id = auth.uid() and p.role = 'vendor'
    )
  );

drop policy if exists "Vendors can update own shops" on public.shops;
create policy "Vendors can update own shops"
  on public.shops
  for update
  to authenticated
  using (owner_id = auth.uid())
  with check (owner_id = auth.uid());

drop policy if exists "Vendors can delete own shops" on public.shops;
create policy "Vendors can delete own shops"
  on public.shops
  for delete
  to authenticated
  using (owner_id = auth.uid());

-- 3. PRODUCTS
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  shop_id uuid not null references public.shops(id) on delete cascade,
  product_name text not null,
  description text not null default '',
  price numeric(10, 2) not null check (price >= 0),
  category text not null,
  image_url text,
  is_available boolean not null default true,
  created_at timestamptz not null default now()
);

create index if not exists idx_products_shop_id on public.products(shop_id);
create index if not exists idx_products_category on public.products(category);
create index if not exists idx_products_is_available on public.products(is_available);

alter table public.products enable row level security;

drop policy if exists "Public can view available products of active shops" on public.products;
create policy "Public can view available products of active shops"
  on public.products
  for select
  to anon, authenticated
  using (
    (
      is_available = true
      and exists (
        select 1 from public.shops s
        where s.id = shop_id and s.is_active = true
      )
    )
    or exists (
      select 1 from public.shops s
      where s.id = shop_id and s.owner_id = auth.uid()
    )
  );

drop policy if exists "Vendors can insert products for own shops" on public.products;
create policy "Vendors can insert products for own shops"
  on public.products
  for insert
  to authenticated
  with check (
    exists (
      select 1 from public.shops s
      where s.id = shop_id and s.owner_id = auth.uid()
    )
  );

drop policy if exists "Vendors can update products for own shops" on public.products;
create policy "Vendors can update products for own shops"
  on public.products
  for update
  to authenticated
  using (
    exists (
      select 1 from public.shops s
      where s.id = shop_id and s.owner_id = auth.uid()
    )
  )
  with check (
    exists (
      select 1 from public.shops s
      where s.id = shop_id and s.owner_id = auth.uid()
    )
  );

drop policy if exists "Vendors can delete products for own shops" on public.products;
create policy "Vendors can delete products for own shops"
  on public.products
  for delete
  to authenticated
  using (
    exists (
      select 1 from public.shops s
      where s.id = shop_id and s.owner_id = auth.uid()
    )
  );

-- 4. OFFERS
create table if not exists public.offers (
  id uuid primary key default gen_random_uuid(),
  shop_id uuid not null references public.shops(id) on delete cascade,
  title text not null,
  description text not null default '',
  discount text not null,
  valid_until timestamptz not null,
  created_at timestamptz not null default now()
);

create index if not exists idx_offers_shop_id on public.offers(shop_id);
create index if not exists idx_offers_valid_until on public.offers(valid_until);

alter table public.offers enable row level security;

drop policy if exists "Public can view valid offers of active shops" on public.offers;
create policy "Public can view valid offers of active shops"
  on public.offers
  for select
  to anon, authenticated
  using (
    (
      valid_until >= now()
      and exists (
        select 1 from public.shops s
        where s.id = shop_id and s.is_active = true
      )
    )
    or exists (
      select 1 from public.shops s
      where s.id = shop_id and s.owner_id = auth.uid()
    )
  );

drop policy if exists "Vendors can insert offers for own shops" on public.offers;
create policy "Vendors can insert offers for own shops"
  on public.offers
  for insert
  to authenticated
  with check (
    exists (
      select 1 from public.shops s
      where s.id = shop_id and s.owner_id = auth.uid()
    )
  );

drop policy if exists "Vendors can update offers for own shops" on public.offers;
create policy "Vendors can update offers for own shops"
  on public.offers
  for update
  to authenticated
  using (
    exists (
      select 1 from public.shops s
      where s.id = shop_id and s.owner_id = auth.uid()
    )
  )
  with check (
    exists (
      select 1 from public.shops s
      where s.id = shop_id and s.owner_id = auth.uid()
    )
  );

drop policy if exists "Vendors can delete offers for own shops" on public.offers;
create policy "Vendors can delete offers for own shops"
  on public.offers
  for delete
  to authenticated
  using (
    exists (
      select 1 from public.shops s
      where s.id = shop_id and s.owner_id = auth.uid()
    )
  );

-- 5. INTERACTIONS (append-only; protected from unauthorized modification)
create table if not exists public.interactions (
  id uuid primary key default gen_random_uuid(),
  shop_id uuid not null references public.shops(id) on delete cascade,
  product_id uuid references public.products(id) on delete set null,
  customer_id uuid references public.profiles(id) on delete set null,
  event_type text not null check (
    event_type in (
      'shop_view',
      'product_view',
      'offer_view',
      'call_click',
      'direction_click',
      'enquiry_sent'
    )
  ),
  created_at timestamptz not null default now()
);

create index if not exists idx_interactions_shop_id on public.interactions(shop_id);
create index if not exists idx_interactions_customer_id on public.interactions(customer_id);
create index if not exists idx_interactions_created_at on public.interactions(created_at desc);

alter table public.interactions enable row level security;

drop policy if exists "Authenticated users can record interactions" on public.interactions;
create policy "Authenticated users can record interactions"
  on public.interactions
  for insert
  to authenticated
  with check (customer_id is null or customer_id = auth.uid());

drop policy if exists "Shop owners and own customers can view interactions" on public.interactions;
create policy "Shop owners and own customers can view interactions"
  on public.interactions
  for select
  to authenticated
  using (
    customer_id = auth.uid()
    or exists (
      select 1 from public.shops s
      where s.id = shop_id and s.owner_id = auth.uid()
    )
  );

-- 6. ENQUIRIES
create table if not exists public.enquiries (
  id uuid primary key default gen_random_uuid(),
  shop_id uuid not null references public.shops(id) on delete cascade,
  product_id uuid references public.products(id) on delete set null,
  customer_id uuid not null references public.profiles(id) on delete cascade,
  vendor_id uuid not null references public.profiles(id) on delete cascade,
  message text not null,
  status text not null default 'pending' check (status in ('pending', 'replied', 'closed')),
  created_at timestamptz not null default now()
);

create index if not exists idx_enquiries_shop_id on public.enquiries(shop_id);
create index if not exists idx_enquiries_customer_id on public.enquiries(customer_id);
create index if not exists idx_enquiries_vendor_id on public.enquiries(vendor_id);
create index if not exists idx_enquiries_status on public.enquiries(status);

alter table public.enquiries enable row level security;

drop policy if exists "Customers can create enquiries" on public.enquiries;
create policy "Customers can create enquiries"
  on public.enquiries
  for insert
  to authenticated
  with check (customer_id = auth.uid());

drop policy if exists "Customers and addressed vendors can view enquiries" on public.enquiries;
create policy "Customers and addressed vendors can view enquiries"
  on public.enquiries
  for select
  to authenticated
  using (customer_id = auth.uid() or vendor_id = auth.uid());

drop policy if exists "Addressed vendors can update enquiry status" on public.enquiries;
create policy "Addressed vendors can update enquiry status"
  on public.enquiries
  for update
  to authenticated
  using (vendor_id = auth.uid())
  with check (vendor_id = auth.uid());
