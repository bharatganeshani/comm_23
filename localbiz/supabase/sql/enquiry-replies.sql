-- Apply in Supabase SQL Editor after the enquiries table exists. This upgrades
-- the legacy vendor-only replies table for two-way customer/vendor messaging.

create table if not exists public.enquiry_replies (
  id uuid primary key default gen_random_uuid(),
  enquiry_id uuid not null references public.enquiries(id) on delete cascade,
  vendor_id uuid not null references public.profiles(id) on delete cascade,
  message text not null check (char_length(message) between 1 and 500),
  created_at timestamptz not null default now()
);

alter table public.enquiry_replies
  add column if not exists sender_id uuid references public.profiles(id) on delete cascade,
  add column if not exists sender_role text;

alter table public.enquiries
  add column if not exists last_activity_at timestamptz,
  add column if not exists last_message text,
  add column if not exists last_sender_role text;

-- Preserve existing vendor replies when upgrading the old table.
update public.enquiry_replies
set sender_id = vendor_id,
    sender_role = 'vendor'
where sender_id is null or sender_role is null;

update public.enquiries e
set last_activity_at = coalesce(
      (select r.created_at from public.enquiry_replies r
       where r.enquiry_id = e.id order by r.created_at desc limit 1),
      e.created_at
    ),
    last_message = coalesce(
      (select r.message from public.enquiry_replies r
       where r.enquiry_id = e.id order by r.created_at desc limit 1),
      e.message
    ),
    last_sender_role = coalesce(
      (select r.sender_role from public.enquiry_replies r
       where r.enquiry_id = e.id order by r.created_at desc limit 1),
      'customer'
    );

alter table public.enquiries
  alter column last_activity_at set default now(),
  alter column last_activity_at set not null,
  alter column last_message set not null,
  alter column last_sender_role set not null;

alter table public.enquiry_replies
  alter column sender_id set not null,
  alter column sender_role set not null,
  alter column sender_id set default auth.uid(),
  alter column sender_role set default 'vendor';

do $$
begin
  if not exists (
    select 1 from pg_constraint
    where conname = 'enquiry_replies_sender_role_check'
      and conrelid = 'public.enquiry_replies'::regclass
  ) then
    alter table public.enquiry_replies
      add constraint enquiry_replies_sender_role_check
      check (sender_role in ('customer', 'vendor'));
  end if;
end
$$;

create index if not exists enquiry_replies_enquiry_created_idx
  on public.enquiry_replies (enquiry_id, created_at);
create index if not exists enquiry_replies_sender_created_idx
  on public.enquiry_replies (sender_id, created_at);

grant select, insert on public.enquiry_replies to authenticated;
alter table public.enquiry_replies enable row level security;

create or replace function public.initialize_enquiry_activity()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.last_activity_at := coalesce(new.created_at, now());
  new.last_message := new.message;
  new.last_sender_role := 'customer';
  new.status := 'open';
  return new;
end;
$$;

revoke all on function public.initialize_enquiry_activity()
  from public, anon, authenticated;

drop trigger if exists enquiries_initialize_activity on public.enquiries;
create trigger enquiries_initialize_activity
  before insert on public.enquiries
  for each row execute function public.initialize_enquiry_activity();

drop policy if exists "vendor adds reply to own enquiry" on public.enquiry_replies;
drop policy if exists "ShopShot vendors can reply to their enquiries" on public.enquiry_replies;
drop policy if exists "ShopShot participants can send enquiry messages" on public.enquiry_replies;
drop policy if exists "customer or vendor reads replies" on public.enquiry_replies;
drop policy if exists "ShopShot participants can read enquiry replies" on public.enquiry_replies;

create policy "ShopShot participants can send enquiry messages"
  on public.enquiry_replies for insert to authenticated
  with check (
    sender_id = (select auth.uid())
    and exists (
      select 1 from public.enquiries e
      where e.id = enquiry_replies.enquiry_id
        and e.vendor_id = enquiry_replies.vendor_id
        and (
          (sender_role = 'vendor' and e.vendor_id = (select auth.uid()))
          or
          (sender_role = 'customer' and e.customer_id = (select auth.uid()))
        )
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

create or replace function public.sync_enquiry_status_from_message()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  update public.enquiries
  set status = case new.sender_role when 'vendor' then 'replied' else 'open' end,
      last_activity_at = new.created_at,
      last_message = new.message,
      last_sender_role = new.sender_role
  where id = new.enquiry_id;
  return new;
end;
$$;

revoke all on function public.sync_enquiry_status_from_message()
  from public, anon, authenticated;

drop trigger if exists enquiry_messages_update_status on public.enquiry_replies;
create trigger enquiry_messages_update_status
  after insert on public.enquiry_replies
  for each row execute function public.sync_enquiry_status_from_message();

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
