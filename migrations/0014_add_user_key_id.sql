-- Required by Bitwarden clients >= 2026.9:
-- POST /api/accounts/key-management/user-key-id backfills the id of the current user key.
-- Existing databases need this column; fresh deployments get it from sql/schema.sql.
ALTER TABLE users ADD COLUMN key_id TEXT;
