/// Historical eras covered in Bazario.
enum MarketEra {
  ancient(
    id: 'ancient',
    label: 'Ancient',
    period: '3000 BCE – 500 CE',
    summary: 'Agoras, forums, and early river-valley barter hubs.',
  ),
  silkRoad(
    id: 'silk_road',
    label: 'Silk Road',
    period: '130 BCE – 1450 CE',
    summary: 'Caravanserais and oasis bazaars linking East and West.',
  ),
  medieval(
    id: 'medieval',
    label: 'Medieval',
    period: '500 – 1500 CE',
    summary: 'Chartered town squares, guild halls, and seasonal fairs.',
  ),
  earlyModern(
    id: 'early_modern',
    label: 'Early Modern',
    period: '1500 – 1850 CE',
    summary: 'Maritime spice exchanges, guild markets, and urban districts.',
  );

  const MarketEra({
    required this.id,
    required this.label,
    required this.period,
    required this.summary,
  });

  final String id;
  final String label;
  final String period;
  final String summary;

  static MarketEra fromId(String id) {
    return MarketEra.values.firstWhere(
      (e) => e.id == id,
      orElse: () => MarketEra.ancient,
    );
  }
}
