-- Jalankan sekali di SQL Editor Supabase sebelum memakai fitur Koleksi.
-- Arsip fanfic yang dihapus dari koleksi tetap berada di tabel fanfics.
begin;

create table if not exists public.collections (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null check (char_length(btrim(name)) between 1 and 80),
  created_at timestamptz not null default now(),
  unique (user_id, id)
);

create unique index if not exists collections_owner_name_unique
  on public.collections (user_id, lower(btrim(name)));

alter table public.collections enable row level security;
grant select, insert, update, delete on public.collections to authenticated;
revoke all on public.collections from anon;

drop policy if exists "Manage own collections" on public.collections;
create policy "Manage own collections" on public.collections
  for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

alter table public.fanfics add column if not exists collection_id uuid;

-- Batasi pilihan ke koleksi milik pengguna yang sama.
do $$
begin
  if not exists (
    select 1 from pg_constraint
    where conname = 'fanfics_own_collection_fk'
      and conrelid = 'public.fanfics'::regclass
  ) then
    alter table public.fanfics add constraint fanfics_own_collection_fk
      foreign key (user_id, collection_id)
      references public.collections (user_id, id)
      on delete set null (collection_id);
  end if;
end $$;

create index if not exists fanfics_owner_collection_idx
  on public.fanfics (user_id, collection_id);
commit;
