import 'package:material_ui/material_ui.dart';
import '../../core/state/bazario_state.dart';
import '../../data/models/field_note.dart';
import 'field_note_sheet.dart';

/// Detail view for a user-recorded historic market observation.
class FieldNoteDetailScreen extends StatelessWidget {
  const FieldNoteDetailScreen({
    super.key,
    required this.noteId,
    required this.state,
  });

  final String noteId;
  final BazarioState state;

  Future<void> _confirmDelete(BuildContext context, FieldNote note) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete observation?'),
        content: Text('Remove "${note.title}" from your Field Journal?'),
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
      await state.deleteFieldNote(note.id);
      if (context.mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final match = state.fieldNotes.where((n) => n.id == noteId);
        if (match.isEmpty) {
          return Scaffold(
            appBar: AppBar(title: const Text('Observation')),
            body: const Center(child: Text('Observation not found.')),
          );
        }
        final note = match.first;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Observation'),
            actions: [
              IconButton(
                tooltip: 'Edit',
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => FieldNoteSheet.show(
                  context,
                  state: state,
                  existingNote: note,
                ),
              ),
              IconButton(
                tooltip: 'Delete',
                icon: const Icon(Icons.delete_outline_rounded),
                onPressed: () => _confirmDelete(context, note),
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
                      Chip(label: Text(note.era.label)),
                      Chip(label: Text(note.category.label)),
                      Chip(
                        avatar: Icon(
                          Icons.star_rounded,
                          size: 16,
                          color: theme.colorScheme.secondary,
                        ),
                        label: Text('Importance ${note.importance}/5'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    note.title,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (note.marketName != null) ...[
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.storefront_outlined,
                          size: 16,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          note.marketName!,
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        note.content,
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
