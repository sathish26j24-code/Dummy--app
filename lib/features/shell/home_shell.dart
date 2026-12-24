import 'package:material_ui/material_ui.dart';
import '../../core/state/bazario_state.dart';
import '../activity/activity_screen.dart';
import '../activity/quiz_runner_screen.dart';
import '../explore/explore_screen.dart';
import '../explore/market_detail_screen.dart';
import '../record/field_note_detail_screen.dart';
import '../record/record_screen.dart';

/// Main 4-tab mobile navigation shell for Bazario.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.state});

  final BazarioState state;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      ExploreScreen(
        state: widget.state,
        onOpenMarket: (market) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => MarketDetailScreen(
                market: market,
                state: widget.state,
              ),
            ),
          );
        },
      ),
      RecordScreen(
        state: widget.state,
        onOpenNote: (note) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => FieldNoteDetailScreen(
                noteId: note.id,
                state: widget.state,
              ),
            ),
          );
        },
      ),
      ActivityScreen(
        state: widget.state,
        onStartQuiz: (title, era) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => QuizRunnerScreen(
                title: title,
                state: widget.state,
                era: era,
              ),
            ),
          );
        },
      ),
      _TabPlaceholder(
        icon: Icons.insights_rounded,
        title: 'Saved Progress',
        subtitle: '${widget.state.activityResults.length} completed activities',
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: widget.state.isLoading
                ? const Center(child: CircularProgressIndicator())
                : IndexedStack(index: _selectedIndex, children: pages),
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore_rounded),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.edit_note_outlined),
            selectedIcon: Icon(Icons.edit_note_rounded),
            label: 'Record',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz_rounded),
            label: 'Activity',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights_rounded),
            label: 'Progress',
          ),
        ],
      ),
    );
  }
}

class _TabPlaceholder extends StatelessWidget {
  const _TabPlaceholder({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 52, color: theme.colorScheme.primary),
            const SizedBox(height: 12),
            Text(title, style: theme.textTheme.titleLarge),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
