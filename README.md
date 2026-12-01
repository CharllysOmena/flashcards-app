<p align="center">
  <img src="assets/branding/wordmark.png" alt="Verso" height="64">
</p>

<p align="center">
  <strong>Vocabulary flashcards that live entirely on your phone.</strong><br>
  No account, no backend, no analytics — just your words, short sessions and a reminder at the right time.
</p>

<p align="center">
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-3.47-02569B?logo=flutter&logoColor=white">
  <img alt="Dart" src="https://img.shields.io/badge/Dart-3.13-0175C2?logo=dart&logoColor=white">
  <img alt="State" src="https://img.shields.io/badge/state-BLoC-1F3A33">
  <img alt="Platforms" src="https://img.shields.io/badge/platforms-Android%20%7C%20iOS-3E7D6B">
  <img alt="Tests" src="https://img.shields.io/badge/tests-198%20passing-3E7D6B">
</p>

<p align="center">
  <b>English</b> · <a href="README.pt-BR.md">Português</a>
</p>

<p align="center">
  <img src="docs/screenshots/banner.png" alt="Verso screens: word list, flipped card and training calendar" width="820">
</p>

---

## About

**Verso** is a Flutter app for learning vocabulary in other languages. You write down
the words you come across, flip through cards in one- to two-minute sessions and
schedule trainings that ping you with a local notification. Everything is stored on
the device: there is no sign-up, no server and no tracking.

The product was designed around three ideas:

- **Short and frequent beats long and rare** — a session takes one or two minutes
  and the app tracks a daily streak instead of total hours.
- **Train what you actually forget** — every word keeps counters and its latest
  results, and a scoring function picks the ones that need attention.
- **Private by default** — 100% local persistence; the UI copy is in Brazilian Portuguese.

## Screens

<table>
  <tr>
    <th>Onboarding</th>
    <th>Word list</th>
    <th>New word</th>
    <th>What to train</th>
  </tr>
  <tr>
    <td><img src="docs/screenshots/01-onboarding.png" width="200"></td>
    <td><img src="docs/screenshots/02-words.png" width="200"></td>
    <td><img src="docs/screenshots/03-word-form.png" width="200"></td>
    <td><img src="docs/screenshots/04-word-filter.png" width="200"></td>
  </tr>
  <tr>
    <th>Card — front</th>
    <th>Card — back</th>
    <th>Session summary</th>
    <th>Trainings</th>
  </tr>
  <tr>
    <td><img src="docs/screenshots/05-card-front.png" width="200"></td>
    <td><img src="docs/screenshots/06-card-back.png" width="200"></td>
    <td><img src="docs/screenshots/07-summary.png" width="200"></td>
    <td><img src="docs/screenshots/08-training.png" width="200"></td>
  </tr>
  <tr>
    <th>Schedule a training</th>
    <th>Training log</th>
    <th>History & streak</th>
    <th></th>
  </tr>
  <tr>
    <td><img src="docs/screenshots/09-training-form.png" width="200"></td>
    <td><img src="docs/screenshots/10-training-log.png" width="200"></td>
    <td><img src="docs/screenshots/11-history.png" width="200"></td>
    <td></td>
  </tr>
</table>

## Features

- **Word bank** — term, translation, language (10 supported) and an optional part
  of speech (noun, verb, expression…). Search by word or translation.
- **Active language** — a global switcher at the top of the tabs filters the word
  list, manual training and scheduled trainings.
- **Card sessions** — tap to flip, then swipe or tap *Remembered* / *Didn't remember*.
  The summary shows the score, the words to review and the week's streak.
- **Choose what to train** — all words, **recommended**, the ones you missed last
  time, or the ones never trained.
- **Recommendation engine** — a pure-Dart use case
  ([`recommend_words.dart`](lib/domain/usecases/recommend_words.dart)) scores each word:
  `0.5 × smoothed error rate + 0.35 × recency-weighted recent misses + 0.15 × staleness`
  (days since last seen, capped at 14). Ties are broken randomly so sessions don't repeat.
- **Scheduled trainings** — time, weekdays, number of words, language and part of
  speech. Each one becomes a weekly local notification that deep-links straight into
  the session.
- **History** — a per-training log of done/missed days and a monthly calendar with
  the current streak.

## Architecture

The app follows the [official Flutter architecture guide](https://docs.flutter.dev/app-architecture):
layered (UI → logic → data), MVVM with BLoC as the ViewModel and **unidirectional
data flow** — state flows up from repositories to widgets, events flow down.

```mermaid
flowchart TB
  subgraph presenter["presenter/ — UI layer (feature-first)"]
    W["Pages & widgets<br/>(render state, emit events)"]
    B["BLoCs<br/>(freezed events & states)"]
  end
  subgraph domain["domain/ — pure Dart"]
    E["Entities"]
    R["Repository & service contracts"]
    U["Use cases<br/>recommendWords · calculateStreak · buildTrainingLog"]
  end
  subgraph data["data/ — implementations"]
    RI["*RepositoryImpl + DTOs"]
    S["SharedPreferencesService<br/>LocalNotificationService"]
  end
  W -- events --> B
  B -- state --> W
  B --> R
  B --> U
  RI -. implements .-> R
  RI --> S
  S --> P[("shared_preferences")]
  S --> N[("flutter_local_notifications")]
  DI["app_module.dart<br/>composition root (GetIt + go_router)"] -.-> B
  DI -.-> RI
```

**Key decisions**

| Decision | Why |
|---|---|
| `domain/` is pure Dart (no Flutter, no plugins) | Business rules (recommendation, streak, training log) are unit-tested without a device or platform channels. |
| Repository interfaces in `domain/`, `*Impl` in `data/` | BLoCs depend on abstractions; tests inject fakes, never mocks of concrete classes. |
| Repositories are the single source of truth and expose `Stream`s | Every screen reacts to the same data — editing a word updates the list, filters and counters with no manual refresh. |
| UI is a function of state | No `TextEditingController` mirroring BLoC state; forms sync from state. |
| Everything immutable via `freezed` | Entities, DTOs, events and states get `copyWith`/`==`/`toJson` generated — none written by hand. |
| DTOs separate from entities | Storage format evolves independently (e.g. older words/trainings without a language are read as English). |
| `GetIt` only in the composition root | Widgets receive dependencies via constructor or `BlocProvider`; BLoCs are factories, services/repositories lazy singletons. |
| `go_router` with `StatefulShellRoute` | Each bottom tab keeps its own navigation stack; notification payloads map to a deep link into the session. |
| Platform services behind contracts (`NotificationService`, `PreferencesService`, `Clock`) | Time-dependent logic is deterministic in tests, and the app degrades gracefully where a plugin isn't available. |

**Project structure**

```
lib/
├── main.dart              # bootstrap: DI, notifications, router
├── app_module.dart        # composition root (GetIt + routes)
├── domain/                # pure Dart
│   ├── entities/          # Word, Training, TrainingRecord, Language, WordFilter…
│   ├── repositories/      # abstract contracts
│   ├── services/          # Clock, NotificationService, PreferencesService
│   └── usecases/          # recommend_words, calculate_streak, build_training_log
├── data/
│   ├── models/            # *.dto.dart (json_serializable + freezed)
│   ├── repositories/      # *RepositoryImpl, JsonListStore
│   └── services/          # shared_preferences & local notifications
└── presenter/             # one folder per feature
    ├── words/  training/  session/  history/  language/  onboarding/
    │   └── bloc/ pages/ widgets/ <feature>_module.dart
    └── shared/            # theme, colors, reusable widgets
```

## Tech stack

| | |
|---|---|
| **State** | `flutter_bloc`, `bloc` |
| **Models / codegen** | `freezed`, `json_serializable`, `build_runner` |
| **DI / navigation** | `get_it`, `go_router` |
| **Persistence** | `shared_preferences` (behind `PreferencesService`) |
| **Notifications** | `flutter_local_notifications`, `timezone`, `flutter_timezone` |
| **i18n / formatting** | `intl` (pt_BR dates) |
| **Design** | Custom theme with Fraunces + Inter; icon and splash generated from `assets/branding/` |

## Quality

- **198 tests** across 27 files: unit tests for every BLoC, repository, service and
  use case (with hand-written fakes in `test/`), plus widget tests for screens,
  navigation and DI resolution.
- `flutter analyze` clean with `flutter_lints` plus stricter rules
  (`discarded_futures`, `use_build_context_synchronously`, `prefer_const_constructors`…).

## Running locally

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run                # Android / iOS
flutter test
flutter analyze
```

> The screenshots above were taken from the web build (`flutter build web`) in a
> 390×844 mobile viewport with demo data. Notifications are mobile-only.

## Roadmap

- "Save and add another" flow in the word form
- Dark theme
- Per-language streak and calendar
- Release signing and CI pipeline (analyze + test on every push)

## Author

Made by **Charllys Omena** — [GitHub](https://github.com/CharllysOmena).
