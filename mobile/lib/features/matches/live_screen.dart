import 'package:flutter/material.dart';
import '../../core/services/app_controller.dart';
import '../../core/theme/app_theme.dart';
import '../match_details/match_details_screen.dart';
import 'widgets/alert_sheet.dart';
import 'widgets/match_card.dart';

class LiveScreen extends StatelessWidget {
  final AppController controller;
  const LiveScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final s = controller.s;
    final live = controller.liveMatches;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    color: AppTheme.liveRed,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  s.tr('المباريات المباشرة الآن', 'Matchs en direct', 'Live Now'),
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.liveRed.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${live.length}',
                    style: const TextStyle(
                      color: AppTheme.liveRed,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: live.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.live_tv_rounded, size: 56, color: AppTheme.textMuted),
                          const SizedBox(height: 12),
                          Text(
                            s.tr(
                              'لا توجد مباريات جارية في هذه اللحظة',
                              'Aucun match en cours pour le moment',
                              'No live matches right now',
                            ),
                            style: const TextStyle(color: AppTheme.textSecondary, fontSize: 15),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: live.length,
                    itemBuilder: (context, idx) {
                      final match = live[idx];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 6, top: 4),
                            child: Text(
                              match.league.localizedName(controller.lang),
                              style: const TextStyle(
                                color: AppTheme.emerald,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          MatchCard(
                            match: match,
                            controller: controller,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MatchDetailsScreen(
                                  match: match,
                                  controller: controller,
                                ),
                              ),
                            ),
                            onAlertTap: () => showMatchAlertSheet(
                              context: context,
                              controller: controller,
                              match: match,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
