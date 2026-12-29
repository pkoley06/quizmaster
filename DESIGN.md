# QuizMaster – Design Document

## 1. Goals
A fully functional Flutter quiz app (no backend): timed multiple-choice quizzes with auto-submit, scoring, detailed results, answer review, persisted history, dark mode, and English / Hindi / Bengali. Architecture should be clean, testable and easy to explain.

Non-goals: backend/auth, online sync, user accounts, question editing.

## 2. Design system (matches the prototype screenshots in `prototype/`)
The UI follows the seven reference screenshots (Home, Quiz, Exit dialog, Result, Result after timeout, Answer Review, History). All visual values are central:

- `core/theme/app_tokens.dart` – `AppSpacing`, `AppRadius`, brand colours and `AppColors` (a `ThemeExtension` holding the full light and dark palettes: background, card, border, text levels, indigo→violet gradient, success/danger/warning containers + borders, shadows).
- `core/theme/app_theme.dart` – builds both `ThemeData`s from the tokens (explicit `ColorScheme`, Inter font bundled in `assets/fonts`); `app_text.dart` – shared text styles.
- Reusable widgets in `core/widgets`: `AppCard`, `AppButton` (gradient / outline / soft), `SquareIconButton`, `GradientIconTile`, `AppPill` + `ChoicePills`, `GradientProgressBar`, `OptionTile`, `ScoreRing`, `TimerChip`, `StatusChip`, `StatCard`, `CountTile`, `EmptyState`, `AppBottomNav` (Home | raised gradient Quick button | History) and `showAppConfirmDialog` (blurred backdrop, Cancel + gradient Confirm) used for exit, submit, delete and clear-history.
- Settings (theme + language) opens from the QM avatar on Home, as the prototype has no Settings tab.
- Directionality: layouts use `EdgeInsetsDirectional`, `AlignmentDirectional`, `PositionedDirectional`; gradients, the progress bar and the score ring mirror in RTL; pushed pages slide in from the end edge (right in LTR, left in RTL); back chevrons auto-mirror.
- Timer expiry shows the dark "Time is up" banner on the Result screen (`?timeout=1`), as in the prototype.

Additions not in the prototype, kept for functionality: flag + question-grid buttons on the question card, review filter pills, empty states.

## 3. Screens and navigation
```
/splash ──► shell (Home | History)   [Quick = action; Settings via avatar -> /settings]
Home ─ category ─► /quiz (extra: Quiz) ─► /result/:attemptId ─► /review/:attemptId
Home ─ Quick Quiz ───────────────► /quiz
History tile ─────────────────────► /result/:attemptId
```
- go_router with `StatefulShellRoute.indexedStack` for the three tabs (state preserved per tab).
- Quiz submit uses `go('/result/..')`, replacing the stack so Back never returns to a finished quiz. Result's system back goes Home.
- `/quiz` needs the `Quiz` object as `extra`; without it (restored/deep link) it redirects Home.
- Dialogs use `Navigator.of(ctx).pop`, not go_router's `context.pop` (which would pop a page, not the dialog).

## 4. Architecture
Feature-first, layered. Dependencies point inward: UI → providers → repositories → data sources.

```
lib/
  core/        theme, router, shared widgets, pure utils (ResultCalculator, formatters), providers.dart (DI)
  data/        models, datasources (asset JSON), repositories (quiz, history, settings)
  features/    home, quiz, result, review, history, settings, splash, shell
  l10n/        app_en.arb, app_hi.arb, app_bn.arb (+ generated AppLocalizations)
assets/data/quizzes.json
```
Reusable widgets (`core/widgets`): `OptionTile` (idle/selected/correct/wrong, used in play and review), `ScoreRing`, `TimerChip`, `StatusChip`, `StatCard`, `CountTile`, `EmptyState`.

### Data model
- `LocalizedText` – map of language → string; JSON may also be a plain string (language-neutral, e.g. code terms). `resolve(lang)` falls back to English.
- `Question` (id, text, options, correctIndex, explanation), `Quiz` (id, icon, title, subtitle, durationSeconds, passPercent, questions).
- `QuizAttempt` – finished quiz: id, quizId, title, date, timeTaken, passPercent, **snapshot of questions**, `answers` (`int?` per question, null = skipped). Correct/wrong/skipped/percent/passed are derived getters, so they can never disagree with the answers. The snapshot keeps review correct even if the bundled JSON later changes, and makes history self-contained.

### State management (Riverpod 3, `Notifier`s)
| Provider | Type | Responsibility |
|---|---|---|
| `settingsProvider` | Notifier | theme mode + locale; persists via `SettingsRepository`; drives `MaterialApp` |
| `quizzesProvider` | FutureProvider | loads/parses JSON |
| `historyProvider` | Notifier | list of attempts (newest first); add/delete/clear |
| `attemptByIdProvider(id)` | Provider.family | lookup for Result/Review routes |
| `quizSessionProvider(quiz)` | autoDispose family Notifier | one quiz in progress |

`sharedPreferencesProvider` is overridden in `main()` after awaiting `SharedPreferences.getInstance()`; `nowProvider` and `quizLocalSourceProvider` are injectable seams for tests.

## 5. Business logic
**Session** (`QuizSessionNotifier`): answers, current index, flagged set, remaining seconds. Tapping the selected option again clears it. Navigation methods ignore out-of-range indices and everything is ignored after submit.

**Timer**: a deadline (`start + duration`) is stored; a 250 ms periodic timer recomputes `remaining = ceil(deadline − now)`. Deriving from the wall clock (not counting ticks) keeps the countdown correct across jank and backgrounding. Time is **not paused** in the background (exam semantics); if the deadline passes while away, the first tick on resume auto-submits. Timer is cancelled on dispose and on submit.

**Submit** (manual or timer): idempotent. It sets `attemptId` synchronously before awaiting storage, so a timer tick racing a button tap cannot save twice. `ResultCalculator.build` creates the attempt (time taken clamped to the limit); `HistoryNotifier.add` updates in-memory state first (so Result can read it immediately), then persists. The Quiz screen listens for `attemptId` and navigates; if remaining ≤ 0 it shows a "Time's up" snackbar.

**Scoring**: 1 point per correct answer; percent = round(correct/total·100); passed = percent ≥ quiz.passPercent (40). Unanswered = skipped (confirmed via dialog on manual submit).

**Quick Quiz**: 5 random questions from all categories, 60 s, rebuilt on every start/retake. Category retake gets a fresh `Quiz` instance (`copyWith`) so a new session provider is created.

**History**: stored as one JSON list under `quiz_history_v1`; corrupt data is caught and treated as empty. Swipe-to-delete (confirmed) and Clear History (confirmed).

## 6. Persistence
`shared_preferences` only: history JSON, `theme_mode` (enum name), `language_code`. Chosen over Hive/sqflite because the data is a small list and no querying is needed. Keys are in `core/constants/storage_keys.dart`.

## 7. Localization and theming
- UI strings: ARB + `flutter gen-l10n` (`nullable-getter: false`), accessed via `context.l10n`. Parameterised strings (counts, "Question x of y") use ICU placeholders.
- Quiz content: per-language fields resolved with `context.tr(LocalizedText)`; English fallback.
- Language switch is live (`MaterialApp.locale`) and persisted; default follows the device if supported, else English.
- Theme: light/dark/system, live and persisted. Both themes come from the same seed.
- Hindi/Bengali render with system fonts (Noto on Android).

## 8. Error handling and edge cases
- JSON load failure: error state with Retry on Home; snackbar when starting a quiz fails.
- Unknown/expired result id: "Result not found" empty state.
- Back/close during a quiz: confirm dialog; nothing saved on quit.
- Empty history: empty state; Clear button hidden.
- Overflow-prone rows use `Flexible`/ellipsis; checked at 400 dp width. Large content scrolls.
- Accessibility: semantic labels on options, tooltips on icon buttons, colour never the only signal (icons + text on correct/wrong).

## 9. Testing
32 automated tests (`flutter test`):
- Unit: scoring, clamping, JSON round-trip, average, localization fallback, history repo (sort/delete/clear/corrupt data), settings persistence.
- Session/timer: select/toggle/navigate/flag, idempotent submit, countdown and auto-submit at zero (clock injected through `nowProvider`).
- Widget flow: category → quiz → submit with skips → result (20%) → review → home → history; settings theme + EN/HI/BN switching.
- Responsive sweep: every screen at 320/360/411 dp, text scale up to 1.6, en/hi/bn, light and dark, failing on any overflow or exception.

## 10. Known limitations / future work
- Time keeps running in background by design; a "pause" mode would need a separate rule.
- Only 15 sample questions; real content could come from a repository swap (the repository interface already isolates the source).
- Dates use locale digits (e.g. Bengali numerals) while counts use ASCII digits.
- Windows desktop not verified (no Visual Studio installed); target is Android.

## 11. Navigation safety (no empty stack / blank screen)
- Quiz → Result uses `go`, replacing the stack; Result and Home use `go('/home')`, so system back always lands on a real page. `leaveToHome` pops only when `canPop()`, otherwise `go('/home')`.
- `submit()` writes the attempt to history state *before* publishing `attemptId`, so the Result route always finds its data.
- The Quiz page calls `dismissOverlays` before navigating, so a dialog or sheet open when the timer expires is closed instead of floating over the next page.
- Router: `onException` sends any bad location to Home; `redirect` sends `/result|review/:id` with no saved attempt, and `/quiz` without a `Quiz` in `extra`, to Home.
- `startQuizNow` ignores a second tap while the first is starting (no duplicate quiz pages/timers).
- Covered by `test/navigation_stack_test.dart` (system back at each stage, retake, history, timer expiry with dialog/sheet open, double tap, bad routes).
