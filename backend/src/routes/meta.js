const express = require('express');
const cache = require('../cache/redisClient');
const db = require('../db/pgClient');
const config = require('../config');
const { providerName } = require('../services/matchService');

const router = express.Router();

router.get('/health', (_req, res) => {
  res.json({
    status: 'ok',
    service: 'Yalla Koran API',
    version: '1.0.0',
    provider: providerName,
    cache: cache.isRedisConnected ? 'redis' : 'memory-fallback',
    database: db.isConnected ? 'postgresql' : 'memory-fallback',
    timestamp: new Date().toISOString(),
  });
});

router.get('/cache-stats', (_req, res) => {
  res.json(cache.getStats());
});

router.get('/config', (_req, res) => {
  res.json({
    appName: 'Yalla Koran',
    minAndroidVersion: '1.0.0',
    monetization: {
      adsEnabled: config.monetization.adsEnabled,
      admobBannerId: config.monetization.admobAndroidBannerId,
      freemiumEnabled: config.monetization.freemiumEnabled,
      plans: [
        { id: 'free', name: 'Free', priceMonthlyUsd: 0, features: ['Daily Schedule', 'Live Scores', 'Local Timezone', 'Official Channels', 'Up to 10 Favorites'] },
        { id: 'pro', name: 'Yalla Koran Pro', priceMonthlyUsd: 1.99, features: ['Ad-free experience', 'Unlimited Favorites & Alerts', 'Priority Goal Push Alerts', 'Advanced Match Stats'] },
      ],
    },
    legal: config.legal,
  });
});

router.get('/privacy', (_req, res) => {
  res.json({
    title: 'Yalla Koran Privacy Policy & Copyright Notice',
    updatedAt: '2026-12-31',
    contact: config.legal.supportEmail,
    summary: [
      'Yalla Koran does not host, stream, or link unauthorized sports broadcasts.',
      'Only official broadcast channel listings and publicly licensed football fixture metadata are shown.',
      'Device FCM tokens and favorites are stored solely to deliver requested match notifications.',
      'No personal identity data is sold to third parties. AdMob (when enabled) adheres to Google Play Families & Data Safety policies.',
    ],
  });
});

module.exports = router;
