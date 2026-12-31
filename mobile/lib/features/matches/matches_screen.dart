import 'package:flutter/material.dart';
import '../../core/services/app_controller.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/time_utils.dart';
import '../match_details/match_details_screen.dart';
import 'widgets/ad_banner_slot.dart';
import 'widgets/alert_sheet.dart';
import 'widgets/match_card.dart';

class MatchesScreen extends StatefulWidget {
  final AppController controller;
  final VoidCallback onGoLive;
  const MatchesScreen({super.key, required this.controller, required this.onGoLive});

  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen> {
  bool _showSearch = false;
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<DateTime> _dateStrip() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return List.generate(7, (i) => today.add(Duration(days: i - 2)));
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final s = c.s;
    final dates = _dateStrip();
    final filtered = c.filteredMatches;
    final grouped = c.groupByLeague(filtered);
    final liveCount = c.liveMatches.length;

    return SafeArea(
      child: Column(
        children: [
          // Branded Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'assets/images/yalla_koran_logo.png',
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Yalla Koran',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.textPrimary,
                          letterSpacing: 0.3,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.schedule_rounded, size: 12, color: AppTheme.emerald),
                          const SizedBox(width: 4),
                          Text(
                            '${s.localTime}: ${TimeUtils.localTimezoneBadge()}',
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppTheme.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (liveCount > 0)
                  InkWell(
                    onTap: widget.onGoLive,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppTheme.liveRed.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppTheme.liveRed.withValues(alpha: 0.55)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              color: AppTheme.liveRed,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            '$liveCount ${s.liveNow}',
                            style: const TextStyle(
                              color: AppTheme.liveRed,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(width: 6),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _showSearch = !_showSearch;
                      if (!_showSearch) {
                        _searchCtrl.clear();
                        c.setSearchQuery('');
                      }
                    });
                  },
                  icon: Icon(
                    _showSearch ? Icons.close_rounded : Icons.search_rounded,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
          ),

          if (_showSearch)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: TextField(
                controller: _searchCtrl,
                onChanged: c.setSearchQuery,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: s.searchHint,
                  prefixIcon: const Icon(Icons.search_rounded, color: AppTheme.emerald),
                  filled: true,
                  fillColor: AppTheme.bgCard,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppTheme.borderSubtle),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppTheme.borderSubtle),
                  ),
                ),
              ),
            ),

          // Horizontal Date Strip
          SizedBox(
            height: 62,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: dates.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, idx) {
                final d = dates[idx];
                final isSelected = d.year == c.selectedDate.year &&
                    d.month == c.selectedDate.month &&
                    d.day == c.selectedDate.day;
                return InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => c.loadMatchesFor(d),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 60,
                    decoration: BoxDecoration(
                      color: isSelected ? AppTheme.emerald : AppTheme.bgCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected ? AppTheme.emerald : AppTheme.borderSubtle,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          TimeUtils.dayLabel(d, c.lang),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: isSelected ? const Color(0xFF042213) : AppTheme.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${d.day}/${d.month}',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w900,
                            color: isSelected ? const Color(0xFF042213) : AppTheme.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          // League Filter Chips
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: ChoiceChip(
                    label: Text(s.allLeagues),
                    selected: c.selectedLeagueId == 'all',
                    onSelected: (_) => c.setLeagueFilter('all'),
                  ),
                ),
                ...c.availableLeagues.map(
                  (league) => Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: ChoiceChip(
                      label: Text(league.localizedName(c.lang)),
                      selected: c.selectedLeagueId == league.id,
                      onSelected: (_) => c.setLeagueFilter(league.id),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // Matches List
          Expanded(
            child: RefreshIndicator(
              color: AppTheme.emerald,
              backgroundColor: AppTheme.bgCard,
              onRefresh: () => c.loadMatchesFor(c.selectedDate),
              child: c.loadingMatches
                  ? const Center(child: CircularProgressIndicator(color: AppTheme.emerald))
                  : grouped.isEmpty
                      ? ListView(
                          children: [
                            const SizedBox(height: 80),
                            const Icon(Icons.sports_soccer_rounded, size: 52, color: AppTheme.textMuted),
                            const SizedBox(height: 12),
                            Center(
                              child: Text(
                                s.tr('لا توجد مباريات مطابقة', 'Aucun match trouvé', 'No matching fixtures'),
                                style: const TextStyle(color: AppTheme.textSecondary, fontSize: 15),
                              ),
                            ),
                          ],
                        )
                      : ListView(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                          children: [
                            ...grouped.entries.map((entry) {
                              final league = entry.value.first.league;
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 8),
                                    child: Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                                          decoration: BoxDecoration(
                                            color: AppTheme.emerald.withValues(alpha: 0.16),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Text(
                                            league.badgeCode,
                                            style: const TextStyle(
                                              color: AppTheme.emerald,
                                              fontSize: 10.5,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            league.localizedName(c.lang),
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w800,
                                              color: AppTheme.textPrimary,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          league.country,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: AppTheme.textMuted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  ...entry.value.map(
                                    (match) => MatchCard(
                                      match: match,
                                      controller: c,
                                      onTap: () => Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => MatchDetailsScreen(
                                            match: match,
                                            controller: c,
                                          ),
                                        ),
                                      ),
                                      onAlertTap: () => showMatchAlertSheet(
                                        context: context,
                                        controller: c,
                                        match: match,
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }),
                            const SizedBox(height: 6),
                            // Subtle cache source status footer
                            Center(
                              child: Text(
                                c.dataSource == 'local-demo'
                                    ? s.tr(
                                        'وضع العرض السريع (مباريات تجريبية محلية • التوقيت تلقائي)',
                                        'Mode démo hors-ligne (heure locale auto)',
                                        'Offline preview mode (auto local timezone)',
                                      )
                                    : '${s.tr('المصدر:', 'Source :', 'Source:')} ${c.dataProvider} (${c.dataSource})',
                                style: const TextStyle(fontSize: 11, color: AppTheme.textMuted),
                              ),
                            ),
                          ],
                        ),
            ),
          ),

          AdBannerSlot(controller: c),
        ],
      ),
    );
  }
}
