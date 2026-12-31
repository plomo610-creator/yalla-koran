const config = require('../config');
const ApiFootballProvider = require('./apiFootball');
const FootballDataProvider = require('./footballData');
const { buildMatchesForDate } = require('./mockData');

function createProvider() {
  if (config.dataProvider === 'api-football' && config.apiFootball.key) {
    console.log('[Provider] Using API-Football v3');
    return { name: 'api-football', impl: new ApiFootballProvider() };
  }
  if (config.dataProvider === 'football-data' && config.footballData.key) {
    console.log('[Provider] Using Football-Data.org v4');
    return { name: 'football-data', impl: new FootballDataProvider() };
  }
  console.log('[Provider] Using built-in mock football provider (set DATA_PROVIDER & API key for live feed)');
  return {
    name: 'mock',
    impl: {
      async fetchMatchesByDate(dateStr) {
        return buildMatchesForDate(dateStr);
      },
      async fetchMatchDetails(id) {
        const matchDate = String(id).match(/\d{4}-\d{2}-\d{2}/)?.[0] || new Date().toISOString().slice(0, 10);
        const list = buildMatchesForDate(matchDate);
        return list.find((m) => m.id === id) || list[0];
      },
    },
  };
}

module.exports = createProvider;
