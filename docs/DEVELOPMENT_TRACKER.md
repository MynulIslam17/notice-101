# Development Tracker — Notice 101

A project-owner progress dashboard (not a company deliverable). It **references** IDs rather than repeating them:
requirements → `docs/REQUIREMENTS_TRACEABILITY.md` (M-/S-/O-/G-/PO-) · decisions → `docs/DECISION_LOG.md` (D-) · ambiguities → `docs/INITIAL_ANALYSIS.md` §9 (A-) · prompts → `AI_USAGE_LOG.md`.

Working rules: see `CLAUDE.md` §13.

Status keys. **Impl:** NOT STARTED · IN PROGRESS · DONE. **Test:** NOT TESTED · PASS · FAIL · RETEST NEEDED · BLOCKED · n/a.
**Mobile** = compact layout (< 600 dp, the wireframe layout). **Tablet** = layout at ≥ 600 dp (PO-01, D-19–D-21).

_Last updated 2026-12-12 (P37): README reorganized for reviewers (preview, adaptive layout, architecture, supplementary tablet screenshots). Documentation only; nothing pushed._

## 1. Current phase

- **P37 — README refinement: DONE.** Reorganized into overview, features, adaptive layout (600 / 840 dp), stack, setup, architecture, structure, decisions, testing, screenshots (phone required; tablet supplementary), demo video, cuts, future work and AI usage. Content and verified results preserved; links checked. No app change; no tests rerun.
- **P36 — demo video re-recorded: DONE.** Release build of `f062443` (Flutter 3.50.3) on the Pixel 10 Pro XL emulator, scripted taps, trimmed to 30.0 s; reviewed frame by frame.
- **P35 — menu width fix (K-27): DONE.** The header menu now has a fixed 280 dp width (D-63). Verified: new widget test (fails without the fix), host 112/112, analyze clean, format 66 files 0 changed, E2E PASS on the phone and tablet emulators; device width measured in all states. iOS not rerun: the change is platform-independent Flutter layout.
- **P34 — submission finalization: DONE locally.** All work is committed on local `main`. A fresh clone of `2cdfc0d` installed the pinned SDK, needed no tracked changes after `pub get`, analyzed clean, formatted 65 files with 0 changes and passed 111/111 host tests. Test devices and simulators are shut down.
- **Tested application:** `2cdfc0d` on Flutter 3.50.3 / Dart 3.14.3 (P33–P34): host 111/111, E2E PASS on all six devices, Android release and iOS `--no-codesign` builds, A54 release fresh install and the exact K-24 sequence. The documentation commit after it changes no app code.
- **Submission media:** 18 screenshots from the Pixel release containing both fixes, built with Flutter 3.50.2 (P32; screenshot 18 already shows the final menu width). The 30 s recording was re-recorded in P36 from the final release on Flutter 3.50.3.
- **Open, owner action:** repository delivery (K-22) and the original ChatGPT prompts (S-05). Owner go-ahead before any push or submission.

## 2. Feature status

| Area | Req IDs | Impl (shared) | Mobile impl | Mobile test | Tablet impl | Tablet test | Notes |
|---|---|---|---|---|---|---|---|
| Requirements analysis, matrix, decisions | — | DONE | n/a | n/a | n/a | n/a | |
| AI usage log | S-05 | DONE for available prompts | n/a | n/a | n/a | n/a | Prompts 1–34 logged individually and verbatim, with owner decisions, outcomes and verification; P34 checked P33–P34 wording against the session transcript. ChatGPT prompts for the instruction files still pending from the owner (gap disclosed in README and log). |
| Permanent rules (tracker, adaptive) | — | DONE | n/a | n/a | n/a | n/a | CLAUDE.md §6, §13; MASTER §11 |
| Project-specific FVM SDK | M-21 | DONE | n/a | n/a | n/a | n/a | Flutter 3.50.3 / Dart 3.14.3 pinned through FVM; framework hash matches the official stable manifest (rechecked P33). **Revalidated in P33** (host, 6-device E2E, release builds). Global SDK 3.47.9 unchanged. |
| Git repo, `.gitignore`, remote, commits | S-01, D-17, D-23, D-26 | DONE | n/a | n/a | n/a | n/a | 27 commits on local `main` after P34 (latest code commit `2cdfc0d`). Delivery via the current remote is blocked (K-22). |
| Dependencies + codegen | M-22–M-26 | DONE | n/a | n/a | n/a | n/a | PASS (§3). No dependency added for O-01–O-03. |
| Feature-first structure, import rule | M-27, M-28, D-31 | DONE | n/a | n/a | n/a | n/a | PASS: `architecture_test.dart` (5) — import rules + folder lists (D-55, P18) |
| Design system: theme, tokens, breakpoints, components | M-29, D-20, D-25, D-35, D-45 | DONE | DONE | PASS | DONE | PASS | Contrast table + guideline tests light/dark, phone + expanded layout |
| Theme mode (persisted) | M-29, D-12 | DONE | — | PASS | — | PASS | |
| Localization EN/BN | M-26, D-39 | DONE | — | PASS | — | PASS | Parity test covers the 13 new keys; P20: badge screen-reader label uses Bangla digits (K-19) — widget test + device |
| Router (single route) | M-01, M-23 | DONE | — | PASS | — | PASS | Both layouts boot to the board in tests and on devices |
| End-to-end device test (`integration_test/app_flow_test.dart`) | all M-, O- flows | DONE | PASS on 3.50.3 (Android phone AVD; **physical Samsung A54**, P33) | — | PASS on 3.50.3 (Android tablet AVD, P33) | — | Also PASS on 3.50.3 on iPhone 18 Pro and iPad Pro 13" (Codex runs logged in P32–P33) and iPad Pro 11" (P33). Earlier: 3.50.2 after the fixes (P32); `0bbead1` baseline (P21–P22). |
| Release builds | — | DONE | PASS on 3.50.3 (**physical A54, P33**: fresh install, first launch 696 ms, loads; exact K-24 sequence passes) | — | PASS (APK on tablet AVD, P16; current build covered by tablet E2E) | — | P33: Android APK 53.1 MB (debug key, label "Notice 101", `INTERNET` present, SHA-256 prefix `729375ac`); iOS `--no-codesign` 18.0 MB built, not run (no signing) |
| Native splash + app icon | D-56 | DONE | DONE | PASS (Android phone: light splash + launcher icon P18; dark splash P20) | DONE | PASS (P19: Android tablet light + dark; iPad 11" + 13" light + dark) | iPhone sim splash light + dark PASS (P18). Splash follows the system appearance, not the in-app theme (K-20, by design) |
| Android launcher label "Notice 101" | D-56 (owner change, P19) | DONE (`fee071b`) | DONE | PASS (P20: fresh release APK `application-label:'Notice 101'`; launcher search shows "Notice 101") | DONE | Same APK (not separately installed on the tablet) | iOS shows "Notice 101" (iPad home screen, P19) |
| Board screen + menu (language, theme, debug, armed indicator) | M-01, M-20, D-12, D-37, D-43, D-63 | DONE | DONE | PASS (P35: fixed width on the phone emulator, EN/BN, light/dark, all switch states, 1.3× text) | DONE | PASS (P35: tablet emulator E2E) | Fixed 280 dp width (K-27) |
| Mock data (12 notices) | M-19, M-32, D-50 | DONE | n/a | PASS | n/a | PASS | Starter n_001–n_005 unchanged (seed test); links added to n_006, n_009, n_011 (link test) |
| Mock API, persistence, debug switches, offline | M-02, M-04, M-05, M-17, M-18, M-20, M-31, D-48 | DONE | n/a | PASS | n/a | PASS | Server 15 + repository 15 tests; device checks §3. Adds `POST /notices/{id}/unread` (D-48). |
| Repository + controller state | M-02, M-14–M-16, D-08, D-13, D-22, D-30, D-33 | DONE | n/a | n/a | n/a | n/a | PASS: controller 20 tests. Shared by both layouts. |
| Loading / empty / error / caught-up views | M-03–M-06, M-12, D-36, D-41, D-42 | DONE | DONE | PASS (P16 release build again) | DONE | PASS (P16: offline + caught up on the tablet) | |
| Cards, unread distinction, in-place expansion | M-07, M-08, D-39, D-40, D-44, D-45 | DONE | DONE | PASS | DONE | PASS | |
| Optimistic read, rollback, snackbar Retry | M-09, M-10, M-14, D-38 | DONE | DONE | PASS | DONE | PASS (P16 tablet AVD, release) | |
| All/Unread chips + badge, Mark all read, double taps | M-13, M-15, M-16 | DONE | DONE | PASS | DONE | PASS (P16 tablet: Mark all read, caught up) | |
| Pull to refresh | M-11 | DONE | DONE | PASS | DONE | PASS (P16 tablet) | |
| Adaptive layout + state preservation | PO-01, D-20–D-22, D-46 | DONE | n/a | n/a | DONE | PASS | Full reload resets filters/open notices by design |
| **Category filter chips** | O-01, D-49 | DONE | DONE | PASS (widget + phone; P19 combined with All/Unread, EN 9/9 + BN 8/8) | DONE | PASS (widget + tablet AVD; P19 combined, EN 9/9 + BN 8/8) | Filter survives a resize (widget test). P19 run on the release build of `21952af` code. Wraps to 2 rows on ~384 dp phones — intentional (D-59, owner-approved P23). |
| **Swipe read/unread with Undo** | O-02, D-48, D-51 | DONE | DONE | PASS (widget + phone, restart, slow held swipe P16) | DONE | PASS (P16 tablet: swipe-save failure + Retry, Undo) | Screen-reader action covered by widget tests and owner-reported TalkBack (P23). K-24 swipe sequence fixed and verified (Pixel P32, A54 P33). |
| **Attachment chips** | O-03, D-50 | DONE | DONE | PASS (widget + phone; device clipboard showed the URL, P16) | DONE | PASS (tablet AVD) | Screen-reader fix K-14 (P16) |
| README | S-04 | DONE (P16) | n/a | n/a | n/a | n/a | All four required sections. Fresh clone tested at `01a376c`. Current testing and media notes reviewed. P37: reorganized for reviewers; phone/tablet preview; tablet screenshots as supplementary evidence; 30 local links and 15 anchors checked. |
| Screenshots / 30 s recording | S-06, S-07 | DONE (screenshots P32; recording re-recorded P36) | — | PASS for screenshot coverage and recording duration | — | n/a | All 18 PNGs recaptured at 1344 × 2992. The updated MP4 is exactly 30.0 s at 672 × 1496 and shows the branded splash and completed refresh. Pixel release with K-24 and K-25 fixes, Flutter 3.50.2 (D-53). P36: recording replaced from the final release (Flutter 3.50.3, fixed menu). |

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
| 2026-12-10 | P17: latest stable | official release manifest (`releases_macos.json`) | Stable at the time of that check was 3.50.2 / Dart 3.14.2 |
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
| 2026-12-12 | P23: owner's manual checks (reported by the owner, not observed by Claude) | Samsung Galaxy A54, release build installed in P22 | Owner reports **all PASS**: (1) swipe read/unread + Undo, pull to refresh, rapid chip taps by hand; (2) TalkBack through chips, cards, attachment chip, swipe action, Bangla count; (3) real network loss (Wi-Fi + mobile data off), refresh + Retry; (4) larger font / display zoom in Bangla; (5) visual check: Bangla text, times, dark mode, home-screen icon; (6) rotation keeps open notice + filter; (7) attachment link copy + paste |
| 2026-12-12 | P23: K-23 decision | owner review on the A54 | Chip wrapping accepted as intentional responsive behaviour → D-59; README feature line + D-49 updated. No app change |
| 2026-12-12 | P21: build-input check (after K-22) | repo Gradle files, `~/.gradle` init scripts, pub + Gradle caches changed since 09:00, malware processes | Clean: no exec tasks, no init scripts; only CMake fingerprints of `jni` (build output); no `node -i/-e` processes or connections to 95.135.181.103 |
| 2026-12-12 | P21: host | format / analyze / test at `0bbead1` | 65 files 0 changed; no issues; **109/109** |
| 2026-12-12 | P21–P22: E2E, 6 devices | `fvm flutter test integration_test -d …` (iOS `--no-uninstall`) | Android phone AVD **PASS** (1:15); iPhone 18 Pro **PASS** (1:06); iPad 11" **PASS** (1:06); iPad 13" **PASS** (1:06); Android tablet AVD **PASS** (1:26); **Samsung Galaxy A54 SM-A546E, Android 17, physical: PASS (1:11)**. Owner's two `flutter run` sessions on the A54 stopped first (owner approval) |
| 2026-12-12 | P22: A54 release build | `build apk --release` at `0bbead1` (label "Notice 101", sha256 32fae1d3…); fresh install (first-install = last-update 10:15:54) | First launch: splash (One UI masks the icon to its squircle), skeleton, list loaded, `am start -W` 631 ms — K-17 fix holds on real hardware |
| 2026-12-12 | P22: A54 combined filters | same adb script as P19 | EN **9/9 PASS**, BN **8/8 PASS**; badge screen-reader label `৫টি অপঠিত` (K-19 fix on device) |
| 2026-12-12 | P22: A54 restart / offline / recovery | force-stop + relaunch; `cmd connectivity airplane-mode enable`; cold start; disable; Retry | Restart keeps Bangla + 5 unread; offline cold start → "নোটিশ লোড করা যায়নি" + Retry; network back → Retry loads (`physical_device/a54_offline_error_bn.png`) |
| 2026-12-12 | P22: A54 dark splash + launcher | `cmd uimode night yes` → cold start (raw frame loop) → `night no`; One UI app drawer text | Icon on `#0F2530`, then dark skeleton; app drawer label "Notice 101" (text only; no home-screen screenshots kept for privacy) |
| 2026-12-12 | P22: A54 settings restored | recorded before: airplane 0, night no | After: airplane 0, night no; app data cleared (`pm clear`) for the owner's manual checks |
| 2026-12-12 | P22: K-23 found | A54 screenshots (1080 px @ 450 dpi ≈ 384 dp) | Filter `Wrap`: General (EN) / সাধারণ (BN) drops to a 2nd row. Emulator phone (wider) fits 1 row. Works; layout differs from D-49's "same chip row" on narrow phones |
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
| 2026-12-12 | P34 E2E logs | All six Flutter 3.50.3 E2E logs (P33) saved to `docs/evidence/final_checks/e2e_flutter_3.50.3/` (colour codes and local paths removed) | Each ends `All tests passed!` |
| 2026-12-12 | P34 fresh clone, Flutter 3.50.3 | `git clone` of local `main` at `2cdfc0d` → `fvm install`, `fvm flutter pub get`, `git status`, `analyze`, `dart format --output=none --set-exit-if-changed lib test integration_test`, `flutter test` | PDF absent from the clone; SDK 3.50.3 (`493b58a7f9`); no tracked changes after `pub get`; **No issues found**; 65 files, 0 changed; **111/111 passed** |
| 2026-12-12 | P35 menu width, before fix | Debug APK on the phone emulator; uiautomator bounds of the open menu | EN: 224 dp unarmed → 280 dp with any switch armed → 224 dp after disarming; BN: 224 → 280 dp. Cause: Material popup sizes to intrinsic width in 56 dp steps (max 280) |
| 2026-12-12 | P35 menu width, after fix | Same method; EN light, each switch, Dark all armed / none armed, BN dark unarmed / armed; font scale 1.3 (restored to 1.0) | **280 dp in every case**; screenshots checked: no clipping, Bangla "On" note wraps to two lines |
| 2026-12-12 | P35 host + E2E | `board_menu_test.dart` (new), `analyze`, `dart format`, `flutter test`, `flutter test integration_test` on emulator-5554 and emulator-5556 | New test fails without the fix (`{224, 280}`) and passes with it; analyze clean; 66 files 0 changed; **112/112** (twice); E2E PASS phone 1:10, tablet 1:11 |
| 2026-12-12 | P36 demo recording | Release APK of `f062443` (53.1 MB, fresh install, `pm clear`) on emulator-5554; `screenrecord --size 672x1496 --bit-rate 6000000`; scripted `input tap`/`swipe`; AVFoundation trim of take 3 from 3.3 s; frames every 1 s and 0.5 s around the refresh | Take 1 discarded (taps before the list loaded, 28.4 s); take 2 discarded (2 s idle gap). Final: **30.0 s**, 672 × 1496, 2.2 MB, SHA-256 prefix `a471ec4b`. Splash; ~5 s skeleton; open, badge 7→6; menu at 280 dp; save fails → unread + Retry snackbar; Retry; Unread (5); Mark all read → caught up; All; refresh indicator clears ~27.8 s; list scrolls |
| 2026-12-12 | P37 README links | Python check of every relative link and image against `git ls-files`, and of every contents anchor against the headings; domain imports and breakpoint names checked in the source | 30 local links/images all tracked; 15 anchors all match; domain layer has no UI or data imports; `AppBreakpoints` / `WindowSizeClass` in `app_theme.dart` |


### Submission review evidence

- The independent audit reviewed 18 earlier PNGs and a 29.9808 s MP4 from `8671cc8`. P32 replaced them with 18 reviewed 1344 × 2992 PNGs and a 30.0 s 672 × 1496 MP4 from the rebuilt Android release, SHA-256 `a23e1e2ab3ebce4e1cc96860f326644a610bde324de2c38c2dfb5bd2fffd88c5` (Flutter 3.50.2). Decoded frames show the branded splash around 1.6 s, expansion at 7.8 s, Retry at 12.4 s, caught up at 18.4 s, and refresh complete at 27.7 s.
- The release manifest was checked on December 12. It listed Flutter 3.50.3 and Dart 3.14.3. No install, build or SDK change followed.
- P32 baseline: K-24 and K-25 failed on Flutter 3.50.2. The old Pixel release APK reproduced K-24, with badge 6 and the read card still visible after the second swipe.
- P33 bug verification: both new tests fail on the `HEAD` versions of `fake_notice_server.dart` and `notice_board_controller.dart` (K-25: restarted unread ids differ from live; K-24: read card still in Unread) and pass with the fixes restored.
- P33 host on 3.50.3: `pub get` left `pubspec.lock` unchanged; `build_runner build -d` changed only the `_$noticeBoardControllerHash` line of `notice_board_controller.g.dart` (stale since the K-24 edit; regenerated); `flutter analyze` no issues; `dart format --set-exit-if-changed lib test integration_test` 65 files, 0 changed (`.` also matched an ignored `build/test/listener_0.dart` left by a running test); **111/111** tests.
- P33 E2E on 3.50.3: iPhone 18 Pro PASS (1:07) and iPad Pro 13" PASS (1:06) from Codex's logged runs (not repeated); Samsung Galaxy A54 physical PASS (1:12); iPad Pro 11" PASS (1:06); Android phone AVD PASS (1:13); Android tablet AVD PASS (1:13) — both AVDs rebooted first (they had stopped).
- P33 release on 3.50.3: APK built (label "Notice 101", `INTERNET`); iOS `--no-codesign` built (18.0 MB). A54: fresh install (first-install = last-update 12:52:25), first launch 696 ms, list loads (7 unread); under Unread open "Exam syllabus updated" (badge 6, stays visible) → swipe → unread (badge 7) → swipe → read, card leaves Unread (badge 6). No phone settings changed.
- P33 media review: 18 screenshots opened (1344×2992, Pixel 10 Pro XL release, Flutter 3.50.2 captures) — states and badge counts consistent with the final app; recording 30.00 s, 672×1496, splash → skeleton → list → open → failed save + Retry → Unread → Mark all read → caught up → pull to refresh. The SDK bump does not change app UI, so these captures still represent the final version.
- P33 coordination: Codex was still running E2E when this session started; the owner stopped it before any device runs here.
- P32 fixes: 63 targeted tests passed. Full host suite passed 111 tests, analysis clean, and format showed 65 files with zero changes. Android release built with the current fixes on Flutter 3.50.2. The fixed Pixel release removed the card and showed badge 6 after the exact sequence.
- P32 core-flow integration passed on both Android emulators, iPhone 18 Pro, and iPad 11-inch and 13-inch simulators on Flutter 3.50.2. The physical A54 retains its P22–P23 evidence.
- P32 FVM switched the project to 3.50.3. Framework hash `493b58a7f990b9f69491a0116208c713946ece77` matched the official stable manifest. Engine `95122026668d749d712dbdb069255e7385e5029f` packaged Dart 3.14.3. The global SDK stayed at `c197ca5199e9ee5661e865596c9c07294dfab51c`.
- P30 compared the published 3.50.3 `flutter` and `flutter_test` package manifests with the installed 3.50.2 SDK. Their manifest checksums match, and the local lockfile satisfies the inspected pins. This was a static comparison. Full dependency resolution and runtime validation are pending.
- In P29, the two reproduction tests were prepared and unrun. The review checked local Git and artifact provenance without SDK or device execution. The existing APK SHA-256 begins with `32fae1d3`, consistent with the prefix recorded in P22. This is the earlier release artifact.

## 4. Known issues, blockers & regression risks

| ID | Type | Issue | Status |
|---|---|---|---|
| K-03 | **Open — owner action (SDK configuration)** | Android Studio was building with the global Flutter 3.47.9 | Project files fixed (D-54): Dart SDK library → `.fvm/flutter_sdk`; VS Code setting tracked. **Owner:** Android Studio → Settings → Languages & Frameworks → Flutter → SDK path = `<project>/.fvm/flutter_sdk`, then confirm it shows 3.50.3. All results here used `fvm flutter` (3.50.2 until P32, 3.50.3 from P32–P33). |
| K-11 | Open — test environment | Emulator windows receive real host pointer input (`getevent`, P15); also hover highlights and dialogs during the TalkBack attempt (P16) | Mitigation: capture only controlled steps, check each capture. Not an app bug. |
| K-14 | Bug (a11y) | Attachment chip unreachable for screen readers (merged into the card) | **FIXED** (P16, `01a376c`); test + mutation check + device dump |
| K-15 | Bug (copy) | "Return empty list" armed line said "next request" | **FIXED** (D-52, `01a376c`); test + screenshot 18 |
| K-12 | Note | Held adb swipe did not toggle (P15) | **RESOLVED** (P16): slow and held swipes toggle; the earlier MOVEs were too fast |
| K-09 | Info | iPad simulators headless, no rotation | iPad landscape covered by the Pixel Tablet AVD + widget tests |
| K-10 | Info | Local AVD `Pixel_Tablet_Notice` created | Owner may delete: `avdmanager delete avd -n Pixel_Tablet_Notice` |
| K-26 | Info | FVM keeps both SDKs at `~/fvm/versions/` (3.50.2 and 3.50.3) | Owner may remove 3.50.2 with `fvm remove 3.50.2`; the project uses 3.50.3 only |
| K-16 | Info | Physical Samsung Galaxy A54 (`RRCW804KEGB`, Android 17) | **Used in P22 with owner approval** (E2E + release checks; settings restored). Earlier results are emulators only |
| K-08, R-04 | Notes | 6 s snackbars; immediate offline error | APPROVED (Prompt 14) |
| K-22 | Open repository delivery blocker | Cached `origin/main` has diverged. Local `main` is 7 commits ahead and 1 behind the cached ref. | Owner to designate a verified reviewer-accessible repository. Live remote state was outside scope. See local history for internal incident details. |
| K-23 | Design note (owner decision) | On ~384 dp phones (Samsung A54) the five chips wrap to two rows in EN and BN; D-49 describes one row (wireframe 1). Pre-existing since P15; functional, touch targets fine | **RESOLVED (P23):** accepted by the owner as intentional responsive behaviour (D-59); no layout change |
| K-24 | **Fixed; verified on 3.50.2 and 3.50.3** | Open a card in Unread, swipe it unread, then swipe it read. A retained visibility entry may keep the read card in Unread. | Baseline widget and Pixel release reproduced the lingering card. The swipe-to-read now clears its retained visibility. Widget and Pixel release retest passed. |
| K-27 | **Fixed (P35)** | Header menu width changed when a debug switch was armed (224 → 280 dp on the phone, EN and BN): the menu sized itself to its widest label in 56 dp steps, and the armed note made it wider | Fixed width 280 dp from the theme (`AppSizes.menuWidth`, D-63), the width the armed state already used. Widget test fails without the fix. Device: 280 dp in every state, language and theme; long Bangla notes wrap, no clipping at 1.3× text. Screenshot 18 (armed) already shows 280 dp; the demo recording was re-recorded with the fix (P36) |
| K-25 | **Fixed; verified on 3.50.2 and 3.50.3** | An overlapping successful save may capture another write's provisional read flag when that first write later fails. | Baseline test found `n_001` unread in memory but read after restart. Saving now serializes writes and publishes the persisted map after success. The controlled storage test passed after the fix. |
| K-18 | Code quality (P18 slip) | `notice_filter_bar.dart`: `BoardFilterBar` was inserted between `UnreadCountBadge`'s doc comment and its class | **FIXED** (P20, `cae9196`); comment only |
| K-19 | Localization (a11y, pre-existing since `4e0c3fc`) | Unread badge's screen-reader label uses `'$count'` → Bangla label "6টি অপঠিত" (Western digit) while the visible badge shows "৬" | **FIXED** (P20, `cae9196`, D-58); widget test + mutation check + device |
| K-20 | Note (splash) | Native splash follows the system appearance; it cannot read the in-app theme. In-app Dark on a light-mode device → light splash, then dark app | Inherent to native splash; informational |
| K-21 | Verification pending | Launcher label "Notice 101" on a device needs a new APK; was blocked by the Flutter lock | **RESOLVED** (P20): fresh release APK, launcher shows "Notice 101" |
| K-17 | Bug (Android release) | Release APK could not see the network after a fresh install / cleared data on Android 17 → error screen with the network on (pre-existing; found P18) | **FIXED** (D-57, P18); verified on the phone AVD. Earlier P16 release checks passed, likely because of the emulator's install history; not investigated further |
| R-09 | Regression | P19–P20: label (manifest) and the badge label | Host 109/109; device checks on the phone (label, splash, badge label). **DONE (P21–P22):** E2E PASS on 6 devices, including the physical A54 |
| R-08 | Regression | P18 moved files and changed the manifest | Retested: 109 host; E2E on 5 devices; release APK on phone |
| R-07 | Regression | P16 fixes touched the menu, chip and translations | Retested: 107 of 107; phone + tablet on the rebuilt release APK; fresh clone |
| — | Resolved | B-01, K-01, K-02, K-04–K-07, R-01–R-03, R-05, R-06 | Closed (see git history of this file for details) |


## 5. Outstanding tests / limitations

| Item | Coverage now | Status |
|---|---|---|
| Real network loss on iOS | Android emulators (airplane mode); physical A54 (airplane mode P22; Wi-Fi + data off by the owner P23); iOS error path via debug switch (E2E) | iOS: not possible on simulators; still unverified on a real iPhone |
| Screen reader by hand (TalkBack / VoiceOver) | Widget tests; **TalkBack by hand on the A54 — owner reported PASS (P23)** | VoiceOver by hand not done (no physical iOS device) |
| iPad landscape on iOS | Android tablet landscape (E2E + manual); widget tests | Not possible (K-09) |
| Physical devices | Samsung Galaxy A54 (Android 17): E2E + release checks (P22) | No physical iPhone/iPad (iOS results are simulators) |


## 6. Final verification checklist (submission gate, CLAUDE.md §12)

- [x] Fresh clone test (P16, `01a376c`; P34 on Flutter 3.50.3 at `2cdfc0d`: analyze, format, 111/111).
- [x] `flutter analyze` clean, `dart format` unchanged (P21 at `0bbead1`; P33–P34 on Flutter 3.50.3).
- [x] Final code: 111 host tests and six E2E device passes on Flutter 3.50.3 (P33). Earlier baseline `0bbead1`: 109 tests, six devices (P21–P22).
- [x] Brief p.2 manual checks on one phone (P13–P16) + E2E on Android, iPhone, iPad.
- [x] Release builds (P16; Android fresh-install fix and iOS rebuild P18).
- [x] README updated with current test, SDK, AI disclosure and media status.
- [ ] AI usage log complete: **owner's ChatGPT prompts pending** (gap disclosed).
- [x] Replace the one-phone screenshot set and the 30-second recording. The reviewed release captures contain both fixes and show the current splash and completed refresh (Flutter 3.50.2; committed `2cdfc0d`).
- [x] ≥ 3 meaningful commits; no PDF/secrets/build output tracked.
- K-03 Android Studio SDK path is optional for IDE users. The documented FVM CLI uses the project SDK.
- [x] Independent audit and deliverable review against the original PDF. See `docs/FINAL_COMPLIANCE_REPORT.md`.
- [x] All changes committed locally (P34); nothing pushed.
- [ ] Owner's final review and go-ahead.
- [x] Owner's label change committed (`fee071b`); launcher label checked on a device (P20).
- [x] K-18 / K-19 fixed (`cae9196`).
- [x] Reproduce K-24 in the widget test and K-25 in the controlled storage test on Flutter 3.50.2.
- [x] Reproduce K-24 on the Android emulator and verify both fixes, including the fixed release on the same emulator.
- [ ] Confirm a verified repository location, reviewer access, and the version to deliver.
- [x] Apply and verify the project-only FVM switch to the official Flutter 3.50.3 / Dart 3.14.3 release. Global SDK unchanged.
- [x] Run final analysis, format check, host suite and device regressions after the SDK change and the fixes (P33, Flutter 3.50.3: 111/111, E2E 6 devices, release builds).
- [x] Owner's manual checks on the physical phone (owner reported all PASS, P23).
- [x] K-23 decided: chip wrapping intentional (D-59, P23).


## 7. Selected local commit history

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
| `e29ba67` | 2026-12-12 | Record final test run on six devices | Prompts 21–22 |
| `64d9939` | 2026-12-12 | Record owner's manual checks and chip-wrap approval | Prompt 23 |
| `bc555ef` | 2026-12-12 | Fix unread swipe visibility and overlapping read-state saves | K-24/K-25 (fixes by Codex, P32; verified P33) |
| `83db888` | 2026-12-12 | Pin the project to Flutter 3.50.3 through FVM | D-61 |
| `2cdfc0d` | 2026-12-12 | Replace screenshots and demo recording with the corrected release | S-06, S-07 (captured P32) |
| `e28a13a` | 2026-12-12 | Finalize submission documentation and AI usage log | Prompt 34; commits from `bc555ef` on are local only until K-22 is resolved |
| `f062443` | 2026-12-12 | Keep the header menu at one width | Prompt 35 (K-27, D-63) |
| `0da0959` | 2026-12-12 | Re-record the demo video with the fixed menu | Prompt 36 (S-07) |
| (next) | 2026-12-12 | Reorganize the README for reviewers | Prompt 37 (S-04) |


## 8. Remaining work

All engineering work is complete and committed locally. Owner actions only:

1. **S-05:** supply the original ChatGPT prompts used for `MASTER_INSTRUCTIONS.md` and `CLAUDE.md`, or accept the disclosed gap.
2. **K-22:** secure the GitHub account, then choose the delivery repository. A force-push of local `main` to the current remote, or a push to a new private repository, needs explicit approval. Grant reviewer access.
3. **Go-ahead:** final review, then approve the push and the submission.
4. Optional: K-03 IDE SDK path; K-10/K-26 cleanup of the local AVD and the old FVM SDK.
