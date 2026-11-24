-- CoffeeShop — Seed sample delivery addresses for local / demo testing
-- Run AFTER:
--   1) 011_delivery_addresses.sql
--   2) You have at least one user in Authentication → Users (sign up in the app)
--
-- Replace the email below with your Supabase Auth email.

do $$
declare
    target_user_id uuid;
begin
    select id
      into target_user_id
      from auth.users
     where email = 'YOUR_EMAIL@example.com'  -- ← replace with your Supabase Auth email
     limit 1;

    if target_user_id is null then
        raise exception
            'No auth.users row for that email. Sign up in the app first, then update the email in this script.';
    end if;

    -- Idempotent: remove previous seed rows for this user (fixed demo IDs)
    delete from public.delivery_addresses
     where user_id = target_user_id
       and id in (
           'd4000001-0001-4001-8001-000000000001',
           'd4000001-0001-4001-8001-000000000002',
           'd4000001-0001-4001-8001-000000000003'
       );

    insert into public.delivery_addresses (
        id,
        user_id,
        label,
        category,
        street,
        details,
        latitude,
        longitude,
        is_default
    ) values
        (
            'd4000001-0001-4001-8001-000000000001',
            target_user_id,
            'Home',
            'home',
            '123 Market Street',
            'Apt 4B',
            37.7749,
            -122.4194,
            true
        ),
        (
            'd4000001-0001-4001-8001-000000000002',
            target_user_id,
            'Office',
            'office',
            '500 Howard Street',
            'Floor 12',
            37.7890,
            -122.4010,
            false
        ),
        (
            'd4000001-0001-4001-8001-000000000003',
            target_user_id,
            'Parents',
            'parents',
            '88 Oak Street',
            '',
            37.8044,
            -122.2712,
            false
        );
end $$;
