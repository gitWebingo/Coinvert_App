
class Currency {
  final String code; // e.g., USD, EUR
  final String name; // e.g., United States Dollar
  final String symbol; // e.g., $
  final double rate; // Exchange rate relative to base (USD)
  final bool isCustom;
  String? flagUrl; // Optional: for future flag implementation

  Currency({
    required this.code,
    required this.name,
    required this.symbol,
    required this.rate,
    this.isCustom = false,
    this.flagUrl,
  });

  // Convert to Map for storage
  Map<String, dynamic> toMap() {
    return {
      'code': code,
      'name': name,
      'symbol': symbol,
      'rate': rate,
      'isCustom': isCustom,
      'flagUrl': flagUrl,
    };
  }

  // Create from Map
  factory Currency.fromMap(Map<String, dynamic> map) {
    return Currency(
      code: map['code'],
      name: map['name'],
      symbol: map['symbol'],
      rate: map['rate'], // Ensure this is a double
      isCustom: map['isCustom'] ?? false,
      flagUrl: map['flagUrl'],
    );
  }
}
