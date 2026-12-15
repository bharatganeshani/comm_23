-- Add vendor_id column to interactions table for analytics queries
alter table public.interactions
add column if not exists vendor_id uuid references public.profiles(id) on delete set null;

create index if not exists idx_interactions_vendor_id on public.interactions(vendor_id);

-- Backfill vendor_id from shop owner
update public.interactions i
set vendor_id = s.owner_id
from public.shops s
where i.shop_id = s.id
and i.vendor_id is null;