-- Run this once in your Supabase Project -> SQL Editor

create table if not exists public.panpad_rooms (
  room_hash text primary key,
  note text default '',
  updated_at timestamptz default now()
);

create table if not exists public.panpad_files (
  id text primary key,
  room_hash text not null,
  file_name text not null,
  file_size bigint not null default 0,
  mime_type text default 'application/octet-stream',
  storage_path text not null,
  created_at timestamptz default now(),
  expires_at timestamptz not null default (now() + interval '24 hours')
);

create index if not exists idx_panpad_files_room_hash on public.panpad_files (room_hash);
create index if not exists idx_panpad_files_expires_at on public.panpad_files (expires_at);

grant all on public.panpad_rooms to anon, authenticated;
grant all on public.panpad_files to anon, authenticated;

alter table public.panpad_rooms enable row level security;
alter table public.panpad_files enable row level security;

drop policy if exists "panpad_rooms_all" on public.panpad_rooms;
drop policy if exists "panpad_files_all" on public.panpad_files;
create policy "panpad_rooms_all" on public.panpad_rooms for all to anon, authenticated using (true) with check (true);
create policy "panpad_files_all" on public.panpad_files for all to anon, authenticated using (true) with check (true);

insert into storage.buckets (id, name, public, file_size_limit)
values ('panpad-files', 'panpad-files', false, 52428800)
on conflict (id) do nothing;

drop policy if exists "panpad_storage_select" on storage.objects;
drop policy if exists "panpad_storage_insert" on storage.objects;
drop policy if exists "panpad_storage_update" on storage.objects;
drop policy if exists "panpad_storage_delete" on storage.objects;

create policy "panpad_storage_select" on storage.objects for select to anon, authenticated using (bucket_id = 'panpad-files');
create policy "panpad_storage_insert" on storage.objects for insert to anon, authenticated with check (bucket_id = 'panpad-files');
create policy "panpad_storage_update" on storage.objects for update to anon, authenticated using (bucket_id = 'panpad-files') with check (bucket_id = 'panpad-files');
create policy "panpad_storage_delete" on storage.objects for delete to anon, authenticated using (bucket_id = 'panpad-files');

create or replace function public.cleanup_expired_panpad_files()
returns integer
language plpgsql
security definer
as $$
declare
  deleted_count integer := 0;
begin
  delete from storage.objects
  where bucket_id = 'panpad-files'
    and name in (
      select storage_path from public.panpad_files where expires_at <= now()
    );

  with deleted as (
    delete from public.panpad_files
    where expires_at <= now()
    returning id
  )
  select count(*) into deleted_count from deleted;

  delete from public.panpad_rooms r
  where r.updated_at <= now() - interval '24 hours'
    and not exists (select 1 from public.panpad_files f where f.room_hash = r.room_hash);

  return deleted_count;
end;
$$;

grant execute on function public.cleanup_expired_panpad_files() to anon, authenticated;
