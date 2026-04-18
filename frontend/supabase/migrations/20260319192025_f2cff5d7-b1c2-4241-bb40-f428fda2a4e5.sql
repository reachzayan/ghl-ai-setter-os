-- This is a one-time data fix, updating subscription status
UPDATE profiles SET subscription_status = 'active', subscription_start_date = now() WHERE email = 'operator@example.com';
UPDATE clients SET subscription_status = 'active', subscription_start_date = now() WHERE agency_id = (SELECT agency_id FROM profiles WHERE email = 'operator@example.com');