import 'package:material_ui/material_ui.dart';
import '../../core/state/workiva_state.dart';
import '../../data/models/workshop_category.dart';
import '../../data/models/workshop_organizer.dart';

/// Bottom sheet form for adding or updating a workshop organizer record.
class OrganizerSheet extends StatefulWidget {
  const OrganizerSheet({
    super.key,
    required this.state,
    this.existing,
  });

  final WorkivaState state;
  final WorkshopOrganizer? existing;

  static Future<void> show(
    BuildContext context, {
    required WorkivaState state,
    WorkshopOrganizer? existing,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => OrganizerSheet(state: state, existing: existing),
    );
  }

  @override
  State<OrganizerSheet> createState() => _OrganizerSheetState();
}

class _OrganizerSheetState extends State<OrganizerSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _workshopController;
  late final TextEditingController _neighbourhoodController;
  late final TextEditingController _contactController;
  late final TextEditingController _notesController;
  late WorkshopCategory _category;
  late OrganizerStatus _status;

  @override
  void initState() {
    super.initState();
    final org = widget.existing;
    _nameController = TextEditingController(text: org?.name ?? '');
    _workshopController = TextEditingController(text: org?.workshopTitle ?? '');
    _neighbourhoodController =
        TextEditingController(text: org?.neighbourhood ?? '');
    _contactController = TextEditingController(text: org?.contactInfo ?? '');
    _notesController = TextEditingController(text: org?.notes ?? '');
    _category = org?.category ?? WorkshopCategory.repair;
    _status = org?.status ?? OrganizerStatus.active;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _workshopController.dispose();
    _neighbourhoodController.dispose();
    _contactController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final existing = widget.existing;
    if (existing == null) {
      await widget.state.addOrganizer(
        name: _nameController.text,
        workshopTitle: _workshopController.text,
        category: _category,
        neighbourhood: _neighbourhoodController.text,
        contactInfo: _contactController.text,
        status: _status,
        notes: _notesController.text,
      );
    } else {
      await widget.state.updateOrganizer(
        existing.copyWith(
          name: _nameController.text.trim(),
          workshopTitle: _workshopController.text.trim(),
          category: _category,
          neighbourhood: _neighbourhoodController.text.trim(),
          contactInfo: _contactController.text.trim(),
          status: _status,
          notes: _notesController.text.trim(),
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
                    isEditing ? 'Update Organizer' : 'Add Workshop Organizer',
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
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Organizer Name',
                  hintText: 'e.g., Elena Rostova',
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Please enter organizer name'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _workshopController,
                decoration: const InputDecoration(
                  labelText: 'Workshop Title',
                  hintText: 'e.g., Oakwood Tool Library & Woodshop',
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Please enter workshop title'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _neighbourhoodController,
                decoration: const InputDecoration(
                  labelText: 'Neighbourhood / Zone',
                  hintText: 'e.g., Oakwood North',
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Please enter neighbourhood'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _contactController,
                decoration: const InputDecoration(
                  labelText: 'Contact & Schedule',
                  hintText: 'e.g., email or Sat 9am–1pm',
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<WorkshopCategory>(
                initialValue: _category,
                decoration: const InputDecoration(labelText: 'Category'),
                items: WorkshopCategory.values
                    .map(
                      (c) => DropdownMenuItem(value: c, child: Text(c.label)),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _category = v);
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<OrganizerStatus>(
                initialValue: _status,
                decoration: const InputDecoration(labelText: 'Current Status'),
                items: OrganizerStatus.values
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
                controller: _notesController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Details & Community Needs',
                  hintText: 'Tools available, volunteer needs, or notes...',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.save_rounded),
                label: Text(isEditing ? 'Save Changes' : 'Save Organizer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
