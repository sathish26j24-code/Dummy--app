import 'market_era.dart';

/// A concise key fact or example for a historic market.
class MarketFact {
  const MarketFact({
    required this.title,
    required this.detail,
  });

  final String title;
  final String detail;
}

/// A structured learning unit within a historic market profile.
class MarketPlace {
  const MarketPlace({
    required this.id,
    required this.name,
    required this.location,
    required this.era,
    required this.activeYears,
    required this.tagline,
    required this.overview,
    required this.goodsAndCurrency,
    required this.dailyLife,
    required this.keyFacts,
    required this.primaryExamples,
    required this.readMinutes,
  });

  final String id;
  final String name;
  final String location;
  final MarketEra era;
  final String activeYears;
  final String tagline;
  final String overview;
  final String goodsAndCurrency;
  final String dailyLife;
  final List<MarketFact> keyFacts;
  final List<String> primaryExamples;
  final int readMinutes;
}
