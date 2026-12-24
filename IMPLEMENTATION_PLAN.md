# Bazario — 15-Phase Implementation Plan

## Goal
**Bazario** (*Historic Market Life*) brings scattered historical market facts, primary examples, and structured learning material together in a focused, offline-first mobile interface. Users can explore historic markets, record their own field observations, complete interactive learning activities, and track their saved progress and results.

## Architecture & Folder Structure
```text
lib/
  main.dart
  app.dart
  core/
    theme/
      app_theme.dart
    storage/
      storage_service.dart
    state/
      bazario_state.dart
  data/
    models/
      market_era.dart
      market_place.dart
      field_note.dart
      activity_question.dart
      activity_result.dart
    seed/
      historic_markets_seed.dart
  features/
    shell/
      home_shell.dart
    explore/
      explore_screen.dart
      market_detail_screen.dart
    record/
      record_screen.dart
      field_note_sheet.dart
      field_note_detail_screen.dart
    activity/
      activity_screen.dart
      quiz_runner_screen.dart
    progress/
      progress_screen.dart
```

## 15 Phases (Each Committed & Pushed)
1. **Phase 1**: Project scaffold (`flutter create`) & `IMPLEMENTATION_PLAN.md` + `shared_preferences` dependency.
2. **Phase 2**: Material 3 light & dark themes (`app_theme.dart`) + `BazarioApp` entry point.
3. **Phase 3**: Domain models & seeded historic market dataset (`historic_markets_seed.dart`).
4. **Phase 4**: Offline-first `StorageService` (`shared_preferences` + in-memory test support).
5. **Phase 5**: `BazarioState` (`ChangeNotifier`) & 4-tab `HomeShell` navigation (`Explore`, `Record`, `Activity`, `Progress`).
6. **Phase 6**: `ExploreScreen` with era filter chips, search, and organized historic market cards.
7. **Phase 7**: `MarketDetailScreen` with structured learning sections, bookmarks, and studied toggle.
8. **Phase 8**: `RecordScreen` & `FieldNoteSheet` to record historic market life observations.
9. **Phase 9**: `FieldNoteDetailScreen`, editing, filtering, and deletion for recorded notes.
10. **Phase 10**: `ActivityScreen` challenge hub with era/topic selection and recent activity history.
11. **Phase 11**: `QuizRunnerScreen` with step-by-step interactive questions, instant feedback, and score saving.
12. **Phase 12**: `ProgressScreen` dashboard with accuracy stats, studied markets, notes count, and badges.
13. **Phase 13**: Study summary modal, progress reset/management, and UI polish.
14. **Phase 14**: Comprehensive unit & widget tests (`flutter analyze` + `flutter test`).
15. **Phase 15**: Final `README.md`, production verification, and release push.
