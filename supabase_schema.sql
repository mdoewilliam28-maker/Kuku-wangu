-- Kuku Wangu cloud schema (Supabase PostgreSQL)
-- Run only after creating a Supabase project. Enable Email OTP/password auth in Supabase.
create table if not exists public.farms (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  location text,
  created_at timestamptz not null default now()
);
create table if not exists public.poultry_records (
  id uuid primary key default gen_random_uuid(),
  farm_id uuid not null references public.farms(id) on delete cascade,
  record_type text not null check (record_type in ('egg','add','sold','died','in','out')),
  amount numeric(14,2) not null check (amount > 0),
  record_date date not null,
  party text,
  notes text,
  created_at timestamptz not null default now()
);
create table if not exists public.feed_logs (
  id uuid primary key default gen_random_uuid(),
  farm_id uuid not null references public.farms(id) on delete cascade,
  feed_date date not null,
  session text not null check (session in ('am','pm')),
  fed boolean not null default true,
  unique(farm_id,feed_date,session)
);
create table if not exists public.vaccinations (
  id uuid primary key default gen_random_uuid(),
  farm_id uuid not null references public.farms(id) on delete cascade,
  name text not null,
  due_date date not null,
  notes text,
  completed_at timestamptz
);
create table if not exists public.health_notes (
  id uuid primary key default gen_random_uuid(),
  farm_id uuid not null references public.farms(id) on delete cascade,
  note_date date not null,
  topic text not null,
  details text
);
alter table public.farms enable row level security;
alter table public.poultry_records enable row level security;
alter table public.feed_logs enable row level security;
alter table public.vaccinations enable row level security;
alter table public.health_notes enable row level security;
create policy "owners manage farms" on public.farms for all using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy "farm owners manage records" on public.poultry_records for all using (exists(select 1 from public.farms f where f.id=farm_id and f.owner_id=auth.uid())) with check (exists(select 1 from public.farms f where f.id=farm_id and f.owner_id=auth.uid()));
create policy "farm owners manage feeds" on public.feed_logs for all using (exists(select 1 from public.farms f where f.id=farm_id and f.owner_id=auth.uid())) with check (exists(select 1 from public.farms f where f.id=farm_id and f.owner_id=auth.uid()));
create policy "farm owners manage vaccinations" on public.vaccinations for all using (exists(select 1 from public.farms f where f.id=farm_id and f.owner_id=auth.uid())) with check (exists(select 1 from public.farms f where f.id=farm_id and f.owner_id=auth.uid()));
create policy "farm owners manage health notes" on public.health_notes for all using (exists(select 1 from public.farms f where f.id=farm_id and f.owner_id=auth.uid())) with check (exists(select 1 from public.farms f where f.id=farm_id and f.owner_id=auth.uid()));
