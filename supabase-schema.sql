-- Billium — Supabase schema. Run once: Supabase → SQL Editor → paste → Run.
-- Per-user key/value store, locked down with Row-Level Security so each
-- account can only ever read/write its own rows.

create table if not exists public.user_data (
  user_id    uuid        not null references auth.users(id) on delete cascade,
  key        text        not null,
  value      jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);

alter table public.user_data enable row level security;

drop policy if exists "user_data_select" on public.user_data;
create policy "user_data_select" on public.user_data for select using (auth.uid() = user_id);

drop policy if exists "user_data_insert" on public.user_data;
create policy "user_data_insert" on public.user_data for insert with check (auth.uid() = user_id);

drop policy if exists "user_data_update" on public.user_data;
create policy "user_data_update" on public.user_data for update using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "user_data_delete" on public.user_data;
create policy "user_data_delete" on public.user_data for delete using (auth.uid() = user_id);
