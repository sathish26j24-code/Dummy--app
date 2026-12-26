import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/state/workiva_state.dart';
import '../../data/models/workshop_category.dart';

/// Clear summary of current neighbourhood workshop organizers and follow-ups.
class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key, required this.state});

  final WorkivaState state;

  Future<void> _copySummary(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: state.buildStatusSummaryText()));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Status summary copied to clipboard')),
      );
    }
  }

  Future<void> _confirmReset(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset to sample records?'),
        content: const Text(
          'This restores the initial neighbourhood workshop records and follow-ups.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await state.resetToDefaults();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final organizers = state.organizers;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Status Summary',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Current neighbourhood workshop coordination overview',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Copy summary',
              icon: const Icon(Icons.copy_rounded),
              onPressed: () => _copySummary(context),
            ),
            IconButton(
              tooltip: 'Reset sample data',
              icon: const Icon(Icons.restore_rounded),
              onPressed: () => _confirmReset(context),
            ),
          ],
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.55,
          children: [
            _StatCard(
              label: 'Total Organizers',
              value: '${organizers.length}',
              icon: Icons.groups_rounded,
            ),
            _StatCard(
              label: 'Active Workshops',
              value: '${state.activeOrganizersCount}',
              icon: Icons.check_circle_outline_rounded,
            ),
            _StatCard(
              label: 'Needs Follow-Up',
              value: '${state.needsFollowUpOrganizersCount}',
              icon: Icons.notification_important_outlined,
            ),
            _StatCard(
              label: 'Open Follow-Ups',
              value: '${state.openFollowUpsCount + state.inProgressFollowUpsCount}',
              icon: Icons.pending_actions_rounded,
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'Organizer Status Breakdown',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: OrganizerStatus.values.map((status) {
                final count = state.countByStatus(status);
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      Expanded(child: Text(status.label)),
                      Text(
                        '$count',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Follow-Up Progress',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Open: ${state.openFollowUpsCount}'),
                const SizedBox(height: 4),
                Text('In Progress: ${state.inProgressFollowUpsCount}'),
                const SizedBox(height: 4),
                Text('Resolved: ${state.resolvedFollowUpsCount}'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, size: 22, color: theme.colorScheme.primary),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
