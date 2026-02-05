import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/storage/city_preferences.dart';
import '../../city_selection/presentation/city_selection_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final prefs = context.watch<CityPreferences>();
    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Cidade atual'),
            subtitle: Text(prefs.selectedCity ?? 'Não definida'),
          ),
          ...CitySelectionPage.cities.map(
            (city) => RadioListTile<String>(
              value: city,
              groupValue: prefs.selectedCity,
              onChanged: (value) {
                if (value != null) prefs.saveCity(value);
              },
              title: Text(city),
            ),
          ),
        ],
      ),
    );
  }
}
