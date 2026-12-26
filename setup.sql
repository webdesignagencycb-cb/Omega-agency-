create table public.bookings (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  name text not null check (char_length(name) between 1 and 120),
  business text not null check (char_length(business) between 1 and 160),
  phone text not null check (char_length(phone) between 8 and 20),
  business_type text check (char_length(business_type) <= 40),
  package text check (char_length(package) <= 40),
  meeting_date date,
  status text not null default 'new' check (status in ('new','confirmed','done','cancelled'))
);
alter table public.bookings enable row level security;
revoke all on public.bookings from anon, authenticated;
grant insert on public.bookings to anon, authenticated;
grant select, update on public.bookings to authenticated;
create policy "visitors can book" on public.bookings for insert to anon, authenticated with check (status = 'new');
create policy "owner reads" on public.bookings for select to authenticated using ((auth.jwt() ->> 'email') = 'webdesignagencycb@gmail.com');
create policy "owner updates" on public.bookings for update to authenticated
  using ((auth.jwt() ->> 'email') = 'webdesignagencycb@gmail.com') with check ((auth.jwt() ->> 'email') = 'webdesignagencycb@gmail.com');
