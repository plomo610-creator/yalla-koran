import 'package:flutter/material.dart';
import '../../../core/models/match_models.dart';
import '../../../core/utils/time_utils.dart';

/// Copyright-safe geometric shield badge generated from authentic team colors & initials.
class TeamBadge extends StatelessWidget {
  final TeamInfo team;
  final double size;

  const TeamBadge({super.key, required this.team, this.size = 40});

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
        boxShadow: [
          BoxShadow(
            color: primary.withValues(alpha: 0.25),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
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
