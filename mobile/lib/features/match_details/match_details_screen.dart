import 'package:flutter/material.dart';
import '../../core/models/match_models.dart';
import '../../core/services/app_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/time_utils.dart';
import '../matches/widgets/alert_sheet.dart';
import '../matches/widgets/team_badge.dart';

class MatchDetailsScreen extends StatelessWidget {
  final FootballMatch match;
  final AppController controller;

  const MatchDetailsScreen({
    super.key,
    required this.match,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final s = controller.s;
        final lang = controller.lang;
        final isFav = controller.isFavorite('match', match.id);

        return DefaultTabController(
          length: 4,
          child: Scaffold(
            backgroundColor: AppTheme.bgPrimary,
            appBar: AppBar(
              title: Text(
                match.league.localizedName(lang),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              ),
              actions: [
                IconButton(
                  tooltip: s.alertSettings,
                  onPressed: () => showMatchAlertSheet(
                    context: context,
                    controller: controller,
                    match: match,
                  ),
                  icon: Icon(
                    isFav ? Icons.notifications_active_rounded : Icons.notifications_none_rounded,
                    color: isFav ? AppTheme.emerald : AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
            body: Column(
              children: [
                // Hero Scoreboard Header
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF10281F), Color(0xFF0A1713)],
                    ),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: match.isLive
                          ? AppTheme.liveRed.withValues(alpha: 0.45)
                          : AppTheme.borderSubtle,
                    ),
                  ),
                  child: Column(
                    children: [
                      if (match.round.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Text(
                            match.round,
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: AppTheme.textMuted,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                TeamBadge(team: match.home, size: 58),
                                const SizedBox(height: 8),
                                Text(
                                  match.home.localizedName(lang),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 116,
                            child: Column(
                              children: [
                                if (match.isLive) ...[
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppTheme.liveRed.withValues(alpha: 0.18),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      "${s.liveNow} ${match.minute ?? 1}'",
                                      style: const TextStyle(
                                        color: AppTheme.liveRed,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '${match.homeScore ?? 0} - ${match.awayScore ?? 0}',
                                    style: const TextStyle(
                                      fontSize: 30,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 2,
                                    ),
                                  ),
                                ] else if (match.isFinished) ...[
                                  Text(
                                    s.finished,
                                    style: const TextStyle(color: AppTheme.textMuted, fontWeight: FontWeight.w700),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    '${match.homeScore ?? 0} - ${match.awayScore ?? 0}',
                                    style: const TextStyle(
                                      fontSize: 30,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 2,
                                    ),
                                  ),
                                  if (match.htHome != null)
                                    Text(
                                      'HT ${match.htHome} - ${match.htAway}',
                                      style: const TextStyle(fontSize: 11, color: AppTheme.textMuted),
                                    ),
                                ] else ...[
                                  Text(
                                    TimeUtils.formatLocalKickoff(match.kickoffUtc),
                                    style: const TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.w900,
                                      color: AppTheme.emerald,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    TimeUtils.countdownText(match.kickoffUtc, lang),
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      color: AppTheme.gold,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    TimeUtils.localTimezoneBadge(),
                                    style: const TextStyle(fontSize: 10, color: AppTheme.textMuted),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                TeamBadge(team: match.away, size: 58),
                                const SizedBox(height: 8),
                                Text(
                                  match.away.localizedName(lang),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Official Channels Card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppTheme.bgCard,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppTheme.borderSubtle),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.tv_rounded, size: 16, color: AppTheme.gold),
                          const SizedBox(width: 6),
                          Text(
                            s.officialChannels,
                            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: match.channels
                            .map(
                              (ch) => Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: AppTheme.bgElevated,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: AppTheme.gold.withValues(alpha: 0.35)),
                                ),
                                child: Text(
                                  '${ch.name} (${ch.quality})',
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    color: AppTheme.textPrimary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        s.noIllegalStreams,
                        style: const TextStyle(fontSize: 10.5, color: AppTheme.textMuted),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 8),

                TabBar(
                  indicatorColor: AppTheme.emerald,
                  labelColor: AppTheme.emerald,
                  unselectedLabelColor: AppTheme.textMuted,
                  labelStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                  tabs: [
                    Tab(text: s.eventsTab),
                    Tab(text: s.statsTab),
                    Tab(text: s.lineupsTab),
                    Tab(text: s.infoTab),
                  ],
                ),

                Expanded(
                  child: TabBarView(
                    children: [
                      _buildEventsTab(s),
                      _buildStatsTab(s, lang),
                      _buildLineupsTab(lang),
                      _buildInfoTab(s, lang),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEventsTab(dynamic s) {
    if (match.events.isEmpty) {
      return Center(
        child: Text(s.matchNotStarted, style: const TextStyle(color: AppTheme.textMuted)),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: match.events.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, idx) {
        final ev = match.events[idx];
        final isHome = ev.team == 'home';
        final icon = ev.type == 'goal'
            ? Icons.sports_soccer_rounded
            : ev.type == 'red'
                ? Icons.style_rounded
                : Icons.style_outlined;
        final color = ev.type == 'goal'
            ? AppTheme.emerald
            : ev.type == 'red'
                ? AppTheme.liveRed
                : AppTheme.gold;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: AppTheme.bgCard,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppTheme.borderSubtle),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                padding: const EdgeInsets.symmetric(vertical: 4),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  "${ev.minute}'",
                  style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 12),
                ),
              ),
              const SizedBox(width: 12),
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(ev.player, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
                    Text(
                      '${isHome ? match.home.short : match.away.short} • ${ev.detail}',
                      style: const TextStyle(color: AppTheme.textMuted, fontSize: 11.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatsTab(dynamic s, String lang) {
    if (match.stats.isEmpty) {
      return Center(
        child: Text(s.matchNotStarted, style: const TextStyle(color: AppTheme.textMuted)),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: match.stats.length,
      separatorBuilder: (_, _) => const SizedBox(height: 14),
      itemBuilder: (context, idx) {
        final st = match.stats[idx];
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(st.home, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13)),
                Text(
                  st.localizedLabel(lang),
                  style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12.5, fontWeight: FontWeight.w600),
                ),
                Text(st.away, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13)),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: st.homeRatio.clamp(0.05, 0.95),
                minHeight: 8,
                backgroundColor: AppTheme.gold.withValues(alpha: 0.45),
                valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.emerald),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildLineupsTab(String lang) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _LineupColumn(
                title: match.home.localizedName(lang),
                formation: match.lineups.homeFormation,
                players: match.lineups.homeXI,
                accent: AppTheme.emerald,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _LineupColumn(
                title: match.away.localizedName(lang),
                formation: match.lineups.awayFormation,
                players: match.lineups.awayXI,
                accent: AppTheme.gold,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoTab(dynamic s, String lang) {
    final total = match.h2h.homeWins + match.h2h.draws + match.h2h.awayWins;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _InfoRow(icon: Icons.stadium_rounded, label: s.stadium, value: match.venue),
        _InfoRow(icon: Icons.sports_rounded, label: s.referee, value: match.referee),
        _InfoRow(icon: Icons.emoji_events_rounded, label: s.round, value: match.round),
        const SizedBox(height: 16),
        if (total > 0)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.bgCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.borderSubtle),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.headToHead, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _H2HChip(label: match.home.short, value: '${match.h2h.homeWins}', color: AppTheme.emerald),
                    _H2HChip(label: s.draws, value: '${match.h2h.draws}', color: AppTheme.textSecondary),
                    _H2HChip(label: match.away.short, value: '${match.h2h.awayWins}', color: AppTheme.gold),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _LineupColumn extends StatelessWidget {
  final String title;
  final String formation;
  final List<String> players;
  final Color accent;

  const _LineupColumn({
    required this.title,
    required this.formation,
    required this.players,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
          Text(formation, style: TextStyle(color: accent, fontSize: 11.5, fontWeight: FontWeight.w700)),
          const Divider(height: 16),
          ...players.asMap().entries.map(
                (e) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    '${e.key + 1}. ${e.value}',
                    style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.borderSubtle),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.emerald, size: 20),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 12.5)),
          const Spacer(),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

class _H2HChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _H2HChip({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: color)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 11.5, color: AppTheme.textSecondary)),
      ],
    );
  }
}
