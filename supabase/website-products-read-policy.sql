-- FASHION & BEAUTY: allow the public website to read published products.
-- This grants READ access only. It does not grant anonymous insert/update/delete.
grant usage on schema public to anon, authenticated;
grant select on table public.products to anon, authenticated;

alter table public.products enable row level security;

do $$
begin
  if not exists (
    select 1 from pg_policies
    where schemaname='public'
      and tablename='products'
      and policyname='Public can read active FASHION & BEAUTY products'
  ) then
    create policy "Public can read active FASHION & BEAUTY products"
      on public.products
      for select
      to anon, authenticated
      using (is_active = true);
  end if;
end
$$;
