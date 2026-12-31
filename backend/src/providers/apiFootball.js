const axios = require('axios');
const config = require('../config');
const { getChannelsForLeague } = require('../services/channelsMap');

function mapStatus(shortStatus = 'NS') {
  if (['1H', 'HT', '2H', 'ET', 'BT', 'P', 'LIVE'].includes(shortStatus)) return 'LIVE';
  if (['FT', 'AET', 'PEN'].includes(shortStatus)) return 'FT';
  if (['PST', 'CANC', 'ABD'].includes(shortStatus)) return 'PST';
  return 'NS';
}

function normalizeFixture(fx) {
  const leagueName = fx.league?.name || 'League';
  const shortCode = (fx.teams?.home?.name || 'HOM').slice(0, 3).toUpperCase();
  const awayCode = (fx.teams?.away?.name || 'AWY').slice(0, 3).toUpperCase();

  return {
    id: `af-${fx.fixture.id}`,
    league: {
      id: String(fx.league?.id || 'other'),
      name: leagueName,
      nameAr: leagueName,
      country: fx.league?.country || '',
      badgeCode: (fx.league?.country || 'LG').slice(0, 2).toUpperCase(),
      logoUrl: fx.league?.logo || null,
    },
    status: mapStatus(fx.fixture?.status?.short),
    minute: fx.fixture?.status?.elapsed || null,
    kickoffUtc: fx.fixture?.date,
    venue: fx.fixture?.venue?.name
      ? `${fx.fixture.venue.name}${fx.fixture.venue.city ? `, ${fx.fixture.venue.city}` : ''}`
      : 'TBA',
    referee: fx.fixture?.referee || 'TBA',
    round: fx.league?.round || '',
    home: {
      id: String(fx.teams?.home?.id || shortCode),
      name: fx.teams?.home?.name || 'Home',
      nameAr: fx.teams?.home?.name || 'Home',
      short: shortCode,
      primaryColor: '#008751',
      secondaryColor: '#FFFFFF',
      logoUrl: fx.teams?.home?.logo || null,
    },
    away: {
      id: String(fx.teams?.away?.id || awayCode),
      name: fx.teams?.away?.name || 'Away',
      nameAr: fx.teams?.away?.name || 'Away',
      short: awayCode,
      primaryColor: '#1E293B',
      secondaryColor: '#E2E8F0',
      logoUrl: fx.teams?.away?.logo || null,
    },
    score: {
      home: fx.goals?.home ?? null,
      away: fx.goals?.away ?? null,
      htHome: fx.score?.halftime?.home ?? null,
      htAway: fx.score?.halftime?.away ?? null,
    },
    channels: getChannelsForLeague(leagueName),
    events: (fx.events || []).map((ev) => ({
      minute: ev.time?.elapsed || 0,
      type: ev.type === 'Goal' ? 'goal' : ev.detail === 'Red Card' ? 'red' : 'yellow',
      team: ev.team?.id === fx.teams?.home?.id ? 'home' : 'away',
      player: ev.player?.name || 'Unknown',
      detail: ev.detail || '',
    })),
    stats: [],
    lineups: { homeFormation: '-', awayFormation: '-', homeXI: [], awayXI: [] },
    h2h: { homeWins: 0, draws: 0, awayWins: 0 },
  };
}

class ApiFootballProvider {
  constructor() {
    this.client = axios.create({
      baseURL: config.apiFootball.baseUrl,
      timeout: 10000,
      headers: {
        'x-apisports-key': config.apiFootball.key,
      },
    });
  }

  async fetchMatchesByDate(dateStr) {
    const res = await this.client.get('/fixtures', { params: { date: dateStr } });
    const list = res.data?.response || [];
    return list.slice(0, 80).map(normalizeFixture);
  }

  async fetchMatchDetails(id) {
    const fixtureId = String(id).replace(/^af-/, '');
    const res = await this.client.get('/fixtures', { params: { id: fixtureId } });
    const fx = res.data?.response?.[0];
    if (!fx) return null;
    const match = normalizeFixture(fx);
    if (Array.isArray(fx.statistics) && fx.statistics.length === 2) {
      const homeStats = fx.statistics[0].statistics || [];
      const awayStats = fx.statistics[1].statistics || [];
      match.stats = homeStats.slice(0, 6).map((s, idx) => {
        const hv = String(s.value ?? '0');
        const av = String(awayStats[idx]?.value ?? '0');
        const hNum = parseFloat(hv) || 0;
        const aNum = parseFloat(av) || 0;
        return {
          label: s.type,
          labelAr: s.type,
          home: hv,
          away: av,
          homeRatio: hNum + aNum === 0 ? 0.5 : hNum / (hNum + aNum),
        };
      });
    }
    return match;
  }
}

module.exports = ApiFootballProvider;
