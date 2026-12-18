-- HDupay v0.2.1 upgrade for existing installations.
-- Run this once before deploying the v0.2.1 application code.
-- New installations already include these changes in database/schema.sql.

ALTER TABLE `collection_tasks`
  ADD COLUMN `tx_progress_at` datetime NULL AFTER `required_confirmations`,
  ADD KEY `idx_status_id` (`status`, `id`),
  ADD KEY `idx_status_tx_progress` (`status`, `tx_progress_at`);

UPDATE `collection_tasks`
SET `tx_progress_at` = `updated_at`
WHERE `status` IN ('gas_funding', 'collecting')
  AND `tx_progress_at` IS NULL;
