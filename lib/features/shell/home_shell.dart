import 'package:material_ui/material_ui.dart';
import '../../core/state/workiva_state.dart';
import '../followups/follow_up_detail_screen.dart';
import '../followups/follow_ups_screen.dart';
import '../organizers/organizer_detail_screen.dart';
import '../organizers/organizers_screen.dart';
import '../summary/summary_screen.dart';

/// Main 3-tab mobile navigation shell for Workiva.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.state});

  final WorkivaState state;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      OrganizersScreen(
        state: widget.state,
        onOpenOrganizer: (organizer) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => OrganizerDetailScreen(
                organizerId: organizer.id,
                state: widget.state,
              ),
            ),
          );
        },
      ),
      FollowUpsScreen(
        state: widget.state,
        onOpenFollowUp: (entry) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => FollowUpDetailScreen(
                followUpId: entry.id,
                state: widget.state,
              ),
            ),
          );
        },
      ),
      SummaryScreen(state: widget.state),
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
            icon: Icon(Icons.handyman_outlined),
            selectedIcon: Icon(Icons.handyman_rounded),
            label: 'Organizers',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment_rounded),
            label: 'Follow-Ups',
          ),
          NavigationDestination(
            icon: Icon(Icons.summarize_outlined),
            selectedIcon: Icon(Icons.summarize_rounded),
            label: 'Summary',
          ),
        ],
      ),
    );
  }
}
