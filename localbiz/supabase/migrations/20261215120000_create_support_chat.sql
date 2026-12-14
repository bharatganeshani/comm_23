create table if not exists public.support_conversations (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create index if not exists support_conversations_user_created_idx
  on public.support_conversations (user_id, created_at desc);

create table if not exists public.support_messages (
  id uuid primary key default gen_random_uuid(),
  conversation_id uuid not null references public.support_conversations(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  role text not null check (role in ('user', 'assistant')),
  content text not null,
  created_at timestamptz not null default now()
);

create index if not exists support_messages_conversation_created_idx
  on public.support_messages (conversation_id, created_at);

create index if not exists support_messages_user_created_idx
  on public.support_messages (user_id, created_at desc);

alter table public.support_conversations enable row level security;
alter table public.support_messages enable row level security;

grant select, insert on public.support_conversations to authenticated;
grant select, insert on public.support_messages to authenticated;

drop policy if exists "Users can read their own support conversations"
  on public.support_conversations;
create policy "Users can read their own support conversations"
  on public.support_conversations
  for select to authenticated
  using (user_id = (select auth.uid()));

drop policy if exists "Users can create their own support conversations"
  on public.support_conversations;
create policy "Users can create their own support conversations"
  on public.support_conversations
  for insert to authenticated
  with check (user_id = (select auth.uid()));

drop policy if exists "Users can read their own support messages"
  on public.support_messages;
create policy "Users can read their own support messages"
  on public.support_messages
  for select to authenticated
  using (user_id = (select auth.uid()));

drop policy if exists "Users can create messages in their own conversations"
  on public.support_messages;
create policy "Users can create messages in their own conversations"
  on public.support_messages
  for insert to authenticated
  with check (
    user_id = (select auth.uid())
    and exists (
      select 1
      from public.support_conversations c
      where c.id = conversation_id
        and c.user_id = (select auth.uid())
    )
  );
