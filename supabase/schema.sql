-- Family Plan Crew: shared storage for the Spotify Family payment tracker.
-- There is no login: anyone with the site link can read and edit, so share the link only with the crew.

-- The plan settings: price, start month and members. There is exactly one row, with id 1.
create table if not exists public.crew_config (
  id int primary key default 1 check (id = 1),
  data jsonb not null,
  updated_at timestamptz not null default now()
);

-- One row for each payment a member makes.
create table if not exists public.crew_payments (
  id uuid primary key default gen_random_uuid(),
  member text not null check (char_length(member) <= 40),
  amount numeric(8,2) not null check (amount > 0 and amount < 1000),
  date date not null,
  method text check (char_length(method) <= 30),
  note text check (char_length(note) <= 80),
  created_at timestamptz not null default now()
);

-- Row level security is on, and the policies below grant access to the anon role.
alter table public.crew_config enable row level security;
alter table public.crew_payments enable row level security;

-- Policies for the settings table: anyone can read, create and update the single row.
create policy "crew read config"   on public.crew_config   for select to anon using (true);
create policy "crew insert config" on public.crew_config   for insert to anon with check (id = 1);
create policy "crew update config" on public.crew_config   for update to anon using (id = 1) with check (id = 1);

-- Policies for the payments table: anyone can read, add and delete payments. Editing a payment is not allowed.
create policy "crew read pays"     on public.crew_payments for select to anon using (true);
create policy "crew add pays"      on public.crew_payments for insert to anon with check (true);
create policy "crew delete pays"   on public.crew_payments for delete to anon using (true);

-- Turn on live updates, so every open page refreshes when the data changes.
alter publication supabase_realtime add table public.crew_config, public.crew_payments;
