import 'package:material_ui/material_ui.dart';
import '../../core/state/workiva_state.dart';
import '../../core/widgets/workiva_logo.dart';
import '../../data/models/workshop_category.dart';
import '../../data/models/workshop_organizer.dart';
import 'organizer_sheet.dart';

/// Directory of neighbourhood workshop organizers and their current status.
class OrganizersScreen extends StatefulWidget {
  const OrganizersScreen({
    super.key,
    required this.state,
    this.onOpenOrganizer,
  });

  final WorkivaState state;
  final ValueChanged<WorkshopOrganizer>? onOpenOrganizer;

  @override
  State<OrganizersScreen> createState() => _OrganizersScreenState();
}

class _OrganizersScreenState extends State<OrganizersScreen> {
  final TextEditingController _searchController = TextEditingController();
  WorkshopCategory? _selectedCategory;
  OrganizerStatus? _selectedStatus;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<WorkshopOrganizer> get _filtered {
    final q = _query.trim().toLowerCase();
    return widget.state.organizers.where((org) {
      if (_selectedCategory != null && org.category != _selectedCategory) {
        return false;
      }
      if (_selectedStatus != null && org.status != _selectedStatus) {
        return false;
      }
      if (q.isEmpty) return true;
      return org.name.toLowerCase().contains(q) ||
          org.workshopTitle.toLowerCase().contains(q) ||
          org.neighbourhood.toLowerCase().contains(q) ||
          org.notes.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final organizers = _filtered;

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
                    const WorkivaLogo(size: 38),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Workiva',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Neighbourhood Workshop Organizers • ${widget.state.organizers.length} records',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: () =>
                          OrganizerSheet.show(context, state: widget.state),
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Add'),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Search organizers, workshops, or neighbourhoods...',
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
                          label: const Text('All'),
                          selected:
                              _selectedCategory == null && _selectedStatus == null,
                          onSelected: (_) => setState(() {
                            _selectedCategory = null;
                            _selectedStatus = null;
                          }),
                        ),
                      ),
                      ...WorkshopCategory.values.map(
                        (cat) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(cat.label),
                            selected: _selectedCategory == cat,
                            onSelected: (_) => setState(() {
                              _selectedCategory =
                                  _selectedCategory == cat ? null : cat;
                            }),
                          ),
                        ),
                      ),
                      FilterChip(
                        label: const Text('Needs Follow-Up'),
                        selected:
                            _selectedStatus == OrganizerStatus.needsFollowUp,
                        onSelected: (selected) => setState(() {
                          _selectedStatus =
                              selected ? OrganizerStatus.needsFollowUp : null;
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (organizers.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.handyman_outlined,
                      size: 48,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No matching workshop organizers.',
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
              itemCount: organizers.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final org = organizers[index];
                return _OrganizerCard(
                  organizer: org,
                  onTap: () => widget.onOpenOrganizer?.call(org),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _OrganizerCard extends StatelessWidget {
  const _OrganizerCard({
    required this.organizer,
    required this.onTap,
  });

  final WorkshopOrganizer organizer;
  final VoidCallback onTap;

  Color _statusBg(ColorScheme scheme) {
    switch (organizer.status) {
      case OrganizerStatus.active:
        return scheme.primaryContainer;
      case OrganizerStatus.needsFollowUp:
        return scheme.errorContainer;
      case OrganizerStatus.scheduled:
        return scheme.secondaryContainer;
      case OrganizerStatus.paused:
        return scheme.surfaceContainerHighest;
    }
  }

  Color _statusFg(ColorScheme scheme) {
    switch (organizer.status) {
      case OrganizerStatus.active:
        return scheme.onPrimaryContainer;
      case OrganizerStatus.needsFollowUp:
        return scheme.onErrorContainer;
      case OrganizerStatus.scheduled:
        return scheme.onSecondaryContainer;
      case OrganizerStatus.paused:
        return scheme.onSurfaceVariant;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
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
                      color: _statusBg(theme.colorScheme),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      organizer.status.label,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: _statusFg(theme.colorScheme),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    organizer.category.label,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const Spacer(),
                  if (organizer.isVerified)
                    Icon(
                      Icons.verified_rounded,
                      size: 18,
                      color: theme.colorScheme.primary,
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                organizer.workshopTitle,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Icons.person_outline_rounded,
                    size: 15,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    organizer.name,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Icon(
                    Icons.location_on_outlined,
                    size: 15,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      organizer.neighbourhood,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              if (organizer.notes.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  organizer.notes,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
