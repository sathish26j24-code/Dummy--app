import 'package:material_ui/material_ui.dart';
import '../../core/state/workiva_state.dart';
import '../../data/models/workshop_category.dart';
import '../../data/models/workshop_organizer.dart';
import 'organizer_sheet.dart';

/// Detail & status update screen for a neighbourhood workshop organizer.
class OrganizerDetailScreen extends StatelessWidget {
  const OrganizerDetailScreen({
    super.key,
    required this.organizerId,
    required this.state,
  });

  final String organizerId;
  final WorkivaState state;

  Future<void> _confirmDelete(
    BuildContext context,
    WorkshopOrganizer organizer,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove organizer?'),
        content: Text('Delete "${organizer.workshopTitle}" from records?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await state.deleteOrganizer(organizer.id);
      if (context.mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final match = state.organizers.where((o) => o.id == organizerId);
        if (match.isEmpty) {
          return Scaffold(
            appBar: AppBar(title: const Text('Organizer')),
            body: const Center(child: Text('Organizer record not found.')),
          );
        }
        final org = match.first;

        return Scaffold(
          appBar: AppBar(
            title: Text(org.name),
            actions: [
              IconButton(
                tooltip: 'Edit organizer',
                icon: const Icon(Icons.edit_outlined),
                onPressed: () =>
                    OrganizerSheet.show(context, state: state, existing: org),
              ),
              IconButton(
                tooltip: 'Delete organizer',
                icon: const Icon(Icons.delete_outline_rounded),
                onPressed: () => _confirmDelete(context, org),
              ),
            ],
          ),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(label: Text(org.category.label)),
                      Chip(
                        avatar: const Icon(Icons.location_on_outlined, size: 16),
                        label: Text(org.neighbourhood),
                      ),
                      if (org.isVerified)
                        Chip(
                          avatar: Icon(
                            Icons.verified_rounded,
                            size: 16,
                            color: theme.colorScheme.primary,
                          ),
                          label: const Text('Verified'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    org.workshopTitle,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Current Status',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: OrganizerStatus.values.map((status) {
                              return ChoiceChip(
                                label: Text(status.label),
                                selected: org.status == status,
                                onSelected: (_) => state.updateOrganizerStatus(
                                  org.id,
                                  status,
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Contact & Schedule',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            org.contactInfo.isEmpty
                                ? 'No contact details added yet.'
                                : org.contactInfo,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Workshop Notes & Community Needs',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            org.notes.isEmpty
                                ? 'No additional notes recorded.'
                                : org.notes,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
