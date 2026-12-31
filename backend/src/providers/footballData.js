const axios = require('axios');
const config = require('../config');
const { getChannelsForLeague } = require('../services/channelsMap');

function mapStatus(status = 'TIMED') {
  if (['IN_PLAY', 'PAUSED', 'LIVE'].includes(status)) return 'LIVE';
  if (['FINISHED'].includes(status)) return 'FT';
  if (['POSTPONED', 'CANCELLED', 'SUSPENDED'].includes(status)) return 'PST';
  return 'NS';
}

function normalizeMatch(m) {
  const leagueName = m.competition?.name || 'League';
  return {
    id: `fd-${m.id}`,
    league: {
      id: m.competition?.code || 'other',
      name: leagueName,
      nameAr: leagueName,
      country: m.area?.name || '',
      badgeCode: (m.competition?.code || 'LG').slice(0, 2).toUpperCase(),
      logoUrl: m.competition?.emblem || null,
    },
    status: mapStatus(m.status),
    minute: m.minute || null,
    kickoffUtc: m.utcDate,
    venue: m.venue || 'TBA',
    referee: m.referees?.[0]?.name || 'TBA',
    round: m.matchday ? `Matchday ${m.matchday}` : '',
    home: {
      id: String(m.homeTeam?.id || 'home'),
      name: m.homeTeam?.name || 'Home',
      nameAr: m.homeTeam?.name || 'Home',
      short: m.homeTeam?.tla || (m.homeTeam?.name || 'HOM').slice(0, 3).toUpperCase(),
      primaryColor: '#008751',
      secondaryColor: '#FFFFFF',
      logoUrl: m.homeTeam?.crest || null,
    },
    away: {
      id: String(m.awayTeam?.id || 'away'),
      name: m.awayTeam?.name || 'Away',
      nameAr: m.awayTeam?.name || 'Away',
      short: m.awayTeam?.tla || (m.awayTeam?.name || 'AWY').slice(0, 3).toUpperCase(),
      primaryColor: '#1E293B',
      secondaryColor: '#E2E8F0',
      logoUrl: m.awayTeam?.crest || null,
    },
    score: {
      home: m.score?.fullTime?.home ?? null,
      away: m.score?.fullTime?.away ?? null,
      htHome: m.score?.halfTime?.home ?? null,
      htAway: m.score?.halfTime?.away ?? null,
    },
    channels: getChannelsForLeague(leagueName),
    events: [],
    stats: [],
    lineups: { homeFormation: '-', awayFormation: '-', homeXI: [], awayXI: [] },
    h2h: { homeWins: 0, draws: 0, awayWins: 0 },
  };
}

class FootballDataProvider {
  constructor() {
    this.client = axios.create({
      baseURL: config.footballData.baseUrl,
      timeout: 10000,
      headers: {
        'X-Auth-Token': config.footballData.key,
      },
    });
  }

  async fetchMatchesByDate(dateStr) {
    const res = await this.client.get('/matches', {
      params: { dateFrom: dateStr, dateTo: dateStr },
    });
    return (res.data?.matches || []).map(normalizeMatch);
  }

  async fetchMatchDetails(id) {
    const matchId = String(id).replace(/^fd-/, '');
    const res = await this.client.get(`/matches/${matchId}`);
    return res.data ? normalizeMatch(res.data) : null;
  }
}

module.exports = FootballDataProvider;
