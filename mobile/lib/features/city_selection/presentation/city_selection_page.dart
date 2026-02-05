import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/storage/city_preferences.dart';

class CitySelectionPage extends StatelessWidget {
  const CitySelectionPage({super.key});

  static const cities = ['Bertioga', 'Santos', 'Guarujá', 'Praia Grande'];

  @override
  Widget build(BuildContext context) {
    final prefs = context.read<CityPreferences>();
    return Scaffold(
      appBar: AppBar(title: const Text('Escolha sua cidade')),
      body: ListView(
        children: cities
            .map(
              (city) => ListTile(
                title: Text(city),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  await prefs.saveCity(city);
                  if (context.mounted) context.go('/');
                },
              ),
            )
            .toList(),
      ),
    );
  }
}
