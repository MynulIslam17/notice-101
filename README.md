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
| Flutter | 3.50.2 (stable), pinned in `.fvmrc` |
| Dart | 3.14.2 (bundled with Flutter 3.50.2) |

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
fvm dart format --set-exit-if-changed .
fvm flutter test
fvm flutter test integration_test -d <device-id>   # end-to-end on a phone, tablet or simulator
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

- **109 host tests:** unit, widget and architecture tests (`test/`).
- **End-to-end (`integration_test/app_flow_test.dart`):** runs the real app with the real 5-second mock API and storage, driven through the UI. It passes on an Android phone and tablet emulator, an iPhone simulator, and iPad 11" and 13" simulators.
- **Full results:** see `docs/FINAL_COMPLIANCE_REPORT.md`.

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

- **Mock API: Dio with a custom adapter** that forwards to an in-memory fake server (D-02). The app talks to the specified endpoints through real Dio requests, so the repository is the same code that would call a real server. The fake server keeps the read flags in memory and saves them to `shared_preferences` only after a successful save, so the next GET and an app restart both reflect it (D-07, D-34).
- **Delays (D-03):**
  - **Load: 5 s.** The brief gives both "5 sec" and "about half a second"; I chose 5 s, as stated twice on pages 2–3.
  - **Save: 0.5 s.** Short enough to stay responsive, long enough to show the in-progress state.
  - Both live in one config object.
- **Offline detection (D-05):** the device's connectivity state is checked in a Dio interceptor, so turning the connection off gives a real error state without any network traffic.
- **Data (D-04):** the brief's five starter notices are kept exactly as given. I added seven fictional notices to reach 12. Fictional links in three of the added notices drive the attachment chip (D-50).
- **Optimistic updates in one Riverpod controller (D-08, D-30):** a set of in-flight ids and a mark-all flag guard against double taps. Mark-all rollback restores the exact earlier state, and Retry re-sends the same request. Riverpod's automatic retry is off, so a failure always reaches the user (D-33).
- **An opened notice never disappears while it is being read (D-13).** Under the Unread filter it stays visible until the filter changes.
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

- A manual TalkBack and VoiceOver pass on real phones. Screen-reader labels, headers and the swipe action are covered by widget tests, but driving TalkBack from an emulator was not reliable.
- Show *when* a notice arrived (dates, "Today / Yesterday" groups) once the API provides dates.
- A real backend behind the same repository contract, with pagination and push notifications for new notices.
- Real-device testing (everything was verified on emulators and simulators), including iPad landscape and losing the network on iOS, which a simulator cannot do.
- Release signing.

## Screenshots and recording

All on one phone (Pixel 10 Pro XL emulator, Android, release build). Full set: [`docs/screenshots/`](docs/screenshots).

| | | |
|---|---|---|
| ![Loading](docs/screenshots/01_loading_skeleton.png) Loading skeleton | ![Notices](docs/screenshots/02_notices.png) Notices | ![Opened](docs/screenshots/03_notice_opened_in_place.png) Opened in place |
| ![Rollback](docs/screenshots/04_save_failed_rollback.png) Save failed → rollback + Retry | ![Unread](docs/screenshots/05_unread_filter.png) Unread filter | ![Caught up](docs/screenshots/06_all_caught_up.png) All caught up |
| ![Refresh](docs/screenshots/07_pull_to_refresh.png) Pull to refresh | ![Empty](docs/screenshots/08_empty_state.png) Empty | ![Offline](docs/screenshots/09_offline_error.png) Error (offline) |
| ![Retry](docs/screenshots/10_retry_loading.png) Retry after reconnecting | ![Category](docs/screenshots/11_exams_category.png) Category chip (bonus) | ![Swipe](docs/screenshots/12_swipe_marked_read_undo.png) Swipe + Undo (bonus) |
| ![Undo](docs/screenshots/13_after_undo.png) After Undo | ![Attachment](docs/screenshots/14_attachment_chip.png) Attachment chip (bonus) | ![Dark](docs/screenshots/15_dark.png) Dark mode |
| ![Bangla](docs/screenshots/16_bangla_dark.png) Bangla | ![Restart](docs/screenshots/17_bangla_dark_after_restart.png) After a restart (read state, language and theme kept) | ![Menu](docs/screenshots/18_menu_debug_switches.png) Menu with debug switches |

**30-second recording:** [`docs/recording/notice_101_demo.mp4`](docs/recording/notice_101_demo.mp4). It shows: launch → skeleton → list → open in place → failed save, rollback and Retry → Unread filter → swipe and Undo → Mark all read → caught up → pull to refresh.

## AI usage

AI tools were used throughout this assessment (Claude Code for analysis, implementation, testing and documentation). Every prompt is recorded verbatim, one by one and in order, in [`AI_USAGE_LOG.md`](AI_USAGE_LOG.md).

That file also discloses one gap. The project instruction files (`CLAUDE.md`, `MASTER_INSTRUCTIONS.md`) were prepared with ChatGPT, and those prompts are not yet in the log.

Development records: [`docs/DEVELOPMENT_TRACKER.md`](docs/DEVELOPMENT_TRACKER.md) holds progress and actual test results, [`docs/REQUIREMENTS_TRACEABILITY.md`](docs/REQUIREMENTS_TRACEABILITY.md) maps requirements to evidence, and [`docs/DECISION_LOG.md`](docs/DECISION_LOG.md) records the decisions.

## Credits

The app icon and splash use the "campaign" glyph from Google's [Material Icons](https://github.com/google/material-design-icons), licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), placed on the app's own colours.
