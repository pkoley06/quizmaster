# QuizMaster

Flutter quiz app: timed multiple-choice quizzes, auto-submit, scoring, answer review, persisted history, dark mode, and English / Hindi / Bengali.

## Run
```
flutter pub get
flutter run
flutter test
flutter build apk --release   # build/app/outputs/flutter-apk/app-release.apk
```
(`kotlin.incremental=false` in `android/gradle.properties` avoids a Windows cross-drive Gradle cache error.)

## Architecture
Feature-first, layered: `data` (models, repositories, asset source) -> `features/*` (Riverpod notifiers + screens) -> `core` (theme, router, shared widgets, pure logic).

- **State**: Riverpod `Notifier`s. `quizSessionProvider(quiz)` (autoDispose family) holds answers, index, flags and the countdown; `historyProvider` and `settingsProvider` persist through repositories.
- **Timer**: derived from a wall-clock deadline rather than counting ticks, so backgrounding the app cannot stretch the time; at 0 the session auto-submits. `submit()` is idempotent.
- **Scoring**: `ResultCalculator` builds a `QuizAttempt`; correct/wrong/skipped/percent/passed are derived getters. Attempts store a snapshot of their questions, so review works offline from history.
- **Storage**: `shared_preferences` (history as a JSON list, theme, language).
- **Data**: `assets/data/quizzes.json` (3 categories x 5 questions, en/hi/bn). "Quick Quiz" draws a random mix.
- **i18n**: ARB files in `lib/l10n` for UI; quiz content carries per-language text with English fallback.
- **Routing**: go_router, with a shell for Home / History / Settings; quiz, result and review are top-level routes.
