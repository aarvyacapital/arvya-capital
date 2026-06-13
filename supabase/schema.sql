-- Arvya Capital Supabase Schema
-- Run this in Supabase SQL Editor after creating your project.

create extension if not exists "pgcrypto";

create or replace function public.is_admin()
returns boolean
language sql
stable
as $$
  select coalesce((auth.jwt() ->> 'email') = 'bhaxeno@gmail.com', false);
$$;

create table if not exists public.listings (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text not null check (category in ('Cars','Bikes','Scooters','Houses','Land','Phones','Laptops')),
  price numeric not null default 0,
  location text not null,
  description text not null,
  image_url text,
  status text not null default 'pending' check (status in ('pending','approved','rejected')),
  featured boolean not null default false,
  user_id uuid references auth.users(id) on delete set null,
  contact_name text,
  contact_phone text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.inquiries (
  id uuid primary key default gen_random_uuid(),
  listing_id uuid references public.listings(id) on delete set null,
  name text not null,
  email text,
  phone text,
  message text not null,
  created_at timestamptz not null default now()
);

create table if not exists public.site_content (
  id uuid primary key default gen_random_uuid(),
  key text unique not null,
  value text not null,
  updated_at timestamptz not null default now()
);

create table if not exists public.favorites (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete cascade not null,
  listing_id uuid references public.listings(id) on delete cascade not null,
  created_at timestamptz not null default now(),
  unique(user_id, listing_id)
);

alter table public.listings enable row level security;
alter table public.inquiries enable row level security;
alter table public.site_content enable row level security;
alter table public.favorites enable row level security;

drop policy if exists "Public can view approved listings" on public.listings;
create policy "Public can view approved listings" on public.listings for select using (status='approved' or public.is_admin() or auth.uid()=user_id);

drop policy if exists "Users can submit listings" on public.listings;
create policy "Users can submit listings" on public.listings for insert with check (auth.uid() is not null or user_id is null);

drop policy if exists "Admins can manage listings" on public.listings;
create policy "Admins can manage listings" on public.listings for all using (public.is_admin()) with check (public.is_admin());

drop policy if exists "Users can update own pending listings" on public.listings;
create policy "Users can update own pending listings" on public.listings for update using (auth.uid()=user_id and status='pending') with check (auth.uid()=user_id and status='pending');

drop policy if exists "Anyone can create inquiries" on public.inquiries;
create policy "Anyone can create inquiries" on public.inquiries for insert with check (true);

drop policy if exists "Admins can read inquiries" on public.inquiries;
create policy "Admins can read inquiries" on public.inquiries for select using (public.is_admin());

drop policy if exists "Admins manage content" on public.site_content;
create policy "Admins manage content" on public.site_content for all using (public.is_admin()) with check (public.is_admin());

drop policy if exists "Public reads content" on public.site_content;
create policy "Public reads content" on public.site_content for select using (true);

drop policy if exists "Users manage favorites" on public.favorites;
create policy "Users manage favorites" on public.favorites for all using (auth.uid()=user_id) with check (auth.uid()=user_id);

insert into public.site_content(key,value) values
('hero_title','Premium deals with Arvya Capital'),
('hero_subtitle','Buy, sell and exchange cars, bikes, scooters, houses, land, phones and laptops in Nepal.'),
('commission_above','Deals above रु 2 Crore: 2% commission'),
('commission_below','Deals below रु 2 Crore: 3% commission')
on conflict (key) do nothing;

insert into public.listings(title,category,price,location,description,image_url,status,featured) values
('Toyota Fortuner 4x4','Cars',14500000,'Kathmandu, Nepal','Premium sample listing. Replace with real listing from admin panel.',null,'approved',true),
('Modern Family House','Houses',22500000,'Hattigauda, Kathmandu','Premium house sample listing. Replace with real listing from admin panel.',null,'approved',true),
('Residential Land','Land',5500000,'Kathmandu, Nepal','Land sample listing. Replace with real listing from admin panel.',null,'approved',true)
on conflict do nothing;
