create table if not exists public.user_profile_cosmetics (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  slot text not null check (slot in ('plate', 'companion', 'seal')),
  cosmetic text not null,
  source text not null default 'adviento',
  equipped boolean not null default false,
  created_at timestamptz not null default now(),
  constraint user_profile_cosmetics_unique_item unique (user_id, slot, cosmetic)
);

create unique index if not exists user_profile_cosmetics_one_equipped_per_slot
  on public.user_profile_cosmetics (user_id, slot)
  where equipped;

alter table public.user_profile_cosmetics enable row level security;

drop policy if exists "Profile cosmetics are visible to the guild" on public.user_profile_cosmetics;
create policy "Profile cosmetics are visible to the guild"
  on public.user_profile_cosmetics for select to authenticated
  using (true);

drop policy if exists "Users can add their own profile cosmetics" on public.user_profile_cosmetics;
create policy "Users can add their own profile cosmetics"
  on public.user_profile_cosmetics for insert to authenticated
  with check (user_id = auth.uid());

drop policy if exists "Users can equip their own profile cosmetics" on public.user_profile_cosmetics;
create policy "Users can equip their own profile cosmetics"
  on public.user_profile_cosmetics for update to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());

drop policy if exists "Dungeon masters can manage profile cosmetics" on public.user_profile_cosmetics;
create policy "Dungeon masters can manage profile cosmetics"
  on public.user_profile_cosmetics for all to authenticated
  using (exists (
    select 1 from public.profiles p
    where p.id = auth.uid() and p.is_dm
  ))
  with check (exists (
    select 1 from public.profiles p
    where p.id = auth.uid() and p.is_dm
  ));

grant select, insert, update, delete on public.user_profile_cosmetics to authenticated;
