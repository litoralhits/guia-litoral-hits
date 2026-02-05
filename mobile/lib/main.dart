import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/services/radio_player_service.dart';
import 'core/storage/city_preferences.dart';
import 'core/widgets/mini_player.dart';
import 'features/city_selection/presentation/city_selection_page.dart';
import 'features/guide/presentation/guide_page.dart';
import 'features/home/presentation/home_page.dart';
import 'features/radio/presentation/radio_page.dart';
import 'features/settings/presentation/settings_page.dart';
import 'features/tour/presentation/tour_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');

  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL'] ?? 'https://example.supabase.co',
    anonKey: dotenv.env['SUPABASE_ANON_KEY'] ?? 'demo-key',
  );

  final cityPreferences = CityPreferences();
  await cityPreferences.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => cityPreferences),
        ChangeNotifierProvider(create: (_) => RadioPlayerService()),
      ],
      child: const GuiaLitoralHitsApp(),
    ),
  );
}

class GuiaLitoralHitsApp extends StatelessWidget {
  const GuiaLitoralHitsApp({super.key});

  @override
  Widget build(BuildContext context) {
    final cityPrefs = context.watch<CityPreferences>();

    final router = GoRouter(
      initialLocation: cityPrefs.selectedCity == null ? '/city-selection' : '/',
      routes: [
        GoRoute(path: '/city-selection', builder: (_, __) => const CitySelectionPage()),
        ShellRoute(
          builder: (context, state, child) => Scaffold(
            body: Stack(
              children: [
                child,
                const Align(
                  alignment: Alignment.bottomCenter,
                  child: MiniPlayer(),
                ),
              ],
            ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _indexFromLocation(state.fullPath ?? '/'),
              onDestinationSelected: (index) {
                final routes = ['/', '/guide', '/tour', '/radio', '/settings'];
                context.go(routes[index]);
              },
              destinations: const [
                NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
                NavigationDestination(icon: Icon(Icons.store), label: 'Comercial'),
                NavigationDestination(icon: Icon(Icons.landscape), label: 'Tour'),
                NavigationDestination(icon: Icon(Icons.radio), label: 'Rádio'),
                NavigationDestination(icon: Icon(Icons.settings), label: 'Config'),
              ],
            ),
          ),
          routes: [
            GoRoute(path: '/', builder: (_, __) => const HomePage()),
            GoRoute(path: '/guide', builder: (_, __) => const GuidePage()),
            GoRoute(path: '/tour', builder: (_, __) => const TourPage()),
            GoRoute(path: '/radio', builder: (_, __) => const RadioPage()),
            GoRoute(path: '/settings', builder: (_, __) => const SettingsPage()),
          ],
        ),
      ],
    );

    return MaterialApp.router(
      title: 'Guia Litoral Hits',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      routerConfig: router,
    );
  }
}

int _indexFromLocation(String location) {
  switch (location) {
    case '/guide':
      return 1;
    case '/tour':
      return 2;
    case '/radio':
      return 3;
    case '/settings':
      return 4;
    default:
      return 0;
  }
}
