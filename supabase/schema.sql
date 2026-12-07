create table if not exists public.smartphones (
  id text primary key,
  name text not null,
  brand text not null,
  price numeric not null check (price > 0),
  ram numeric not null check (ram > 0),
  storage numeric not null check (storage > 0),
  camera numeric not null check (camera > 0),
  battery numeric not null check (battery > 0),
  created_at timestamptz not null default now()
);

alter table public.smartphones enable row level security;
-- Demo policy: public CRUD for a local prototype. Replace with authenticated policies before production.
drop policy if exists "Public can read smartphones" on public.smartphones;
drop policy if exists "Public can insert smartphones" on public.smartphones;
drop policy if exists "Public can update smartphones" on public.smartphones;
drop policy if exists "Public can delete smartphones" on public.smartphones;
create policy "Public can read smartphones" on public.smartphones for select using (true);
create policy "Public can insert smartphones" on public.smartphones for insert with check (true);
create policy "Public can update smartphones" on public.smartphones for update using (true) with check (true);
create policy "Public can delete smartphones" on public.smartphones for delete using (true);

grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on table public.smartphones to anon, authenticated;
