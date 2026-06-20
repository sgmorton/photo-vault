import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import 'features/albums/album_screen.dart';
import 'features/inbox/inbox_screen.dart';
import 'features/search/search_screen.dart';
import 'features/settings/settings_screen.dart';
import 'shared/constants.dart';

void main() => runApp(const ProviderScope(child: PhotoVaultApp()));

final router = GoRouter(
  initialLocation: '/search',
  routes: [
    GoRoute(path: '/search', builder: (context, state) => const SearchScreen()),
    GoRoute(path: '/inbox', builder: (context, state) => const InboxScreen()),
    GoRoute(path: '/albums', builder: (context, state) => const AlbumScreen()),
    GoRoute(path: '/settings', builder: (context, state) => const SettingsScreen()),
  ],
);

class PhotoVaultApp extends ConsumerWidget {
  const PhotoVaultApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        surface: Color(0xFF080B11),
        onSurface: Colors.white,
        primary: Color(0xFF7C4DFF),
        secondary: Color(0xFF00E5FF),
        outline: Color(0xFF1F2A3A),
      ),
      scaffoldBackgroundColor: const Color(0xFF080B11),
      fontFamily: 'Plus Jakarta Sans',
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF0A0F18),
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
      ),
      cardTheme: CardTheme(
        color: const Color(0xFF0F1626),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF0F1626),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFF1F2A3A)),
        ),
      ),
    );

    return MaterialApp.router(
      title: 'Photo Vault',
      theme: theme,
      routerConfig: router,
    );
  }
}

class HomeWrapper extends StatelessWidget {
  const HomeWrapper({super.key, required this.body});

  final Widget body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: body,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex(context),
        onDestinationSelected: (index) => _onTap(context, index),
        backgroundColor: const Color(0xFF0A0F18),
        indicatorColor: const Color(0xFF7C4DFF).withOpacity(0.25),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.search_rounded),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.inbox_rounded),
            label: 'Inbox',
          ),
          NavigationDestination(
            icon: Icon(Icons.photo_album_rounded),
            label: 'Albums',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_rounded),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

int _selectedIndex(BuildContext context) {
  final loc = GoRouterState.of(context).uri.path;
  if (loc == '/inbox') return 1;
  if (loc == '/albums') return 2;
  if (loc == '/settings') return 3;
  return 0;
}

void _onTap(BuildContext context, int index) {
  switch (index) {
    case 0:
      context.go('/search');
    case 1:
      context.go('/inbox');
    case 2:
      context.go('/albums');
    case 3:
      context.go('/settings');
    default:
      context.go('/search');
  }
}
