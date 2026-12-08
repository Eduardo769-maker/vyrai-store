-- VYRAI starter schema. Execute only after creating a Supabase project.
create extension if not exists pgcrypto;

create table if not exists public.categories (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  slug text not null unique
);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  slug text not null unique,
  description text not null default '',
  price_cents integer not null check (price_cents >= 0),
  category_id uuid references public.categories(id),
  image_url text,
  active boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  created_at timestamptz not null default now()
);

-- Public visitors may read only active products. Writes are reserved for server-side
-- admin operations after roles and authorization policies have been reviewed.
alter table public.products enable row level security;
create policy "Anyone can read active products"
on public.products for select using (active = true);

alter table public.categories enable row level security;
create policy "Anyone can read categories"
on public.categories for select using (true);

alter table public.profiles enable row level security;
create policy "Users can read own profile"
on public.profiles for select using (auth.uid() = id);
create policy "Users can update own profile"
on public.profiles for update using (auth.uid() = id) with check (auth.uid() = id);
