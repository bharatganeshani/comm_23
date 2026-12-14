alter table public.shops
  add column if not exists image_urls jsonb not null default '[]'::jsonb;

update public.shops
set image_urls = jsonb_build_array(image_url)
where image_url is not null
  and image_urls = '[]'::jsonb;

do $$
begin
  if not exists (
    select 1
    from pg_constraint
    where conname = 'shops_image_urls_max_ten'
      and conrelid = 'public.shops'::regclass
  ) then
    alter table public.shops
      add constraint shops_image_urls_max_ten
      check (
        jsonb_typeof(image_urls) = 'array'
        and jsonb_array_length(image_urls) <= 10
      );
  end if;
end
$$;
