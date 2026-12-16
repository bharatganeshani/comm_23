-- Preserve the status values already used by production while allowing the
-- current ShopShot client to create new enquiries with status `open`.
alter table public.enquiries
  alter column status set default 'open';

alter table public.enquiries
  drop constraint if exists enquiries_status_check;

alter table public.enquiries
  add constraint enquiries_status_check
  check (status in ('open', 'pending', 'replied', 'closed'));