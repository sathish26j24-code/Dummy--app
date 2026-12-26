import 'package:material_ui/material_ui.dart';
import '../../core/state/workiva_state.dart';
import '../../data/models/follow_up_entry.dart';
import 'follow_up_sheet.dart';

/// Detail view for updating, editing, or deleting a community follow-up.
class FollowUpDetailScreen extends StatelessWidget {
  const FollowUpDetailScreen({
    super.key,
    required this.followUpId,
    required this.state,
  });

  final String followUpId;
  final WorkivaState state;

  Future<void> _confirmDelete(
    BuildContext context,
    FollowUpEntry entry,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete follow-up?'),
        content: Text('Remove "${entry.title}"?'),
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
      await state.deleteFollowUp(entry.id);
      if (context.mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final match = state.followUps.where((f) => f.id == followUpId);
        if (match.isEmpty) {
          return Scaffold(
            appBar: AppBar(title: const Text('Follow-Up')),
            body: const Center(child: Text('Follow-up not found.')),
          );
        }
        final entry = match.first;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Follow-Up'),
            actions: [
              IconButton(
                tooltip: 'Edit',
                icon: const Icon(Icons.edit_outlined),
                onPressed: () =>
                    FollowUpSheet.show(context, state: state, existing: entry),
              ),
              IconButton(
                tooltip: 'Delete',
                icon: const Icon(Icons.delete_outline_rounded),
                onPressed: () => _confirmDelete(context, entry),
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
                      Chip(label: Text('Priority ${entry.priority}/5')),
                      if (entry.neighbourhood.isNotEmpty)
                        Chip(label: Text(entry.neighbourhood)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    entry.title,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (entry.organizerName.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      'Organizer: ${entry.organizerName}',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Update Progress Status',
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            children: FollowUpStatus.values.map((s) {
                              return ChoiceChip(
                                label: Text(s.label),
                                selected: entry.status == s,
                                onSelected: (_) =>
                                    state.updateFollowUpStatus(entry.id, s),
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
                      child: Text(
                        entry.details.isEmpty
                            ? 'No additional details.'
                            : entry.details,
                        style: theme.textTheme.bodyLarge,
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
