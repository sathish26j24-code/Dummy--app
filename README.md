# Workiva — Neighbourhood Workshop Coordination

## Problem Statement
Residents may struggle to coordinate or find reliable information about workshop organizers in their neighbourhood. **Workiva** provides a shared, offline-first mobile interface to record organizer details, connect people, and follow up on community needs.

## Outcomes
- **Organized Records**: Maintain structured neighbourhood workshop organizer profiles with specialty, location, contact/schedule, and notes.
- **Continuous Updates**: Update organizer statuses (`Active`, `Scheduled`, `Needs Follow-Up`, `Paused`) and community follow-up progress (`Open`, `In Progress`, `Resolved`) over time.
- **Clear Status Summary**: Retrieve a live summary of current status with counts, breakdowns, and a one-tap copyable report.

## Features
- **Organizers Tab**: Search and filter workshop organizers by category (*Repair & Tools*, *Crafts & Textiles*, *Electronics & Tech*, *Garden & Outdoors*) or *Needs Follow-Up*. Add, edit, delete, and update organizer statuses.
- **Follow-Ups Tab**: Log community needs linked to organizers with priority (`P1`–`P5`), filter by progress, and update status over time.
- **Summary Tab**: View total organizers, active workshops, organizers needing follow-up, open/in-progress/resolved follow-ups, copy the formatted summary, or reset sample data.

## User Working Flow

```mermaid
flowchart TD
    A["Open Workiva"] --> B["Organizers Tab: Search & Filter Workshop Organizers"]
    B --> C["Add / Edit Organizer Record (OrganizerSheet)"]
    B --> D["OrganizerDetailScreen: Update Current Status & Notes"]
    A --> E["Follow-Ups Tab: Track Community Needs"]
    E --> F["Log Follow-Up (FollowUpSheet): Link Organizer, Priority & Details"]
    F --> G["FollowUpDetailScreen: Update Progress (Open -> In Progress -> Resolved)"]
    A --> H["Summary Tab: View Status Counts & Breakdown"]
    H --> I["Copy Status Summary Report or Reset Sample Data"]
```

1. **Browse & Coordinate (`Organizers`)**: Search by name, workshop, or neighbourhood; filter by category or `Needs Follow-Up`; tap **Add** to create a record or tap a card to update its status.
2. **Track Community Needs (`Follow-Ups`)**: Tap **Log** to record a follow-up task, filter by `Open` / `In Progress` / `Resolved`, or open an entry to update its progress.
3. **Review Status (`Summary`)**: View live counts and status breakdowns, tap the copy icon to share the summary text, or reset to sample records.

## Technical Working Flow

```mermaid
flowchart LR
    UI["Screens (Organizers, Follow-Ups, Summary)"] -->|User Action| State["WorkivaState (ChangeNotifier)"]
    Seed["WorkivaSeed (Initial Records)"] -->|First Launch| State
    State -->|notifyListeners()| UI
    State -->|JSON via SharedPreferences| Storage["StorageService"]
    Storage -->|initialize()| State
```

1. **Initialization (`main.dart` → `WorkivaApp` → `WorkivaState`)**:
   - `WorkivaApp` (`lib/app.dart`) instantiates `WorkivaState` (`lib/core/state/workiva_state.dart`) and calls `initialize()`.
   - `StorageService` (`lib/core/storage/storage_service.dart`) loads `workiva_organizers_v1` and `workiva_follow_ups_v1` from `SharedPreferences`, falling back to `WorkivaSeed` (`lib/data/seed/workiva_seed.dart`) on first launch.
2. **State & Persistence**:
   - Every add, edit, status update, or delete updates the immutable list in `WorkivaState`, notifies `ListenableBuilder` in `WorkivaApp`, and writes JSON to `SharedPreferences`.
3. **Navigation & Theme**:
   - `HomeShell` (`lib/features/shell/home_shell.dart`) hosts the 3-tab Material 3 `NavigationBar` (`Organizers`, `Follow-Ups`, `Summary`) inside a mobile-focused `560px` container.
   - `AppTheme` (`lib/core/theme/app_theme.dart`) provides a lightweight Material 3 light theme paired with `WorkivaLogo` (`lib/core/widgets/workiva_logo.dart`).

## Project Structure

```text
lib/
  main.dart
  app.dart
  core/
    state/workiva_state.dart
    storage/storage_service.dart
    theme/app_theme.dart
    widgets/workiva_logo.dart
  data/
    models/
      workshop_category.dart
      workshop_organizer.dart
      follow_up_entry.dart
    seed/workiva_seed.dart
  features/
    shell/home_shell.dart
    organizers/
      organizers_screen.dart
      organizer_sheet.dart
      organizer_detail_screen.dart
    followups/
      follow_ups_screen.dart
      follow_up_sheet.dart
      follow_up_detail_screen.dart
    summary/
      summary_screen.dart
```

## Build, Test & Release APK

```powershell
flutter pub get
flutter analyze
flutter test
flutter build web
flutter build apk --release
```

After building the release APK, the output file is generated at:
`build\app\outputs\flutter-apk\app-release.apk`
