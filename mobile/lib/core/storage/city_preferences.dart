import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CityPreferences extends ChangeNotifier {
  static const _cityKey = 'selected_city';
  SharedPreferences? _prefs;
  String? _selectedCity;

  String? get selectedCity => _selectedCity;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _selectedCity = _prefs?.getString(_cityKey);
    notifyListeners();
  }

  Future<void> saveCity(String city) async {
    _selectedCity = city;
    await _prefs?.setString(_cityKey, city);
    notifyListeners();
  }
}
