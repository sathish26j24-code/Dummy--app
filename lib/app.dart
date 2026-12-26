import 'package:material_ui/material_ui.dart';
import 'core/state/workiva_state.dart';
import 'core/storage/storage_service.dart';
import 'core/theme/app_theme.dart';
import 'features/shell/home_shell.dart';

/// Root widget for Workiva — Neighbourhood Workshop Coordination.
class WorkivaApp extends StatefulWidget {
  const WorkivaApp({super.key, this.storage});

  final StorageService? storage;

  @override
  State<WorkivaApp> createState() => _WorkivaAppState();
}

class _WorkivaAppState extends State<WorkivaApp> {
  late final WorkivaState _state;

  @override
  void initState() {
    super.initState();
    _state = WorkivaState(storage: widget.storage)..initialize();
  }

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _state,
      builder: (context, _) {
        return MaterialApp(
          title: 'Workiva',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.light,
          home: HomeShell(state: _state),
        );
      },
    );
  }
}
