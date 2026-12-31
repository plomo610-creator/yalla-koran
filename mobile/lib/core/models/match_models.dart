class LeagueInfo {
  final String id;
  final String name;
  final String nameAr;
  final String country;
  final String badgeCode;
  final String? logoUrl;

  const LeagueInfo({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.country,
    required this.badgeCode,
    this.logoUrl,
  });

  String localizedName(String langCode) => langCode == 'ar' ? nameAr : name;

  factory LeagueInfo.fromJson(Map<String, dynamic> json) => LeagueInfo(
        id: json['id']?.toString() ?? 'other',
        name: json['name']?.toString() ?? 'League',
        nameAr: json['nameAr']?.toString() ?? json['name']?.toString() ?? 'دوري',
        country: json['country']?.toString() ?? '',
        badgeCode: json['badgeCode']?.toString() ?? 'LG',
        logoUrl: json['logoUrl']?.toString(),
      );
}

class TeamInfo {
  final String id;
  final String name;
  final String nameAr;
  final String short;
  final String primaryColor;
  final String secondaryColor;
  final String? logoUrl;

  const TeamInfo({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.short,
    required this.primaryColor,
    required this.secondaryColor,
    this.logoUrl,
  });

  String localizedName(String langCode) => langCode == 'ar' ? nameAr : name;

  factory TeamInfo.fromJson(Map<String, dynamic> json) => TeamInfo(
        id: json['id']?.toString() ?? '',
        name: json['name']?.toString() ?? 'Team',
        nameAr: json['nameAr']?.toString() ?? json['name']?.toString() ?? 'فريق',
        short: json['short']?.toString() ?? 'TM',
        primaryColor: json['primaryColor']?.toString() ?? '#008751',
        secondaryColor: json['secondaryColor']?.toString() ?? '#FFFFFF',
        logoUrl: json['logoUrl']?.toString(),
      );
}

class BroadcastChannel {
  final String name;
  final String region;
  final String quality;
  final String? officialUrl;

  const BroadcastChannel({
    required this.name,
    required this.region,
    required this.quality,
    this.officialUrl,
  });

  factory BroadcastChannel.fromJson(Map<String, dynamic> json) => BroadcastChannel(
        name: json['name']?.toString() ?? 'Official TV',
        region: json['region']?.toString() ?? 'MENA',
        quality: json['quality']?.toString() ?? 'HD',
        officialUrl: json['officialUrl']?.toString(),
      );
}

class MatchEvent {
  final int minute;
  final String type; // goal | yellow | red | sub
  final String team; // home | away
  final String player;
  final String detail;

  const MatchEvent({
    required this.minute,
    required this.type,
    required this.team,
    required this.player,
    required this.detail,
  });

  factory MatchEvent.fromJson(Map<String, dynamic> json) => MatchEvent(
        minute: (json['minute'] as num?)?.toInt() ?? 0,
        type: json['type']?.toString() ?? 'goal',
        team: json['team']?.toString() ?? 'home',
        player: json['player']?.toString() ?? '',
        detail: json['detail']?.toString() ?? '',
      );
}

class MatchStat {
  final String label;
  final String labelAr;
  final String home;
  final String away;
  final double homeRatio;

  const MatchStat({
    required this.label,
    required this.labelAr,
    required this.home,
    required this.away,
    required this.homeRatio,
  });

  String localizedLabel(String langCode) => langCode == 'ar' ? labelAr : label;

  factory MatchStat.fromJson(Map<String, dynamic> json) => MatchStat(
        label: json['label']?.toString() ?? '',
        labelAr: json['labelAr']?.toString() ?? json['label']?.toString() ?? '',
        home: json['home']?.toString() ?? '0',
        away: json['away']?.toString() ?? '0',
        homeRatio: (json['homeRatio'] as num?)?.toDouble() ?? 0.5,
      );
}

class LineupsInfo {
  final String homeFormation;
  final String awayFormation;
  final List<String> homeXI;
  final List<String> awayXI;

  const LineupsInfo({
    required this.homeFormation,
    required this.awayFormation,
    required this.homeXI,
    required this.awayXI,
  });

  factory LineupsInfo.fromJson(Map<String, dynamic> json) => LineupsInfo(
        homeFormation: json['homeFormation']?.toString() ?? '-',
        awayFormation: json['awayFormation']?.toString() ?? '-',
        homeXI: (json['homeXI'] as List<dynamic>? ?? []).map((e) => e.toString()).toList(),
        awayXI: (json['awayXI'] as List<dynamic>? ?? []).map((e) => e.toString()).toList(),
      );
}

class H2HInfo {
  final int homeWins;
  final int draws;
  final int awayWins;

  const H2HInfo({
    required this.homeWins,
    required this.draws,
    required this.awayWins,
  });

  factory H2HInfo.fromJson(Map<String, dynamic> json) => H2HInfo(
        homeWins: (json['homeWins'] as num?)?.toInt() ?? 0,
        draws: (json['draws'] as num?)?.toInt() ?? 0,
        awayWins: (json['awayWins'] as num?)?.toInt() ?? 0,
      );
}

class FootballMatch {
  final String id;
  final LeagueInfo league;
  final String status; // LIVE | NS | FT | PST
  final int? minute;
  final String kickoffUtc;
  final String venue;
  final String referee;
  final String round;
  final TeamInfo home;
  final TeamInfo away;
  final int? homeScore;
  final int? awayScore;
  final int? htHome;
  final int? htAway;
  final List<BroadcastChannel> channels;
  final List<MatchEvent> events;
  final List<MatchStat> stats;
  final LineupsInfo lineups;
  final H2HInfo h2h;

  const FootballMatch({
    required this.id,
    required this.league,
    required this.status,
    this.minute,
    required this.kickoffUtc,
    required this.venue,
    required this.referee,
    required this.round,
    required this.home,
    required this.away,
    this.homeScore,
    this.awayScore,
    this.htHome,
    this.htAway,
    required this.channels,
    required this.events,
    required this.stats,
    required this.lineups,
    required this.h2h,
  });

  bool get isLive => status == 'LIVE';
  bool get isFinished => status == 'FT';
  bool get isUpcoming => status == 'NS';

  factory FootballMatch.fromJson(Map<String, dynamic> json) {
    final score = json['score'] as Map<String, dynamic>? ?? {};
    return FootballMatch(
      id: json['id']?.toString() ?? '',
      league: LeagueInfo.fromJson(json['league'] as Map<String, dynamic>? ?? {}),
      status: json['status']?.toString() ?? 'NS',
      minute: (json['minute'] as num?)?.toInt(),
      kickoffUtc: json['kickoffUtc']?.toString() ?? DateTime.now().toUtc().toIso8601String(),
      venue: json['venue']?.toString() ?? 'TBA',
      referee: json['referee']?.toString() ?? 'TBA',
      round: json['round']?.toString() ?? '',
      home: TeamInfo.fromJson(json['home'] as Map<String, dynamic>? ?? {}),
      away: TeamInfo.fromJson(json['away'] as Map<String, dynamic>? ?? {}),
      homeScore: (score['home'] as num?)?.toInt(),
      awayScore: (score['away'] as num?)?.toInt(),
      htHome: (score['htHome'] as num?)?.toInt(),
      htAway: (score['htAway'] as num?)?.toInt(),
      channels: (json['channels'] as List<dynamic>? ?? [])
          .map((e) => BroadcastChannel.fromJson(e as Map<String, dynamic>))
          .toList(),
      events: (json['events'] as List<dynamic>? ?? [])
          .map((e) => MatchEvent.fromJson(e as Map<String, dynamic>))
          .toList(),
      stats: (json['stats'] as List<dynamic>? ?? [])
          .map((e) => MatchStat.fromJson(e as Map<String, dynamic>))
          .toList(),
      lineups: LineupsInfo.fromJson(json['lineups'] as Map<String, dynamic>? ?? {}),
      h2h: H2HInfo.fromJson(json['h2h'] as Map<String, dynamic>? ?? {}),
    );
  }
}

class FavoriteRule {
  final String itemType; // 'match' | 'team'
  final String itemId;
  final String displayName;
  final bool notifyPreMatch;
  final int preMatchMinutes; // 10, 15, 30, 60
  final bool notifyKickoff;
  final bool notifyGoals;
  final bool notifyRedCards;
  final bool notifyFullTime;

  const FavoriteRule({
    required this.itemType,
    required this.itemId,
    required this.displayName,
    this.notifyPreMatch = true,
    this.preMatchMinutes = 15,
    this.notifyKickoff = true,
    this.notifyGoals = true,
    this.notifyRedCards = false,
    this.notifyFullTime = true,
  });

  FavoriteRule copyWith({
    bool? notifyPreMatch,
    int? preMatchMinutes,
    bool? notifyKickoff,
    bool? notifyGoals,
    bool? notifyRedCards,
    bool? notifyFullTime,
  }) =>
      FavoriteRule(
        itemType: itemType,
        itemId: itemId,
        displayName: displayName,
        notifyPreMatch: notifyPreMatch ?? this.notifyPreMatch,
        preMatchMinutes: preMatchMinutes ?? this.preMatchMinutes,
        notifyKickoff: notifyKickoff ?? this.notifyKickoff,
        notifyGoals: notifyGoals ?? this.notifyGoals,
        notifyRedCards: notifyRedCards ?? this.notifyRedCards,
        notifyFullTime: notifyFullTime ?? this.notifyFullTime,
      );

  Map<String, dynamic> toJson() => {
        'itemType': itemType,
        'itemId': itemId,
        'displayName': displayName,
        'notifyPreMatch': notifyPreMatch,
        'preMatchMinutes': preMatchMinutes,
        'notifyKickoff': notifyKickoff,
        'notifyGoals': notifyGoals,
        'notifyRedCards': notifyRedCards,
        'notifyFullTime': notifyFullTime,
      };

  factory FavoriteRule.fromJson(Map<String, dynamic> json) => FavoriteRule(
        itemType: json['itemType']?.toString() ?? 'match',
        itemId: json['itemId']?.toString() ?? '',
        displayName: json['displayName']?.toString() ?? '',
        notifyPreMatch: json['notifyPreMatch'] as bool? ?? true,
        preMatchMinutes: (json['preMatchMinutes'] as num?)?.toInt() ?? 15,
        notifyKickoff: json['notifyKickoff'] as bool? ?? true,
        notifyGoals: json['notifyGoals'] as bool? ?? true,
        notifyRedCards: json['notifyRedCards'] as bool? ?? false,
        notifyFullTime: json['notifyFullTime'] as bool? ?? true,
      );
}

class MatchScheduleResult {
  final List<FootballMatch> matches;
  final String source; // 'cache' | 'live-api' | 'local-demo'
  final String provider;

  const MatchScheduleResult({
    required this.matches,
    required this.source,
    required this.provider,
  });
}
