create table if not exists public.users_profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  full_name text not null default '',
  phone text,
  role text not null default 'client'
    check (role in ('client', 'merchant', 'driver', 'admin')),
  created_at timestamptz not null default now(),
  is_active boolean not null default true
);

alter table public.users_profiles enable row level security;

drop policy if exists "Users can read own profile" on public.users_profiles;
create policy "Users can read own profile"
on public.users_profiles
for select
using (auth.uid() = id);

drop policy if exists "Users can insert own profile" on public.users_profiles;
create policy "Users can insert own profile"
on public.users_profiles
for insert
with check (auth.uid() = id);

drop policy if exists "Users can update own profile" on public.users_profiles;
create policy "Users can update own profile"
on public.users_profiles
for update
using (auth.uid() = id)
with check (auth.uid() = id);

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.users_profiles (id, full_name, phone, role)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'full_name', ''),
    new.raw_user_meta_data ->> 'phone',
    coalesce(new.raw_user_meta_data ->> 'role', 'client')
  )
  on conflict (id) do update set
    full_name = excluded.full_name,
    phone = excluded.phone,
    role = excluded.role;

  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
after insert on auth.users
for each row execute procedure public.handle_new_user();

