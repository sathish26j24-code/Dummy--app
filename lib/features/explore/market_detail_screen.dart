import 'package:material_ui/material_ui.dart';
import '../../core/state/bazario_state.dart';
import '../../data/models/market_place.dart';

/// Detailed learning reader for a historic market.
class MarketDetailScreen extends StatelessWidget {
  const MarketDetailScreen({
    super.key,
    required this.market,
    required this.state,
  });

  final MarketPlace market;
  final BazarioState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final isStudied = state.isStudied(market.id);
        final isBookmarked = state.isBookmarked(market.id);

        return Scaffold(
          appBar: AppBar(
            title: Text(market.name),
            actions: [
              IconButton(
                tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark',
                icon: Icon(
                  isBookmarked
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_outline_rounded,
                ),
                onPressed: () => state.toggleBookmarked(market.id),
              ),
            ],
          ),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(
                        avatar: const Icon(Icons.history_edu_rounded, size: 16),
                        label: Text('${market.era.label} • ${market.activeYears}'),
                      ),
                      Chip(
                        avatar: const Icon(Icons.location_on_outlined, size: 16),
                        label: Text(market.location),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    market.tagline,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _SectionCard(
                    icon: Icons.menu_book_rounded,
                    title: 'Overview',
                    body: market.overview,
                  ),
                  const SizedBox(height: 12),
                  _SectionCard(
                    icon: Icons.payments_outlined,
                    title: 'Goods & Currency',
                    body: market.goodsAndCurrency,
                  ),
                  const SizedBox(height: 12),
                  _SectionCard(
                    icon: Icons.groups_outlined,
                    title: 'Daily Market Life',
                    body: market.dailyLife,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Key Facts',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...market.keyFacts.map(
                    (fact) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Card(
                        child: ListTile(
                          leading: Icon(
                            Icons.lightbulb_outline_rounded,
                            color: theme.colorScheme.secondary,
                          ),
                          title: Text(
                            fact.title,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(fact.detail),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Primary Examples',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        children: market.primaryExamples
                            .map(
                              (example) => Padding(
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.arrow_right_rounded,
                                      color: theme.colorScheme.primary,
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(child: Text(example)),
                                  ],
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: FilledButton.icon(
                onPressed: () => state.toggleStudied(market.id),
                icon: Icon(
                  isStudied
                      ? Icons.check_circle_rounded
                      : Icons.check_circle_outline_rounded,
                ),
                label: Text(
                  isStudied ? 'Marked as Studied' : 'Mark Market as Studied',
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(body, style: theme.textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
