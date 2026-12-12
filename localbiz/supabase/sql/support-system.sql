create table support_conversations (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references profiles(id) on delete cascade,
  created_at timestamptz not null default now()
);

create table support_messages (
  id uuid primary key default gen_random_uuid(),
  conversation_id uuid not null references support_conversations(id) on delete cascade,
  user_id uuid not null references profiles(id) on delete cascade,
  role text not null check (role in ('user', 'assistant')),
  content text not null check (char_length(content) <= 2000),
  created_at timestamptz not null default now()
);

create index on support_messages (conversation_id, created_at);

create table support_tickets (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references profiles(id) on delete cascade,
  conversation_id uuid references support_conversations(id) on delete set null,
  summary text not null check (char_length(summary) <= 1000),
  status text not null default 'open' check (status in ('open', 'closed')),
  created_at timestamptz not null default now()
);

alter table support_conversations enable row level security;
alter table support_messages enable row level security;
alter table support_tickets enable row level security;

create policy "own conversations" on support_conversations for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

create policy "read own messages" on support_messages for select to authenticated
  using (user_id = auth.uid());
create policy "insert own messages" on support_messages for insert to authenticated
  with check (user_id = auth.uid());

create policy "read own tickets" on support_tickets for select to authenticated
  using (user_id = auth.uid());
create policy "insert own tickets" on support_tickets for insert to authenticated
  with check (user_id = auth.uid());