-- Yalla Koran PostgreSQL Schema
-- Tracks devices, FCM tokens, favorites, notification preferences, cache snapshots, and API quota usage.

CREATE EXTENSION IF NOT EXISTS "pgcrypto";

CREATE TABLE IF NOT EXISTS devices (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    device_id VARCHAR(128) UNIQUE NOT NULL,
    fcm_token TEXT,
    platform VARCHAR(20) NOT NULL DEFAULT 'android',
    locale VARCHAR(10) NOT NULL DEFAULT 'ar',
    timezone VARCHAR(64) NOT NULL DEFAULT 'Africa/Casablanca',
    is_pro BOOLEAN NOT NULL DEFAULT FALSE,
    pro_expires_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS favorites (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    device_id VARCHAR(128) NOT NULL REFERENCES devices(device_id) ON DELETE CASCADE,
    item_type VARCHAR(20) NOT NULL CHECK (item_type IN ('match', 'team', 'league')),
    item_id VARCHAR(64) NOT NULL,
    display_name VARCHAR(160) NOT NULL,
    notify_pre_match BOOLEAN NOT NULL DEFAULT TRUE,
    pre_match_minutes INT NOT NULL DEFAULT 15 CHECK (pre_match_minutes IN (10, 15, 30, 60)),
    notify_goals BOOLEAN NOT NULL DEFAULT TRUE,
    notify_kickoff BOOLEAN NOT NULL DEFAULT TRUE,
    notify_red_cards BOOLEAN NOT NULL DEFAULT FALSE,
    notify_full_time BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (device_id, item_type, item_id)
);

CREATE INDEX IF NOT EXISTS idx_favorites_device ON favorites(device_id);
CREATE INDEX IF NOT EXISTS idx_favorites_item ON favorites(item_type, item_id);

CREATE TABLE IF NOT EXISTS api_cache_snapshots (
    cache_key VARCHAR(255) PRIMARY KEY,
    provider VARCHAR(40) NOT NULL,
    payload JSONB NOT NULL,
    fetched_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ NOT NULL
);

CREATE TABLE IF NOT EXISTS notification_logs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    device_id VARCHAR(128) REFERENCES devices(device_id) ON DELETE SET NULL,
    match_id VARCHAR(64) NOT NULL,
    event_type VARCHAR(32) NOT NULL,
    event_fingerprint VARCHAR(160) UNIQUE NOT NULL,
    title VARCHAR(160) NOT NULL,
    body TEXT NOT NULL,
    sent_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    status VARCHAR(24) NOT NULL DEFAULT 'queued'
);

CREATE TABLE IF NOT EXISTS api_quota_usage (
    usage_date DATE PRIMARY KEY,
    provider VARCHAR(40) NOT NULL,
    requests_made INT NOT NULL DEFAULT 0,
    cache_hits INT NOT NULL DEFAULT 0,
    cache_misses INT NOT NULL DEFAULT 0,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
