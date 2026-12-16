-- Kept for manual Supabase SQL Editor setup. The canonical, complete schema is
-- supabase/migrations/20261215170000_enquiry_delivery.sql.

create table if not exists public.enquiry_replies (
  id uuid primary key default gen_random_uuid(),
  enquiry_id uuid not null references public.enquiries(id) on delete cascade,
  vendor_id uuid not null references public.profiles(id) on delete cascade,
  message text not null check (char_length(message) between 1 and 500),
  created_at timestamptz not null default now()
);

create index if not exists enquiry_replies_enquiry_created_idx
  on public.enquiry_replies (enquiry_id, created_at);

grant select, insert on public.enquiry_replies to authenticated;
alter table public.enquiry_replies enable row level security;

drop policy if exists "vendor adds reply to own enquiry" on public.enquiry_replies;
drop policy if exists "customer or vendor reads replies" on public.enquiry_replies;
drop policy if exists "ShopShot vendors can reply to their enquiries" on public.enquiry_replies;
drop policy if exists "ShopShot participants can read enquiry replies" on public.enquiry_replies;

create policy "ShopShot vendors can reply to their enquiries"
  on public.enquiry_replies for insert to authenticated
  with check (
    vendor_id = auth.uid()
    and exists (
      select 1 from public.enquiries e
      where e.id = enquiry_replies.enquiry_id and e.vendor_id = auth.uid()
    )
  );

create policy "ShopShot participants can read enquiry replies"
  on public.enquiry_replies for select to authenticated
  using (
    exists (
      select 1 from public.enquiries e
      where e.id = enquiry_replies.enquiry_id
        and (e.customer_id = auth.uid() or e.vendor_id = auth.uid())
    )
  );

do $$
begin
  if exists (select 1 from pg_publication where pubname = 'supabase_realtime')
     and not exists (
       select 1 from pg_publication_tables
       where pubname = 'supabase_realtime'
         and schemaname = 'public'
         and tablename = 'enquiry_replies'
     ) then
    alter publication supabase_realtime add table public.enquiry_replies;
  end if;
end
$$;
