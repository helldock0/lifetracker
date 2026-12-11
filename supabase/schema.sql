-- Lifetracker schema. Tables are locked; phones only reach them through the lt_* functions,
-- which check the group/admin code first (the publishable key in index.html is public).

create table settings (
  id int primary key default 1 check (id = 1),
  group_code text not null,
  admin_code text not null
);

create table people (
  id uuid primary key default gen_random_uuid(),
  name text not null check (length(trim(name)) between 1 and 40),
  hidden boolean not null default false,
  created_at timestamptz not null default now()
);

create table activities (
  id uuid primary key default gen_random_uuid(),
  name text not null check (length(trim(name)) between 1 and 40),
  emoji text not null default '' check (length(emoji) <= 16),
  hidden boolean not null default false,
  created_at timestamptz not null default now()
);

create table sessions (
  id bigint generated always as identity primary key,
  person_id uuid not null references people(id),
  activity_id uuid not null references activities(id),
  started_at timestamptz not null default now(),
  ended_at timestamptz,
  check (ended_at is null or ended_at >= started_at)
);
-- one running activity per person, enforced even on double taps
create unique index sessions_one_running on sessions(person_id) where ended_at is null;
create index sessions_ended on sessions(ended_at);

alter table settings enable row level security;
alter table people enable row level security;
alter table activities enable row level security;
alter table sessions enable row level security;
revoke all on settings, people, activities, sessions from anon, authenticated;

-- 'admin', 'member' or null
create function lt_role(p_code text) returns text
language sql stable security definer set search_path = public as $$
  select case when admin_code = p_code then 'admin' when group_code = p_code then 'member' end
  from settings where id = 1
$$;
revoke execute on function lt_role(text) from public, anon, authenticated;

-- Everything a phone needs: people, activities and sessions still open or ended after p_since.
create function lt_state(p_code text, p_since timestamptz) returns json
language plpgsql stable security definer set search_path = public as $$
declare r text := lt_role(p_code);
begin
  if r is null then raise exception 'wrong code' using errcode = '28000'; end if;
  return json_build_object(
    'now', now(),  -- lets phones correct for a wrong clock
    'admin', r = 'admin',
    'people', (select coalesce(json_agg(p order by p.created_at, p.id), '[]') from people p),
    'activities', (select coalesce(json_agg(a order by a.created_at, a.id), '[]') from activities a),
    'sessions', (select coalesce(json_agg(s order by s.started_at), '[]') from sessions s
                 where s.ended_at is null or s.ended_at > p_since)
  );
end $$;

-- Stop the person's running activity and start p_activity.
-- Tapping the activity that is already running (or passing null) just stops it.
create function lt_switch(p_code text, p_person uuid, p_activity uuid) returns void
language plpgsql security definer set search_path = public as $$
declare cur uuid;
begin
  if lt_role(p_code) is null then raise exception 'wrong code' using errcode = '28000'; end if;
  update sessions set ended_at = now()
    where person_id = p_person and ended_at is null
    returning activity_id into cur;
  if p_activity is not null and p_activity is distinct from cur then
    insert into sessions(person_id, activity_id) values (p_person, p_activity);
  end if;
end $$;

-- Admin: add (p_id null) or edit a person or an activity. Nothing is deleted, only hidden,
-- so old totals stay right.
create function lt_admin_save(p_code text, p_kind text, p_id uuid, p_name text, p_emoji text, p_hidden boolean)
returns void
language plpgsql security definer set search_path = public as $$
begin
  if lt_role(p_code) is distinct from 'admin' then raise exception 'wrong code' using errcode = '28000'; end if;
  if p_kind = 'activity' then
    if p_id is null then
      insert into activities(name, emoji, hidden) values (trim(p_name), coalesce(p_emoji, ''), coalesce(p_hidden, false));
    else
      update activities set name = trim(p_name), emoji = coalesce(p_emoji, ''), hidden = coalesce(p_hidden, false) where id = p_id;
    end if;
  elsif p_kind = 'person' then
    if p_id is null then
      insert into people(name, hidden) values (trim(p_name), coalesce(p_hidden, false));
    else
      update people set name = trim(p_name), hidden = coalesce(p_hidden, false) where id = p_id;
    end if;
  else
    raise exception 'unknown kind %', p_kind;
  end if;
end $$;

-- Random codes (first 8/12 hex chars of a v4 uuid are fully random). Read them from the dashboard.
insert into settings(group_code, admin_code) values (
  upper(substr(replace(gen_random_uuid()::text, '-', ''), 1, 8)),
  upper(substr(replace(gen_random_uuid()::text, '-', ''), 1, 12))
);

-- staggered created_at keeps this order on screen (one insert would give them all the same time)
insert into activities(name, emoji, created_at) values
  ('Study', '📚', now()), ('Gym', '🏋️', now() + interval '1 ms'), ('Cooking', '🍳', now() + interval '2 ms'),
  ('Fun', '🎮', now() + interval '3 ms'), ('Sleep', '😴', now() + interval '4 ms'), ('Other', '✨', now() + interval '5 ms');
