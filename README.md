# Bazario — Historic Market Life

**Bazario** brings scattered historical market facts, primary examples, and structured learning material together in a simple, organized, offline-first Flutter mobile app.

## Features
- **Explore**: Browse historic markets across *Ancient*, *Silk Road*, *Medieval*, and *Early Modern* eras with search, era filter chips, bookmarks, and structured learning sections (*Overview*, *Goods & Currency*, *Daily Market Life*, *Key Facts*, *Primary Examples*).
- **Record (Field Journal)**: Log, edit, filter, and delete your own observations about historic market life with era tags, categories, and importance ratings.
- **Activity**: Complete interactive era-focused or all-era quizzes with instant educational feedback and explanations.
- **Progress**: View saved activity results, average accuracy, studied market counts, field note counts, and earned learning badges—all persisted locally via `shared_preferences`.

## Tech Stack
- **Flutter** (Material 3, light & dark themes, Android & Web targets)
- **Offline-first persistence** via `shared_preferences`
- **State management** via `ChangeNotifier` (`BazarioState`)

## Running Locally
```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
