import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/match_models.dart';
import '../utils/time_utils.dart';
import 'local_data_service.dart';

class ApiService {
  String baseUrl;
  ApiService({required this.baseUrl});

  String get _cleanBase => baseUrl.trim().replaceAll(RegExp(r'/+$'), '');
  bool get hasRemoteBackend => _cleanBase.isNotEmpty;

  Future<MatchScheduleResult> fetchMatches(DateTime date, {int liveMinuteOffset = 0}) async {
    if (!hasRemoteBackend) {
      return MatchScheduleResult(
        matches: LocalDataService.matchesForDate(date, liveMinuteOffset: liveMinuteOffset),
        source: 'local-demo',
        provider: 'built-in',
      );
    }

    final key = TimeUtils.dateKey(date);
    final uri = Uri.parse('$_cleanBase/api/v1/matches?date=$key');
    try {
      final resp = await http.get(uri).timeout(const Duration(seconds: 6));
      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body) as Map<String, dynamic>;
        final rawList = data['matches'] as List<dynamic>? ?? [];
        final matches = rawList
            .map((e) => FootballMatch.fromJson(e as Map<String, dynamic>))
            .toList();
        return MatchScheduleResult(
          matches: matches,
          source: data['source']?.toString() ?? 'live-api',
          provider: data['provider']?.toString() ?? 'backend',
        );
      }
    } catch (_) {
      // Fall back gracefully to built-in schedule so the app never shows a blank screen
    }

    return MatchScheduleResult(
      matches: LocalDataService.matchesForDate(date, liveMinuteOffset: liveMinuteOffset),
      source: 'local-demo',
      provider: 'fallback',
    );
  }

  Future<Map<String, dynamic>?> checkHealth() async {
    if (!hasRemoteBackend) return null;
    try {
      final resp = await http
          .get(Uri.parse('$_cleanBase/api/v1/health'))
          .timeout(const Duration(seconds: 5));
      if (resp.statusCode == 200) {
        return jsonDecode(resp.body) as Map<String, dynamic>;
      }
    } catch (_) {}
    return null;
  }

  Future<void> syncFavorite(String deviceId, FavoriteRule rule) async {
    if (!hasRemoteBackend) return;
    try {
      await http
          .post(
            Uri.parse('$_cleanBase/api/v1/favorites'),
            headers: {
              'Content-Type': 'application/json',
              'x-device-id': deviceId,
            },
            body: jsonEncode(rule.toJson()),
          )
          .timeout(const Duration(seconds: 5));
    } catch (_) {}
  }

  Future<void> deleteFavorite(String deviceId, String itemType, String itemId) async {
    if (!hasRemoteBackend) return;
    try {
      await http
          .delete(
            Uri.parse('$_cleanBase/api/v1/favorites/$itemType/$itemId'),
            headers: {'x-device-id': deviceId},
          )
          .timeout(const Duration(seconds: 5));
    } catch (_) {}
  }
}
