import 'package:material_ui/material_ui.dart';
import '../../core/state/workiva_state.dart';
import '../../data/models/follow_up_entry.dart';

/// Bottom sheet form for logging or updating a community follow-up entry.
class FollowUpSheet extends StatefulWidget {
  const FollowUpSheet({
    super.key,
    required this.state,
    this.existing,
  });

  final WorkivaState state;
  final FollowUpEntry? existing;

  static Future<void> show(
    BuildContext context, {
    required WorkivaState state,
    FollowUpEntry? existing,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => FollowUpSheet(state: state, existing: existing),
    );
  }

  @override
  State<FollowUpSheet> createState() => _FollowUpSheetState();
}

class _FollowUpSheetState extends State<FollowUpSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _organizerController;
  late final TextEditingController _neighbourhoodController;
  late final TextEditingController _detailsController;
  late FollowUpStatus _status;
  late int _priority;

  @override
  void initState() {
    super.initState();
    final item = widget.existing;
    _titleController = TextEditingController(text: item?.title ?? '');
    _organizerController =
        TextEditingController(text: item?.organizerName ?? '');
    _neighbourhoodController =
        TextEditingController(text: item?.neighbourhood ?? '');
    _detailsController = TextEditingController(text: item?.details ?? '');
    _status = item?.status ?? FollowUpStatus.open;
    _priority = item?.priority ?? 3;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _organizerController.dispose();
    _neighbourhoodController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final existing = widget.existing;
    if (existing == null) {
      await widget.state.addFollowUp(
        title: _titleController.text,
        organizerName: _organizerController.text,
        neighbourhood: _neighbourhoodController.text,
        details: _detailsController.text,
        status: _status,
        priority: _priority,
      );
    } else {
      await widget.state.updateFollowUp(
        existing.copyWith(
          title: _titleController.text.trim(),
          organizerName: _organizerController.text.trim(),
          neighbourhood: _neighbourhoodController.text.trim(),
          details: _detailsController.text.trim(),
          status: _status,
          priority: _priority,
        ),
      );
    }
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final isEditing = widget.existing != null;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + bottomInset),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text(
                    isEditing ? 'Update Follow-Up' : 'Log Community Follow-Up',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Follow-Up Title',
                  hintText: 'e.g., Confirm Maple Hall power strips',
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Please enter a title'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _organizerController,
                decoration: const InputDecoration(
                  labelText: 'Organizer Name',
                  hintText: 'e.g., Priya Nair',
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _neighbourhoodController,
                decoration: const InputDecoration(
                  labelText: 'Neighbourhood',
                  hintText: 'e.g., Maple Park',
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<FollowUpStatus>(
                initialValue: _status,
                decoration: const InputDecoration(labelText: 'Status'),
                items: FollowUpStatus.values
                    .map(
                      (s) => DropdownMenuItem(value: s, child: Text(s.label)),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _status = v);
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _detailsController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Action & Notes',
                  hintText: 'Describe what needs to be coordinated...',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text('Priority:', style: theme.textTheme.bodyMedium),
                  const SizedBox(width: 8),
                  ...List.generate(5, (i) {
                    final level = i + 1;
                    return ChoiceChip(
                      label: Text('$level'),
                      selected: _priority == level,
                      visualDensity: VisualDensity.compact,
                      onSelected: (_) => setState(() => _priority = level),
                    );
                  }),
                ],
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.save_rounded),
                label: Text(isEditing ? 'Update Follow-Up' : 'Save Follow-Up'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
