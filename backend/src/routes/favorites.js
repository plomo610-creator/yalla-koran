const express = require('express');
const db = require('../db/pgClient');

const router = express.Router();

function resolveDeviceId(req) {
  return req.header('x-device-id') || req.query.deviceId || req.body?.deviceId || 'default-device';
}

// GET /api/v1/favorites
router.get('/', async (req, res, next) => {
  try {
    const deviceId = resolveDeviceId(req);
    const items = await db.listFavorites(deviceId);
    res.json({ deviceId, favorites: items });
  } catch (err) {
    next(err);
  }
});

// POST /api/v1/favorites
router.post('/', async (req, res, next) => {
  try {
    const deviceId = resolveDeviceId(req);
    if (!req.body?.itemId && !req.body?.item_id) {
      return res.status(400).json({ error: 'itemId is required' });
    }
    const saved = await db.saveFavorite(deviceId, req.body);
    return res.status(201).json({ favorite: saved });
  } catch (err) {
    return next(err);
  }
});

// DELETE /api/v1/favorites/:itemType/:itemId
router.delete('/:itemType/:itemId', async (req, res, next) => {
  try {
    const deviceId = resolveDeviceId(req);
    await db.deleteFavorite(deviceId, req.params.itemType, req.params.itemId);
    res.json({ deleted: true });
  } catch (err) {
    next(err);
  }
});

module.exports = router;
