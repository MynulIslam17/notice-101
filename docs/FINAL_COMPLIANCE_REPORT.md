# Final Compliance Report — Notice 101

Independent audit against the original `Assessment Brief.pdf` (all 4 pages, text and wireframes reread on 2026-12-10, Prompt 17), per CLAUDE.md §12.
Statuses: **PASS** (implemented and verified with evidence) · **PASS with note** (verified; documented interpretation or limitation) · **OPEN** (not yet complete).

## Platforms and evidence used

| Platform | Device | How verified |
|---|---|---|
| Android phone | Pixel 10 Pro XL emulator (Android, 1344×2992) | End-to-end test (`integration_test/app_flow_test.dart`) PASS; manual walkthroughs P13–P16 incl. airplane mode and restart; release build; final screenshots + recording |
| Android tablet | Pixel Tablet emulator (landscape, expanded layout) | End-to-end test PASS; manual checks P14–P16 incl. airplane mode |
| iPhone | iPhone 18 Pro simulator | End-to-end test PASS; relaunch keeps read state, Bangla and dark (`final_checks/iphone_relaunch_*`) |
| iPad | iPad Pro 11" (medium layout) and 13" (expanded layout) simulators, portrait | End-to-end test PASS on both; relaunch keeps state (`final_checks/ipad11_*`, `ipad13_*`) |
| Host | macOS, Flutter 3.50.2 | 109 unit/widget/architecture tests (P18); analyze; format; fresh clone |

The end-to-end test runs the real `main()` (real 5 s mock delay, real storage and plugins) and drives the UI only. It covers the skeleton for the full 5 s, opening in place, badge countdown, failed save rollback and Retry, swipe both ways with Undo, category filter, attachment chip, pull to refresh, failed load and Retry, empty list, Mark all read rollback and Retry, caught up, stored read state, Bangla and dark mode.

## Requirement audit

| # | Brief (page) | Requirement | Status | Evidence / note |
|---|---|---|---|---|
| 1 | Goal (p.1) | Single screen; unread stand out; tap opens in place and marks read at once; failed save rolls back kindly | PASS | One route `/` only, no `Navigator.push`/dialogs/pages in `lib`; E2E on all 5 devices |
| 2 | Design (p.1) | Calm, scannable; unread obvious; read items fade back | PASS | D-40/D-45; contrast tables (P13/P14) |
| 3 | Design (p.1) | Suggested palette | PASS with note | Hue kept; small text and filled controls use `#0E7490` because `#0891B2` is 3.68:1 on white (D-25/D-35, approved) |
| 4 | Screens (p.1) | Wireframes 1–3: Notices, opened in place, save failed + "Couldn't mark as read · Retry" | PASS with note | Screenshots 02, 03, 04. Times show the clock time ("6:15 PM"), not "2 h ago": the data has times only (D-10, approved) |
| 5 | States (p.2) | Loading: skeleton, 5 s delay, visible for 5 s | PASS | E2E asserts skeleton at 3 s and list only after ≥ 5 s, on Android, iPhone, iPad; screenshot 01 |
| 6 | States (p.2) | Empty: comment out the mock response → empty UI | PASS | Literal comment-out verified on the phone (P14); debug switch on all devices (E2E); screenshot 08 |
| 7 | States (p.2) | Error: message + Retry; internet off; Retry works after reconnecting | PASS with note | Airplane mode → error → reconnect → Retry on the Android phone (P13, P16) and tablet (P16). On iOS simulators the network cannot be cut without the Mac's own network, so iOS reached the error via the fail-next-load switch (E2E); the connectivity check is the same Dart code |
| 8 | UI/UX (p.2) | Unread obvious without colour alone | PASS | Bold title + "New" label + border; semantics "New" |
| 9 | UI/UX (p.2) | Opens in place, marks read instantly, badge counts down at once | PASS | E2E badge 7→6 immediately; widget tests |
| 10 | UI/UX (p.2) | Failed save: unread again + snackbar Retry, no raw error | PASS | E2E all devices; no exception text reaches the UI (source check: no `toString`/messages of errors in presentation) |
| 11 | UI/UX (p.2) | Pull to refresh; skeletons; Unread filter → "You're all caught up" | PASS | E2E all devices; screenshots 06, 07 |
| 12 | Must have (p.3) | Repository + mock API from local JSON, 5 s delay; Dio mock adapter or fake class | PASS | Dio custom adapter → fake server (D-02); repository contract in domain |
| 13 | Must have (p.3) | All / Unread chips, unread count badge, pull to refresh | PASS | E2E; screenshots 02, 05, 07 |
| 14 | Must have (p.3) | Optimistic mark-as-read and Mark all read, both with rollback; double-tap protection | PASS | E2E (both rollbacks + Retry); controller tests for double taps (D-08, D-30) |
| 15 | Must have (p.3) | Expand in place, no detail screen; read state survives restart | PASS | Android force-stop restart (P13, P15, P16 screenshot 17); iPhone + both iPads relaunch (P17) |
| 16 | Bonus (p.3) | Category filter chips | PASS | E2E all devices; D-49 |
| 17 | Bonus (p.3) | Swipe read/unread with undo | PASS | E2E all devices (both directions + Undo); D-48 (approved), D-51 |
| 18 | Bonus (p.3) | Attachment chip when a notice has a link | PASS | E2E all devices (chip + "Link copied"); D-50 (approved); screen-reader fix K-14 |
| 19 | Data (p.3) | 12 notices EN + BN (category, time, read flag) | PASS | Seed test; starter n_001–n_005 verbatim (D-04) |
| 20 | Data (p.3) | No random errors; debug switch fails next load or save once | PASS | Server tests; E2E; switches are one-shot (empty-list toggle is separate, D-06/D-52) |
| 21 | Stack (p.3) | Latest stable Flutter, Dart 3 | PASS | 3.50.2 / Dart 3.14.2 = current stable in the official manifest, rechecked 2026-12-10 |
| 22 | Stack (p.3) | flutter_riverpod + riverpod_annotation codegen, go_router, dio, freezed | PASS | `pubspec.yaml`; generated files committed |
| 23 | Stack (p.3) | `features/<name>/{data,domain,presentation}`; screens never import data | PASS | `architecture_test.dart` |
| 24 | Stack (p.3) | easy_localization EN/BN; no hard-coded user text | PASS | Translation parity test; source scan finds no literal user text in widgets |
| 25 | Stack (p.3) | Colours and spacing from the theme; light and dark | PASS | Source scan: no raw colours or numeric spacing outside `lib/app/theme/`; dark verified on all platforms |
| 26 | Stack (p.3) | Mock data only, no real API keys | PASS | Base URL on the reserved `.invalid` domain; secret scan clean |
| 27 | Mock API (p.3) | `GET /notices` → `{server_time, notices}` | PASS | Server contract tests |
| 28 | Mock API (p.3) | `GET /notices?filter=unread` | PASS with note | Implemented and tested; the Unread chip filters client-side to avoid a 5 s reload per tap (D-16) |
| 29 | Mock API (p.3) | `POST /notices/{id}/read` → `{id, is_read: true}` | PASS | Server tests |
| 30 | Mock API (p.3) | `POST /notices/read-all` → `{updated: <count>}` | PASS | Server tests |
| 31 | Mock API (p.3) | "answers after about half a second" | PASS with note | Conflicts with the 5 s on p.2–p.3: loads 5 s, saves 0.5 s (D-03, approved) |
| 32 | Read state (p.4) | In-memory flags in the mock API; next GET reflects them; saved to local storage | PASS | Server + repository tests; restart checks on Android and iOS |
| 33 | Read state (p.4) | All data fictional | PASS | `.example` links, invented notices |
| 34 | Deliverables (p.3) | Git repo, ≥ 3 meaningful commits | PASS | 12+ commits on private `origin/main` |
| 35 | Deliverables (p.3) | `flutter analyze` clean, formatted | PASS | P17: no issues; 0 changed |
| 36 | Deliverables (p.3) | README: run, decisions, cuts, more time | PASS | Fresh clone followed it (P16) |
| 37 | Deliverables (p.3) | AI usage log: all prompts, one by one | **OPEN** | Prompts 1–23 verbatim. The owner's ChatGPT prompts for the instruction files are not yet supplied; the gap is disclosed |
| 38 | Deliverables (p.3) | Screenshots of every screen on one phone + 30 s recording | PASS | `docs/screenshots/` 01–18; `docs/recording/notice_101_demo.mp4` (30.0 s) |
| 39 | Scope (p.1) | "You must be able to know about every file and every design choice" | Owner | Decision log, README and tracker explain each choice; the owner should review them before an interview |

## Additions beyond the brief (not company requirements)

Adaptive tablet layout (PO-01), debug "Reload notices" item and armed indicator, extra mock call `POST /notices/{id}/unread` (approved), end-to-end device test.

## Not verified / limitations

| Item | Why | Mitigation |
|---|---|---|
| Offline (real network loss) on iOS | Simulators share the Mac's network | Verified on Android emulators and a physical Android phone (owner, Prompt 23); iOS error path verified via debug switch |
| VoiceOver by hand | No physical iOS device | Semantics covered by widget tests; TalkBack by hand on a physical Android phone reported PASS by the owner (Prompt 23) |
| iPad landscape on iOS | Headless simulators cannot rotate (K-09) | Landscape covered on the Android tablet and in widget tests |
| Real physical devices | One Android phone only (Samsung A54); no physical iPhone/iPad | iOS results are simulators |
| Release signing | Not configured (assessment scope) | Android release APK runs (debug key); iOS release compiles |

## Prompt 18 addendum

- Folder organization (D-55) and native splash + icon (D-56): moves and cleanups only; 109 host tests and the end-to-end test pass again on all 5 devices.
- **K-17 (found and fixed):** on Android 17 the release APK showed "Couldn't load notices" after a fresh install or cleared data, with the network on, because it lacked the `INTERNET` permission and so could not see the network. Pre-existing (same on the previous commit). Fixed by declaring the permission (D-57); verified with a fresh install, cleared-data launches and airplane mode.

## Prompt 19–20 addendum

- Combined status + category filters retested on the Android phone and tablet in English and Bangla: 34 of 34 checks pass (`docs/evidence/combined_filters/`).
- Splash verified on the Android tablet, iPad 11" and 13" (light + dark) and the Android phone in dark mode; Android launcher label now "Notice 101" (owner's change), verified on a fresh release build.
- Fixed: the unread badge's Bangla screen-reader label used Western digits (D-58); a misplaced doc comment from Prompt 18.
- Final run (Prompt 21, `0bbead1`): end-to-end PASS on 6 devices including a physical Samsung Galaxy A54 (Android 17); release build checked on the A54 (`docs/evidence/physical_device/`).
- **Owner's manual checks (Prompt 23, reported by the owner):** on the Samsung A54 release build — gestures by hand, TalkBack, real network loss (Wi-Fi + data off), larger font / display zoom in Bangla, visual check, rotation, attachment link copy — all PASS.
- **K-23 resolved:** category chips wrapping to a second row on narrow phones is intentional responsive behaviour, approved by the owner (D-59).
- **Open:** K-22 (compromised remote; security blocker — nothing pushed since).

## Result

All mandatory requirements, bonus features, technical rules and deliverables are implemented and verified, **except S-05 (AI usage log)**, which stays open until the owner's ChatGPT prompts are added or their absence is accepted as disclosed. Notes above are documented, owner-approved interpretations or test-environment limitations, not missing features.
