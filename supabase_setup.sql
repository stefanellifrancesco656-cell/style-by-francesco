-- Esegui tutto questo SQL nel Supabase SQL Editor.
create extension if not exists pgcrypto;

create table if not exists public.clothing_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  category text not null,
  color text not null,
  brand text default '',
  style text default 'Casual',
  image_path text,
  created_at timestamptz not null default now()
);

create table if not exists public.outfits (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null default 'Il mio outfit',
  occasion text default 'Quotidiano',
  items uuid[] not null default '{}',
  created_at timestamptz not null default now()
);

alter table public.clothing_items enable row level security;
alter table public.outfits enable row level security;

drop policy if exists "Users manage their own clothing" on public.clothing_items;
create policy "Users manage their own clothing" on public.clothing_items
for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users manage their own outfits" on public.outfits;
create policy "Users manage their own outfits" on public.outfits
for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('wardrobe', 'wardrobe', true, 5242880, array['image/jpeg','image/png','image/webp','image/heic'])
on conflict (id) do update set public = true, file_size_limit = 5242880;

drop policy if exists "Users upload own wardrobe photos" on storage.objects;
create policy "Users upload own wardrobe photos" on storage.objects
for insert to authenticated with check (bucket_id = 'wardrobe' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "Users update own wardrobe photos" on storage.objects;
create policy "Users update own wardrobe photos" on storage.objects
for update to authenticated using (bucket_id = 'wardrobe' and (storage.foldername(name))[1] = auth.uid()::text)
with check (bucket_id = 'wardrobe' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "Users delete own wardrobe photos" on storage.objects;
create policy "Users delete own wardrobe photos" on storage.objects
for delete to authenticated using (bucket_id = 'wardrobe' and (storage.foldername(name))[1] = auth.uid()::text);
