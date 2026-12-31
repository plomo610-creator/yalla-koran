import 'package:flutter/material.dart';
import '../../../core/models/match_models.dart';
import '../../../core/utils/time_utils.dart';

/// Displays the official team crest dynamically over HTTPS (from API-Football / Football-Data.org)
/// with a smooth fallback to a colored geometric monogram badge when offline or unavailable.
class TeamBadge extends StatelessWidget {
  final TeamInfo team;
  final double size;

  const TeamBadge({super.key, required this.team, this.size = 40});

  @override
  Widget build(BuildContext context) {
    final url = team.logoUrl?.trim();
    if (url != null && url.isNotEmpty) {
      return Container(
        width: size,
        height: size,
        padding: EdgeInsets.all(size * 0.11),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFFF3F7F5),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.25),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Image.network(
          url,
          fit: BoxFit.contain,
          filterQuality: FilterQuality.medium,
          cacheWidth: (size * 3).round(),
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return _FallbackMonogram(team: team, size: size * 0.78);
          },
          errorBuilder: (_, _, _) => _FallbackMonogram(team: team, size: size * 0.78),
        ),
      );
    }

    return _FallbackMonogram(team: team, size: size);
  }
}

class _FallbackMonogram extends StatelessWidget {
  final TeamInfo team;
  final double size;

  const _FallbackMonogram({required this.team, required this.size});

  @override
  Widget build(BuildContext context) {
    final primary = parseHexColor(team.primaryColor);
    final secondary = parseHexColor(team.secondaryColor, fallback: Colors.white);
    final isLightPrimary = primary.computeLuminance() > 0.65;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            primary,
            Color.lerp(primary, Colors.black, 0.35) ?? primary,
          ],
        ),
        border: Border.all(
          color: secondary.withValues(alpha: 0.75),
          width: size >= 48 ? 2.4 : 1.8,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        team.short.length > 3 ? team.short.substring(0, 3) : team.short,
        style: TextStyle(
          color: isLightPrimary ? const Color(0xFF0F172A) : Colors.white,
          fontWeight: FontWeight.w900,
          fontSize: size * 0.28,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}
