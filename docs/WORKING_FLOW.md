# Workiva — Working Flow & Technical Architecture

## 1. User Workflow
1. **Organizers Tab**: Search or filter neighbourhood workshop organizers, tap **Add** to record a new organizer, or tap any card to open `OrganizerDetailScreen` and update their status (`Active`, `Needs Follow-Up`, `Scheduled`, `Paused`).
2. **Follow-Ups Tab**: Tap **Log** to record a community need, filter by `Open` / `In Progress` / `Resolved`, or tap an entry to update its progress status over time.
3. **Summary Tab**: Inspect live organizer and follow-up counts, status breakdown, and copy the formatted status summary text to share with neighbours.

## 2. Technical Flow
- **Models**: `WorkshopOrganizer`, `FollowUpEntry`, `WorkshopCategory`, `OrganizerStatus`, `FollowUpStatus` (`lib/data/models/`).
- **Seed**: `WorkivaSeed` (`lib/data/seed/workiva_seed.dart`).
- **Storage**: `StorageService` (`lib/core/storage/storage_service.dart`) using `SharedPreferences`.
- **State**: `WorkivaState` (`lib/core/state/workiva_state.dart`) extending `ChangeNotifier`.
- **UI**: Material 3 lightweight theme (`lib/core/theme/app_theme.dart`) + `WorkivaLogo` (`lib/core/widgets/workiva_logo.dart`).
