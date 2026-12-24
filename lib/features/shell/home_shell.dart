import 'package:material_ui/material_ui.dart';
import '../../core/state/bazario_state.dart';
import '../activity/activity_screen.dart';
import '../activity/quiz_runner_screen.dart';
import '../explore/explore_screen.dart';
import '../explore/market_detail_screen.dart';
import '../progress/progress_manage_sheet.dart';
import '../progress/progress_screen.dart';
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
      ProgressScreen(
        state: widget.state,
        onResetRequested: () =>
            ProgressManageSheet.show(context, state: widget.state),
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
