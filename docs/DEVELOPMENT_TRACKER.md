# Development Tracker — Notice 101

A project-owner progress dashboard (not a company deliverable). It **references** IDs rather than repeating them:
requirements → `docs/REQUIREMENTS_TRACEABILITY.md` (M-/S-/O-/G-/PO-) · decisions → `docs/DECISION_LOG.md` (D-) · ambiguities → `docs/INITIAL_ANALYSIS.md` §9 (A-) · prompts → `AI_USAGE_LOG.md`.

Working rules: see `CLAUDE.md` §13.

Status keys. **Impl:** NOT STARTED · IN PROGRESS · DONE. **Test:** NOT TESTED · PASS · FAIL · RETEST NEEDED · BLOCKED · n/a.
**Mobile** = compact layout (< 600 dp, the wireframe layout). **Tablet** = layout at ≥ 600 dp (PO-01, D-19–D-21).

_Last updated: 2026-12-12 (Prompt 23: owner's manual checks on the Samsung A54 reported PASS; chip wrapping approved as intentional (D-59, K-23 resolved); docs only — no app changes, no tests repeated; blocker K-22 still open, nothing pushed)_

---

## 1. Current phase

**Final audit (CLAUDE.md §12): DONE** (`docs/FINAL_COMPLIANCE_REPORT.md`, 39 items, P17). Host tests now 109 (P18–P20); end-to-end test last run on all 5 devices in P18; Flutter 3.50.2 latest stable (checked P17).
**Prompt 18 (refinements): DONE, owner review pending.** Folders per D-55, splash + icon (D-56), Android release fix (D-57, K-17). 109 host tests; E2E PASS on all 5 devices again.
**Prompt 23: DONE (docs only).** Owner reports all 7 manual checks on the A54 PASS; chip wrapping approved (D-59). **Remaining:** K-22 (security + push), S-05 ChatGPT prompts, K-03 IDE setting, owner's go-ahead.
**Prompt 21 (final test run): DONE.** At `0bbead1`: format/analyze clean, 109/109 host; E2E PASS on Android phone + tablet emulators, iPhone 18 Pro, iPad 11" + 13" sims and the **physical Samsung Galaxy A54 (Android 17)**. Release APK on the A54: fresh install loads, splash light + dark, launcher "Notice 101", combined filters EN 9/9 + BN 8/8, offline → Retry, restart keeps state. R-09 closed. New: K-23 (chips wrap to 2 rows on ~384 dp phones).
**Prompt 20: DONE.** K-18 + K-19 fixed (`cae9196`), label committed (`fee071b`), launcher name + phone dark splash PASS on a fresh release build, evidence saved. **Full cross-platform E2E deferred to the end (owner); RETEST NEEDED after P19–P20 changes.**
**Prompt 19 (verification only, no code changes by Claude): DONE.** Combined status + category filters 34 of 34 checks PASS (phone + tablet, EN + BN); tablet splash PASS on Android tablet, iPad 11", iPad 13" (light + dark). Label: merged manifest PASS, launcher check pending (K-21).
**Open before submission:** S-05 AI log (owner's ChatGPT prompts); K-03 Android Studio SDK setting (owner); owner's go-ahead. Limitations listed in the report (iOS offline, manual screen reader, iPad landscape on iOS, no physical devices).


## 2. Feature status

| Area | Req IDs | Impl (shared) | Mobile impl | Mobile test | Tablet impl | Tablet test | Notes |
|---|---|---|---|---|---|---|---|
| Requirements analysis, matrix, decisions | — | DONE | n/a | n/a | n/a | n/a | |
| AI usage log | S-05 | IN PROGRESS | n/a | n/a | n/a | n/a | Prompts 1–23 recorded verbatim; README links it and discloses the gap. ChatGPT prompts for the instruction files still pending from the owner. |
| Permanent rules (tracker, adaptive) | — | DONE | n/a | n/a | n/a | n/a | CLAUDE.md §6, §13; MASTER §11 |
| FVM + project Flutter 3.50.2 | M-21 | DONE | n/a | n/a | n/a | n/a | PASS (§3, incl. fresh clone). IDE: project config fixed (D-54); Android Studio SDK path = owner setting (K-03). |
| Git repo, `.gitignore`, remote, commits | S-01, D-17, D-23, D-26 | DONE | n/a | n/a | n/a | n/a | PASS. Private `origin/main`; history in §7. PDF never tracked. |
| Dependencies + codegen | M-22–M-26 | DONE | n/a | n/a | n/a | n/a | PASS (§3). No dependency added for O-01–O-03. |
| Feature-first structure, import rule | M-27, M-28, D-31 | DONE | n/a | n/a | n/a | n/a | PASS: `architecture_test.dart` (5) — import rules + folder lists (D-55, P18) |
| Design system: theme, tokens, breakpoints, components | M-29, D-20, D-25, D-35, D-45 | DONE | DONE | PASS | DONE | PASS | Contrast table + guideline tests light/dark, phone + expanded layout |
| Theme mode (persisted) | M-29, D-12 | DONE | — | PASS | — | PASS | |
| Localization EN/BN | M-26, D-39 | DONE | — | PASS | — | PASS | Parity test covers the 13 new keys; P20: badge screen-reader label uses Bangla digits (K-19) — widget test + device |
| Router (single route) | M-01, M-23 | DONE | — | PASS | — | PASS | Both layouts boot to the board in tests and on devices |
| End-to-end device test (`integration_test/app_flow_test.dart`) | all M-, O- flows | DONE | PASS (Android phone AVD; **physical Samsung A54**, P21) | — | PASS (Android tablet AVD) | — | Also PASS on iPhone 18 Pro, iPad Pro 11" and 13" simulators. Last full run P21 at `0bbead1` (6 devices). Real `main()`, real 5 s delay, UI-driven. |
| Release builds | — | DONE | PASS (phone AVD; **physical A54, P21**: fresh install, first launch 631 ms, loads) | — | PASS (APK on tablet AVD, P16; manifest change covered by tablet E2E) | — | Android APK 53.1 MB (debug-key signed, versionName 1.0.0, P21 build at `0bbead1`); iOS `--no-codesign` 18.0 MB built (P18), not run (no signing) |
| Native splash + app icon | D-56 | DONE | DONE | PASS (Android phone: light splash + launcher icon P18; dark splash P20) | DONE | PASS (P19: Android tablet light + dark; iPad 11" + 13" light + dark) | iPhone sim splash light + dark PASS (P18). Splash follows the system appearance, not the in-app theme (K-20, by design) |
| Android launcher label "Notice 101" | D-56 (owner change, P19) | DONE (`fee071b`) | DONE | PASS (P20: fresh release APK `application-label:'Notice 101'`; launcher search shows "Notice 101") | DONE | Same APK (not separately installed on the tablet) | iOS shows "Notice 101" (iPad home screen, P19) |
| Board screen + menu (language, theme, debug, armed indicator) | M-01, M-20, D-12, D-37, D-43 | DONE | DONE | PASS | DONE | PASS | |
| Mock data (12 notices) | M-19, M-32, D-50 | DONE | n/a | PASS | n/a | PASS | Starter n_001–n_005 unchanged (seed test); links added to n_006, n_009, n_011 (link test) |
| Mock API, persistence, debug switches, offline | M-02, M-04, M-05, M-17, M-18, M-20, M-31, D-48 | DONE | n/a | PASS | n/a | PASS | Server 15 + repository 15 tests; device checks §3. Adds `POST /notices/{id}/unread` (D-48). |
| Repository + controller state | M-02, M-14–M-16, D-08, D-13, D-22, D-30, D-33 | DONE | n/a | n/a | n/a | n/a | PASS: controller 20 tests. Shared by both layouts. |
| Loading / empty / error / caught-up views | M-03–M-06, M-12, D-36, D-41, D-42 | DONE | DONE | PASS (P16 release build again) | DONE | PASS (P16: offline + caught up on the tablet) | |
| Cards, unread distinction, in-place expansion | M-07, M-08, D-39, D-40, D-44, D-45 | DONE | DONE | PASS | DONE | PASS | |
| Optimistic read, rollback, snackbar Retry | M-09, M-10, M-14, D-38 | DONE | DONE | PASS | DONE | PASS (P16 tablet AVD, release) | |
| All/Unread chips + badge, Mark all read, double taps | M-13, M-15, M-16 | DONE | DONE | PASS | DONE | PASS (P16 tablet: Mark all read, caught up) | |
| Pull to refresh | M-11 | DONE | DONE | PASS | DONE | PASS (P16 tablet) | |
| Adaptive layout + state preservation | PO-01, D-20–D-22, D-46 | DONE | n/a | n/a | DONE | PASS | Full reload resets filters/open notices by design |
| **Category filter chips** | O-01, D-49 | DONE | DONE | PASS (widget + phone; P19 combined with All/Unread, EN 9/9 + BN 8/8) | DONE | PASS (widget + tablet AVD; P19 combined, EN 9/9 + BN 8/8) | Filter survives a resize (widget test). P19 run on the release build of `21952af` code Wraps to 2 rows on ~384 dp phones — intentional (D-59, owner-approved P23). |
| **Swipe read/unread with Undo** | O-02, D-48, D-51 | DONE | DONE | PASS (widget + phone, restart, slow held swipe P16) | DONE | PASS (P16 tablet: swipe-save failure + Retry, Undo) | Screen-reader action: widget test only (§5) |
| **Attachment chips** | O-03, D-50 | DONE | DONE | PASS (widget + phone; device clipboard showed the URL, P16) | DONE | PASS (tablet AVD) | Screen-reader fix K-14 (P16) |
| README | S-04 | DONE (P16) | n/a | n/a | n/a | n/a | All sections; run steps verified by fresh clone; links checked. Owner review pending. |
| Screenshots / 30 s recording | S-06, S-07 | DONE (P16) | — | PASS (reviewed frame by frame) | — | n/a | Final: `docs/screenshots/` 01–18 + `docs/recording/notice_101_demo.mp4` (D-53). Review sets stay in `docs/evidence/`. |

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
| 2026-12-10 | P16: SDK config (K-03) | inspected `.idea/libraries/Dart_SDK.xml`, Android Studio `other.xml` | Project Dart SDK library pointed at the global `/Users/…/develop/flutter` → changed to `$PROJECT_DIR$/.fvm/flutter_sdk` (all 11 library roots exist there; backup kept). Added `.vscode/settings.json` in FVM's own format (`fvm install` leaves it unchanged). Android Studio's Flutter SDK path is an IDE-level setting → owner action. |
| 2026-12-10 | P16: slow swipe (K-12) | phone: `input swipe` over 2.5 s; `motionevent` DOWN + 7 MOVEs 100 ms apart + 600 ms hold + UP | Both toggled the notice (prefs `n_005` false → true). The P15 failure came from MOVE events sent too fast, not from the app. **Resolved.** |
| 2026-12-10 | P16: release build Android | `fvm flutter build apk --release`; install on phone + tablet AVD | Built (53.0 MB); installs and runs on both; cold start 1.85 s (`am start -W`) |
| 2026-12-10 | P16: release build iOS | `fvm flutter build ios --release --no-codesign` | Built `Runner.app` (17.9 MB), Xcode build 54.5 s. Not installed (needs signing). |
| 2026-12-10 | P16: final phone screenshots (release) | adb + screencap, `pm clear` first | 01–18 in `docs/screenshots/`, each opened and checked. Retaken: 01 (first capture was the launch splash), 10 (Retry tap missed), 11 (taken over the error view), 12–14 (a transient system green edge frame appeared; gone on retake), 18 (after the D-52 label fix). |
| 2026-12-10 | P16: device bug — empty switch label | menu screenshot | "Return empty list" said "next request" but stays on (by design D-06) → new line (D-52) + widget test. **Fixed.** |
| 2026-12-10 | P16: device bug — attachment chip a11y (K-14) | `uiautomator dump` | Chip merged into the card node, no own action (`excludeSemantics` dropped the chip's tap) → `container: true` + `onTap`. New semantics test; **mutation check: fails without the fix**. Device dump after fix: chip is its own clickable node. |
| 2026-12-10 | P16: analyze / format / tests | `fvm flutter analyze`; `dart format --set-exit-if-changed`; `fvm flutter test` | No issues (one deprecation info in the new test, `containsSemantics` → `isSemantics`, fixed); 0 changed; **107 of 107 passed** (+2: empty-switch label, chip semantics) |
| 2026-12-10 | P16: TalkBack (phone AVD) | enabled TalkBack via settings; adb taps; Alt+arrow keyboard navigation | **Inconclusive:** adb taps bypass TalkBack; keyboard navigation moved through header and chips, then stalled (a TalkBack notification dialog and host pointer hover interfered, K-11). TalkBack turned off. Owner manual check requested (§5). |
| 2026-12-10 | P16: device clipboard | tap attachment chip (phone) | Android's clipboard preview showed `https://school.example/files/chapter-3-practice.pdf` + "Link copied" |
| 2026-12-10 | P16: tablet (Pixel Tablet AVD, landscape, release) | adb, targets found via `uiautomator dump` | Fail next save → open notice → rollback + snackbar → Retry → read 7→6 (final_checks tablet 01–02); swipe with fail next save → rollback → Retry 6→5 (03–04); pull to refresh (05); Mark all read → "Nothing unread" (06); Unread → caught up (07; first capture tapped General because the chips had moved, retaken); airplane mode → error → reconnect → Retry → list (08–09); swipe → "Marked as unread" → Undo (10–11); Bangla (12) |
| 2026-12-10 | P16: 30 s recording | `screenrecord --size 672x1496 --time-limit 30` (release, phone) | 30.0 s, 2.8 MB. Frames every 2 s + every 0.375 s around Undo checked: skeleton, open in place, rollback + Retry, Unread, swipe + Undo (notice returns at 21.25 s), Mark all read, caught up, pull to refresh. First attempt fell back to 720×1280 (distorted) → redone. |
| 2026-12-10 | P16: fresh clone | `git clone` origin → `fvm install` → `fvm flutter pub get` → analyze → format → test → `build apk --debug` → install → launch | HEAD `01a376c`; 0 PDFs tracked; 11 generated files present (no build_runner needed); analyze no issues; 0 formatted; **107 of 107 passed**; app launched → skeleton → list; no app errors in logcat. `fvm install` rewrote `.vscode/settings.json` → file changed to FVM's format so clones stay clean. |
| 2026-12-10 | P16: observation | screenshots | Header actions appear as the body starts its 250 ms cross-fade from skeleton to list (one frame in the recording, one capture); by design (`AnimatedSwitcher`), not a bug. |
| 2026-12-10 | P17: reread brief | all 4 pages: text + wireframe images | Audit of 39 items → `docs/FINAL_COMPLIANCE_REPORT.md` |
| 2026-12-10 | P17: latest stable | official release manifest (`releases_macos.json`) | Stable = 3.50.2 / Dart 3.14.2 (2026-12-04): project is current |
| 2026-12-10 | P17: source audit | grep: routes, navigation, literal UI text, raw colours/spacing outside theme, error text in UI, secrets, API response shapes | One route `/`; no pushes/dialogs; no literal user text; no raw colours/spacing outside `lib/app/theme/` (2 grep hits were `appColors.` false positives); no raw errors shown; no secrets; shapes match p.3 |
| 2026-12-10 | P17: end-to-end test written | `integration_test/app_flow_test.dart` (+ `integration_test` SDK dev dependency) | 1st runs: test mistakes only — lazy list had recycled scrolled-away cards (added a scroll-into-view helper); a snackbar was tapped while sliding in (wait for it); `scrollUntilVisible(finder.first)` throws when nothing matches (pass the finder) |
| 2026-12-10 | P17: E2E Android phone | `fvm flutter test integration_test -d emulator-5554` | **PASS** (1:10) |
| 2026-12-10 | P17: E2E Android tablet | `-d emulator-5556` (landscape, expanded) | **PASS** (1:11) |
| 2026-12-10 | P17: E2E iPhone 18 Pro sim | `-d AB73909F… --no-uninstall` | **PASS** (1:06) |
| 2026-12-10 | P17: E2E iPad Pro 11" sim | `-d B8A71109… --no-uninstall` (portrait, medium) | **PASS** (1:06) |
| 2026-12-10 | P17: E2E iPad Pro 13" sim | `-d 039198E9… --no-uninstall` (portrait, expanded) | **PASS** (1:07) |
| 2026-12-10 | P17: iOS persistence | after E2E, `fvm flutter run` (update install keeps data), screenshots | iPhone, iPad 11", iPad 13": skeleton on launch, then Bangla + dark + 12 of 12 read kept (`final_checks/iphone_*`, `ipad11_*`, `ipad13_*`) |
| 2026-12-10 | P17: iOS observations | — | (a) A debug simulator build launched by `simctl` (without the Flutter tool) shows a white screen on this iOS runtime, also on a clean iPhone 17 sim → environment, not the app; used `flutter run` instead. (b) First relaunch came back light: the test process was killed ~0.6 s after tapping Dark, before the write finished. Test now waits and asserts `theme_mode=dark` and `locale` in the platform store → dark kept on relaunch. Not an app bug. |
| 2026-12-10 | P17: host checks | format / analyze / test | 62 files 0 changed; no issues; 107 of 107 |
| 2026-12-10 | P18: restructure checks | format / analyze / test after the moves + cleanups | 65 files 0 changed; no issues; **109 of 109** (2 new folder tests; adding a stray file makes them fail) |
| 2026-12-10 | P18: generated files | `build_runner build -d` | Only the moved `.g.dart` files (router → `app_router.g.dart`, debug controls); no content diff otherwise |
| 2026-12-10 | P18: splash + icon generated | `flutter_launcher_icons`, `flutter_native_splash:create` | Native diffs reviewed; `Info.plist` reformat + `UIStatusBarHidden` and the pbxproj symbol setting reverted (D-56) |
| 2026-12-10 | P18: **K-17 found** | release APK on phone AVD, 3 cold starts after reinstall, then `pm clear` launches | "Couldn't load notices" with Wi-Fi + mobile connected. Temporary logging (removed): `OfflineFailure`; `connectivity_plus` = `none` for 10 s; system `nPerm=NONE`; APK lacked `INTERNET`. Build of `ccd4a83` → same → pre-existing |
| 2026-12-10 | P18: K-17 fix verified | `INTERNET` in main manifest; release APK | Uninstall + fresh install: loads; 4 cleared-data launches: all load (some still in the 5 s skeleton at 3 s, all loaded at 7 s); airplane mode → error; airplane off + Retry → loads |
| 2026-12-10 | P18: splash + icon on devices | release APK on phone AVD; iPhone 18 Pro sim | Android 12+ splash (brand circle on light surface) seen on first launch; launcher icon in dock + app search; iPhone launch screen light + dark. Warm starts show no splash (no delay) |
| 2026-12-10 | P18: E2E regression | `fvm flutter test integration_test` | Android phone **PASS** (1:16 before the manifest change, 1:27 after); Android tablet **PASS** (1:26); iPhone **PASS** (1:05); iPad 11" **PASS** (1:06); iPad 13" **PASS** (1:07) — iOS relaunch screenshots refreshed in `final_checks/` |
| 2026-12-12 | P23: owner's manual checks (reported by the owner, not observed by Claude) | Samsung Galaxy A54, release build installed in P21 | Owner reports **all PASS**: (1) swipe read/unread + Undo, pull to refresh, rapid chip taps by hand; (2) TalkBack through chips, cards, attachment chip, swipe action, Bangla count; (3) real network loss (Wi-Fi + mobile data off), refresh + Retry; (4) larger font / display zoom in Bangla; (5) visual check: Bangla text, times, dark mode, home-screen icon; (6) rotation keeps open notice + filter; (7) attachment link copy + paste |
| 2026-12-12 | P23: K-23 decision | owner review on the A54 | Chip wrapping accepted as intentional responsive behaviour → D-59; README feature line + D-49 updated. No app change |
| 2026-12-12 | P21: build-input check (after K-22) | repo Gradle files, `~/.gradle` init scripts, pub + Gradle caches changed since 09:00, malware processes | Clean: no exec tasks, no init scripts; only CMake fingerprints of `jni` (build output); no `node -i/-e` processes or connections to 95.135.181.103 |
| 2026-12-12 | P21: host | format / analyze / test at `0bbead1` | 65 files 0 changed; no issues; **109/109** |
| 2026-12-12 | P21: E2E, 6 devices | `fvm flutter test integration_test -d …` (iOS `--no-uninstall`) | Android phone AVD **PASS** (1:15); iPhone 18 Pro **PASS** (1:06); iPad 11" **PASS** (1:06); iPad 13" **PASS** (1:06); Android tablet AVD **PASS** (1:26); **Samsung Galaxy A54 SM-A546E, Android 17, physical: PASS (1:11)**. Owner's two `flutter run` sessions on the A54 stopped first (owner approval) |
| 2026-12-12 | P21: A54 release build | `build apk --release` at `0bbead1` (label "Notice 101", sha256 32fae1d3…); fresh install (first-install = last-update 10:15:54) | First launch: splash (One UI masks the icon to its squircle), skeleton, list loaded, `am start -W` 631 ms — K-17 fix holds on real hardware |
| 2026-12-12 | P21: A54 combined filters | same adb script as P19 | EN **9/9 PASS**, BN **8/8 PASS**; badge screen-reader label `৫টি অপঠিত` (K-19 fix on device) |
| 2026-12-12 | P21: A54 restart / offline / recovery | force-stop + relaunch; `cmd connectivity airplane-mode enable`; cold start; disable; Retry | Restart keeps Bangla + 5 unread; offline cold start → "নোটিশ লোড করা যায়নি" + Retry; network back → Retry loads (`physical_device/a54_offline_error_bn.png`) |
| 2026-12-12 | P21: A54 dark splash + launcher | `cmd uimode night yes` → cold start (raw frame loop) → `night no`; One UI app drawer text | Icon on `#0F2530`, then dark skeleton; app drawer label "Notice 101" (text only; no home-screen screenshots kept for privacy) |
| 2026-12-12 | P21: A54 settings restored | recorded before: airplane 0, night no | After: airplane 0, night no; app data cleared (`pm clear`) for the owner's manual checks |
| 2026-12-12 | P21: K-23 found | A54 screenshots (1080 px @ 450 dpi ≈ 384 dp) | Filter `Wrap`: General (EN) / সাধারণ (BN) drops to a 2nd row. Emulator phone (wider) fits 1 row. Works; layout differs from D-49's "same chip row" on narrow phones |
| 2026-12-12 | P20: K-18 + K-19 fix | `notice_filter_bar.dart`: doc comment back on `UnreadCountBadge`; label built from the same `formatDecimal` as the visible count | Analyze + format clean; Bangla widget test extended (semantics: "7 unread" in EN, "৭টি অপঠিত" in BN, no Western digit); **mutation check:** old `'$count'` → test fails; restored → passes |
| 2026-12-12 | P20: host suite | `fvm flutter test` | **109 of 109 PASS** (count unchanged: an existing test was extended). First attempts waited on the Flutter lock held by the owner's terminal `flutter run`; the owner stopped it |
| 2026-12-12 | P20: fresh release build | `fvm flutter build apk --release` (HEAD code + label); `aapt2 dump badging`; uninstall + install on phone AVD | 53.1 MB; `application-label:'Notice 101'`; `INTERNET` present |
| 2026-12-12 | P20: launcher name | app drawer search on phone AVD; uiautomator text | "Notice 101" under the icon (`final_checks/android_launcher_name.png`) |
| 2026-12-12 | P20: phone dark splash | `cmd uimode night yes`; first launch after install; on-device raw `screencap` loop | Brand circle on `#0F2530`, then dark skeleton (`final_checks/android_splash_dark.png`); splash ends at the first frame |
| 2026-12-12 | P20: badge label on device | release APK; uiautomator text | EN `Unread / 7 unread`; BN `অপঠিত / ৭টি অপঠিত` |
| 2026-12-12 | P20: evidence saved | P19 screenshots → repo | `docs/evidence/combined_filters/` (34: phone + tablet, EN + BN steps); `final_checks/`: tablet + iPad splashes, iPad home icon (full resolution) |
| 2026-12-12 | P19: evidence review first | tracker §3, `docs/evidence/bonus_features`, controller + E2E tests | Already covered: controller test (Unread + category), phone EN Classes + Unread (P15). Not covered: combined filters in Bangla, combined filters on the tablet, any combined check after the P18 filter-bar change; tablet splash |
| 2026-12-12 | P19: label | owner's diff (one line, `notice_101` → `Notice 101`); `./gradlew :app:processReleaseMainManifest` | Merged release manifest: `android:label="Notice 101"`; `INTERNET` + `ACCESS_NETWORK_STATE` still present. Full APK build not run: the owner's `flutter run` held the Flutter lock (my build waited 11 min, stopped) |
| 2026-12-12 | P19: combined filters, phone | release APK (same Dart code as `21952af`), `pm clear`, adb-driven script asserting visible titles, badge and caught-up view | EN **9/9 PASS**: Unread + Exams (4), + Classes (2), + General (1); open n_011 → read, badge 7→6, stays visible; clear category → 6 unread, n_011 gone; Unread + General → caught up; All + General (4); clear. BN **8/8 PASS**: অপঠিত + পরীক্ষা (4), + ক্লাস (2); open n_007 → badge ৬→৫, stays visible; re-select → n_007 gone; অপঠিত + সাধারণ → "সব নোটিশ পড়া হয়ে গেছে"; সব + সাধারণ (4). Badge digits Bangla on screen |
| 2026-12-12 | P19: combined filters, tablet | same script, Pixel Tablet AVD landscape (side panel) | EN **9/9 PASS**, BN **8/8 PASS**; screenshots of BN Unread + Exams and the BN caught-up view checked by eye (K-11 interference ruled out) |
| 2026-12-12 | P19: splash, Android tablet | release APK; on-device `screencap` loop (raw) before `am start` | Light: brand circle on `#F5F8FA`, then skeleton. Dark (`cmd uimode night yes`): circle on `#0F2530`, then dark skeleton. Splash ends at the first frame |
| 2026-12-12 | P19: splash, iPad 11" + 13" | `simctl launch` + screenshots, appearance light / dark | Both iPads, light + dark: brand tile centred, full screen. One iPad 13" frame showed a grey band and one iPad 11" frame looked dimmed: both were launch-transition / cross-fade frames (burst of 5 frames × 2 runs: settled frames clean). iPad home screen shows the icon labelled "Notice 101" |
| 2026-12-10 | P18: iOS release build | `fvm flutter build ios --release --no-codesign` | Built (18.0 MB) with the new icon + launch assets |


## 4. Known issues, blockers & regression risks

| ID | Type | Issue | Status |
|---|---|---|---|
| K-03 | **Open — owner action (SDK configuration)** | Android Studio was building with the global Flutter 3.47.9 | Project files fixed (D-54): Dart SDK library → `.fvm/flutter_sdk`; VS Code setting tracked. **Owner:** Android Studio → Settings → Languages & Frameworks → Flutter → SDK path = `<project>/.fvm/flutter_sdk`, then confirm it shows 3.50.2. All results here used `fvm flutter` (3.50.2). |
| K-11 | Open — test environment | Emulator windows receive real host pointer input (`getevent`, P15); also hover highlights and dialogs during the TalkBack attempt (P16) | Mitigation: capture only controlled steps, check each capture. Not an app bug. |
| K-14 | Bug (a11y) | Attachment chip unreachable for screen readers (merged into the card) | **FIXED** (P16, `01a376c`); test + mutation check + device dump |
| K-15 | Bug (copy) | "Return empty list" armed line said "next request" | **FIXED** (D-52, `01a376c`); test + screenshot 18 |
| K-12 | Note | Held adb swipe did not toggle (P15) | **RESOLVED** (P16): slow and held swipes toggle; the earlier MOVEs were too fast |
| K-09 | Info | iPad simulators headless, no rotation | iPad landscape covered by the Pixel Tablet AVD + widget tests |
| K-10 | Info | Local AVD `Pixel_Tablet_Notice` created | Owner may delete: `avdmanager delete avd -n Pixel_Tablet_Notice` |
| K-16 | Info | Physical Samsung Galaxy A54 (`RRCW804KEGB`, Android 17) | **Used in P21 with owner approval** (E2E + release checks; settings restored). Earlier results are emulators only |
| K-08, R-04 | Notes | 6 s snackbars; immediate offline error | APPROVED (Prompt 14) |
| K-22 | **BLOCKER — security** | `origin/main` was rewritten: `21952af` replaced by `6c276a1` (same message, parent and author time; unsigned) adding an auto-run VS Code task (`.vscode/tasks.json` → `node .vscode/ini`), a Gradle `startApi` task (`node service` before every Android build), obfuscated payloads (`.vscode/ini`, `android/service`), and removing `.env` from `.gitignore`. Same infection found in the owner's other local project `elite_trading`; 3 `node` processes from it held HTTPS connections to 95.135.181.103 (stopped with owner approval, P20). Local `notice_101` tree, hooks and history are clean; nothing pulled or run from `6c276a1` | **Open — owner:** secure the machine + GitHub account, then decide how to restore `origin/main` (force-push the clean local `main` needs approval). P20 commits are local only, not pushed |
| K-23 | Design note (owner decision) | On ~384 dp phones (Samsung A54) the five chips wrap to two rows in EN and BN; D-49 describes one row (wireframe 1). Pre-existing since P15; functional, touch targets fine | **RESOLVED (P23):** accepted by the owner as intentional responsive behaviour (D-59); no layout change |
| K-18 | Code quality (P18 slip) | `notice_filter_bar.dart`: `BoardFilterBar` was inserted between `UnreadCountBadge`'s doc comment and its class | **FIXED** (P20, `cae9196`); comment only |
| K-19 | Localization (a11y, pre-existing since `4e0c3fc`) | Unread badge's screen-reader label uses `'$count'` → Bangla label "6টি অপঠিত" (Western digit) while the visible badge shows "৬" | **FIXED** (P20, `cae9196`, D-58); widget test + mutation check + device |
| K-20 | Note (splash) | Native splash follows the system appearance; it cannot read the in-app theme. In-app Dark on a light-mode device → light splash, then dark app | Inherent to native splash; informational |
| K-21 | Verification pending | Launcher label "Notice 101" on a device needs a new APK; was blocked by the Flutter lock | **RESOLVED** (P20): fresh release APK, launcher shows "Notice 101" |
| K-17 | Bug (Android release) | Release APK could not see the network after a fresh install / cleared data on Android 17 → error screen with the network on (pre-existing; found P18) | **FIXED** (D-57, P18); verified on the phone AVD. Earlier P16 release checks passed, likely because of the emulator's install history; not investigated further |
| R-09 | Regression | P19–P20: label (manifest) and the badge label | Host 109/109; device checks on the phone (label, splash, badge label). **DONE (P21):** E2E PASS on 6 devices incl. the physical A54 |
| R-08 | Regression | P18 moved files and changed the manifest | Retested: 109 host; E2E on 5 devices; release APK on phone |
| R-07 | Regression | P16 fixes touched the menu, chip and translations | Retested: 107 of 107; phone + tablet on the rebuilt release APK; fresh clone |
| — | Resolved | B-01, K-01, K-02, K-04–K-07, R-01–R-03, R-05, R-06 | Closed (see git history of this file for details) |


## 5. Outstanding tests / limitations

| Item | Coverage now | Status |
|---|---|---|
| Real network loss on iOS | Android emulators (airplane mode); physical A54 (airplane mode P21; Wi-Fi + data off by the owner P23); iOS error path via debug switch (E2E) | iOS: not possible on simulators; still unverified on a real iPhone |
| Screen reader by hand (TalkBack / VoiceOver) | Widget tests; **TalkBack by hand on the A54 — owner reported PASS (P23)** | VoiceOver by hand not done (no physical iOS device) |
| iPad landscape on iOS | Android tablet landscape (E2E + manual); widget tests | Not possible (K-09) |
| Physical devices | Samsung Galaxy A54 (Android 17): E2E + release checks (P21) | No physical iPhone/iPad (iOS results are simulators) |


## 6. Final verification checklist (submission gate, CLAUDE.md §12)

- [x] Fresh clone test (P16, `01a376c`).
- [x] `flutter analyze` clean, `dart format` unchanged (P18).
- [x] All tests pass: 109 host + end-to-end on 6 devices incl. a physical phone (P21, `0bbead1`).
- [x] Brief p.2 manual checks on one phone (P13–P16) + E2E on Android, iPhone, iPad.
- [x] Release builds (P16; Android fresh-install fix and iOS rebuild P18).
- [x] README complete (P16; testing section P17).
- [ ] AI usage log complete: **owner's ChatGPT prompts pending** (gap disclosed).
- [x] Screenshots (18) + 30 s recording (P16).
- [x] ≥ 3 meaningful commits; no PDF/secrets/build output tracked.
- [ ] K-03 Android Studio SDK path (owner, IDE setting).
- [x] Independent requirement-by-requirement audit against the original PDF (P17, `docs/FINAL_COMPLIANCE_REPORT.md`).
- [ ] Owner's final review and go-ahead.
- [x] Owner's label change committed (`fee071b`); launcher label checked on a device (P20).
- [x] K-18 / K-19 fixed (`cae9196`).
- [x] Final cross-platform E2E run (P21).
- [ ] K-22 security blocker resolved (account/machine secured; `origin/main` restored).
- [x] Owner's manual checks on the physical phone (owner reported all PASS, P23).
- [x] K-23 decided: chip wrapping intentional (D-59, P23).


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
| `74b0a97` | 2026-12-10 | Record Prompt 15 commit IDs in the tracker | docs |
| `01a376c` | 2026-12-10 | Fix attachment chip for screen readers and empty-switch label | Phase 7 (Prompt 16) |
| `8671cc8` | 2026-12-10 | Finalize README, screenshots, recording and verification records | Phase 7 docs |
| `87b84a6` | 2026-12-10 | Add end-to-end device test for the core flows | Prompt 17 |
| `ccd4a83` | 2026-12-10 | Record final audit and multi-platform results | Prompt 17 docs |
| `d026937` | 2026-12-10 | Reorganize folders and remove duplicated board wiring | Prompt 18 |
| `905859d` | 2026-12-10 | Add native splash and app icon; fix Android release network access | Prompt 18 |
| `21952af` | 2026-12-10 | Document Prompt 18 refinements and regression results | Prompt 18 docs |
| `fee071b` | 2026-12-12 | Rename Android launcher label to Notice 101 (owner's change) | Prompt 19–20 |
| `cae9196` | 2026-12-12 | Localize unread badge screen-reader digits and fix its doc comment | Prompt 20 |
| `f5c9774` | 2026-12-12 | Record Prompt 19-20 checks, evidence and commit IDs | Prompt 20 docs |
| `0bbead1` | 2026-12-12 | Record compromised remote as a blocker | Prompt 20 (K-22) |
| `e29ba67` | 2026-12-12 | Record final test run on six devices | Prompt 21 (local only until K-22) |
| (this docs commit) | 2026-12-12 | Record owner's manual checks and chip-wrap approval | Prompt 23; local only until K-22 is resolved |


## 8. Last relevant change & next steps

- **Prompt 20:** K-18 + K-19 fixed (`cae9196`), label committed (`fee071b`), launcher name + phone dark splash verified, evidence saved, stale doc references corrected.
- **Prompt 23:** owner's manual checks reported PASS; chip wrapping approved (D-59); docs updated, no app change.
- **Prompt 21:** final test run PASS on 6 devices incl. physical A54; release checks on the A54; K-23 found (owner decision).
- **BLOCKER K-22:** remote compromised; nothing pushed since. Owner secures account/machine and approves how to restore `origin/main` before any push.
- **Next:** owner secures machine/account and approves restoring `origin/main` (K-22) → push the local commits → owner supplies ChatGPT prompts (S-05) and sets K-03 → owner's final go-ahead → submission (owner only).
- **Prompt 19 (verification):** label verified in the merged manifest; combined filters PASS on phone + tablet in EN + BN; tablet splash PASS (Android tablet, iPad 11"/13", light + dark). No code changed by Claude. Open: K-18, K-19 (await approval), K-21 (launcher check), owner's label change uncommitted.
- **Prompt 18 (refinements):** folders per D-55 + cleanups; splash + icon (D-56); K-17 Android release fix (D-57); 109 host tests + E2E on 5 devices PASS. Owner review pending.
- **Prompt 17 (final audit):** brief reread; 39-item audit (`docs/FINAL_COMPLIANCE_REPORT.md`); end-to-end test on Android phone/tablet, iPhone, iPad 11"/13" (all PASS); iOS persistence verified; README testing section.
- **Prompt 16:** final verification (`01a376c`, `8671cc8`). **Prompt 15:** optional features. **Prompt 14:** tablet. **Prompt 13:** mobile UI. **Prompt 12:** data layer.
