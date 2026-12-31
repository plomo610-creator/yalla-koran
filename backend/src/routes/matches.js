const express = require('express');
const { getMatchesByDate, getLiveMatches, getMatchDetails } = require('../services/matchService');

const router = express.Router();

// GET /api/v1/matches?date=YYYY-MM-DD
router.get('/', async (req, res, next) => {
  try {
    const data = await getMatchesByDate(req.query.date);
    res.json(data);
  } catch (err) {
    next(err);
  }
});

// GET /api/v1/matches/live
router.get('/live', async (_req, res, next) => {
  try {
    const data = await getLiveMatches();
    res.json(data);
  } catch (err) {
    next(err);
  }
});

// GET /api/v1/matches/:id
router.get('/:id', async (req, res, next) => {
  try {
    const data = await getMatchDetails(req.params.id);
    if (!data) {
      return res.status(404).json({ error: 'Match not found' });
    }
    return res.json(data);
  } catch (err) {
    return next(err);
  }
});

module.exports = router;
