# Notice 101

A bilingual (English / বাংলা) student notice board built with Flutter for the 10 Minute School Flutter Developer Assessment.

> **Status: in development.** The foundation milestone is in progress. Progress and verified results are tracked in [`docs/DEVELOPMENT_TRACKER.md`](docs/DEVELOPMENT_TRACKER.md). The sections marked *TBD* will be completed before submission.

## How to run

This project pins its Flutter version with [FVM](https://fvm.app), so it does not depend on (or change) a globally installed Flutter SDK.

| Tool | Version |
|---|---|
| Flutter | 3.50.2 (stable), pinned in `.fvmrc` |
| Dart | 3.14.2 (bundled with Flutter 3.50.2) |

```bash
# 1. Install FVM (macOS, Homebrew)
brew tap leoafarias/fvm && brew install fvm

# 2. Install the pinned Flutter version for this project
fvm install

# 3. Get packages and run
fvm flutter pub get
fvm flutter run
```

Code generation (Riverpod / Freezed). The generated files are committed, so this is only needed after changing annotated code:

```bash
fvm dart run build_runner build --delete-conflicting-outputs
```

Checks:

```bash
fvm flutter analyze
fvm dart format --set-exit-if-changed .
fvm flutter test
```

## Key decisions

*TBD.* See [`docs/DECISION_LOG.md`](docs/DECISION_LOG.md) for the current decision record.

## What was cut

*TBD.*

## What I would do with more time

*TBD.*

## AI usage

AI tools were used during this assessment. Every prompt is recorded verbatim, one by one, in [`AI_USAGE_LOG.md`](AI_USAGE_LOG.md), including known gaps in that history.
