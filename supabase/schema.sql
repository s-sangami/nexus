-- Run once in Supabase SQL Editor. Never expose service_role credentials.
create table if not exists public.nexus_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  animal text not null unique check (animal in ('Panda','Shih Tzu','Bat')),
  created_at timestamptz not null default now()
);
create table if not exists public.nexus_records (
  id text primary key check (id ~ '^[a-z0-9-]+$'),
  owner_id uuid not null references auth.users(id) on delete cascade,
  kind text not null check (kind in ('score','quiz','note')),
  animal text not null check (animal in ('Panda','Shih Tzu','Bat')),
  mode text not null check (mode in ('BARC','GS','CSAT')),
  payload jsonb not null,
  created_at timestamptz not null default now(),
  constraint bat_only_barc check (animal <> 'Bat' or mode='BARC'),
  constraint payload_object check (jsonb_typeof(payload)='object')
);
create index if not exists nexus_records_owner_idx on public.nexus_records(owner_id,created_at);
alter table public.nexus_profiles enable row level security;
alter table public.nexus_records enable row level security;
create policy "Authenticated users can view animal profiles" on public.nexus_profiles
  for select to authenticated using (true);
create policy "Claim own animal once" on public.nexus_profiles
  for insert to authenticated with check (user_id = (select auth.uid()));
create policy "Authenticated users can read shared progress" on public.nexus_records
  for select to authenticated using (true);
create policy "Write only own animal records" on public.nexus_records
  for insert to authenticated with check (
    owner_id=(select auth.uid())
    and exists(select 1 from public.nexus_profiles p
      where p.user_id=(select auth.uid()) and p.animal=nexus_records.animal)
    and (kind <> 'score' or payload->>'user'=animal)
    and (kind <> 'note' or payload->>'user'=animal)
    and (kind <> 'quiz' or payload->>'mode'=mode)
    and (kind = 'quiz' or payload->>'mode'=mode)
  );
-- No update/delete policy: records are append-only.
