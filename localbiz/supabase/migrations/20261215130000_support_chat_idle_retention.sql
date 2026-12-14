alter table public.support_conversations
  add column if not exists last_activity_at timestamptz,
  add column if not exists ended_at timestamptz;

update public.support_conversations c
set last_activity_at = coalesce(
  (select max(m.created_at)
   from public.support_messages m
   where m.conversation_id = c.id),
  c.created_at
)
where c.last_activity_at is null;

alter table public.support_conversations
  alter column last_activity_at set default now(),
  alter column last_activity_at set not null;

create index if not exists support_conversations_active_recent_idx
  on public.support_conversations (user_id, ended_at, last_activity_at desc);

create or replace function public.touch_support_conversation_activity()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  update public.support_conversations
  set last_activity_at = greatest(last_activity_at, new.created_at)
  where id = new.conversation_id;
  return new;
end;
$$;

revoke all on function public.touch_support_conversation_activity() from public, anon, authenticated;

drop trigger if exists support_messages_touch_conversation
  on public.support_messages;
create trigger support_messages_touch_conversation
  after insert on public.support_messages
  for each row execute function public.touch_support_conversation_activity();

grant update, delete on public.support_conversations to authenticated;

drop policy if exists "Users can update their own support conversations"
  on public.support_conversations;
create policy "Users can update their own support conversations"
  on public.support_conversations
  for update to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

drop policy if exists "Users can delete their own support conversations"
  on public.support_conversations;
create policy "Users can delete their own support conversations"
  on public.support_conversations
  for delete to authenticated
  using (user_id = (select auth.uid()));

create extension if not exists pg_cron with schema pg_catalog;

select cron.schedule(
  'purge-inactive-support-chats',
  '30 3 * * *',
  $$delete from public.support_conversations
    where last_activity_at < now() - interval '30 days'$$
);
