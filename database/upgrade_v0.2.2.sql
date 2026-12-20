-- HDupay v0.2.2 upgrade for existing installations.
-- Run this once before deploying the v0.2.2 application code.
-- New installations already include these changes in database/schema.sql.

ALTER TABLE `admin_users`
  ADD COLUMN `must_change_password` tinyint(1) NOT NULL DEFAULT 0 AFTER `status`;

-- Force a password change on next login for the default admin account, but
-- only if it still uses the shipped default password. Accounts whose password
-- has already been changed are left untouched.
UPDATE `admin_users`
SET `must_change_password` = 1
WHERE `username` = 'admin'
  AND `password_hash` = '$2y$12$m3h/OgYsAFMIJB70Dgqsk.ivasPQlN5czHTa.MnT5ybzVd6SaVufm';
