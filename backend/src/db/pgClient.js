const { Pool } = require('pg');
const config = require('../config');

class DatabaseManager {
  constructor() {
    this.pool = null;
    this.isConnected = false;
    this.memoryFavorites = new Map();
    this.memoryDevices = new Map();
  }

  async connect() {
    try {
      this.pool = new Pool({
        connectionString: config.databaseUrl,
        max: 10,
        connectionTimeoutMillis: 2500,
      });
      await this.pool.query('SELECT 1');
      this.isConnected = true;
      console.log('[DB] Connected to PostgreSQL');
    } catch (err) {
      this.isConnected = false;
      console.warn(
        `[DB] PostgreSQL unavailable (${err.message}). Using volatile memory store for dev.`
      );
    }
  }

  async upsertDevice({ deviceId, fcmToken, locale = 'ar', timezone = 'Africa/Casablanca' }) {
    if (this.isConnected) {
      const res = await this.pool.query(
        `INSERT INTO devices (device_id, fcm_token, locale, timezone, updated_at)
         VALUES ($1, $2, $3, $4, NOW())
         ON CONFLICT (device_id)
         DO UPDATE SET
           fcm_token = COALESCE($2, devices.fcm_token),
           locale = COALESCE($3, devices.locale),
           timezone = COALESCE($4, devices.timezone),
           updated_at = NOW()
         RETURNING device_id, locale, timezone, is_pro`,
        [deviceId, fcmToken || null, locale, timezone]
      );
      return res.rows[0];
    }

    const existing = this.memoryDevices.get(deviceId) || {
      device_id: deviceId,
      is_pro: false,
    };
    const updated = {
      ...existing,
      fcm_token: fcmToken || existing.fcm_token || null,
      locale,
      timezone,
      updated_at: new Date().toISOString(),
    };
    this.memoryDevices.set(deviceId, updated);
    return updated;
  }

  async listFavorites(deviceId) {
    if (this.isConnected) {
      const res = await this.pool.query(
        `SELECT item_type, item_id, display_name, notify_pre_match, pre_match_minutes,
                notify_goals, notify_kickoff, notify_red_cards, notify_full_time, created_at
         FROM favorites
         WHERE device_id = $1
         ORDER BY created_at DESC`,
        [deviceId]
      );
      return res.rows;
    }
    return Array.from((this.memoryFavorites.get(deviceId) || new Map()).values());
  }

  async saveFavorite(deviceId, payload) {
    await this.upsertDevice({ deviceId });
    const item = {
      item_type: payload.itemType || payload.item_type || 'match',
      item_id: String(payload.itemId || payload.item_id),
      display_name: payload.displayName || payload.display_name || 'Favorite',
      notify_pre_match: payload.notifyPreMatch ?? payload.notify_pre_match ?? true,
      pre_match_minutes: [10, 15, 30, 60].includes(Number(payload.preMatchMinutes))
        ? Number(payload.preMatchMinutes)
        : 15,
      notify_goals: payload.notifyGoals ?? payload.notify_goals ?? true,
      notify_kickoff: payload.notifyKickoff ?? payload.notify_kickoff ?? true,
      notify_red_cards: payload.notifyRedCards ?? payload.notify_red_cards ?? false,
      notify_full_time: payload.notifyFullTime ?? payload.notify_full_time ?? true,
    };

    if (this.isConnected) {
      const res = await this.pool.query(
        `INSERT INTO favorites (
           device_id, item_type, item_id, display_name,
           notify_pre_match, pre_match_minutes, notify_goals,
           notify_kickoff, notify_red_cards, notify_full_time
         )
         VALUES ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10)
         ON CONFLICT (device_id, item_type, item_id)
         DO UPDATE SET
           display_name = EXCLUDED.display_name,
           notify_pre_match = EXCLUDED.notify_pre_match,
           pre_match_minutes = EXCLUDED.pre_match_minutes,
           notify_goals = EXCLUDED.notify_goals,
           notify_kickoff = EXCLUDED.notify_kickoff,
           notify_red_cards = EXCLUDED.notify_red_cards,
           notify_full_time = EXCLUDED.notify_full_time
         RETURNING item_type, item_id, display_name, notify_pre_match, pre_match_minutes,
                   notify_goals, notify_kickoff, notify_red_cards, notify_full_time, created_at`,
        [
          deviceId,
          item.item_type,
          item.item_id,
          item.display_name,
          item.notify_pre_match,
          item.pre_match_minutes,
          item.notify_goals,
          item.notify_kickoff,
          item.notify_red_cards,
          item.notify_full_time,
        ]
      );
      return res.rows[0];
    }

    if (!this.memoryFavorites.has(deviceId)) {
      this.memoryFavorites.set(deviceId, new Map());
    }
    const key = `${item.item_type}:${item.item_id}`;
    const stored = { ...item, created_at: new Date().toISOString() };
    this.memoryFavorites.get(deviceId).set(key, stored);
    return stored;
  }

  async deleteFavorite(deviceId, itemType, itemId) {
    if (this.isConnected) {
      await this.pool.query(
        `DELETE FROM favorites WHERE device_id = $1 AND item_type = $2 AND item_id = $3`,
        [deviceId, itemType, String(itemId)]
      );
      return true;
    }
    const bucket = this.memoryFavorites.get(deviceId);
    if (bucket) {
      bucket.delete(`${itemType}:${itemId}`);
    }
    return true;
  }
}

module.exports = new DatabaseManager();
