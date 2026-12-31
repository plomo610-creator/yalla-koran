const express = require('express');
const db = require('../db/pgClient');
const notifications = require('../services/notificationService');

const router = express.Router();

// POST /api/v1/notifications/register-token
router.post('/register-token', async (req, res, next) => {
  try {
    const { deviceId, fcmToken, locale, timezone } = req.body || {};
    if (!deviceId) {
      return res.status(400).json({ error: 'deviceId is required' });
    }
    const device = await db.upsertDevice({ deviceId, fcmToken, locale, timezone });
    return res.json({ registered: true, device });
  } catch (err) {
    return next(err);
  }
});

// POST /api/v1/notifications/test
router.post('/test', async (req, res, next) => {
  try {
    const { token, title, body, matchId } = req.body || {};
    const result = await notifications.sendPush({
      token: token || undefined,
      topic: token ? undefined : 'match_alerts',
      title: title || 'Yalla Koran ⚽',
      body: body || 'Test alert: Match starts in 15 minutes!',
      data: { matchId: matchId || 'demo', type: 'pre_match' },
    });
    res.json(result);
  } catch (err) {
    next(err);
  }
});

module.exports = router;
