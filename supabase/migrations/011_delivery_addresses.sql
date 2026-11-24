-- CoffeeShop — Saved delivery addresses
-- Run after 000_auth_profiles.sql (requires auth.users).
-- set_updated_at is created in 009_payment_methods.sql; create or replace keeps this file safe to run after it.

-- ---------------------------------------------------------------------------
-- Table
-- ---------------------------------------------------------------------------

create table if not exists public.delivery_addresses (
    id uuid primary key default gen_random_uuid(),
    user_id uuid not null references auth.users (id) on delete cascade,
    label text not null
        check (char_length(trim(label)) between 1 and 60),
    category text not null
        check (category in ('home', 'office', 'parents', 'family')),
    street text not null
        check (char_length(trim(street)) between 1 and 200),
    details text not null default ''
        check (char_length(details) <= 200),
    latitude double precision,
    longitude double precision,
    is_default boolean not null default false,
    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now(),
    constraint delivery_addresses_coordinates_check check (
        (latitude is null and longitude is null)
        or (
            latitude between -90 and 90
            and longitude between -180 and 180
        )
    )
);

comment on table public.delivery_addresses is
    'Saved delivery destinations for a user. At most one row per user has is_default = true.';

create index if not exists delivery_addresses_user_id_idx
    on public.delivery_addresses (user_id);

create unique index if not exists delivery_addresses_one_default_per_user_idx
    on public.delivery_addresses (user_id)
    where is_default = true;

-- ---------------------------------------------------------------------------
-- updated_at trigger
-- ---------------------------------------------------------------------------

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
    new.updated_at = now();
    return new;
end;
$$;

drop trigger if exists delivery_addresses_set_updated_at on public.delivery_addresses;
create trigger delivery_addresses_set_updated_at
    before update on public.delivery_addresses
    for each row
    execute function public.set_updated_at();

-- ---------------------------------------------------------------------------
-- Row Level Security — owner only
-- ---------------------------------------------------------------------------

alter table public.delivery_addresses enable row level security;

create policy "delivery_addresses_select_own"
    on public.delivery_addresses
    for select
    to authenticated
    using (auth.uid() = user_id);

create policy "delivery_addresses_insert_own"
    on public.delivery_addresses
    for insert
    to authenticated
    with check (auth.uid() = user_id);

create policy "delivery_addresses_update_own"
    on public.delivery_addresses
    for update
    to authenticated
    using (auth.uid() = user_id)
    with check (auth.uid() = user_id);

create policy "delivery_addresses_delete_own"
    on public.delivery_addresses
    for delete
    to authenticated
    using (auth.uid() = user_id);

grant select, insert, update, delete on public.delivery_addresses to authenticated;
