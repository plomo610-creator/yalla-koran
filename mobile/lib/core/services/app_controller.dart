import 'dart:async';
import 'package:flutter/foundation.dart';
import '../constants/app_strings.dart';
import '../models/match_models.dart';
import 'api_service.dart';
import 'storage_service.dart';

class AppController extends ChangeNotifier {
  final StorageService _storage = StorageService();
  late ApiService _api;

  bool initialized = false;
  bool loadingMatches = false;
  String lang = 'ar';
  String apiUrl = '';
  String deviceId = '';
  bool isPro = false;
  bool masterPushEnabled = true;

  DateTime selectedDate = DateTime.now();
  String selectedLeagueId = 'all';
  String searchQuery = '';

  List<FootballMatch> matches = [];
  String dataSource = 'local-demo';
  String dataProvider = 'built-in';

  Map<String, FavoriteRule> favorites = {};
  int _liveMinuteOffset = 0;
  Timer? _liveTicker;

  AppStrings get s => AppStrings(lang);

  Future<void> init() async {
    deviceId = await _storage.getOrCreateDeviceId();
    lang = await _storage.loadLang();
    apiUrl = await _storage.loadApiUrl();
    isPro = await _storage.loadIsPro();
    masterPushEnabled = await _storage.loadMasterPush();
    favorites = await _storage.loadFavorites();

    _api = ApiService(baseUrl: apiUrl);
    await loadMatchesFor(selectedDate);

    // Subtle ticker advancing live minutes every 60s when viewing offline demo matches
    _liveTicker = Timer.periodic(const Duration(seconds: 60), (_) {
      if (dataSource == 'local-demo') {
        _liveMinuteOffset += 1;
        loadMatchesFor(selectedDate, silent: true);
      }
    });

    initialized = true;
    notifyListeners();
  }

  @override
  void dispose() {
    _liveTicker?.cancel();
    super.dispose();
  }

  Future<void> loadMatchesFor(DateTime date, {bool silent = false}) async {
    selectedDate = DateTime(date.year, date.month, date.day);
    if (!silent) {
      loadingMatches = true;
      notifyListeners();
    }
    final result = await _api.fetchMatches(selectedDate, liveMinuteOffset: _liveMinuteOffset);
    matches = result.matches;
    dataSource = result.source;
    dataProvider = result.provider;
    loadingMatches = false;
    notifyListeners();
  }

  void setLeagueFilter(String leagueId) {
    selectedLeagueId = leagueId;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    searchQuery = query;
    notifyListeners();
  }

  List<LeagueInfo> get availableLeagues {
    final seen = <String, LeagueInfo>{};
    for (final m in matches) {
      seen[m.league.id] = m.league;
    }
    return seen.values.toList();
  }

  List<FootballMatch> get filteredMatches {
    final q = searchQuery.trim().toLowerCase();
    return matches.where((m) {
      final leagueOk = selectedLeagueId == 'all' || m.league.id == selectedLeagueId;
      if (!leagueOk) return false;
      if (q.isEmpty) return true;
      return m.home.name.toLowerCase().contains(q) ||
          m.home.nameAr.contains(q) ||
          m.away.name.toLowerCase().contains(q) ||
          m.away.nameAr.contains(q) ||
          m.league.name.toLowerCase().contains(q) ||
          m.league.nameAr.contains(q);
    }).toList();
  }

  List<FootballMatch> get liveMatches => matches.where((m) => m.isLive).toList();

  Map<String, List<FootballMatch>> groupByLeague(List<FootballMatch> list) {
    final grouped = <String, List<FootballMatch>>{};
    for (final m in list) {
      grouped.putIfAbsent(m.league.id, () => []).add(m);
    }
    return grouped;
  }

  bool isFavorite(String itemType, String itemId) =>
      favorites.containsKey('$itemType:$itemId');

  FavoriteRule? getFavoriteRule(String itemType, String itemId) =>
      favorites['$itemType:$itemId'];

  Future<void> toggleFavorite({
    required String itemType,
    required String itemId,
    required String displayName,
  }) async {
    final key = '$itemType:$itemId';
    if (favorites.containsKey(key)) {
      favorites.remove(key);
      await _storage.saveFavorites(favorites);
      await _api.deleteFavorite(deviceId, itemType, itemId);
    } else {
      final rule = FavoriteRule(
        itemType: itemType,
        itemId: itemId,
        displayName: displayName,
      );
      favorites[key] = rule;
      await _storage.saveFavorites(favorites);
      await _api.syncFavorite(deviceId, rule);
    }
    notifyListeners();
  }

  Future<void> saveFavoriteRule(FavoriteRule rule) async {
    favorites['${rule.itemType}:${rule.itemId}'] = rule;
    await _storage.saveFavorites(favorites);
    await _api.syncFavorite(deviceId, rule);
    notifyListeners();
  }

  List<FavoriteRule> get favoriteTeams =>
      favorites.values.where((f) => f.itemType == 'team').toList();

  List<FavoriteRule> get favoriteMatches =>
      favorites.values.where((f) => f.itemType == 'match').toList();

  Future<void> setLanguage(String newLang) async {
    lang = newLang;
    await _storage.saveLang(newLang);
    notifyListeners();
  }

  Future<void> setMasterPush(bool enabled) async {
    masterPushEnabled = enabled;
    await _storage.saveMasterPush(enabled);
    notifyListeners();
  }

  Future<void> setPro(bool value) async {
    isPro = value;
    await _storage.saveIsPro(value);
    notifyListeners();
  }

  Future<Map<String, dynamic>?> updateApiUrl(String url) async {
    apiUrl = url.trim();
    await _storage.saveApiUrl(apiUrl);
    _api = ApiService(baseUrl: apiUrl);
    final health = await _api.checkHealth();
    await loadMatchesFor(selectedDate);
    return health;
  }
}
