class Country {
  const Country({
    required this.code,
    required this.name,
    required this.emoji,
    this.capital,
    this.currency,
  });

  final String code;
  final String name;
  final String emoji;
  final String? capital;
  final String? currency;
}
