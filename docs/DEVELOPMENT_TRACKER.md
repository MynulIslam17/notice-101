# Development Tracker — Notice 101

A project-owner progress dashboard (not a company deliverable). It **references** IDs rather than repeating them:
requirements → `docs/REQUIREMENTS_TRACEABILITY.md` (M-/S-/O-/G-/PO-) · decisions → `docs/DECISION_LOG.md` (D-) · ambiguities → `docs/INITIAL_ANALYSIS.md` §9 (A-) · prompts → `AI_USAGE_LOG.md`.

Working rules: see `CLAUDE.md` §13.

Status keys. **Impl:** NOT STARTED · IN PROGRESS · DONE. **Test:** NOT TESTED · PASS · FAIL · RETEST NEEDED · BLOCKED · n/a.
**Mobile** = compact layout (< 600 dp, the wireframe layout). **Tablet** = layout at ≥ 600 dp (PO-01, D-19–D-21).

_Last updated: 2026-12-10 (Prompt 15: optional features O-01–O-03 verified, awaiting owner review before submission work)_

---

## 1. Current phase

**Phase 6: optional features O-01–O-03. DONE and verified** (105 automated tests; phone and tablet emulators; screenshots in `docs/evidence/bonus_features/`). Waiting for owner review before the submission phase.
Done and owner-approved: foundation (Phase 2), data layer (3), mobile UI (4), tablet layout (4b).
Remaining for submission: README completion (S-04), final phone screenshot set + 30 s recording (S-06, S-07), AI log completion (S-05), final verification checklist (§6).

## 2. Feature status

| Area | Req IDs | Impl (shared) | Mobile impl | Mobile test | Tablet impl | Tablet test | Notes |
|---|---|---|---|---|---|---|---|
| Requirements analysis, matrix, decisions | — | DONE | n/a | n/a | n/a | n/a | |
| AI usage log | S-05 | IN PROGRESS | n/a | n/a | n/a | n/a | Prompts 1–15 recorded verbatim. ChatGPT prompts for the instruction files still pending from the owner. |
| Permanent rules (tracker, adaptive) | — | DONE | n/a | n/a | n/a | n/a | CLAUDE.md §6, §13; MASTER §11 |
| FVM + project Flutter 3.50.2 | M-21 | DONE | n/a | n/a | n/a | n/a | PASS (§3). `.fvmrc` = 3.50.2. IDE setting open (K-03). |
| Git repo, `.gitignore`, remote, commits | S-01, D-17, D-23, D-26 | DONE | n/a | n/a | n/a | n/a | PASS. Private `origin/main`; history in §7. PDF never tracked. |
| Dependencies + codegen | M-22–M-26 | DONE | n/a | n/a | n/a | n/a | PASS (§3). No dependency added for O-01–O-03. |
| Feature-first structure, import rule | M-27, M-28, D-31 | DONE | n/a | n/a | n/a | n/a | PASS: `architecture_test.dart` (3) — includes the new files |
| Design system: theme, tokens, breakpoints, components | M-29, D-20, D-25, D-35, D-45 | DONE | DONE | PASS | DONE | PASS | Contrast table + guideline tests light/dark, phone + expanded layout |
| Theme mode (persisted) | M-29, D-12 | DONE | — | PASS | — | PASS | |
| Localization EN/BN | M-26, D-39 | DONE | — | PASS | — | PASS | Parity test covers the 13 new keys |
| Router (single route) | M-01, M-23 | DONE | — | PASS | — | PASS | Both layouts boot to the board in tests and on devices |
| Board screen + menu (language, theme, debug, armed indicator) | M-01, M-20, D-12, D-37, D-43 | DONE | DONE | PASS | DONE | PASS | |
| Mock data (12 notices) | M-19, M-32, D-50 | DONE | n/a | PASS | n/a | PASS | Starter n_001–n_005 unchanged (seed test); links added to n_006, n_009, n_011 (link test) |
| Mock API, persistence, debug switches, offline | M-02, M-04, M-05, M-17, M-18, M-20, M-31, D-48 | DONE | n/a | PASS | n/a | PASS | Server 15 + repository 15 tests; device checks §3. Adds `POST /notices/{id}/unread` (D-48). |
| Repository + controller state | M-02, M-14–M-16, D-08, D-13, D-22, D-30, D-33 | DONE | n/a | n/a | n/a | n/a | PASS: controller 20 tests. Shared by both layouts. |
| Loading / empty / error / caught-up views | M-03–M-06, M-12, D-36, D-41, D-42 | DONE | DONE | PASS | DONE | PASS | Offline + caught-up not repeated on the tablet (shared widgets) |
| Cards, unread distinction, in-place expansion | M-07, M-08, D-39, D-40, D-44, D-45 | DONE | DONE | PASS | DONE | PASS | |
| Optimistic read, rollback, snackbar Retry | M-09, M-10, M-14, D-38 | DONE | DONE | PASS | DONE | Tests only | Not repeated on a tablet device (shared code) — §5 |
| All/Unread chips + badge, Mark all read, double taps | M-13, M-15, M-16 | DONE | DONE | PASS | DONE | PASS (filter); Mark all: tests only | |
| Pull to refresh | M-11 | DONE | DONE | PASS | DONE | Tests only | §5 |
| Adaptive layout + state preservation | PO-01, D-20–D-22, D-46 | DONE | n/a | n/a | DONE | PASS | Full reload resets filters/open notices by design |
| **Category filter chips** | O-01, D-49 | DONE | DONE | PASS (widget + phone) | DONE | PASS (widget + tablet AVD) | Filter survives a resize (widget test) |
| **Swipe read/unread with Undo** | O-02, D-48, D-51 | DONE | DONE | PASS (widget + phone, incl. restart persistence) | DONE | PASS (widget + tablet AVD) | Swipe-save failure + Retry: widget test only. Screen-reader action: widget test only. |
| **Attachment chips** | O-03, D-50 | DONE | DONE | PASS (widget + phone) | DONE | PASS (tablet AVD) | Clipboard content checked in the widget test, not on the device |
| README | S-04 | IN PROGRESS | n/a | n/a | n/a | n/a | Run steps verified; decisions / cuts / more time still to write |
| Screenshots / 30 s recording | S-06, S-07 | IN PROGRESS | — | — | — | — | Review sets: `mobile_ui/` 01–30, `tablet_ui/` 01–22, `bonus_features/` 01–14. Final submission set + recording pending. |

## 3. Test results & evidence (actual runs only)

| Date | Check | Command / method | Result |
|---|---|---|---|
| 2026-12-09 | Global SDK | `flutter --version` | 3.47.9 / Dart 3.13.7 (unchanged) |
| 2026-12-09 | Latest stable | Official release manifest | 3.50.2 / Dart 3.14.2 (2026-12-04) |
| 2026-12-09 | FVM installed | `fvm --version` | 4.3.2 |
| 2026-12-09 | Translation JSON | Python parse + key flatten | Valid. en/bn 10 keys each, identical. |
| 2026-12-09 | Palette contrast | Python (WCAG formula) | `#0891B2`/white 3.68:1 · `#0F2530`/white 15.82:1 · `#E5484D`/white 3.91:1 · `#E6F6FA`/`#0F2530` 14.26:1 · `#0E7490`/white 5.36:1 |
| 2026-12-09 | Remote | `git ls-remote origin` → no refs; `git remote -v` | Remote repo is empty; `origin` configured |
| 2026-12-09 | Ignore rules | `git check-ignore -v` | Ignored: PDF, `build/`, `.dart_tool/`, `.idea/`, `*.iml`, `android/local.properties`. Patterns present for `.fvm/`, keystores, `key.properties`, `.env*`, `*.pem/p12/p8`, `.mobileprovision`. |
| 2026-12-09 | Commit contents (dry run) | `git add -n .` | 26 project files + 59 android/ios template files. No secrets, build output or the PDF. |
| 2026-12-09 | iOS iPad / orientation config | `project.pbxproj`, `Info.plist` | `TARGETED_DEVICE_FAMILY = "1,2"` (iPhone + iPad). iPad: all 4 orientations. iPhone: portrait + both landscapes. |
| 2026-12-09 | Project SDK | `fvm flutter --version`; SDK `git rev-parse HEAD`, `git describe --exact-match`, `git status`, `git fsck` | Flutter 3.50.2 / Dart 3.14.2; HEAD `7ba05ddf9b7a…` = official manifest hash; tag 3.50.2; clean; fsck OK. Global still 3.47.9. |
| 2026-12-09 | Dependencies | `fvm flutter pub add …`; `pub outdated` | flutter_riverpod 3.5.0, riverpod_annotation 4.0.8, go_router 18.2.0, dio 5.11.1, freezed_annotation 3.1.0, json_annotation 4.12.0, easy_localization 3.0.8, shared_preferences 2.5.6, connectivity_plus 7.3.2, intl 0.20.3, material_ui 1.13.0. Dev: build_runner 2.17.1, riverpod_generator 4.0.10, freezed 4.0.3, json_serializable 6.15.2, flutter_lints 6.0.0. All direct deps are at their latest versions. `cupertino_icons` removed (unused). |
| 2026-12-09 | Codegen | `fvm dart run build_runner build --delete-conflicting-outputs` | 3 `.g.dart` files generated (`sharedPreferencesProvider`, `themeModeControllerProvider`, `appRouterProvider`) |
| 2026-12-09 | Analyze (1st run) | `fvm flutter analyze` | 7 infos: `material.dart` deprecated → fixed by D-27 |
| 2026-12-09 | Analyze (after D-27/D-28) | `fvm flutter analyze` | **No issues found** |
| 2026-12-09 | Format | `fvm dart format --set-exit-if-changed .` | 0 changed, exit 0 |
| 2026-12-09 | Tests (1st run) | `fvm flutter test` | 3 pass / 1 fail (Bangla switch) + hit-test warnings → test tap targets fixed; real bug K-05 found |
| 2026-12-09 | Tests (after fixes) | `fvm flutter test` | **All 4 passed**; no warnings or errors in the output |
| 2026-12-09 | Android build (1st) | `fvm flutter run -d emulator-5554` (Pixel 10 Pro XL AVD) | FAILED: AGP 9.1.0 < required 9.1.1 (K-06) → D-29 |
| 2026-12-09 | Android build (after D-29) | same | Built and launched. Run log: 0 exceptions / overflow errors. |
| 2026-12-09 | Manual: EN light | Emulator (Pixel 10 Pro XL, Android, 1344×2992, font scale 1.0) | Heading "Notices", menu icon. Evidence: `docs/evidence/foundation/01_en_light.png` |
| 2026-12-09 | Manual: menu EN | same | Language/Theme sections, checks on English + System default (`02_menu_en.png`) |
| 2026-12-09 | Manual: switch to Bangla | same | Heading became "নোটিশ" immediately (K-05 fix confirmed on device), no clipping (`03_bn_light.png`, `04_menu_bn.png`) |
| 2026-12-09 | Manual: dark mode | same | Dark `#0F2530` surface, light text, check on ডার্ক (`05_bn_dark.png`, `06_menu_bn_dark.png`) |
| 2026-12-09 | Manual: restart persistence | `am force-stop` + relaunch | Bangla + dark retained (`07_after_restart.png`) |
| 2026-12-09 | Pre-commit checks | analyze / format / test | No issues / 0 changed / 4 of 4 passed |
| 2026-12-09 | Staging review | `git status`, `git check-ignore` | Caught build artifact `android/build/reports/…` → unstaged; `android/build/` added to `.gitignore`. 96 files committed, 0 PDFs. |
| 2026-12-09 | Commit 1 + push | `git commit`, `git push -u origin main`, `git ls-remote` | `fa293aa` "Set up project foundation on Flutter 3.50.2" on `origin/main` (PRIVATE) |
| 2026-12-09 | README run steps | `fvm install`, `fvm flutter pub get` (+ analyze/format/test/run above) | All work as written |
| 2026-12-09 | Data layer: codegen | `build_runner build` | 17 outputs; 10 generated files (`.g.dart`/`.freezed.dart`) |
| 2026-12-09 | Data layer: analyze (1st) | `flutter analyze` | 1 info (`<name>` in a test doc comment) → fixed → **No issues** |
| 2026-12-09 | Data layer: tests (1st) | `flutter test` | 51 pass / 1 fail: the "no automatic retry" assertion counted the setUp container's fetch (test bug; Riverpod retry config confirmed correct in generated code + riverpod source) → fixed |
| 2026-12-09 | Data layer: tests | `flutter test` | **52 of 52 passed**: seed 5, server contract 13, repository chain 14, controller 13, architecture 3, foundation 4 (unchanged, still passing) |
| 2026-12-09 | Mutation check | Temporarily re-enabled auto-retry; temporarily removed the storage write | Retry mutation → 1 controller test fails. Persistence mutation → 8 data tests fail. Code restored → 52 of 52 pass. |
| 2026-12-09 | Emulator boot with data layer | `fvm flutter run -d emulator-5554` + `adb logcat` | Builds and starts. 0 errors in the run log, no Flutter exceptions/FATAL in logcat (seed asset + connectivity_plus plugin load) |
| 2026-12-10 | UI: analyze / format | `fvm flutter analyze`; `dart format --set-exit-if-changed` | No issues / 0 changed |
| 2026-12-10 | UI: tests (1st run) | `fvm flutter test` | 64 pass / 3 fail: (a) test helper picked Material's own AnimatedDefaultTextStyle; (b) Bangla time expectation wrong — Flutter's bn locale is 24 h (`১৮:১৫`), app correct; (c) **real bug**: dark selected-chip label white on `#5CC8DE` (1.95:1) — selected chips use `secondaryLabelStyle`, now set. All fixed. |
| 2026-12-10 | UI: tests | `fvm flutter test` | **67 of 67 passed**: board screen 15 (states, expansion, rollback, filters, mark all, refresh, Bangla, K-07, a11y guidelines light + dark), foundation 3 (now on the real data chain; RETEST → PASS), data/controller/architecture 49 unchanged |
| 2026-12-10 | Contrast table (shipped colours) | Python WCAG formula | 24 of 24 pairs pass (text ≥ 4.5:1, icons/outlines ≥ 3:1), e.g. light `#0E7490`/white 5.36, light chip outline 3.14, dark `#5CC8DE`/card 7.09, dark snackbar Retry 4.83 |
| 2026-12-10 | Emulator walkthrough (Pixel 10 Pro XL AVD, Android, 1344×2992, 480 dpi) | `adb` taps + screencap, `pm clear` first | Skeleton during 5 s load (01); list (02); in-place open + badge 7→6 (03); optimistic state mid-save, Mark all disabled (04); fail-next-save → rollback + snackbar (05) → Retry → read (06); K-07 menu (14, 17) |
| 2026-12-10 | Emulator: restart persistence | `am force-stop` + launcher start; `run-as … FlutterSharedPreferences.xml` | Reads kept after restart (07); stored `notices.read_state` matches the screen |
| 2026-12-10 | Emulator: filters / mark all | taps | Unread filter (08); Mark all read → "You're all caught up", badge gone (09) |
| 2026-12-10 | Emulator: empty / offline / debug load | debug "Return empty list" + Reload; `cmd connectivity airplane-mode enable/disable`; debug "Fail next load" | Empty state (10); offline error (11) → reconnect + Retry → skeleton → list (12); dark error from fail-next-load (18) → Retry OK |
| 2026-12-10 | Emulator: pull to refresh | `input swipe` | Indicator shown, list kept (13) |
| 2026-12-10 | Emulator: EN/BN × light/dark, font scale 1.3 | menu + `settings put system font_scale 1.3` | Dark EN (15–17), Bangla dark/light (19–21), Bangla 130 % font with an open notice (22): no clipping; logcat: no Flutter exceptions or overflow |
| 2026-12-10 | Bugs found on the device | screenshots | Skeleton second line centred → fixed (left-aligned); grey press highlight → brand tint; "Reload notices" label misaligned → ListTile like the checked items. Retested on the device. |
| 2026-12-10 | P14: tests (1st run of new layout tests) | `fvm flutter test` | 3 failures, all test mistakes (heading is "Notices"; count appears in the summary and the chip badge). Fixed. |
| 2026-12-10 | P14: analyze / format / tests | `fvm flutter analyze`; `dart format --set-exit-if-changed`; `fvm flutter test` | No issues; 0 changed; **81 of 81 passed** (board 17, adaptive layout 11, time format 1, foundation 3, data/controller/architecture 49) |
| 2026-12-10 | P14: contrast recheck (faded reads, new colours) | Python WCAG formula | Read title/meta 6.03 light / 6.82 dark; chevron same; armed text 6.57 / 6.49. Faded 55 % icon was **2.00:1 light** → replaced by grey icon 4.87 / 5.51 (D-45). Side-panel summary 14.26 / 8.28. |
| 2026-12-10 | P14: empty state by commenting out the line (phone) | commented `_getNotices` line → build → install → launch → restored (identical to backup, 1 match) | Empty state shown (mobile 24); skeleton card shells (23) |
| 2026-12-10 | P14: mark-all rollback (phone) | debug Fail next save → Mark all read | Optimistic all-read + button disabled (27) → rollback to 7 unread + snackbar, armed dot cleared (28). First Retry attempt missed (snackbar had auto-hidden while screenshots were taken); repeated: Retry → all read (29); prefs show 12 × true |
| 2026-12-10 | P14: armed indicator (phone) | menu | Red dot on menu button + "Armed" line (25, 26) |
| 2026-12-10 | P14: live resize + rotation (phone, same pid) | `wm size 2100x2992` / `3000x2992` / reset; `user_rotation 1` | Compact → medium (700 dp) → expanded (1000 dp) → compact → phone landscape (expanded): Unread filter, open notice, count 6 kept throughout (tablet 01–05) |
| 2026-12-10 | P14: Pixel Tablet AVD (created, D-47) | rotation, menu, debug | Landscape expanded (09–10) → portrait medium, state kept, same pid (11); menu (12); dark (13); Bangla dark portrait/landscape (14–15); Bangla light (16); armed dot (17); skeleton (18); fail-next-load error (19) → Retry (20); empty (21); restored (22) |
| 2026-12-10 | P14: iPad simulators (portrait only, D-47) | `simctl install/launch/io screenshot`, `simctl ui appearance dark` | iPad 11" medium: header misaligned with the centred column → **fixed** (whole screen centred) + regression assertion → rechecked (06). iPad 13" expanded dark (07) |
| 2026-12-10 | P14: test-harness incidents | — | (a) Tablet: three extra notices opened during a menu tap after rotation; not reproduced by a repeated menu tap or 3 rotations (byte-identical screenshots). Explained in P15: real touch input from the emulator window on the host (K-11). (b) Phone: auto-rotate left the phone in landscape and stray taps hit the app and the quick settings (brightness / Wi-Fi tiles). Wi-Fi checked enabled, airplane off; app data cleared; portrait locked. |
| 2026-12-10 | P15: analyze / format | `fvm flutter analyze`; `dart format --set-exit-if-changed lib test` | No issues; 0 changed |
| 2026-12-10 | P15: tests (1st runs of new tests) | `fvm flutter test <file>` | Test mistakes only, all fixed: wrong failure class name; misplaced test insertion (after `main`); category counts (every exam notice is unread); 300 px drag below the 40 % threshold on a tablet-width card; taps on off-screen widgets (card/chip) |
| 2026-12-10 | P15: full suite | `fvm flutter test --reporter json` | **105 of 105 passed**: board screen 17, bonus features 10, adaptive layout 11, controller 20, server contract 15, repository chain 15, seed 5, link helper 4, time format 1, foundation 3, architecture 3, translations 1. All earlier tests unchanged and passing (regression). |
| 2026-12-10 | P15: phone (Pixel 10 Pro XL AVD) | `pm clear`, adb taps/swipes, screencap | Category chips one row (bonus 01); Classes (02); Classes + Unread (03); swipe read under Unread → leaves list, badge 7→6, Undo snackbar (04) → Undo restores (05); swipe background "Mark as unread" (06); swipe read notice → unread, badge 8 (07); attachment clip in meta lines; open notice → `exam-routine.pdf` chip, link hidden in text (08) → tap → "Link copied" (09); Bangla chips (10); force-stop restart keeps the swiped-unread notice (14; prefs `n_005: false`); logcat: no Flutter exceptions |
| 2026-12-10 | P15: tablet (Pixel Tablet AVD, landscape expanded) | adb + screencap | Side panel: chips wrap to 2 rows (11); Exams filter + swipe → "Marked as unread" + attachment chips (12, pointer overlay on); dark (13) |
| 2026-12-10 | P15: held-swipe check | adb `motionevent DOWN/MOVE…/UP` on phone | Did not toggle on release, although normal swipes did. Widget test with a slow drag + 500 ms hold before release PASSES, so the app handles it; the adb synthetic sequence is the likely cause (not confirmed). |
| 2026-12-10 | P15: external input found (K-11) | `getevent -lt` on the tablet for 25 s with no adb commands sent | Real touch movement on `/dev/input/event1` (the emulator window's touchscreen). Tablet state changed between two of my captures with no input from me → screenshots taken then were deleted; evidence kept only from controlled steps. |

## 4. Known issues, blockers & regression risks

| ID | Type | Issue | Status |
|---|---|---|---|
| K-03 | **Open — SDK configuration** | The IDE was seen building with the global Flutter 3.47.9 instead of the project's FVM 3.50.2 | **Owner action:** point the IDE's Flutter SDK path at `.fvm/flutter_sdk`. All results in §3 were produced with `fvm flutter` (3.50.2). |
| K-11 | **Open — test environment** | Emulator windows receive real touch input from the host (mouse/trackpad over the window), confirmed with `getevent` (P15). This explains the unreproduced tablet glitch in P14 (three notices opened during a menu tap) and the phone's changed state in P14. Not an app bug. | Mitigation: capture only controlled steps and re-check state before each capture; keep the mouse off the emulator windows during scripted checks. |
| K-09 | Info | No iOS Simulator GUI app: iPad simulators run headless and cannot rotate | iPad landscape covered by the Pixel Tablet AVD + widget tests at 1194×834 dp |
| K-10 | Info | Local AVD `Pixel_Tablet_Notice` created for testing | Owner may delete it: `avdmanager delete avd -n Pixel_Tablet_Notice` |
| K-12 | Note | adb `motionevent` held-swipe sequence did not toggle on the phone; normal swipes and a widget test with a held slow drag do | Treated as an adb artefact (not confirmed). Recheck by hand on a device if wanted. |
| K-08 | Note | Failure snackbars auto-hide after 6 s (D-38) | APPROVED by owner (Prompt 14) |
| R-04 | Note | Offline loads fail immediately (no 5 s skeleton) | APPROVED by owner (Prompt 14) |
| R-01 | Regression | Tablet layout touched shared widgets | Retested P14 + P15: all tests pass |
| R-06 | Regression | O-01–O-03 touched the repository contract, mock server, controller, card, feed, filter bar | Retested: 105 of 105 tests (all previous tests unchanged); phone + tablet device checks |
| — | Resolved | B-01 FVM clone (D-24) · K-01 small-text colour (D-25/D-35) · K-02 menu context · K-04 repo visibility (D-26) · K-05 Bangla heading (D-28) · K-06 AGP (D-29) · K-07 menu contrast · R-02 theme retest (P13/P14 contrast tables) · R-03 storage move · R-05 test helper | Closed |

## 5. Outstanding tests (not yet run, or covered by automated tests only)

| Item | Coverage now | Planned |
|---|---|---|
| Single-save rollback, pull to refresh, Mark all read on a tablet device | Widget tests (shared widgets); phone device | Optional manual check on the tablet AVD |
| Offline + caught-up states on a tablet device | Widget tests; phone device | Optional |
| Swipe-save failure → Retry on a device | Widget test | Optional manual check |
| Screen-reader swipe action (TalkBack / VoiceOver) | Widget test (custom semantics action present) | Manual TalkBack check before submission |
| Clipboard content after tapping the attachment chip on a device | Widget test | Optional |
| iPad landscape on a real iPad / Simulator GUI | Android tablet AVD + widget tests | Only if a Simulator GUI or device is available |
| Release build (`flutter build apk --release` / iOS archive) | Not run; debug builds only | Final checklist |
| Fresh clone build | Not run | Final checklist (§6) |

## 6. Final verification checklist (submission gate, CLAUDE.md §12)

- [ ] **Fresh clone test:** clone `origin/main` into an empty folder → `fvm install` → `fvm flutter pub get` → `fvm dart run build_runner build --delete-conflicting-outputs` (only if generated files are missing) → `fvm flutter analyze` → `fvm flutter test` → `fvm flutter run` on a phone emulator. Confirms the README steps, no reliance on local files, and that the PDF is not in the repo.
- [ ] `fvm flutter analyze` clean and `dart format --set-exit-if-changed .` unchanged on the final commit.
- [ ] All tests pass on the final commit.
- [ ] Brief p.2 manual checks on one phone: 5 s skeleton; empty state by commenting out the mock response; offline error + Retry after reconnecting; rollback + Retry; read state after restart.
- [ ] README: how to run, key decisions, what was cut, what I would do with more time, link to the AI usage log.
- [ ] AI usage log complete (owner's ChatGPT prompts added or their absence disclosed).
- [ ] Screenshots of every screen on one phone + 30-second recording.
- [ ] At least 3 meaningful commits (currently 10, §7); no PDF, secrets or build output tracked.
- [ ] Independent requirement-by-requirement audit against the original PDF.
- [ ] K-03 resolved or documented in the README.

## 7. Commit history (origin/main, private)

| Commit | Date | Message | Milestone |
|---|---|---|---|
| `fa293aa` | 2026-12-09 | Set up project foundation on Flutter 3.50.2 | Phase 2 (Prompts 10–11) |
| `c99bbe3` | 2026-12-09 | Add notices data layer, mock API and board controller | Phase 3 (Prompt 12) |
| `5a0f235` | 2026-12-09 | Document data layer milestone and project structure | Phase 3 docs |
| `4e0c3fc` | 2026-12-10 | Build mobile notice board UI on the board controller | Phase 4 (Prompt 13) |
| `9ba3f0a` | 2026-12-10 | Document mobile UI milestone with emulator evidence | Phase 4 docs |
| `97ea7ad` | 2026-12-10 | Add adaptive tablet layout and mobile UI refinements | Phase 4b (Prompt 14) |
| `0207737` | 2026-12-10 | Document tablet milestone with device evidence | Phase 4b docs |
| `7dff773` | 2026-12-10 | Add category chips, swipe read/unread with Undo, attachment chips | Phase 6 (Prompt 15) |
| `c29da75` | 2026-12-10 | Document optional features and clean up the tracker | Phase 6 docs |
| (next) | 2026-12-10 | Record Prompt 15 commit IDs in the tracker | docs |

## 8. Last relevant change & next steps

- **Prompt 15 (optional features):** category chips in the wireframe chip row (D-49); swipe to mark read/unread with Undo, new `POST /notices/{id}/unread` (D-48, D-51); attachment chips from links in notice text (D-50); 24 new tests (105 total); phone + tablet device checks; tracker cleanup, commit history, outstanding tests, final checklist with fresh clone test; external emulator input identified (K-11).
- **Prompt 14:** refinements + tablet layout (`97ea7ad`, `0207737`). **Prompt 13:** mobile UI (`4e0c3fc`, `9ba3f0a`). **Prompt 12:** data layer (`c99bbe3`, `5a0f235`).
- **Next:** owner review → submission phase (§6).
