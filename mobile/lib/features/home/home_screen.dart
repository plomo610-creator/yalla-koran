import 'package:flutter/material.dart';
import '../../core/services/app_controller.dart';
import '../favorites/favorites_screen.dart';
import '../matches/live_screen.dart';
import '../matches/matches_screen.dart';
import '../settings/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  final AppController controller;
  const HomeScreen({super.key, required this.controller});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final s = c.s;

    final pages = [
      MatchesScreen(controller: c, onGoLive: () => setState(() => _index = 1)),
      LiveScreen(controller: c),
      FavoritesScreen(controller: c),
      SettingsScreen(controller: c),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.sports_soccer_outlined),
            selectedIcon: const Icon(Icons.sports_soccer_rounded),
            label: s.navMatches,
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: c.liveMatches.isNotEmpty,
              label: Text('${c.liveMatches.length}'),
              child: const Icon(Icons.live_tv_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: c.liveMatches.isNotEmpty,
              label: Text('${c.liveMatches.length}'),
              child: const Icon(Icons.live_tv_rounded),
            ),
            label: s.navLive,
          ),
          NavigationDestination(
            icon: const Icon(Icons.star_outline_rounded),
            selectedIcon: const Icon(Icons.star_rounded),
            label: s.navFavorites,
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings_rounded),
            label: s.navSettings,
          ),
        ],
      ),
    );
  }
}
