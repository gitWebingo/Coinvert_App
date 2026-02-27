
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/currency.dart';

class StorageService {
  static const String _keyCustomCurrencies = 'custom_currencies';
  static const String _keyFavoriteCurrencies = 'favorite_currencies';
  static const String _keyBaseCurrency = 'base_currency';

  Future<void> saveCustomCurrencies(List<Currency> currencies) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> encoded = currencies.map((c) => jsonEncode(c.toMap())).toList();
    await prefs.setStringList(_keyCustomCurrencies, encoded);
  }

  Future<List<Currency>> getCustomCurrencies() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? encoded = prefs.getStringList(_keyCustomCurrencies);
    if (encoded == null) return [];
    return encoded.map((s) => Currency.fromMap(jsonDecode(s))).toList();
  }

  Future<void> saveFavorites(List<String> currencyCodes) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_keyFavoriteCurrencies, currencyCodes);
  }

  Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_keyFavoriteCurrencies) ?? ['USD', 'EUR', 'GBP', 'JPY'];
  }
  
  Future<void> saveBaseCurrency(String code) async {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyBaseCurrency, code);
  }

  Future<String> getBaseCurrency() async {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_keyBaseCurrency) ?? 'USD';
  }
}
