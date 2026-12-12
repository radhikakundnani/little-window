create table if not exists public.pins (
  id         text primary key,
  user_id    uuid not null default auth.uid() references auth.users on delete cascade,
  month      text not null,
  date       date not null,
  caption    text default '',
  tilt       real default 0,
  path       text not null,
  created_at timestamptz not null default now()
);
create index if not exists pins_user_month on public.pins (user_id, month);

alter table public.pins enable row level security;

drop policy if exists "own pins: read"   on public.pins;
drop policy if exists "own pins: add"    on public.pins;
drop policy if exists "own pins: edit"   on public.pins;
drop policy if exists "own pins: delete" on public.pins;
create policy "own pins: read"   on public.pins for select using (auth.uid() = user_id);
create policy "own pins: add"    on public.pins for insert with check (auth.uid() = user_id);
create policy "own pins: edit"   on public.pins for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own pins: delete" on public.pins for delete using (auth.uid() = user_id);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('pins', 'pins', false, 5242880, array['image/jpeg','image/png','image/webp'])
on conflict (id) do nothing;

drop policy if exists "own photos: read"   on storage.objects;
drop policy if exists "own photos: add"    on storage.objects;
drop policy if exists "own photos: edit"   on storage.objects;
drop policy if exists "own photos: delete" on storage.objects;
create policy "own photos: read"   on storage.objects for select using (bucket_id = 'pins' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "own photos: add"    on storage.objects for insert with check (bucket_id = 'pins' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "own photos: edit"   on storage.objects for update using (bucket_id = 'pins' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "own photos: delete" on storage.objects for delete using (bucket_id = 'pins' and (storage.foldername(name))[1] = auth.uid()::text);

-- public walls
create table if not exists public.profiles (
  id uuid primary key default auth.uid() references auth.users on delete cascade,
  handle text unique not null check (handle ~ '^[a-z0-9_.]{2,24}$'),
  is_public boolean not null default false,
  updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
create policy "profiles: read public or own" on public.profiles for select using (is_public or id = auth.uid());
create policy "profiles: add own" on public.profiles for insert with check (id = auth.uid());
create policy "profiles: edit own" on public.profiles for update using (id = auth.uid()) with check (id = auth.uid());

alter table public.pins add column if not exists art boolean not null default false;

create policy "pins: read public walls" on public.pins for select
  using (exists (select 1 from public.profiles p where p.id = pins.user_id and p.is_public));

create policy "pin photos: read public walls" on storage.objects for select
  using (bucket_id = 'pins' and exists (select 1 from public.profiles p where p.id::text = (storage.foldername(name))[1] and p.is_public));
