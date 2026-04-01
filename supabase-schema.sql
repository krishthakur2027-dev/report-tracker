create table if not exists public.reports (
  id text primary key,
  client text not null,
  consultant text default '',
  quarter text default '',
  primary_analyst text default '',
  backup_analyst text default '',
  stage text default 'Initial Template Ready',
  due_date date,
  first_review_date date,
  peer_review_date date,
  finalize_date date,
  sent_date date,
  priority text default 'Medium',
  notes text default '',
  updated_at timestamptz not null default now()
);

create table if not exists public.team_members (
  name text primary key,
  sort_order integer not null default 0,
  updated_at timestamptz not null default now()
);

create or replace function public.touch_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists reports_touch_updated_at on public.reports;
create trigger reports_touch_updated_at
before update on public.reports
for each row
execute function public.touch_updated_at();

drop trigger if exists team_members_touch_updated_at on public.team_members;
create trigger team_members_touch_updated_at
before update on public.team_members
for each row
execute function public.touch_updated_at();

alter table public.reports enable row level security;
alter table public.team_members enable row level security;

drop policy if exists "allow anon team access reports" on public.reports;
create policy "allow anon team access reports"
on public.reports
for all
using (true)
with check (true);

drop policy if exists "allow anon team access team_members" on public.team_members;
create policy "allow anon team access team_members"
on public.team_members
for all
using (true)
with check (true);
