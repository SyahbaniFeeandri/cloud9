-- ============================================
-- Cloud9 rebrand migration for an existing database
-- ============================================
-- Database and bucket names intentionally stay the same (`fincloud_db`,
-- `fincloud-receipts`) so existing data keeps working. Only the demo account
-- identities changed from @fincloud.local to @cloud9.local, which is what the
-- login form and the demo buttons in the UI now use.
--
-- Run once after upgrading an existing Docker stack:
--   docker compose exec -T mariadb mariadb -uroot -p"$MARIADB_ROOT_PASSWORD" \
--     < database/migrations/001-rebrand-cloud9.sql
--
-- Fresh installs do not need this: database/seed.sql already contains the
-- Cloud9 identities.
-- ============================================

USE fincloud_db;

UPDATE users
SET email = 'user@cloud9.local',
    name  = 'Andi Cloud9'
WHERE email = 'user@fincloud.local';

UPDATE users
SET email = 'admin@cloud9.local'
WHERE email = 'admin@fincloud.local';

-- Show the final demo accounts.
SELECT id, name, email, role_id FROM users ORDER BY id;
