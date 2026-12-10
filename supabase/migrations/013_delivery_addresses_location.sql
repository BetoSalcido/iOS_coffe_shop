-- CoffeeShop — City, state, postal code, and delivery instructions
-- Run after 012_delivery_addresses_seed.sql.
--
-- Adds the columns, then fills the three demo rows from 012.
-- Any other existing row keeps an empty string.

alter table public.delivery_addresses
    add column if not exists zip_code text not null default '',
    add column if not exists city text not null default '',
    add column if not exists state text not null default '',
    add column if not exists instructions text not null default '';

alter table public.delivery_addresses
    drop constraint if exists delivery_addresses_zip_code_check;
alter table public.delivery_addresses
    add constraint delivery_addresses_zip_code_check
    check (char_length(zip_code) <= 10);

alter table public.delivery_addresses
    drop constraint if exists delivery_addresses_city_check;
alter table public.delivery_addresses
    add constraint delivery_addresses_city_check
    check (char_length(city) <= 80);

alter table public.delivery_addresses
    drop constraint if exists delivery_addresses_state_check;
alter table public.delivery_addresses
    add constraint delivery_addresses_state_check
    check (char_length(state) <= 40);

alter table public.delivery_addresses
    drop constraint if exists delivery_addresses_instructions_check;
alter table public.delivery_addresses
    add constraint delivery_addresses_instructions_check
    check (char_length(instructions) <= 200);

comment on column public.delivery_addresses.zip_code is
    'Postal code. Empty string when unknown.';
comment on column public.delivery_addresses.city is
    'City or municipality. Empty string when unknown.';
comment on column public.delivery_addresses.state is
    'State or region. Empty string when unknown.';
comment on column public.delivery_addresses.instructions is
    'Drop-off notes for the courier. Empty string when unused.';

-- Home — 123 Market Street, San Francisco
update public.delivery_addresses
set
    zip_code = '94105',
    city = 'San Francisco',
    state = 'CA',
    instructions = 'Ring the doorbell'
where id = 'd4000001-0001-4001-8001-000000000001';

-- Office — 500 Howard Street, San Francisco
update public.delivery_addresses
set
    zip_code = '94105',
    city = 'San Francisco',
    state = 'CA',
    instructions = 'Call when you arrive'
where id = 'd4000001-0001-4001-8001-000000000002';

-- Parents — 88 Oak Street, Oakland
update public.delivery_addresses
set
    zip_code = '94607',
    city = 'Oakland',
    state = 'CA',
    instructions = ''
where id = 'd4000001-0001-4001-8001-000000000003';
