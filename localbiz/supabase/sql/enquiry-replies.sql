create table if not exists enquiry_replies (
  id uuid primary key default gen_random_uuid(),
  enquiry_id uuid not null references enquiries(id) on delete cascade,
  vendor_id uuid not null references profiles(id) on delete cascade,
  message text not null check (char_length(message) between 1 and 500),
  created_at timestamptz not null default now()
);

create index if not exists enquiry_replies_enquiry_idx on enquiry_replies (enquiry_id, created_at);

alter table enquiry_replies enable row level security;

create policy "vendor adds reply to own enquiry" on enquiry_replies for insert to authenticated
  with check (
    vendor_id = auth.uid()
    and exists (select 1 from enquiries e where e.id = enquiry_id and e.vendor_id = auth.uid())
  );

create policy "customer or vendor reads replies" on enquiry_replies for select to authenticated
  using (
    vendor_id = auth.uid()
    or exists (select 1 from enquiries e where e.id = enquiry_id and e.customer_id = auth.uid())
  );

alter publication supabase_realtime add table enquiry_replies;