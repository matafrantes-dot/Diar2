-- Diář masáží – databáze
-- Vložte celý tento soubor do Supabase: SQL Editor → New query → Run.

create table if not exists public.items (
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id         text not null,
  kind       text not null check (kind in ('c', 'a')),  -- c = klient, a = termín
  data       jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);

-- Každý uživatel vidí a mění jen svá vlastní data.
alter table public.items enable row level security;

drop policy if exists "cteni vlastnich" on public.items;
drop policy if exists "vkladani vlastnich" on public.items;
drop policy if exists "uprava vlastnich" on public.items;
drop policy if exists "mazani vlastnich" on public.items;

create policy "cteni vlastnich" on public.items
  for select to authenticated using (auth.uid() = user_id);
create policy "vkladani vlastnich" on public.items
  for insert to authenticated with check (auth.uid() = user_id);
create policy "uprava vlastnich" on public.items
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "mazani vlastnich" on public.items
  for delete to authenticated using (auth.uid() = user_id);

grant select, insert, update, delete on public.items to authenticated;
revoke all on public.items from anon;

-- Okamžitá synchronizace mezi telefonem a počítačem.
alter table public.items replica identity full;
do $$ begin
  alter publication supabase_realtime add table public.items;
exception when duplicate_object then null;
end $$;
