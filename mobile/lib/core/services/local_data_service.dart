import '../models/match_models.dart';

class LocalDataService {
  static const List<TeamInfo> popularTeams = [
    TeamInfo(id: 'raja', name: 'Raja CA', nameAr: 'الرجاء الرياضي', short: 'RCA', primaryColor: '#008751', secondaryColor: '#FFFFFF', logoUrl: 'https://media.api-sports.io/football/teams/976.png'),
    TeamInfo(id: 'wydad', name: 'Wydad AC', nameAr: 'الوداد الرياضي', short: 'WAC', primaryColor: '#D62828', secondaryColor: '#FFFFFF', logoUrl: 'https://media.api-sports.io/football/teams/968.png'),
    TeamInfo(id: 'far', name: 'AS FAR', nameAr: 'الجيش الملكي', short: 'FAR', primaryColor: '#1E293B', secondaryColor: '#008751', logoUrl: 'https://media.api-sports.io/football/teams/969.png'),
    TeamInfo(id: 'mar', name: 'Morocco', nameAr: 'المغرب', short: 'MAR', primaryColor: '#C1272D', secondaryColor: '#006233', logoUrl: 'https://media.api-sports.io/football/teams/31.png'),
    TeamInfo(id: 'rma', name: 'Real Madrid', nameAr: 'ريال مدريد', short: 'RMA', primaryColor: '#1E293B', secondaryColor: '#F5C542', logoUrl: 'https://media.api-sports.io/football/teams/541.png'),
    TeamInfo(id: 'fcb', name: 'FC Barcelona', nameAr: 'برشلونة', short: 'FCB', primaryColor: '#A50044', secondaryColor: '#004D98', logoUrl: 'https://media.api-sports.io/football/teams/529.png'),
    TeamInfo(id: 'liv', name: 'Liverpool', nameAr: 'ليفربول', short: 'LIV', primaryColor: '#C8102E', secondaryColor: '#00B2A9', logoUrl: 'https://media.api-sports.io/football/teams/40.png'),
    TeamInfo(id: 'mci', name: 'Man City', nameAr: 'مانشستر سيتي', short: 'MCI', primaryColor: '#38BDF8', secondaryColor: '#0F172A', logoUrl: 'https://media.api-sports.io/football/teams/50.png'),
    TeamInfo(id: 'psg', name: 'Paris SG', nameAr: 'باريس سان جيرمان', short: 'PSG', primaryColor: '#004170', secondaryColor: '#DA291C', logoUrl: 'https://media.api-sports.io/football/teams/85.png'),
    TeamInfo(id: 'hil', name: 'Al-Hilal', nameAr: 'الهلال', short: 'HIL', primaryColor: '#0057B8', secondaryColor: '#FFFFFF', logoUrl: 'https://media.api-sports.io/football/teams/2932.png'),
    TeamInfo(id: 'nas', name: 'Al-Nassr', nameAr: 'النصر', short: 'NAS', primaryColor: '#F7D117', secondaryColor: '#0038A8', logoUrl: 'https://media.api-sports.io/football/teams/2939.png'),
  ];

  static String _utcIso(DateTime day, int hourUtc, int minuteUtc) {
    return DateTime.utc(day.year, day.month, day.day, hourUtc, minuteUtc).toIso8601String();
  }

  static List<FootballMatch> matchesForDate(DateTime date, {int liveMinuteOffset = 0}) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);
    final dayDiff = target.difference(today).inDays;
    final dateTag = '${target.year}-${target.month.toString().padLeft(2, '0')}-${target.day.toString().padLeft(2, '0')}';

    final isToday = dayDiff == 0;
    final isPast = dayDiff < 0;

    String statusFor(String todayStatus) {
      if (isPast) return 'FT';
      if (isToday) return todayStatus;
      return 'NS';
    }

    int clampMin(int base) => (base + liveMinuteOffset).clamp(1, 90);

    return [
      FootballMatch(
        id: 'yk-$dateTag-botola-1',
        league: const LeagueInfo(
          id: 'botola-pro',
          name: 'Botola Pro Inwi',
          nameAr: 'البطولة الاحترافية إنوي',
          country: 'Morocco',
          badgeCode: 'MA',
        ),
        status: statusFor('LIVE'),
        minute: isToday ? clampMin(67) : (isPast ? 90 : null),
        kickoffUtc: _utcIso(target, 19, 0),
        venue: 'Stade Mohammed V, Casablanca',
        referee: 'R. Jiyed',
        round: 'Round 18',
        home: popularTeams[0], // Raja CA
        away: popularTeams[1], // Wydad AC
        homeScore: isToday || isPast ? 2 : null,
        awayScore: isToday || isPast ? 1 : null,
        htHome: isToday || isPast ? 1 : null,
        htAway: isToday || isPast ? 1 : null,
        channels: const [
          BroadcastChannel(name: 'Arryadia TNT', region: 'MA', quality: 'HD'),
          BroadcastChannel(name: 'Al Aoula Sports', region: 'MA', quality: 'HD'),
        ],
        events: isToday || isPast
            ? const [
                MatchEvent(minute: 18, type: 'goal', team: 'home', player: 'Y. Najari', detail: 'Right-footed shot'),
                MatchEvent(minute: 34, type: 'yellow', team: 'away', player: 'Y. Jabrane', detail: 'Tactical foul'),
                MatchEvent(minute: 41, type: 'goal', team: 'away', player: 'A. Moutaraji', detail: 'Header'),
                MatchEvent(minute: 59, type: 'goal', team: 'home', player: 'N. Zerhouni', detail: 'Penalty'),
              ]
            : const [],
        stats: isToday || isPast
            ? const [
                MatchStat(label: 'Possession', labelAr: 'الاستحواذ', home: '54%', away: '46%', homeRatio: 0.54),
                MatchStat(label: 'Shots on Target', labelAr: 'تسديدات على المرمى', home: '6', away: '4', homeRatio: 0.60),
                MatchStat(label: 'Total Shots', labelAr: 'إجمالي التسديدات', home: '14', away: '10', homeRatio: 0.58),
                MatchStat(label: 'Corners', labelAr: 'الركنيات', home: '5', away: '3', homeRatio: 0.62),
                MatchStat(label: 'Fouls', labelAr: 'الأخطاء', home: '10', away: '13', homeRatio: 0.43),
                MatchStat(label: 'Passes', labelAr: 'التمريرات', home: '412', away: '356', homeRatio: 0.54),
              ]
            : const [],
        lineups: const LineupsInfo(
          homeFormation: '4-3-3',
          awayFormation: '4-2-3-1',
          homeXI: ['A. Zniti (GK)', 'M. Boulacsout', 'A. Khafifi', 'I. Mokadem', 'Y. Belammari', 'M. Zrida', 'S. Ennafati', 'R. Boozok', 'N. Zerhouni', 'Y. Najari', 'A. Bougrine'],
          awayXI: ['Y. El Motie (GK)', 'A. El Amloud', 'A. Harkass', 'A. Aboulfath', 'Y. Attiyat Allah', 'Y. Jabrane', 'A. Haimoud', 'S. Bouhra', 'A. El Hassouni', 'A. Moutaraji', 'B. Sambou'],
        ),
        h2h: const H2HInfo(homeWins: 4, draws: 3, awayWins: 3),
      ),
      FootballMatch(
        id: 'yk-$dateTag-epl-1',
        league: const LeagueInfo(
          id: 'epl',
          name: 'Premier League',
          nameAr: 'الدوري الإنجليزي الممتاز',
          country: 'England',
          badgeCode: 'EN',
        ),
        status: statusFor('LIVE'),
        minute: isToday ? clampMin(42) : (isPast ? 90 : null),
        kickoffUtc: _utcIso(target, 17, 30),
        venue: 'Anfield, Liverpool',
        referee: 'M. Oliver',
        round: 'Matchweek 23',
        home: popularTeams[6], // Liverpool
        away: const TeamInfo(id: 'ars', name: 'Arsenal', nameAr: 'أرسنال', short: 'ARS', primaryColor: '#EF0107', secondaryColor: '#FFFFFF', logoUrl: 'https://media.api-sports.io/football/teams/42.png'),
        homeScore: isToday || isPast ? 1 : null,
        awayScore: isToday || isPast ? 1 : null,
        htHome: isPast ? 1 : null,
        htAway: isPast ? 1 : null,
        channels: const [
          BroadcastChannel(name: 'beIN Sports 1 HD', region: 'MENA', quality: '4K'),
          BroadcastChannel(name: 'TOD App', region: 'MENA', quality: 'HD'),
        ],
        events: isToday || isPast
            ? const [
                MatchEvent(minute: 14, type: 'goal', team: 'home', player: 'M. Salah', detail: 'Left-footed finish'),
                MatchEvent(minute: 29, type: 'goal', team: 'away', player: 'B. Saka', detail: 'Inside the box'),
                MatchEvent(minute: 38, type: 'yellow', team: 'away', player: 'D. Rice', detail: 'Late challenge'),
              ]
            : const [],
        stats: isToday || isPast
            ? const [
                MatchStat(label: 'Possession', labelAr: 'الاستحواذ', home: '51%', away: '49%', homeRatio: 0.51),
                MatchStat(label: 'Shots on Target', labelAr: 'تسديدات على المرمى', home: '4', away: '3', homeRatio: 0.57),
                MatchStat(label: 'Corners', labelAr: 'الركنيات', home: '4', away: '4', homeRatio: 0.50),
                MatchStat(label: 'Passes', labelAr: 'التمريرات', home: '245', away: '238', homeRatio: 0.51),
              ]
            : const [],
        lineups: const LineupsInfo(
          homeFormation: '4-2-3-1',
          awayFormation: '4-3-3',
          homeXI: ['Alisson (GK)', 'T. Alexander-Arnold', 'I. Konaté', 'V. van Dijk', 'A. Robertson', 'R. Gravenberch', 'A. Mac Allister', 'D. Szoboszlai', 'M. Salah', 'L. Díaz', 'D. Núñez'],
          awayXI: ['D. Raya (GK)', 'B. White', 'W. Saliba', 'Gabriel', 'J. Timber', 'D. Rice', 'M. Ødegaard', 'T. Partey', 'B. Saka', 'G. Martinelli', 'K. Havertz'],
        ),
        h2h: const H2HInfo(homeWins: 4, draws: 4, awayWins: 2),
      ),
      FootballMatch(
        id: 'yk-$dateTag-ucl-1',
        league: const LeagueInfo(
          id: 'ucl',
          name: 'UEFA Champions League',
          nameAr: 'دوري أبطال أوروبا',
          country: 'Europe',
          badgeCode: 'CL',
        ),
        status: statusFor('NS'),
        minute: isPast ? 90 : null,
        kickoffUtc: _utcIso(target, 20, 0),
        venue: 'Santiago Bernabéu, Madrid',
        referee: 'S. Marciniak',
        round: 'Knockout Stage',
        home: popularTeams[4], // Real Madrid
        away: popularTeams[7], // Man City
        homeScore: isPast ? 3 : null,
        awayScore: isPast ? 2 : null,
        htHome: isPast ? 1 : null,
        htAway: isPast ? 1 : null,
        channels: const [
          BroadcastChannel(name: 'beIN Sports 1 HD', region: 'MENA', quality: '4K'),
          BroadcastChannel(name: 'beIN Sports EN 1', region: 'MENA', quality: 'HD'),
        ],
        events: isPast
            ? const [
                MatchEvent(minute: 22, type: 'goal', team: 'away', player: 'E. Haaland', detail: 'Header'),
                MatchEvent(minute: 40, type: 'goal', team: 'home', player: 'K. Mbappé', detail: 'Solo run'),
                MatchEvent(minute: 78, type: 'goal', team: 'home', player: 'J. Bellingham', detail: 'Winner'),
              ]
            : const [],
        stats: isPast
            ? const [
                MatchStat(label: 'Possession', labelAr: 'الاستحواذ', home: '46%', away: '54%', homeRatio: 0.46),
                MatchStat(label: 'Shots on Target', labelAr: 'تسديدات على المرمى', home: '7', away: '6', homeRatio: 0.54),
              ]
            : const [],
        lineups: const LineupsInfo(
          homeFormation: '4-3-3',
          awayFormation: '4-1-4-1',
          homeXI: ['T. Courtois (GK)', 'D. Carvajal', 'A. Rüdiger', 'É. Militão', 'F. Mendy', 'F. Valverde', 'A. Tchouaméni', 'J. Bellingham', 'Rodrygo', 'K. Mbappé', 'Vinícius Jr'],
          awayXI: ['Ederson (GK)', 'K. Walker', 'R. Dias', 'J. Gvardiol', 'M. Akanji', 'Rodri', 'B. Silva', 'K. De Bruyne', 'P. Foden', 'J. Doku', 'E. Haaland'],
        ),
        h2h: const H2HInfo(homeWins: 4, draws: 3, awayWins: 3),
      ),
      FootballMatch(
        id: 'yk-$dateTag-laliga-1',
        league: const LeagueInfo(
          id: 'laliga',
          name: 'La Liga',
          nameAr: 'الدوري الإسباني',
          country: 'Spain',
          badgeCode: 'ES',
        ),
        status: statusFor('FT'),
        minute: isToday || isPast ? 90 : null,
        kickoffUtc: _utcIso(target, 15, 15),
        venue: 'Estadi Olímpic Lluís Companys',
        referee: 'J. Gil Manzano',
        round: 'Matchday 22',
        home: popularTeams[5], // Barcelona
        away: const TeamInfo(id: 'atm', name: 'Atlético Madrid', nameAr: 'أتلتيكو مدريد', short: 'ATM', primaryColor: '#CB3524', secondaryColor: '#FFFFFF', logoUrl: 'https://media.api-sports.io/football/teams/530.png'),
        homeScore: isToday || isPast ? 3 : null,
        awayScore: isToday || isPast ? 1 : null,
        htHome: isToday || isPast ? 2 : null,
        htAway: isToday || isPast ? 0 : null,
        channels: const [
          BroadcastChannel(name: 'beIN Sports 3 HD', region: 'MENA', quality: 'HD'),
          BroadcastChannel(name: 'DAZN LaLiga', region: 'ES', quality: 'HD'),
        ],
        events: isToday || isPast
            ? const [
                MatchEvent(minute: 12, type: 'goal', team: 'home', player: 'L. Yamal', detail: 'Curled shot'),
                MatchEvent(minute: 38, type: 'goal', team: 'home', player: 'R. Lewandowski', detail: 'Tap in'),
                MatchEvent(minute: 54, type: 'goal', team: 'away', player: 'A. Griezmann', detail: 'Counter-attack'),
                MatchEvent(minute: 81, type: 'goal', team: 'home', player: 'Raphinha', detail: 'Free kick'),
              ]
            : const [],
        stats: isToday || isPast
            ? const [
                MatchStat(label: 'Possession', labelAr: 'الاستحواذ', home: '64%', away: '36%', homeRatio: 0.64),
                MatchStat(label: 'Shots on Target', labelAr: 'تسديدات على المرمى', home: '8', away: '3', homeRatio: 0.72),
                MatchStat(label: 'Corners', labelAr: 'الركنيات', home: '7', away: '2', homeRatio: 0.78),
                MatchStat(label: 'Passes', labelAr: 'التمريرات', home: '612', away: '348', homeRatio: 0.64),
              ]
            : const [],
        lineups: const LineupsInfo(
          homeFormation: '4-3-3',
          awayFormation: '4-4-2',
          homeXI: ['M. ter Stegen (GK)', 'J. Koundé', 'R. Araújo', 'P. Cubarsí', 'A. Balde', 'Pedri', 'Gavi', 'F. de Jong', 'L. Yamal', 'R. Lewandowski', 'Raphinha'],
          awayXI: ['J. Oblak (GK)', 'N. Molina', 'J. Giménez', 'R. Le Normand', 'R. Mandava', 'M. Llorente', 'R. De Paul', 'Koke', 'S. Lino', 'J. Álvarez', 'A. Griezmann'],
        ),
        h2h: const H2HInfo(homeWins: 6, draws: 2, awayWins: 2),
      ),
      FootballMatch(
        id: 'yk-$dateTag-ligue1-1',
        league: const LeagueInfo(
          id: 'ligue1',
          name: 'Ligue 1',
          nameAr: 'الدوري الفرنسي',
          country: 'France',
          badgeCode: 'FR',
        ),
        status: statusFor('NS'),
        minute: isPast ? 90 : null,
        kickoffUtc: _utcIso(target, 19, 45),
        venue: 'Parc des Princes, Paris',
        referee: 'C. Turpin',
        round: 'Matchday 20',
        home: popularTeams[8], // PSG
        away: const TeamInfo(id: 'om', name: 'Marseille', nameAr: 'أولمبيك مارسيليا', short: 'OM', primaryColor: '#2FAEE0', secondaryColor: '#FFFFFF', logoUrl: 'https://media.api-sports.io/football/teams/81.png'),
        homeScore: isPast ? 2 : null,
        awayScore: isPast ? 0 : null,
        channels: const [
          BroadcastChannel(name: 'beIN Sports 4 HD', region: 'MENA', quality: 'HD'),
        ],
        events: const [],
        stats: const [],
        lineups: const LineupsInfo(
          homeFormation: '4-3-3',
          awayFormation: '4-2-3-1',
          homeXI: ['G. Donnarumma (GK)', 'A. Hakimi', 'Marquinhos', 'W. Pacho', 'N. Mendes', 'Vitinha', 'W. Zaïre-Emery', 'J. Neves', 'O. Dembélé', 'B. Barcola', 'G. Ramos'],
          awayXI: ['G. Rulli (GK)', 'A. Murillo', 'L. Balerdi', 'D. Cornelius', 'Q. Merlin', 'P. Højbjerg', 'A. Rabiot', 'M. Greenwood', 'A. Harit', 'L. Henrique', 'E. Wahi'],
        ),
        h2h: const H2HInfo(homeWins: 7, draws: 2, awayWins: 1),
      ),
      FootballMatch(
        id: 'yk-$dateTag-roshn-1',
        league: const LeagueInfo(
          id: 'roshn',
          name: 'Saudi Pro League',
          nameAr: 'دوري روشن السعودي',
          country: 'Saudi Arabia',
          badgeCode: 'SA',
        ),
        status: statusFor('NS'),
        minute: isPast ? 90 : null,
        kickoffUtc: _utcIso(target, 18, 0),
        venue: 'Kingdom Arena, Riyadh',
        referee: 'A. Al-Shamrani',
        round: 'Round 17',
        home: popularTeams[9], // Al-Hilal
        away: popularTeams[10], // Al-Nassr
        homeScore: isPast ? 2 : null,
        awayScore: isPast ? 2 : null,
        channels: const [
          BroadcastChannel(name: 'SSC 1 HD', region: 'MENA', quality: 'HD'),
          BroadcastChannel(name: 'Shahid VIP', region: 'MENA', quality: 'HD'),
        ],
        events: const [],
        stats: const [],
        lineups: const LineupsInfo(
          homeFormation: '4-2-3-1',
          awayFormation: '4-2-3-1',
          homeXI: ['Y. Bounou (GK)', 'J. Cancelo', 'K. Koulibaly', 'A. Al-Bulayhi', 'R. Lodi', 'R. Neves', 'S. Milinković-Savić', 'Malcom', 'S. Al-Dawsari', 'M. Leonardo', 'A. Mitrović'],
          awayXI: ['Bento (GK)', 'S. Al-Ghannam', 'M. Simakan', 'A. Laporte', 'S. Boushal', 'M. Brozović', 'Otávio', 'Talisca', 'S. Mané', 'A. Ghareeb', 'C. Ronaldo'],
        ),
        h2h: const H2HInfo(homeWins: 5, draws: 3, awayWins: 2),
      ),
      FootballMatch(
        id: 'yk-$dateTag-caf-1',
        league: const LeagueInfo(
          id: 'caf-cl',
          name: 'CAF Champions League',
          nameAr: 'دوري أبطال إفريقيا',
          country: 'Africa',
          badgeCode: 'AF',
        ),
        status: statusFor('NS'),
        minute: isPast ? 90 : null,
        kickoffUtc: _utcIso(target, 21, 0),
        venue: 'Stade Moulay Abdellah, Rabat',
        referee: 'M. Ghorbal',
        round: 'Group Stage',
        home: popularTeams[2], // AS FAR
        away: const TeamInfo(id: 'ahl', name: 'Al Ahly', nameAr: 'الأهلي المصري', short: 'AHL', primaryColor: '#CC0000', secondaryColor: '#FFFFFF', logoUrl: 'https://media.api-sports.io/football/teams/1029.png'),
        homeScore: isPast ? 1 : null,
        awayScore: isPast ? 0 : null,
        channels: const [
          BroadcastChannel(name: 'beIN Sports 6 HD', region: 'MENA', quality: 'HD'),
          BroadcastChannel(name: 'Arryadia TNT', region: 'MA', quality: 'HD'),
        ],
        events: const [],
        stats: const [],
        lineups: const LineupsInfo(
          homeFormation: '4-2-3-1',
          awayFormation: '4-3-3',
          homeXI: ['M. Benabid (GK)', 'M. Moufid', 'H. Boukhress', 'A. Essewabi', 'T. Carneiro', 'M. Hrimat', 'A. Bach', 'R. Slim', 'A. Zouhzouh', 'Y. El Fahli', 'T. Beya'],
          awayXI: ['M. El Shenawy (GK)', 'M. Hany', 'R. Rabia', 'Y. Ibrahim', 'A. Maâloul', 'M. Attia', 'E. Ashour', 'A. Afsha', 'H. El Shahat', 'P. Tau', 'W. Abou Ali'],
        ),
        h2h: const H2HInfo(homeWins: 2, draws: 3, awayWins: 2),
      ),
    ];
  }
}
