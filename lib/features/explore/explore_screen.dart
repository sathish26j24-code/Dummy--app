import 'package:material_ui/material_ui.dart';
import '../../core/state/bazario_state.dart';
import '../../data/models/market_era.dart';
import '../../data/models/market_place.dart';

/// Organized directory of historic markets, facts, and learning examples.
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    required this.state,
    this.onOpenMarket,
  });

  final BazarioState state;
  final ValueChanged<MarketPlace>? onOpenMarket;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  MarketEra? _selectedEra;
  bool _bookmarkedOnly = false;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<MarketPlace> get _filteredMarkets {
    final q = _query.trim().toLowerCase();
    return widget.state.markets.where((market) {
      if (_selectedEra != null && market.era != _selectedEra) return false;
      if (_bookmarkedOnly && !widget.state.isBookmarked(market.id)) {
        return false;
      }
      if (q.isEmpty) return true;
      return market.name.toLowerCase().contains(q) ||
          market.location.toLowerCase().contains(q) ||
          market.tagline.toLowerCase().contains(q) ||
          market.goodsAndCurrency.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final markets = _filteredMarkets;
    final studiedCount = widget.state.studiedMarketIds.length;
    final totalCount = widget.state.markets.length;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.storefront_rounded,
                      color: theme.colorScheme.primary,
                      size: 28,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Bazario',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Historic Market Life • $studiedCount/$totalCount studied',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Search markets, locations, or goods...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: const Text('All Eras'),
                          selected: _selectedEra == null && !_bookmarkedOnly,
                          onSelected: (_) => setState(() {
                            _selectedEra = null;
                            _bookmarkedOnly = false;
                          }),
                        ),
                      ),
                      ...MarketEra.values.map(
                        (era) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(era.label),
                            selected: _selectedEra == era && !_bookmarkedOnly,
                            onSelected: (_) => setState(() {
                              _selectedEra = era;
                              _bookmarkedOnly = false;
                            }),
                          ),
                        ),
                      ),
                      FilterChip(
                        label: const Text('Bookmarked'),
                        selected: _bookmarkedOnly,
                        avatar: const Icon(Icons.bookmark_rounded, size: 16),
                        onSelected: (selected) => setState(() {
                          _bookmarkedOnly = selected;
                          if (selected) _selectedEra = null;
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (markets.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.search_off_rounded,
                      size: 48,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No historic markets match your filter.',
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            sliver: SliverList.separated(
              itemCount: markets.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final market = markets[index];
                return _MarketCard(
                  market: market,
                  isStudied: widget.state.isStudied(market.id),
                  isBookmarked: widget.state.isBookmarked(market.id),
                  onBookmarkTap: () => widget.state.toggleBookmarked(market.id),
                  onTap: () => widget.onOpenMarket?.call(market),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _MarketCard extends StatelessWidget {
  const _MarketCard({
    required this.market,
    required this.isStudied,
    required this.isBookmarked,
    required this.onBookmarkTap,
    required this.onTap,
  });

  final MarketPlace market;
  final bool isStudied;
  final bool isBookmarked;
  final VoidCallback onBookmarkTap;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      market.era.label,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSecondaryContainer,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    market.activeYears,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const Spacer(),
                  if (isStudied)
                    Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: Icon(
                        Icons.check_circle_rounded,
                        size: 20,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    icon: Icon(
                      isBookmarked
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_outline_rounded,
                      color: isBookmarked
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                    onPressed: onBookmarkTap,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                market.name,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 14,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    market.location,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Icon(
                    Icons.schedule_rounded,
                    size: 14,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${market.readMinutes} min read',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                market.tagline,
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
