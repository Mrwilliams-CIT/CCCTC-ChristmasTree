-- CCCTC Christmas Tree: Supabase setup
-- Paste this whole file into Supabase > SQL Editor > New query, change the PIN on the marked line, then Run.

create table if not exists public.ornament_votes (
  id          bigint generated always as identity primary key,
  lab_id      text not null,
  ornament_id text not null,
  created_at  timestamptz not null default now()
);

alter table public.ornament_votes enable row level security;

drop policy if exists "kiosk can vote" on public.ornament_votes;
create policy "kiosk can vote" on public.ornament_votes
  for insert to anon
  with check (lab_id ~ '^[a-z0-9-]{2,40}$' and ornament_id in ('a','b','c'));

create or replace view public.ornament_tallies as
  select lab_id, ornament_id, count(*)::int as votes
  from public.ornament_votes
  group by lab_id, ornament_id;

grant select on public.ornament_tallies to anon;

create schema if not exists private;
create table if not exists private.admin_pin (pin text not null);
delete from private.admin_pin;
insert into private.admin_pin (pin) values ('CHANGE-THIS-PIN');   -- <== pick your own number-only PIN

create or replace function public.reset_ornament_votes(p_pin text)
returns boolean
language plpgsql
security definer
set search_path = public, private
as $$
begin
  if exists (select 1 from private.admin_pin where pin = p_pin) then
    delete from public.ornament_votes;
    return true;
  end if;
  return false;
end;
$$;

revoke all on function public.reset_ornament_votes(text) from public;
grant execute on function public.reset_ornament_votes(text) to anon;
