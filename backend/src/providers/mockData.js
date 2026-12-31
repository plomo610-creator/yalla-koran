const { getChannelsForLeague } = require('../services/channelsMap');

function isoAtUtcOffset(baseDateStr, hourUtc, minuteUtc = 0) {
  const [y, m, d] = baseDateStr.split('-').map(Number);
  return new Date(Date.UTC(y, m - 1, d, hourUtc, minuteUtc, 0)).toISOString();
}

function buildMatchesForDate(dateStr) {
  const todayStr = new Date().toISOString().slice(0, 10);
  const isToday = dateStr === todayStr;

  const base = [
    {
      id: `yk-${dateStr}-botola-1`,
      league: { id: 'botola-pro', name: 'Botola Pro Inwi', nameAr: 'البطولة الاحترافية إنوي', country: 'Morocco', badgeCode: 'MA' },
      status: isToday ? 'LIVE' : 'NS',
      minute: isToday ? 67 : null,
      kickoffUtc: isoAtUtcOffset(dateStr, 19, 0),
      venue: 'Stade Mohammed V, Casablanca',
      referee: 'R. Jiyed',
      round: 'Round 18',
      home: { id: 'raja', name: 'Raja CA', nameAr: 'الرجاء الرياضي', short: 'RCA', primaryColor: '#008751', secondaryColor: '#FFFFFF', logoUrl: 'https://media.api-sports.io/football/teams/976.png' },
      away: { id: 'wydad', name: 'Wydad AC', nameAr: 'الوداد الرياضي', short: 'WAC', primaryColor: '#D62828', secondaryColor: '#FFFFFF', logoUrl: 'https://media.api-sports.io/football/teams/968.png' },
      score: { home: isToday ? 2 : null, away: isToday ? 1 : null, htHome: isToday ? 1 : null, htAway: isToday ? 1 : null },
      channels: getChannelsForLeague('botola-pro'),
      events: isToday ? [
        { minute: 18, type: 'goal', team: 'home', player: 'Y. Najari', detail: 'Right-footed shot' },
        { minute: 34, type: 'yellow', team: 'away', player: 'Y. Jabrane', detail: 'Tactical foul' },
        { minute: 41, type: 'goal', team: 'away', player: 'A. Moutaraji', detail: 'Header' },
        { minute: 59, type: 'goal', team: 'home', player: 'N. Zerhouni', detail: 'Penalty' },
      ] : [],
      stats: isToday ? [
        { label: 'Possession', labelAr: 'الاستحواذ', home: '54%', away: '46%', homeRatio: 0.54 },
        { label: 'Shots on Target', labelAr: 'تسديدات على المرمى', home: '6', away: '4', homeRatio: 0.6 },
        { label: 'Corners', labelAr: 'الركنيات', home: '5', away: '3', homeRatio: 0.625 },
        { label: 'Fouls', labelAr: 'الأخطاء', home: '10', away: '13', homeRatio: 0.43 },
      ] : [],
      lineups: {
        homeFormation: '4-3-3',
        awayFormation: '4-2-3-1',
        homeXI: ['A. Zniti (GK)', 'M. Boulacsout', 'A. Khafifi', 'I. Mokadem', 'Y. Belammari', 'M. Zrida', 'S. Ennafati', 'R. Boozok', 'N. Zerhouni', 'Y. Najari', 'A. Bougrine'],
        awayXI: ['Y. El Motie (GK)', 'A. El Amloud', 'A. Harkass', 'A. Aboulfath', 'Y. Attiyat Allah', 'Y. Jabrane', 'A. Haimoud', 'S. Bouhra', 'A. El Hassouni', 'A. Moutaraji', 'B. Sambou'],
      },
      h2h: { homeWins: 4, draws: 3, awayWins: 3 },
    },
    {
      id: `yk-${dateStr}-ucl-1`,
      league: { id: 'ucl', name: 'UEFA Champions League', nameAr: 'دوري أبطال أوروبا', country: 'Europe', badgeCode: 'CL' },
      status: 'NS',
      minute: null,
      kickoffUtc: isoAtUtcOffset(dateStr, 20, 0),
      venue: 'Santiago Bernabéu, Madrid',
      referee: 'S. Marciniak',
      round: 'Knockout Stage',
      home: { id: 'rma', name: 'Real Madrid', nameAr: 'ريال مدريد', short: 'RMA', primaryColor: '#1E293B', secondaryColor: '#F5C542', logoUrl: 'https://media.api-sports.io/football/teams/541.png' },
      away: { id: 'mci', name: 'Manchester City', nameAr: 'مانشستر سيتي', short: 'MCI', primaryColor: '#38BDF8', secondaryColor: '#0F172A', logoUrl: 'https://media.api-sports.io/football/teams/50.png' },
      score: { home: null, away: null, htHome: null, htAway: null },
      channels: getChannelsForLeague('ucl'),
      events: [],
      stats: [],
      lineups: {
        homeFormation: '4-3-3',
        awayFormation: '4-1-4-1',
        homeXI: ['T. Courtois (GK)', 'D. Carvajal', 'A. Rüdiger', 'É. Militão', 'F. Mendy', 'F. Valverde', 'A. Tchouaméni', 'J. Bellingham', 'Rodrygo', 'K. Mbappé', 'Vinícius Jr'],
        awayXI: ['Ederson (GK)', 'K. Walker', 'R. Dias', 'J. Gvardiol', 'M. Akanji', 'Rodri', 'B. Silva', 'K. De Bruyne', 'P. Foden', 'J. Doku', 'E. Haaland'],
      },
      h2h: { homeWins: 4, draws: 3, awayWins: 3 },
    },
    {
      id: `yk-${dateStr}-laliga-1`,
      league: { id: 'laliga', name: 'La Liga', nameAr: 'الدوري الإسباني', country: 'Spain', badgeCode: 'ES' },
      status: isToday ? 'FT' : 'NS',
      minute: isToday ? 90 : null,
      kickoffUtc: isoAtUtcOffset(dateStr, 15, 15),
      venue: 'Estadi Olímpic Lluís Companys',
      referee: 'J. Gil Manzano',
      round: 'Matchday 22',
      home: { id: 'fcb', name: 'FC Barcelona', nameAr: 'برشلونة', short: 'FCB', primaryColor: '#A50044', secondaryColor: '#004D98', logoUrl: 'https://media.api-sports.io/football/teams/529.png' },
      away: { id: 'atm', name: 'Atlético Madrid', nameAr: 'أتلتيكو مدريد', short: 'ATM', primaryColor: '#CB3524', secondaryColor: '#FFFFFF', logoUrl: 'https://media.api-sports.io/football/teams/530.png' },
      score: { home: isToday ? 3 : null, away: isToday ? 1 : null, htHome: isToday ? 2 : null, htAway: isToday ? 0 : null },
      channels: getChannelsForLeague('laliga'),
      events: isToday ? [
        { minute: 12, type: 'goal', team: 'home', player: 'L. Yamal', detail: 'Curled shot' },
        { minute: 38, type: 'goal', team: 'home', player: 'R. Lewandowski', detail: 'Tap in' },
        { minute: 54, type: 'goal', team: 'away', player: 'A. Griezmann', detail: 'Counter-attack' },
        { minute: 81, type: 'goal', team: 'home', player: 'Raphinha', detail: 'Free kick' },
      ] : [],
      stats: isToday ? [
        { label: 'Possession', labelAr: 'الاستحواذ', home: '64%', away: '36%', homeRatio: 0.64 },
        { label: 'Shots on Target', labelAr: 'تسديدات على المرمى', home: '8', away: '3', homeRatio: 0.72 },
        { label: 'Corners', labelAr: 'الركنيات', home: '7', away: '2', homeRatio: 0.78 },
        { label: 'Passes', labelAr: 'التمريرات', home: '612', away: '348', homeRatio: 0.64 },
      ] : [],
      lineups: {
        homeFormation: '4-3-3',
        awayFormation: '4-4-2',
        homeXI: ['M. ter Stegen (GK)', 'J. Koundé', 'R. Araújo', 'P. Cubarsí', 'A. Balde', 'Pedri', 'Gavi', 'F. de Jong', 'L. Yamal', 'R. Lewandowski', 'Raphinha'],
        awayXI: ['J. Oblak (GK)', 'N. Molina', 'J. Giménez', 'R. Le Normand', 'R. Mandava', 'M. Llorente', 'R. De Paul', 'Koke', 'S. Lino', 'J. Álvarez', 'A. Griezmann'],
      },
      h2h: { homeWins: 6, draws: 2, awayWins: 2 },
    },
    {
      id: `yk-${dateStr}-epl-1`,
      league: { id: 'epl', name: 'Premier League', nameAr: 'الدوري الإنجليزي الممتاز', country: 'England', badgeCode: 'EN' },
      status: isToday ? 'LIVE' : 'NS',
      minute: isToday ? 42 : null,
      kickoffUtc: isoAtUtcOffset(dateStr, 17, 30),
      venue: 'Anfield, Liverpool',
      referee: 'M. Oliver',
      round: 'Matchweek 23',
      home: { id: 'liv', name: 'Liverpool', nameAr: 'ليفربول', short: 'LIV', primaryColor: '#C8102E', secondaryColor: '#00B2A9', logoUrl: 'https://media.api-sports.io/football/teams/40.png' },
      away: { id: 'ars', name: 'Arsenal', nameAr: 'أرسنال', short: 'ARS', primaryColor: '#EF0107', secondaryColor: '#FFFFFF', logoUrl: 'https://media.api-sports.io/football/teams/42.png' },
      score: { home: isToday ? 1 : null, away: isToday ? 1 : null, htHome: null, htAway: null },
      channels: getChannelsForLeague('epl'),
      events: isToday ? [
        { minute: 14, type: 'goal', team: 'home', player: 'M. Salah', detail: 'Left-footed finish' },
        { minute: 29, type: 'goal', team: 'away', player: 'B. Saka', detail: 'Inside box' },
      ] : [],
      stats: isToday ? [
        { label: 'Possession', labelAr: 'الاستحواذ', home: '51%', away: '49%', homeRatio: 0.51 },
        { label: 'Shots on Target', labelAr: 'تسديدات على المرمى', home: '4', away: '3', homeRatio: 0.57 },
        { label: 'Corners', labelAr: 'الركنيات', home: '4', away: '4', homeRatio: 0.5 },
      ] : [],
      lineups: {
        homeFormation: '4-2-3-1',
        awayFormation: '4-3-3',
        homeXI: ['Alisson (GK)', 'T. Alexander-Arnold', 'I. Konaté', 'V. van Dijk', 'A. Robertson', 'R. Gravenberch', 'A. Mac Allister', 'D. Szoboszlai', 'M. Salah', 'L. Díaz', 'D. Núñez'],
        awayXI: ['D. Raya (GK)', 'B. White', 'W. Saliba', 'Gabriel', 'J. Timber', 'D. Rice', 'M. Ødegaard', 'T. Partey', 'B. Saka', 'G. Martinelli', 'K. Havertz'],
      },
      h2h: { homeWins: 4, draws: 4, awayWins: 2 },
    },
    {
      id: `yk-${dateStr}-ligue1-1`,
      league: { id: 'ligue1', name: 'Ligue 1', nameAr: 'الدوري الفرنسي', country: 'France', badgeCode: 'FR' },
      status: 'NS',
      minute: null,
      kickoffUtc: isoAtUtcOffset(dateStr, 19, 45),
      venue: 'Parc des Princes, Paris',
      referee: 'C. Turpin',
      round: 'Matchday 20',
      home: { id: 'psg', name: 'Paris SG', nameAr: 'باريس سان جيرمان', short: 'PSG', primaryColor: '#004170', secondaryColor: '#DA291C', logoUrl: 'https://media.api-sports.io/football/teams/85.png' },
      away: { id: 'om', name: 'Olympique Marseille', nameAr: 'أولمبيك مارسيليا', short: 'OM', primaryColor: '#2FAEE0', secondaryColor: '#FFFFFF', logoUrl: 'https://media.api-sports.io/football/teams/81.png' },
      score: { home: null, away: null, htHome: null, htAway: null },
      channels: getChannelsForLeague('ligue1'),
      events: [],
      stats: [],
      lineups: {
        homeFormation: '4-3-3',
        awayFormation: '4-2-3-1',
        homeXI: ['G. Donnarumma (GK)', 'A. Hakimi', 'Marquinhos', 'W. Pacho', 'N. Mendes', 'Vitinha', 'W. Zaïre-Emery', 'J. Neves', 'O. Dembélé', 'B. Barcola', 'G. Ramos'],
        awayXI: ['G. Rulli (GK)', 'A. Murillo', 'L. Balerdi', 'D. Cornelius', 'Q. Merlin', 'P. Højbjerg', 'A. Rabiot', 'M. Greenwood', 'A. Harit', 'L. Henrique', 'E. Wahi'],
      },
      h2h: { homeWins: 7, draws: 2, awayWins: 1 },
    },
    {
      id: `yk-${dateStr}-roshn-1`,
      league: { id: 'roshn', name: 'Saudi Pro League', nameAr: 'دوري روشن السعودي', country: 'Saudi Arabia', badgeCode: 'SA' },
      status: 'NS',
      minute: null,
      kickoffUtc: isoAtUtcOffset(dateStr, 18, 0),
      venue: 'Kingdom Arena, Riyadh',
      referee: 'A. Al-Shamrani',
      round: 'Round 17',
      home: { id: 'hil', name: 'Al-Hilal', nameAr: 'الهلال', short: 'HIL', primaryColor: '#0057B8', secondaryColor: '#FFFFFF', logoUrl: 'https://media.api-sports.io/football/teams/2932.png' },
      away: { id: 'nas', name: 'Al-Nassr', nameAr: 'النصر', short: 'NAS', primaryColor: '#F7D117', secondaryColor: '#0038A8', logoUrl: 'https://media.api-sports.io/football/teams/2939.png' },
      score: { home: null, away: null, htHome: null, htAway: null },
      channels: getChannelsForLeague('roshn'),
      events: [],
      stats: [],
      lineups: {
        homeFormation: '4-2-3-1',
        awayFormation: '4-2-3-1',
        homeXI: ['Y. Bounou (GK)', 'J. Cancelo', 'K. Koulibaly', 'A. Al-Bulayhi', 'R. Lodi', 'R. Neves', 'S. Milinković-Savić', 'Malcom', 'S. Al-Dawsari', 'M. Leonardo', 'A. Mitrović'],
        awayXI: ['Bento (GK)', 'S. Al-Ghannam', 'M. Simakan', 'A. Laporte', 'S. Boushal', 'M. Brozović', 'Otávio', 'Talisca', 'S. Mané', 'A. Ghareeb', 'C. Ronaldo'],
      },
      h2h: { homeWins: 5, draws: 3, awayWins: 2 },
    },
  ];

  return base;
}

module.exports = { buildMatchesForDate };
