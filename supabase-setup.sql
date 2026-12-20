-- SproutSpark Parent Dashboard database setup
-- Run this entire script in Supabase Dashboard > SQL Editor.
create extension if not exists pgcrypto;

create table if not exists public.child_profiles (
  id uuid primary key default gen_random_uuid(),
  parent_id uuid not null references auth.users(id) on delete cascade,
  nickname text not null check (char_length(nickname) between 1 and 40),
  age integer not null check (age between 3 and 10),
  learning_language text not null default 'en' check (learning_language in ('en','ms','zh')),
  created_at timestamptz not null default now()
);

create table if not exists public.game_progress (
  id uuid primary key default gen_random_uuid(),
  child_id uuid not null references public.child_profiles(id) on delete cascade,
  game_key text not null check (char_length(game_key) between 1 and 60),
  stars integer not null default 0 check (stars between 0 and 100),
  completed_at timestamptz not null default now()
);

create index if not exists child_profiles_parent_id_idx on public.child_profiles(parent_id);
create index if not exists game_progress_child_completed_idx on public.game_progress(child_id, completed_at desc);

alter table public.child_profiles enable row level security;
alter table public.game_progress enable row level security;

drop policy if exists "Parents manage their own child profiles" on public.child_profiles;
create policy "Parents manage their own child profiles"
on public.child_profiles for all to authenticated
using (parent_id = (select auth.uid()))
with check (parent_id = (select auth.uid()));

drop policy if exists "Parents read progress for their children" on public.game_progress;
create policy "Parents read progress for their children"
on public.game_progress for select to authenticated
using (exists (
  select 1 from public.child_profiles c
  where c.id = game_progress.child_id and c.parent_id = (select auth.uid())
));

drop policy if exists "Parents add progress for their children" on public.game_progress;
create policy "Parents add progress for their children"
on public.game_progress for insert to authenticated
with check (exists (
  select 1 from public.child_profiles c
  where c.id = game_progress.child_id and c.parent_id = (select auth.uid())
));

-- No public/anonymous access is granted. Never put a service-role key in website code.
