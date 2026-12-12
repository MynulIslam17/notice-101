# Notice 101

A bilingual (English / বাংলা) student notice board on a single screen, built with Flutter for the 10 Minute School Flutter Developer Assessment.

<table>
  <tr>
    <th>Phone (compact, &lt; 600 dp)</th>
    <th>Tablet (expanded, ≥ 840 dp)</th>
  </tr>
  <tr>
    <td><img src="docs/screenshots/02_notices.png" alt="Notice board on a phone" width="240"></td>
    <td><img src="docs/evidence/combined_filters/tablet_en_01.png" alt="Notice board on a tablet with the side panel" width="560"></td>
  </tr>
</table>

## Contents

- [Overview](#overview)
- [Features](#features)
- [Adaptive layout](#adaptive-layout)
- [Technology stack](#technology-stack)
- [Getting started](#getting-started)
- [Architecture](#architecture)
- [Project structure](#project-structure)
- [Key decisions](#key-decisions)
- [Testing](#testing)
- [Screenshots](#screenshots)
- [Demo video](#demo-video)
- [What was cut](#what-was-cut)
- [What I would do with more time](#what-i-would-do-with-more-time)
- [AI usage](#ai-usage)
- [Credits](#credits)

## Overview

Students see the school's notices, and unread ones stand out. Tapping a notice opens it in place and marks it read straight away. If the save fails, the notice turns unread again and a snackbar offers Retry.

The data comes from a mock API inside the app, so no server or API key is needed. Debug switches in the menu make the next load or save fail once, so the error and rollback states can be shown on demand.

## Features

**Required by the brief**

- A list of 12 notices (English and Bangla) fetched through a repository from a mock API, which answers after a 5-second delay.
- All / Unread filter chips with an unread count badge, and pull to refresh.
- Opening a notice expands it in place (there is no detail screen) and marks it read immediately; the badge counts down at once.
- Optimistic mark-as-read and **Mark all read**. Both roll back if the save fails, offer Retry in a snackbar, and are protected against double taps.
- Loading (skeleton), empty, error (with Retry) and "You're all caught up" views.
- Read state survives an app restart (local storage).
- Light and dark mode; English and Bangla, switchable at runtime from the menu.
- A debug menu that makes the next load or save fail once, or returns an empty list.

**Bonus (optional)**

- Category filter chips (Exams, Classes, General) in the same chip group as All / Unread. On narrow phones they wrap to a second row (intentional, D-59).
- Swipe a notice either way to mark it read or unread, with **Undo**.
- An attachment chip when a notice's text contains a link. Tapping it copies the link.

**Additional (project owner's choice, not in the brief)**

- An adaptive layout for tablets and wide windows, described below.

## Adaptive layout

The layout is chosen from the available window width only, never from the device type. The breakpoints are defined once in the design system (`AppBreakpoints` and `WindowSizeClass` in `lib/app/theme/app_theme.dart`).

| Width | Size class | Layout |
|---|---|---|
| < 600 dp | Compact | The mobile layout from the wireframes. |
| 600–839 dp | Medium | The same screen, header included, in a centred column up to 720 dp wide with wider gutters. |
| ≥ 840 dp | Expanded | A 300 dp side panel (heading, menu, unread summary, filter chips, Mark all read) beside the notice list (up to 760 dp wide). |

Every layout uses the same widgets and the same Riverpod controller. Notices still open in place, there is still one screen, and the selected filter and opened notices survive rotation and resizing. A phone in landscape is wide enough for the expanded layout. Decisions D-19 to D-22 and D-46 record the design.

## Technology stack

| Area | Choice |
|---|---|
| SDK | Flutter 3.50.3 (stable) and Dart 3.14.3, pinned per project with [FVM](https://fvm.app) in `.fvmrc` |
| State | `flutter_riverpod` with `riverpod_annotation` code generation |
| Navigation | `go_router` (a single route) |
| Networking | `dio`, with a custom adapter that answers from the in-app mock API |
| Models | `freezed` and `json_serializable` |
| Localization | `easy_localization` (English and Bangla), `intl` |
| Storage | `shared_preferences` (read state, theme, language) |
| Connectivity | `connectivity_plus` (offline detection) |
| UI | `material_ui`, Flutter's official Material package, in place of the deprecated `package:flutter/material.dart` |
| Tooling | `flutter_lints`, `build_runner`, `flutter_native_splash`, `flutter_launcher_icons` |

The pin matches the stable release verified on December 12, 2026 against the [official Flutter release manifest](https://storage.googleapis.com/flutter_infra_release/releases/releases_macos.json).

## Getting started

The project neither depends on nor changes a global Flutter install. Run the following from the repository root. For Android, install the Android SDK and create an emulator or enable USB debugging. For iOS, use macOS with Xcode and an installed simulator runtime.

```bash
# 1. Install FVM (macOS, Homebrew)
brew tap leoafarias/fvm && brew install fvm

# 2. Install the pinned Flutter version for this project
fvm install

# 3. Get packages and run on a connected phone or emulator
fvm flutter pub get
fvm flutter run
```

The generated Riverpod / Freezed files are committed, so code generation is only needed after changing annotated code:

```bash
fvm dart run build_runner build --delete-conflicting-outputs
```

Checks and builds:

```bash
fvm flutter analyze
fvm dart format --output=none --set-exit-if-changed .
fvm flutter test
fvm flutter devices
fvm flutter test integration_test -d DEVICE_ID     # replace DEVICE_ID with the target's ID
fvm flutter build apk --release                    # Android
fvm flutter build ios --release --no-codesign      # iOS (signing needs your own team)
```

**IDE:** point the editor at the project's SDK, not a global one.

- **Android Studio:** Settings → Languages & Frameworks → Flutter → *Flutter SDK path* = `<project>/.fvm/flutter_sdk`.
- **VS Code:** uses `.vscode/settings.json` automatically.

### Trying the states (brief p.2)

| State | How |
|---|---|
| Loading | Start the app. The skeleton shows for the 5-second mock delay (`MockApiConfig.loadDelay`). |
| Empty | Comment out the marked line in `lib/features/notices/data/datasources/mock/fake_notice_server.dart` (`if (!returnEmptyList) ..._noticesJson(...)`, under the "Empty-state test" comment) and run again. Or use **⋮ → Return empty list**, then **Reload notices**. |
| Error | Turn off Wi-Fi / mobile data (or turn on airplane mode) and reload; reconnect and tap **Retry**. Or use **⋮ → Fail next load**, then **Reload notices**. |
| Save failed (rollback) | **⋮ → Fail next save**, then open an unread notice, tap Mark all read, or swipe a notice. |
| All caught up | Mark everything read, then select **Unread**. |

A red dot on the ⋮ button shows that a debug switch is armed.

## Architecture

The code is organised by feature, following the brief's `features/<name>/{data,domain,presentation}`:

```
presentation   Screen, layouts, widgets ──▶ NoticeBoardController (Riverpod)
                                                   │
domain                                    NoticeRepository (contract)
                                                   │
data           NoticeRepositoryImpl ──▶ Dio ──▶ mock adapter ──▶ fake server ──▶ shared_preferences
```

- **Presentation** holds the screen, the layouts, the widgets and one controller that owns the board state (notices, filter, opened notices, saves in flight).
- **Domain** holds the `Notice` entity and the repository and debug-switch contracts, with no UI or data-layer imports.
- **Data** implements the contracts: a Dio client whose adapter routes the brief's four calls to an in-memory fake server, which keeps the read flags in memory and saves them locally.
- **`main.dart`** is the composition root. It wires the data layer into the Riverpod providers.

Screens never import the data layer; `test/architecture_test.dart` enforces this rule and the folder layout.

## Project structure

```
lib/
├── main.dart                          composition root (storage, data layer, localization)
├── app/
│   ├── app.dart                       MaterialApp shell
│   ├── localization/                  easy_localization setup
│   ├── routing/                       go_router (one route)
│   ├── settings/                      theme mode preference
│   └── theme/                         design system: palette, spacing, sizes, breakpoints
├── core/
│   ├── errors/                        app failures
│   ├── network/                       connectivity interceptor, Dio error mapping
│   └── storage/                       shared_preferences provider
└── features/notices/
    ├── data/
    │   ├── datasources/local/         read-state store
    │   ├── datasources/mock/          mock API config, Dio adapter, fake server
    │   ├── models/                    DTOs
    │   ├── repositories/              repository implementation
    │   └── notice_data_layer.dart     data-layer wiring
    ├── domain/
    │   ├── entities/                  Notice, link helper
    │   └── repositories/              repository and debug-switch contracts
    └── presentation/
        ├── controllers/               board controller and state, debug switches
        ├── formatters/                localised notice time
        ├── layouts/                   single column (compact, medium), side panel (expanded)
        ├── screens/                   notice board screen
        └── widgets/                   cards, chips, menu, side panel, skeleton, state views, swipe, snackbars
assets/
├── branding/                          app icon and splash sources
├── data/notices.json                  12 mock notices (EN + BN)
└── translations/                      en.json, bn.json
test/                                  unit, widget and architecture tests
integration_test/app_flow_test.dart    end-to-end test of the core flows
docs/                                  screenshots, recording, decision log, compliance report, evidence
```

## Key decisions

Every decision, with its reason and the requirement it serves, is recorded in the [decision log](docs/DECISION_LOG.md). The main ones:

- **Mock API with a custom Dio adapter (D-02).** The adapter routes the specified requests to an in-memory fake server. The server runs saves in order and publishes each flag map in memory after its `shared_preferences` write succeeds. A failed write leaves the last saved state available to the next GET and to app startup (D-07, D-34, D-62).
- **Delays (D-03).** Loads take 5 s: the brief gives both "5 sec" and "about half a second", and 5 s is stated twice on pages 2–3. Saves take 0.5 s: short enough to stay responsive, long enough to show the in-progress state. Both live in one config object.
- **Offline detection (D-05).** A Dio interceptor checks the device's network interfaces, so turning Wi-Fi and mobile data off triggers the error state. It uses OS connectivity and cannot detect an upstream internet outage while the interface stays connected.
- **Data (D-04).** The brief's five starter notices are kept exactly as given. I added seven fictional notices to reach 12. Fictional links in three of them drive the attachment chip (D-50).
- **Optimistic updates in one Riverpod controller (D-08, D-30).** A set of in-flight ids and a mark-all flag guard against double taps. Mark-all rollback restores the exact earlier state, and Retry re-sends the same request. Riverpod's automatic retry is off, so a failure always reaches the user (D-33).
- **In-place reading (D-13).** Opening a notice under Unread keeps it visible while the student reads it. Changing the status or category filter, or refreshing, clears that retained visibility.
- **Unread is obvious without colour (D-40).** Unread notices are bold, have a "New" label and an accent border. Read notices fade to a muted (still AA-contrast) colour.
- **Accessible colours (D-25, D-35).** `#0891B2` is 3.68:1 on white, below AA for small text. Small text and filled controls in light mode therefore use `#0E7490` (5.36:1), keeping the suggested palette's hue.
- **One menu for settings and debug switches (D-12, D-37, D-43, D-63).** Language, theme and the debug switches live in the header menu, which keeps one width in every state. A **Reload notices** item demonstrates the full loading, empty and error states.
- **Swipe-to-unread needs one extra mock call (D-48).** `POST /notices/{id}/unread` mirrors the brief's `/read`. The four specified calls are unchanged.
- **Attachment chip copies the link (D-50).** The links are fictional, so the chip copies them rather than opening a browser, and no extra package is needed.

## Testing

Results on the final code with the pinned Flutter 3.50.3:

| Check | Result |
|---|---|
| Static analysis and formatting | `flutter analyze` reports no issues; `dart format` changes no files. |
| Host tests | 112 unit, widget and architecture tests pass, including regression tests for the late fixes (swipe under the Unread filter, overlapping saves, a fixed-width header menu). |
| End-to-end (`integration_test/app_flow_test.dart`) | Passed on six devices: Android phone and tablet emulators, the iPhone 18 Pro simulator, iPad Pro 11-inch and 13-inch simulators, and a physical Samsung Galaxy A54. The test drives the real app through the 5-second mock API and local storage. After the menu-width fix it passed again on both Android emulators. |
| Release builds | The Android release APK and the iOS release build (without signing) both build. On the Galaxy A54, the release app installs fresh, loads, and passes the Unread swipe check. |
| Fresh clone | A clean clone installs the pinned SDK, needs no changes after `pub get`, and passes analysis, the format check and all tests (111 at that check, before the menu-width test was added). |
| Manual acceptance | The owner reported passing TalkBack, offline recovery, gesture, zoom, rotation and attachment-copy checks on the A54 release build. |

The same suite also passed on Flutter 3.50.2 before the SDK update. Details, evidence and limitations are in the [compliance report](docs/FINAL_COMPLIANCE_REPORT.md).

## Screenshots

### Phone (required)

The 18 screenshots were captured on one Pixel 10 Pro XL Android emulator from the release build with the final swipe and storage fixes, built with Flutter 3.50.2. Since then only the SDK pin and the menu width have changed; the app was retested, and screenshot 18 already shows the final menu width. They cover all six wireframes and the additional states below. [Screenshot folder](docs/screenshots)

| | | |
|---|---|---|
| ![Loading](docs/screenshots/01_loading_skeleton.png) Loading skeleton | ![Notices](docs/screenshots/02_notices.png) Notices | ![Opened](docs/screenshots/03_notice_opened_in_place.png) Opened in place |
| ![Rollback](docs/screenshots/04_save_failed_rollback.png) Save failed → rollback + Retry | ![Unread](docs/screenshots/05_unread_filter.png) Unread filter | ![Caught up](docs/screenshots/06_all_caught_up.png) All caught up |
| ![Refresh](docs/screenshots/07_pull_to_refresh.png) Pull to refresh | ![Empty](docs/screenshots/08_empty_state.png) Empty | ![Offline](docs/screenshots/09_offline_error.png) Error (offline) |
| ![Retry](docs/screenshots/10_retry_loading.png) Retry after reconnecting | ![Category](docs/screenshots/11_exams_category.png) Category chip (bonus) | ![Swipe](docs/screenshots/12_swipe_marked_read_undo.png) Swipe + Undo (bonus) |
| ![Undo](docs/screenshots/13_after_undo.png) After Undo | ![Attachment](docs/screenshots/14_attachment_chip.png) Attachment chip (bonus) | ![Dark](docs/screenshots/15_dark.png) Dark mode |
| ![Bangla](docs/screenshots/16_bangla_dark.png) Bangla | ![Restart](docs/screenshots/17_bangla_dark_after_restart.png) After a restart (read state, language and theme kept) | ![Menu](docs/screenshots/18_menu_debug_switches.png) Menu with debug switches |

### Tablet (supplementary)

Not required by the brief. These come from the device checks of the adaptive layout (Android Pixel Tablet emulator and iPad Pro 11-inch simulator). They were taken before the late fixes, which do not change these screens.

| | |
|---|---|
| ![Tablet, expanded](docs/evidence/combined_filters/tablet_en_01.png) Expanded layout: side panel and list | ![Tablet, rollback](docs/evidence/final_checks/tablet_01_save_failed_rollback.png) Save failed → rollback + Retry |
| ![Tablet, dark](docs/evidence/bonus_features/13_tablet_dark_categories_attachments.png) Dark, Exams filter, opened notices with attachments | <img src="docs/evidence/final_checks/ipad11_relaunch_state_kept.png" alt="iPad, medium layout" width="320"><br>Medium layout on iPad Pro 11-inch (Bangla, dark) |

More device evidence is in [docs/evidence](docs/evidence).

## Demo video

[Demo video (30 s, MP4)](docs/recording/notice_101_demo.mp4): a release build of the final code (Flutter 3.50.3) on the same Pixel 10 Pro XL emulator. It shows the branded splash, the loading skeleton, in-place reading with the badge counting down, the settings menu, a failed save rolled back with Retry, the Unread filter, Mark all read, the caught-up view, and a pull to refresh until the progress indicator clears.

## What was cut

- **Real link opening:** the attachment chip copies the link instead of opening it (no `url_launcher`), because the sample links are fictional.
- **Server-side Unread filtering:** `GET /notices?filter=unread` is implemented and tested in the mock API and repository. The Unread chip filters the already loaded list instead, because a second request would mean another 5-second skeleton on every chip tap (D-16).
- **Dates:** the data has times only, so notices show a localised time ("6:15 PM", "সন্ধ্যা ৬:১৫") with no invented dates or "2 hours ago" text (D-10).
- **Release signing:** release builds were verified, but they use the debug key on Android and no signing on iOS.

## What I would do with more time

- Manual VoiceOver testing on an iPhone or iPad. Android TalkBack already has owner-reported acceptance on the Galaxy A54.
- Physical iOS testing for network loss and iPad landscape.
- Show *when* a notice arrived (dates, "Today / Yesterday" groups) once the API provides dates.
- A real backend behind the same repository contract, with pagination and push notifications for new notices.
- Release signing.

## AI usage

Claude Code assisted with planning, implementation, testing and documentation. Codex assisted with independent review and submission preparation. The [AI usage log](AI_USAGE_LOG.md) records the available prompts one by one, in their original wording, with the resulting changes and verification. The original ChatGPT prompts used to prepare the project instructions are still outstanding.

## Credits

The app icon and splash use the "campaign" glyph from Google's [Material Icons](https://github.com/google/material-design-icons), licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), placed on the app's own colours.
