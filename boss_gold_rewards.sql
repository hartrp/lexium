begin;

alter table public.bosses
  add column if not exists gold_reward integer;

alter table public.dungeon_progress
  add column if not exists gold_reward integer;

-- Keep the gold already reflected in players' balances for completed bosses.
update public.dungeon_progress d
set gold_reward = coalesce(b.reward, 0)
from public.bosses b
where d.boss = b.position
  and d.gold_reward is null;

update public.dungeon_progress
set gold_reward = 0
where gold_reward is null;

-- Reduce future boss gold to 40% of its XP reward; masters can tune each boss.
update public.bosses
set gold_reward = case
  when coalesce(reward, 0) <= 0 then 0
  else greatest(1, round(reward * 0.4)::integer)
end
where gold_reward is null;

create or replace function public.default_boss_gold_reward()
returns trigger
language plpgsql
set search_path = public, pg_temp
as $$
begin
  if new.gold_reward is null then
    new.gold_reward := case
      when coalesce(new.reward, 0) <= 0 then 0
      else greatest(1, round(new.reward * 0.4)::integer)
    end;
  end if;
  return new;
end;
$$;

drop trigger if exists bosses_default_gold_reward on public.bosses;
create trigger bosses_default_gold_reward
  before insert or update on public.bosses
  for each row execute function public.default_boss_gold_reward();

create or replace function public.snapshot_dungeon_gold_reward()
returns trigger
language plpgsql
set search_path = public, pg_temp
as $$
begin
  if new.gold_reward is null then
    select b.gold_reward
      into new.gold_reward
      from public.bosses b
      where b.position = new.boss;
    new.gold_reward := coalesce(new.gold_reward, 0);
  end if;
  return new;
end;
$$;

drop trigger if exists dungeon_progress_snapshot_gold_reward on public.dungeon_progress;
create trigger dungeon_progress_snapshot_gold_reward
  before insert or update on public.dungeon_progress
  for each row execute function public.snapshot_dungeon_gold_reward();

alter table public.bosses
  alter column gold_reward drop default,
  alter column gold_reward set not null;

alter table public.dungeon_progress
  alter column gold_reward drop default,
  alter column gold_reward set not null;

commit;
