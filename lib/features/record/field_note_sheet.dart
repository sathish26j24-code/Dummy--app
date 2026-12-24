import 'package:material_ui/material_ui.dart';
import '../../core/state/bazario_state.dart';
import '../../data/models/field_note.dart';
import '../../data/models/market_era.dart';

/// Bottom sheet form for recording or editing a historic market observation.
class FieldNoteSheet extends StatefulWidget {
  const FieldNoteSheet({
    super.key,
    required this.state,
    this.existingNote,
  });

  final BazarioState state;
  final FieldNote? existingNote;

  static Future<void> show(
    BuildContext context, {
    required BazarioState state,
    FieldNote? existingNote,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => FieldNoteSheet(state: state, existingNote: existingNote),
    );
  }

  @override
  State<FieldNoteSheet> createState() => _FieldNoteSheetState();
}

class _FieldNoteSheetState extends State<FieldNoteSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _marketController;
  late final TextEditingController _contentController;
  late MarketEra _era;
  late NoteCategory _category;
  late int _importance;

  @override
  void initState() {
    super.initState();
    final note = widget.existingNote;
    _titleController = TextEditingController(text: note?.title ?? '');
    _marketController = TextEditingController(text: note?.marketName ?? '');
    _contentController = TextEditingController(text: note?.content ?? '');
    _era = note?.era ?? MarketEra.silkRoad;
    _category = note?.category ?? NoteCategory.trade;
    _importance = note?.importance ?? 3;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _marketController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final existing = widget.existingNote;
    if (existing == null) {
      await widget.state.addFieldNote(
        title: _titleController.text,
        era: _era,
        category: _category,
        content: _contentController.text,
        importance: _importance,
        marketName: _marketController.text,
      );
    } else {
      await widget.state.updateFieldNote(
        existing.copyWith(
          title: _titleController.text.trim(),
          era: _era,
          category: _category,
          content: _contentController.text.trim(),
          importance: _importance,
          marketName: _marketController.text.trim().isEmpty
              ? null
              : _marketController.text.trim(),
        ),
      );
    }
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final isEditing = widget.existingNote != null;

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
                    isEditing ? 'Edit Observation' : 'Record Market Life',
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
                  labelText: 'Observation Title',
                  hintText: 'e.g., Silk Road Caravanserai Weighing',
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? 'Please enter a title'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _marketController,
                decoration: const InputDecoration(
                  labelText: 'Market / Place (optional)',
                  hintText: 'e.g., Samarkand Chorsu',
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<MarketEra>(
                initialValue: _era,
                decoration: const InputDecoration(labelText: 'Historical Era'),
                items: MarketEra.values
                    .map(
                      (e) => DropdownMenuItem(
                        value: e,
                        child: Text('${e.label} (${e.period})'),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _era = value);
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<NoteCategory>(
                initialValue: _category,
                decoration: const InputDecoration(labelText: 'Category'),
                items: NoteCategory.values
                    .map(
                      (c) => DropdownMenuItem(value: c, child: Text(c.label)),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _category = value);
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _contentController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Field Observation',
                  hintText: 'Describe goods, layout, currency, or daily life...',
                  alignLabelWithHint: true,
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? 'Please enter your observation'
                    : null,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text('Importance:', style: theme.textTheme.bodyMedium),
                  const SizedBox(width: 8),
                  ...List.generate(5, (i) {
                    final star = i + 1;
                    return IconButton(
                      visualDensity: VisualDensity.compact,
                      icon: Icon(
                        star <= _importance
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        color: theme.colorScheme.secondary,
                      ),
                      onPressed: () => setState(() => _importance = star),
                    );
                  }),
                ],
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.save_rounded),
                label: Text(isEditing ? 'Update Observation' : 'Save Observation'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
