-- Stride Together: run once in a NEW dedicated Supabase project SQL editor.
-- Do not run this against an unrelated existing app database.
begin;
create table public.stride_pairs (
  id uuid primary key default gen_random_uuid(),
  invite uuid not null unique default gen_random_uuid(),
  created_at timestamptz not null default now()
);
create table public.stride_members (
  id uuid primary key references auth.users(id) on delete cascade,
  pair_id uuid not null references public.stride_pairs(id) on delete cascade,
  state jsonb not null check (jsonb_typeof(state) = 'object'),
  created_at timestamptz not null default now()
);
create index stride_members_pair_idx on public.stride_members(pair_id);
alter table public.stride_pairs enable row level security;
alter table public.stride_members enable row level security;
revoke all on public.stride_pairs, public.stride_members from anon, authenticated;
grant select on public.stride_pairs, public.stride_members to authenticated;
grant update(state) on public.stride_members to authenticated;
-- Returns only the authenticated caller's own pair; avoids recursive RLS.
create function public.stride_my_pair() returns uuid
language sql stable security definer set search_path = '' as $$
  select pair_id from public.stride_members where id = auth.uid()
$$;
revoke all on function public.stride_my_pair() from public, anon;
grant execute on function public.stride_my_pair() to authenticated;
create policy stride_read_pair on public.stride_pairs for select to authenticated
using (id = public.stride_my_pair());
create policy stride_read_members on public.stride_members for select to authenticated
using (pair_id = public.stride_my_pair());
create policy stride_update_self on public.stride_members for update to authenticated
using (id = auth.uid()) with check (id = auth.uid());
-- Create a team or join a team using a random private invitation. Two members maximum.
create function public.stride_join(invite_code text, initial_state jsonb) returns uuid
language plpgsql security definer set search_path = '' as $$
declare
  caller uuid := auth.uid();
  team uuid;
  capacity integer;
begin
  if caller is null then raise exception 'Sign in first'; end if;
  if jsonb_typeof(initial_state) is distinct from 'object' then raise exception 'Invalid profile'; end if;
  perform pg_catalog.pg_advisory_xact_lock(pg_catalog.hashtextextended(caller::text, 0));
  select pair_id into team from public.stride_members where id = caller;
  if team is not null then return team; end if;
  if invite_code is null or btrim(invite_code) = '' then
    insert into public.stride_pairs default values returning id into team;
  else
    select id into team from public.stride_pairs where invite::text = lower(btrim(invite_code)) for update;
    if team is null then raise exception 'Invite code not found'; end if;
    select count(*) into capacity from public.stride_members where pair_id = team;
    if capacity >= 2 then raise exception 'This team already has two members'; end if;
  end if;
  insert into public.stride_members(id, pair_id, state) values(caller, team, initial_state);
  return team;
end;
$$;
revoke all on function public.stride_join(text,jsonb) from public, anon;
grant execute on function public.stride_join(text,jsonb) to authenticated;
commit;
