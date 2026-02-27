
import 'package:flutter/material.dart';
import '../models/currency.dart';
import '../services/storage_service.dart';

class CurrencyProvider with ChangeNotifier {
  final StorageService _storageService = StorageService();

  List<Currency> _availableCurrencies = [];
  List<String> _favoriteCodes = [];
  Currency _baseCurrency = Currency(code: 'USD', name: 'United States Dollar', symbol: '\$', rate: 1.0);
  
  // Static initial data (Rates relative to USD)
  final List<Currency> _defaultCurrencies = [
    Currency(code: 'USD', name: 'United States Dollar', symbol: '\$', rate: 1.0),
    Currency(code: 'EUR', name: 'Euro', symbol: '€', rate: 0.92),
    Currency(code: 'GBP', name: 'British Pound', symbol: '£', rate: 0.79),
    Currency(code: 'JPY', name: 'Japanese Yen', symbol: '¥', rate: 148.0),
    Currency(code: 'AUD', name: 'Australian Dollar', symbol: 'A\$', rate: 1.52),
    Currency(code: 'CAD', name: 'Canadian Dollar', symbol: 'C\$', rate: 1.35),
    Currency(code: 'CHF', name: 'Swiss Franc', symbol: 'Fr', rate: 0.88),
    Currency(code: 'CNY', name: 'Chinese Yuan', symbol: '¥', rate: 7.19),
    Currency(code: 'INR', name: 'Indian Rupee', symbol: '₹', rate: 83.0),
  ];

  CurrencyProvider() {
    _init();
  }

  List<Currency> get currencies => _availableCurrencies;
  List<Currency> get favorites => _availableCurrencies.where((c) => _favoriteCodes.contains(c.code)).toList();
  Currency get baseCurrency => _baseCurrency;

  Future<void> _init() async {
    // Load Custom Currencies
    final customCurrencies = await _storageService.getCustomCurrencies();
    _availableCurrencies = [..._defaultCurrencies, ...customCurrencies];
    
    // Load Favorites
    _favoriteCodes = await _storageService.getFavorites();

    // Load Base Currency
    final baseCode = await _storageService.getBaseCurrency();
    _baseCurrency = _availableCurrencies.firstWhere((c) => c.code == baseCode, orElse: () => _defaultCurrencies.first);

    notifyListeners();
  }

  // Conversion Logic
  double convert(double amount, Currency targetCurrency) {
    if (_baseCurrency.code == targetCurrency.code) return amount;
    // Formula: Amount * (TargetRate / BaseRate)
    // Since rates are relative to USD (1.0).
    return amount * (targetCurrency.rate / _baseCurrency.rate);
  }

  // Add Custom Currency
  Future<void> addCustomCurrency(Currency currency) async {
    _availableCurrencies.add(currency);
    final customCurrencies = _availableCurrencies.where((c) => c.isCustom).toList();
    await _storageService.saveCustomCurrencies(customCurrencies);
    notifyListeners();
  }

  // Toggle Favorite
  Future<void> toggleFavorite(String code) async {
    if (_favoriteCodes.contains(code)) {
      _favoriteCodes.remove(code);
    } else {
      _favoriteCodes.add(code);
    }
    await _storageService.saveFavorites(_favoriteCodes);
    notifyListeners();
  }

  // Set Base Currency
  Future<void> setBaseCurrency(Currency currency) async {
    _baseCurrency = currency;
    await _storageService.saveBaseCurrency(currency.code);
    notifyListeners();
  }
}
