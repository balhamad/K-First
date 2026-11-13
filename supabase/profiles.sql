create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  first_name text not null,
  last_name text not null,
  date_of_birth date,
  dorm text,
  created_at timestamptz not null default now()
);

alter table public.profiles
  add column if not exists date_of_birth date,
  add column if not exists dorm text;

create or replace function public.get_dorm_options()
returns text[]
language sql
stable
security invoker
set search_path = ''
as $$
  select array(
    select dorm::text
    from unnest(pg_catalog.enum_range(null::public.dorms))
      with ordinality as options(dorm, ordinal)
    order by ordinal
  );
$$;

revoke all on function public.get_dorm_options() from public, anon, authenticated;
grant execute on function public.get_dorm_options() to anon, authenticated;

create table if not exists public.saved_pages (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  page_key text not null,
  created_at timestamptz not null default now(),
  unique (user_id, page_key)
);

alter table public.saved_pages enable row level security;

grant select, insert, delete on table public.saved_pages to authenticated;

drop policy if exists "Users can view their saved pages" on public.saved_pages;
create policy "Users can view their saved pages"
on public.saved_pages for select
to authenticated
using ((select auth.uid()) = user_id);

drop policy if exists "Users can save their own pages" on public.saved_pages;
create policy "Users can save their own pages"
on public.saved_pages for insert
to authenticated
with check ((select auth.uid()) = user_id);

drop policy if exists "Users can remove their own saved pages" on public.saved_pages;
create policy "Users can remove their own saved pages"
on public.saved_pages for delete
to authenticated
using ((select auth.uid()) = user_id);

alter table public.profiles enable row level security;

grant select, update on table public.profiles to authenticated;

drop policy if exists "Users can view their own profile" on public.profiles;
create policy "Users can view their own profile"
on public.profiles for select
to authenticated
using ((select auth.uid()) = id);

drop policy if exists "Users can update their own profile" on public.profiles;
create policy "Users can update their own profile"
on public.profiles for update
to authenticated
using ((select auth.uid()) = id)
with check ((select auth.uid()) = id);

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (
    id,
    first_name,
    last_name,
    date_of_birth,
    dorm
  )
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'first_name', ''),
    coalesce(new.raw_user_meta_data ->> 'last_name', ''),
    nullif(new.raw_user_meta_data ->> 'date_of_birth', '')::date,
    nullif(new.raw_user_meta_data ->> 'dorm', '')
  )
  on conflict (id) do nothing;

  return new;
end;
$$;

revoke all on function public.handle_new_user() from public, anon, authenticated;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
after insert on auth.users
for each row execute procedure public.handle_new_user();

drop table if exists public."user";
