import 'package:material_ui/material_ui.dart';
import 'core/state/bazario_state.dart';
import 'core/storage/storage_service.dart';
import 'core/theme/app_theme.dart';
import 'features/shell/home_shell.dart';

/// Root widget for Bazario — Historic Market Life.
class BazarioApp extends StatefulWidget {
  const BazarioApp({super.key, this.storage});

  final StorageService? storage;

  @override
  State<BazarioApp> createState() => _BazarioAppState();
}

class _BazarioAppState extends State<BazarioApp> {
  late final BazarioState _state;

  @override
  void initState() {
    super.initState();
    _state = BazarioState(storage: widget.storage)..initialize();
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
          title: 'Bazario',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.system,
          home: HomeShell(state: _state),
        );
      },
    );
  }
}
