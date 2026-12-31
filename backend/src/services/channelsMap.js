/**
 * Official broadcast channel mappings per competition for MENA / Morocco & Europe.
 * Informational only — Yalla Koran does NOT host or link unofficial streams.
 */
const OFFICIAL_CHANNELS_BY_LEAGUE = {
  'botola-pro': [
    { name: 'Arryadia TNT', region: 'MA', quality: 'HD', officialUrl: 'https://snrtlive.ma/arryadia' },
    { name: 'Al Aoula Sports', region: 'MA', quality: 'HD', officialUrl: null },
  ],
  'ucl': [
    { name: 'beIN Sports 1 HD', region: 'MENA', quality: '4K', officialUrl: 'https://www.beinsports.com' },
    { name: 'beIN Sports EN 1', region: 'MENA', quality: 'HD', officialUrl: 'https://www.beinsports.com' },
  ],
  'epl': [
    { name: 'beIN Sports 1 HD', region: 'MENA', quality: 'HD', officialUrl: 'https://www.beinsports.com' },
    { name: 'TOD App', region: 'MENA', quality: '4K', officialUrl: 'https://www.tod.tv' },
  ],
  'laliga': [
    { name: 'beIN Sports 3 HD', region: 'MENA', quality: 'HD', officialUrl: 'https://www.beinsports.com' },
    { name: 'DAZN LaLiga', region: 'ES', quality: 'HD', officialUrl: 'https://www.dazn.com' },
  ],
  'seriea': [
    { name: 'STARZPLAY Sports', region: 'MENA', quality: 'HD', officialUrl: null },
    { name: 'Abu Dhabi Sports 1', region: 'MENA', quality: 'HD', officialUrl: null },
  ],
  'caf-cl': [
    { name: 'beIN Sports 6 HD', region: 'MENA', quality: 'HD', officialUrl: 'https://www.beinsports.com' },
    { name: 'Arryadia TNT', region: 'MA', quality: 'HD', officialUrl: 'https://snrtlive.ma/arryadia' },
  ],
  'ligue1': [
    { name: 'beIN Sports 4 HD', region: 'MENA', quality: 'HD', officialUrl: 'https://www.beinsports.com' },
  ],
  'roshn': [
    { name: 'SSC 1 HD', region: 'MENA', quality: 'HD', officialUrl: null },
    { name: 'Shahid VIP', region: 'MENA', quality: 'HD', officialUrl: null },
  ],
};

function getChannelsForLeague(leagueIdOrName = '') {
  const key = String(leagueIdOrName).toLowerCase();
  if (OFFICIAL_CHANNELS_BY_LEAGUE[key]) return OFFICIAL_CHANNELS_BY_LEAGUE[key];
  if (key.includes('botola') || key.includes('morocco')) return OFFICIAL_CHANNELS_BY_LEAGUE['botola-pro'];
  if (key.includes('champions') && !key.includes('caf')) return OFFICIAL_CHANNELS_BY_LEAGUE.ucl;
  if (key.includes('premier')) return OFFICIAL_CHANNELS_BY_LEAGUE.epl;
  if (key.includes('liga') || key.includes('spain')) return OFFICIAL_CHANNELS_BY_LEAGUE.laliga;
  if (key.includes('serie a') || key.includes('italy')) return OFFICIAL_CHANNELS_BY_LEAGUE.seriea;
  if (key.includes('caf')) return OFFICIAL_CHANNELS_BY_LEAGUE['caf-cl'];
  if (key.includes('ligue 1')) return OFFICIAL_CHANNELS_BY_LEAGUE.ligue1;
  if (key.includes('saudi') || key.includes('roshn')) return OFFICIAL_CHANNELS_BY_LEAGUE.roshn;
  return [{ name: 'beIN Sports HD', region: 'MENA', quality: 'HD', officialUrl: null }];
}

module.exports = { OFFICIAL_CHANNELS_BY_LEAGUE, getChannelsForLeague };
