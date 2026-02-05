import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/storage/city_preferences.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final city = context.watch<CityPreferences>().selectedCity ?? 'Litoral';
    return Scaffold(
      appBar: AppBar(title: Text('Guia Litoral Hits - $city')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Container(
                padding: const EdgeInsets.all(16),
                child: const Text('Banner Destaque (Lojistas Premium)'),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _quick(context, 'Guia Comercial', Icons.store, '/guide'),
                _quick(context, 'Tour da Cidade', Icons.landscape, '/tour'),
                _quick(context, 'Rádio', Icons.radio, '/radio'),
                _quick(context, 'Redes Sociais', Icons.public, '/settings'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _quick(BuildContext context, String title, IconData icon, String route) {
    return SizedBox(
      width: 160,
      child: ElevatedButton.icon(
        onPressed: () => context.go(route),
        icon: Icon(icon),
        label: Text(title),
      ),
    );
  }
}
