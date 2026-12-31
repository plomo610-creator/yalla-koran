const cache = require('../cache/redisClient');
const config = require('../config');
const createProvider = require('../providers');
const { buildMatchesForDate } = require('../providers/mockData');

const { name: providerName, impl: provider } = createProvider();

function getTtlForDate(dateStr, matches) {
  const hasLive = matches.some((m) => m.status === 'LIVE');
  if (hasLive) return config.redis.ttlLive;
  const today = new Date().toISOString().slice(0, 10);
  return dateStr === today ? config.redis.ttlToday : config.redis.ttlSchedule;
}

async function getMatchesByDate(dateStr) {
  const safeDate = /^\d{4}-\d{2}-\d{2}$/.test(dateStr || '')
    ? dateStr
    : new Date().toISOString().slice(0, 10);
  const cacheKey = `matches:${providerName}:${safeDate}`;

  const cached = await cache.get(cacheKey);
  if (cached) {
    return { source: 'cache', provider: providerName, date: safeDate, matches: cached };
  }

  try {
    cache.recordProviderRequest();
    const matches = await provider.fetchMatchesByDate(safeDate);
    const ttl = getTtlForDate(safeDate, matches);
    await cache.set(cacheKey, matches, ttl);
    return { source: 'live-api', provider: providerName, date: safeDate, ttl, matches };
  } catch (err) {
    console.warn(`[MatchService] Provider fetch failed (${err.message}), falling back to mock schedule.`);
    const fallback = buildMatchesForDate(safeDate);
    await cache.set(cacheKey, fallback, 60);
    return { source: 'fallback', provider: 'mock', date: safeDate, matches: fallback };
  }
}

async function getLiveMatches() {
  const today = new Date().toISOString().slice(0, 10);
  const data = await getMatchesByDate(today);
  return {
    ...data,
    matches: data.matches.filter((m) => m.status === 'LIVE'),
  };
}

async function getMatchDetails(matchId) {
  const cacheKey = `match:detail:${providerName}:${matchId}`;
  const cached = await cache.get(cacheKey);
  if (cached) {
    return { source: 'cache', provider: providerName, match: cached };
  }

  try {
    cache.recordProviderRequest();
    const match = await provider.fetchMatchDetails(matchId);
    if (!match) return null;
    await cache.set(cacheKey, match, config.redis.ttlDetails);
    return { source: 'live-api', provider: providerName, match };
  } catch (err) {
    console.warn(`[MatchService] Detail fetch failed (${err.message})`);
    return null;
  }
}

module.exports = { getMatchesByDate, getLiveMatches, getMatchDetails, providerName };
