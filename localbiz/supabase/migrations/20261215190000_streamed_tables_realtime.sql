-- Enable realtime for tables consumed through Supabase .stream() subscriptions.
do $$
begin
  if exists (select 1 from pg_publication where pubname = 'supabase_realtime') then
    if to_regclass('public.products') is not null and not exists (
      select 1 from pg_publication_tables
      where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = 'products'
    ) then
      alter publication supabase_realtime add table public.products;
    end if;

    if to_regclass('public.offers') is not null and not exists (
      select 1 from pg_publication_tables
      where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = 'offers'
    ) then
      alter publication supabase_realtime add table public.offers;
    end if;

    if to_regclass('public.enquiries') is not null and not exists (
      select 1 from pg_publication_tables
      where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = 'enquiries'
    ) then
      alter publication supabase_realtime add table public.enquiries;
    end if;

    if to_regclass('public.enquiry_replies') is not null and not exists (
      select 1 from pg_publication_tables
      where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = 'enquiry_replies'
    ) then
      alter publication supabase_realtime add table public.enquiry_replies;
    end if;
  end if;
end
$$;