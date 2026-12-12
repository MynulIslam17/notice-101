# Notice 101

A bilingual (English / বাংলা) student notice board on a single screen, built with Flutter for the 10 Minute School Flutter Developer Assessment.

Students see the school's notices, and unread ones stand out. Tapping a notice opens it in place and marks it read straight away. If the save fails, the notice turns unread again and a snackbar offers Retry.

![Notices](docs/screenshots/02_notices.png)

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

**Extra (project owner's choice, not in the brief):** an adaptive tablet layout. A wider centred column from 600 dp, and a side panel with the filters from 840 dp.

## How to run

The Flutter version is pinned with [FVM](https://fvm.app), so the project neither depends on nor changes a global Flutter install.

| Tool | Version |
|---|---|
| Flutter | 3.50.3 (stable release), pinned in `.fvmrc` |
| Dart | 3.14.3 (bundled with Flutter 3.50.3) |

The pin matches the stable release verified on December 12, 2026. The capture notes and test results below identify their SDK versions. [Official Flutter release manifest](https://storage.googleapis.com/flutter_infra_release/releases/releases_macos.json)

Run the following from the repository root. Install the Android SDK and create an emulator or enable USB debugging for Android. For iOS, use macOS with Xcode and an installed simulator runtime.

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
fvm flutter build apk --release          # Android
fvm flutter build ios --release --no-codesign   # iOS (signing needs your own team)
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

## Testing

Results on the final code with the pinned Flutter 3.50.3:

- **Static checks:** `flutter analyze` reports no issues and `dart format` changes no files.
- **Host tests:** 112 unit, widget and architecture tests pass, including regression tests for the late fixes (swipe under the Unread filter; overlapping saves; a fixed-width header menu).
- **End-to-end** (`integration_test/app_flow_test.dart`): passed on six devices: Android phone and tablet emulators, the iPhone 18 Pro simulator, iPad Pro 11-inch and 13-inch simulators, and a physical Samsung Galaxy A54. The test drives the real app through the 5-second mock API and local storage.
- **Release builds:** the Android release APK and the iOS release build (without signing) both build. On the Galaxy A54, the release app installs fresh, loads, and passes the Unread swipe check.
- **Fresh clone:** a clean clone installs the pinned SDK, needs no changes after `pub get`, and passes analysis, the format check and all tests (111 at that check, before the menu-width test was added).
- **Manual acceptance:** the owner reported passing TalkBack, offline recovery, gesture, zoom, rotation and attachment-copy checks on the A54 release build.

The same suite also passed on Flutter 3.50.2 before the SDK update. Details and history: [compliance report](docs/FINAL_COMPLIANCE_REPORT.md).

## Project structure

Folders follow the brief's `features/<name>/{data,domain,presentation}`. Screens never import the data layer, and a test enforces this rule (`test/architecture_test.dart`).

```
lib/
  main.dart                  composition root (storage, data layer, localization)
  app/                       app.dart (MaterialApp shell)
    settings/ theme/         theme mode + language preferences; design system
    localization/ routing/   easy_localization setup; go_router
  core/                      errors/ (failures), network/ (connectivity, Dio errors), storage/
  features/notices/
    data/                    datasources/ (local read-state store, mock API + fake server), models/ (DTOs),
                             repositories/ (impl), notice_data_layer.dart (wiring)
    domain/                  entities/ (Notice, link helper), repositories/ (contracts)
    presentation/            controllers/ (Riverpod), layouts/ (phone / tablet), screens/, formatters/, widgets/
assets/data/notices.json     12 mock notices (EN + BN)
assets/translations/         en.json, bn.json
assets/branding/             app icon and splash sources (flutter_launcher_icons.yaml, flutter_native_splash.yaml)
```

The architecture test also checks that these folders stay as listed.

**Stack:**
- flutter_riverpod + riverpod_annotation (codegen), go_router, dio, freezed / json_serializable
- easy_localization, shared_preferences, connectivity_plus
- `material_ui`, Flutter's official Material package, in place of the deprecated `package:flutter/material.dart`

## Key decisions

Every decision, with its reason and the requirement it serves, is recorded in [`docs/DECISION_LOG.md`](docs/DECISION_LOG.md). The main ones:

- **Mock API with a custom Dio adapter (D-02).** The adapter routes the specified requests to an in-memory fake server. The server runs saves in order and publishes each flag map in memory after its `shared_preferences` write succeeds. A failed write leaves the last saved state available to the next GET and to app startup (D-07, D-34, D-62).
- **Delays (D-03):**
  - **Load: 5 s.** The brief gives both "5 sec" and "about half a second"; I chose 5 s, as stated twice on pages 2–3.
  - **Save: 0.5 s.** Short enough to stay responsive, long enough to show the in-progress state.
  - Both live in one config object.
- **Offline detection (D-05):** a Dio interceptor checks the device's network interfaces. Turning Wi-Fi and mobile data off triggers the error state. The check uses OS connectivity and cannot detect an upstream internet outage while the interface stays connected.
- **Data (D-04):** the brief's five starter notices are kept exactly as given. I added seven fictional notices to reach 12. Fictional links in three of the added notices drive the attachment chip (D-50).
- **Optimistic updates in one Riverpod controller (D-08, D-30):** a set of in-flight ids and a mark-all flag guard against double taps. Mark-all rollback restores the exact earlier state, and Retry re-sends the same request. Riverpod's automatic retry is off, so a failure always reaches the user (D-33).
- **In-place reading (D-13).** Opening a notice under Unread keeps it visible while the student reads it. Changing the status or category filter, or refreshing, clears that retained visibility.
- **Unread is obvious without colour (D-40):** unread notices are bold, have a "New" label and an accent border. Read notices fade to a muted (still AA-contrast) colour.
- **Accessible colours (D-25, D-35):** `#0891B2` is 3.68:1 on white, below AA for small text. Small text and filled controls in light mode therefore use `#0E7490` (5.36:1), keeping the suggested palette's hue.
- **One debug menu (D-12, D-37, D-43):** language, theme and debug switches live in the header menu. A **Reload notices** item demonstrates the full loading, empty and error states.
- **Swipe-to-unread needs one extra mock call (D-48):** `POST /notices/{id}/unread`, mirroring the brief's `/read`. The four specified calls are unchanged.
- **Attachment chip copies the link (D-50):** the links are fictional, so the chip copies them rather than opening a browser, and no extra package is needed.

## What was cut

- **Real link opening:** the attachment chip copies the link instead of opening it (no `url_launcher`), because the sample links are fictional.
- **Server-side Unread filtering:** `GET /notices?filter=unread` is implemented and tested in the mock API and repository. The Unread chip filters the already loaded list instead, because a second request would mean another 5-second skeleton on every chip tap (D-16).
- **Dates:** the data has times only, so notices show a localised time ("6:15 PM", "সন্ধ্যা ৬:১৫") with no invented dates or "2 hours ago" text (D-10).
- **No Android or iOS release signing setup:** release builds were verified, but they use the debug key on Android and no signing on iOS.

## What I would do with more time

- Manual VoiceOver testing on an iPhone or iPad. Android TalkBack already has owner-reported acceptance on the Galaxy A54.
- Show *when* a notice arrived (dates, "Today / Yesterday" groups) once the API provides dates.
- A real backend behind the same repository contract, with pagination and push notifications for new notices.
- Physical iOS testing for network loss and iPad landscape.
- Release signing.

## Screenshots and recording

The 18 screenshots were captured on one Pixel 10 Pro XL Android emulator from the release build with the final swipe and storage fixes, built with Flutter 3.50.2 (the app code is unchanged apart from the SDK pin, which was retested). They cover all six wireframes and the supplementary states below. [Screenshot set](docs/screenshots)

| | | |
|---|---|---|
| ![Loading](docs/screenshots/01_loading_skeleton.png) Loading skeleton | ![Notices](docs/screenshots/02_notices.png) Notices | ![Opened](docs/screenshots/03_notice_opened_in_place.png) Opened in place |
| ![Rollback](docs/screenshots/04_save_failed_rollback.png) Save failed → rollback + Retry | ![Unread](docs/screenshots/05_unread_filter.png) Unread filter | ![Caught up](docs/screenshots/06_all_caught_up.png) All caught up |
| ![Refresh](docs/screenshots/07_pull_to_refresh.png) Pull to refresh | ![Empty](docs/screenshots/08_empty_state.png) Empty | ![Offline](docs/screenshots/09_offline_error.png) Error (offline) |
| ![Retry](docs/screenshots/10_retry_loading.png) Retry after reconnecting | ![Category](docs/screenshots/11_exams_category.png) Category chip (bonus) | ![Swipe](docs/screenshots/12_swipe_marked_read_undo.png) Swipe + Undo (bonus) |
| ![Undo](docs/screenshots/13_after_undo.png) After Undo | ![Attachment](docs/screenshots/14_attachment_chip.png) Attachment chip (bonus) | ![Dark](docs/screenshots/15_dark.png) Dark mode |
| ![Bangla](docs/screenshots/16_bangla_dark.png) Bangla | ![Restart](docs/screenshots/17_bangla_dark_after_restart.png) After a restart (read state, language and theme kept) | ![Menu](docs/screenshots/18_menu_debug_switches.png) Menu with debug switches |

The 30-second recording (release build of the final code, Flutter 3.50.3, same emulator) shows the branded splash, loading skeleton, in-place reading with the badge counting down, the settings menu, save rollback and Retry, the Unread filter, Mark all read, the caught-up view, and the refreshed list after the progress indicator clears. [Demo recording](docs/recording/notice_101_demo.mp4)

## AI usage

Claude Code assisted with planning, implementation, testing and documentation. Codex assisted with independent review and submission preparation. The log records available prompts individually and preserves their wording. The original ChatGPT prompts used to prepare the project instructions are still outstanding. [AI usage log](AI_USAGE_LOG.md)

## Credits

The app icon and splash use the "campaign" glyph from Google's [Material Icons](https://github.com/google/material-design-icons), licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), placed on the app's own colours.
