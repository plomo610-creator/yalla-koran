const { createClient } = require('redis');
const config = require('../config');

class CacheManager {
  constructor() {
    this.client = null;
    this.isRedisConnected = false;
    this.memoryFallback = new Map();
    this.stats = {
      hits: 0,
      misses: 0,
      providerRequests: 0,
      lastReset: new Date().toISOString(),
    };
  }

  async connect() {
    try {
      this.client = createClient({
        url: config.redis.url,
        socket: {
          reconnectStrategy: (retries) => {
            if (retries > 3) return false;
            return Math.min(retries * 200, 1000);
          },
          connectTimeout: 2000,
        },
      });
      this.client.on('error', () => {
        this.isRedisConnected = false;
      });
      this.client.on('ready', () => {
        this.isRedisConnected = true;
      });
      await this.client.connect();
      this.isRedisConnected = true;
      console.log('[Cache] Connected to Redis');
    } catch (err) {
      this.isRedisConnected = false;
      console.warn(
        `[Cache] Redis unavailable (${err.message}). Using in-memory LRU fallback.`
      );
    }
  }

  async get(key) {
    if (this.isRedisConnected && this.client) {
      try {
        const raw = await this.client.get(key);
        if (raw) {
          this.stats.hits += 1;
          return JSON.parse(raw);
        }
        this.stats.misses += 1;
        return null;
      } catch {
        this.isRedisConnected = false;
      }
    }

    const entry = this.memoryFallback.get(key);
    if (entry && entry.expiresAt > Date.now()) {
      this.stats.hits += 1;
      return entry.value;
    }
    if (entry) {
      this.memoryFallback.delete(key);
    }
    this.stats.misses += 1;
    return null;
  }

  async set(key, value, ttlSeconds) {
    const safeTtl = Math.max(10, Number(ttlSeconds) || 60);
    if (this.isRedisConnected && this.client) {
      try {
        await this.client.setEx(key, safeTtl, JSON.stringify(value));
      } catch {
        this.isRedisConnected = false;
      }
    }

    // Keep bounded in-memory copy as safety fallback
    if (this.memoryFallback.size > 500) {
      const oldestKey = this.memoryFallback.keys().next().value;
      this.memoryFallback.delete(oldestKey);
    }
    this.memoryFallback.set(key, {
      value,
      expiresAt: Date.now() + safeTtl * 1000,
    });
  }

  recordProviderRequest() {
    this.stats.providerRequests += 1;
  }

  getStats() {
    const total = this.stats.hits + this.stats.misses;
    return {
      backend: this.isRedisConnected ? 'redis' : 'memory-fallback',
      hits: this.stats.hits,
      misses: this.stats.misses,
      hitRatePercent: total === 0 ? 0 : Math.round((this.stats.hits / total) * 100),
      providerRequests: this.stats.providerRequests,
      keysInMemory: this.memoryFallback.size,
      lastReset: this.stats.lastReset,
    };
  }
}

module.exports = new CacheManager();
