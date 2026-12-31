import 'package:flutter_test/flutter_test.dart';
import 'package:yalla_koran/core/services/local_data_service.dart';
import 'package:yalla_koran/core/utils/time_utils.dart';

void main() {
  test('LocalDataService returns matches with official channels and team logos', () {
    final matches = LocalDataService.matchesForDate(DateTime.now());
    expect(matches, isNotEmpty);
    expect(matches.every((m) => m.channels.isNotEmpty), isTrue);
    expect(matches.any((m) => m.league.id == 'botola-pro'), isTrue);
    for (final m in matches) {
      expect(m.home.logoUrl, startsWith('https://'));
      expect(m.away.logoUrl, startsWith('https://'));
    }
  });

  test('TimeUtils converts UTC ISO strings to local HH:mm format', () {
    final formatted = TimeUtils.formatLocalKickoff('2026-12-31T20:00:00.000Z');
    expect(RegExp(r'^\d{2}:\d{2}$').hasMatch(formatted), isTrue);
    expect(TimeUtils.localTimezoneBadge(), startsWith('GMT'));
  });
}
