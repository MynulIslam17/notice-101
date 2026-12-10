# Development Tracker — Notice 101

A project-owner progress dashboard (not a company deliverable). It **references** IDs rather than repeating them:
requirements → `docs/REQUIREMENTS_TRACEABILITY.md` (M-/S-/O-/G-/PO-) · decisions → `docs/DECISION_LOG.md` (D-) · ambiguities → `docs/INITIAL_ANALYSIS.md` §9 (A-) · prompts → `AI_USAGE_LOG.md`.

Working rules: see `CLAUDE.md` §13.

Status keys. **Impl:** NOT STARTED · IN PROGRESS · DONE. **Test:** NOT TESTED · PASS · FAIL · RETEST NEEDED · BLOCKED · n/a.
**Mobile** = compact layout (< 600 dp, the wireframe layout). **Tablet** = layout at ≥ 600 dp (PO-01, D-19–D-21; built after mandatory mobile verification).

_Last updated: 2026-12-10 (Prompt 14: mobile refinements + tablet layout verified, awaiting owner review)_

---

## 1. Current phase

**Phase 4b: adaptive tablet layout. DONE and verified** (81 automated tests; Pixel Tablet AVD portrait/landscape, phone live resize + rotation, iPad 11"/13" simulators portrait; screenshots in `docs/evidence/tablet_ui/`). Waiting for owner review before optional features and submission work.
Phase 4 (mobile UI): DONE, design approved with refinements (Prompt 14), refinements done and verified. Phases 2–3: DONE, approved.
Not yet done: the 30 s recording (S-07), final screenshot set, README completion, optional O-01–O-03, final audit.

## 2. Feature status

| Area | Req IDs | Impl (shared) | Mobile impl | Mobile test | Tablet impl | Tablet test | Notes |
|---|---|---|---|---|---|---|---|
| Requirements analysis, matrix, decisions | — | DONE | n/a | n/a | n/a | n/a | |
| AI usage log | S-05 | IN PROGRESS | n/a | n/a | n/a | n/a | Prompts 1–14. ChatGPT prompts pending from the owner. |
| Permanent rules (tracker, adaptive) | — | DONE | n/a | n/a | n/a | n/a | CLAUDE.md §6, §13; MASTER §11/§19/§20/§24 (Prompt 8) |
| FVM | M-21 | DONE | n/a | n/a | n/a | n/a | Test PASS: `fvm --version` 4.3.2 |
| Project-pinned Flutter 3.50.2 | M-21 | DONE | n/a | n/a | n/a | n/a | Test PASS (§3). `.fvmrc` = 3.50.2. |
| Git repo, `.gitignore`, remote | S-01, D-17, D-23 | DONE | n/a | n/a | n/a | n/a | Test PASS (§3). Commit 1 pushed (§3). |
| Dependencies + codegen | M-22–M-26 | DONE | n/a | n/a | n/a | n/a | Test PASS (versions + build_runner, §3). freezed/json/dio/connectivity are verified in Phase 3. |
| Feature-first structure, import rule, folder organization | M-27, M-28, D-31 | DONE | n/a | n/a | n/a | n/a | Test PASS: `architecture_test.dart` (3 tests) |
| Design system: theme light/dark, colour/size tokens, breakpoints, components | M-29, D-20, D-25, D-35, D-45 | DONE | DONE | PASS (contrast table + guideline tests light/dark + emulator) | DONE | PASS (guideline tests expanded light/dark + tablet AVD + iPad sim) | D-35 approved |
| Theme mode selection (persisted) | M-29, D-12 | DONE | — | PASS (widget test + survives restart on the emulator) | — | PASS (tablet AVD menu; iPad 13" system dark) | |
| Localization EN/BN setup | M-26, D-39 | DONE | — | PASS (tests + emulator: live switch, Bangla rendering, survives restart; Bangla 12 h time) | — | PASS (widget test + tablet AVD portrait/landscape) | D-27, D-28, D-39 revised |
| Router (single route) | M-01, M-23 | DONE | — | PASS (app boots to the board in tests) | — | NOT TESTED | |
| Board screen + menu (language, theme, debug, armed indicator) | M-01, M-20, D-12, D-37, D-43 | DONE | DONE | PASS (widget tests + emulator; armed dot/label on device) | DONE | PASS (tablet AVD: menu, armed dot) | K-07 fixed |
| README (foundation version) | S-04 | IN PROGRESS | n/a | n/a | n/a | n/a | Run steps executed and work (§3). Decisions / cut / more time: TBD. |
| Mock data (12 notices) | M-19, M-32 | DONE | n/a | n/a | n/a | n/a | Test PASS: `notices_seed_test.dart` (5 tests). Rendering pending Phase 4. |
| Mock API, persistence, debug switches, offline | M-02, M-04, M-05, M-17, M-18, M-20, M-31 | DONE (data) | n/a | n/a | n/a | n/a | Test PASS: `fake_notice_server_test.dart` (13) + `notice_repository_test.dart` (14). Device-level offline/restart/debug UI pending Phase 4. |
| Repository + controller state | M-02, M-14–M-16, D-08, D-13, D-22, D-30, D-33 | DONE | n/a | n/a | n/a | n/a | Test PASS: `notice_board_controller_test.dart` (13). Shared by both layouts. |
| Loading / empty / error / caught-up views | M-03–M-06, M-12, D-36, D-41, D-42 | DONE | DONE | PASS (widget tests + emulator: 5 s skeleton, airplane mode + Retry, empty via debug **and via the commented-out line**, caught up) | DONE | PASS (widget test empty; tablet AVD: skeleton, fail-next-load error + Retry, empty) | Caught-up and offline not repeated on tablet (shared widgets) |
| Cards, unread distinction, in-place expansion, chevron | M-07, M-08, D-39, D-40, D-44, D-45 | DONE | DONE | PASS (widget tests + emulator) | DONE | PASS (widget test + tablet AVD) | |
| Optimistic read, rollback, snackbar Retry | M-09, M-10, M-14, D-38 | DONE | DONE | PASS (widget tests + emulator fail-next-save → rollback → Retry) | DONE (shared) | NOT TESTED on tablet device | Same widgets/controller as mobile |
| Chips + badge, Mark all read, double taps | M-13, M-15, M-16 | DONE | DONE | PASS (widget tests; emulator: filter, badge, mark-all success, disabled in flight, **mark-all rollback + Retry**) | DONE | PASS (side-panel chips/summary/Mark all read: widget tests + tablet AVD filter) | Mark all read not run on tablet device |
| Pull to refresh | M-11 | DONE | DONE | PASS (widget tests success/failure + emulator) | DONE (shared feed) | NOT TESTED on tablet | |
| Adaptive layout switch + state preservation | PO-01, D-20–D-22, D-46 | DONE | n/a | n/a | DONE | PASS (11 layout tests; phone live resize 393→700→1000 dp + rotation; tablet rotation; same process) | Full reload resets filter/open notices by design |
| Screenshots (phone set) / 30 s recording | S-06, S-07 | IN PROGRESS | — | — | — | — | Mobile 01–30 (`mobile_ui/`), tablet 01–22 (`tablet_ui/`, 08 removed). Final set + recording at submission. |
| Optional O-01–O-03 | O-01–O-03 | NOT STARTED | — | — | — | — | Phase 6 |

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
| 2026-12-10 | P14: test-harness incidents | — | (a) Tablet: three extra notices opened during a menu tap after rotation; not reproduced by a repeated menu tap or 3 rotations (byte-identical screenshots). Unexplained; probably adb input during rotation. (b) Phone: auto-rotate left the phone in landscape and stray taps hit the app and the quick settings (brightness / Wi-Fi tiles). Wi-Fi checked enabled, airplane off; app data cleared; portrait locked. |
| 2026-12-09 | README run steps | `fvm install`, `fvm flutter pub get` (+ analyze/format/test/run above) | All work as written |

## 4. Known issues, blockers & regression risks

| ID | Type | Issue | Status |
|---|---|---|---|
| B-01 | Blocker | The FVM GitHub clone was too slow | RESOLVED: the clone had completed; verified as the official release (D-24 outcome) |
| K-01 | Issue | `#0891B2` is 3.68:1 on white, below AA 4.5:1 for small text | RESOLVED by decision D-25 (`#0E7490` for small text). Implemented with the Phase 4 UI. |
| K-02 | Bug | `BoardMenu` used the disposed popup context for `setLocale` | FIXED; covered by the `app_test` Bangla switch (PASS) |
| K-05 | Bug | The heading stayed English after switching to Bangla: context-free `.tr()` does not subscribe to locale changes and the router page is cached | FIXED (D-28); the test failed before and passes after |
| K-06 | Bug | Android build failed: android/ generated by 3.47.9 has AGP 9.1.0 (< 9.1.1 required by 3.50.2) | FIXED (D-29); confirmed by a successful emulator build |
| K-07 | Issue (minor) | Menu section headers ("Language", "Theme") are rendered as disabled items, so they look faded with likely low contrast. The menu surface is neutral grey, not palette-tinted. | FIXED: custom section headers (onSurfaceVariant, 6.03:1 light / 6.10:1 dark, semantic headers) and an opaque palette menu surface. Widget test + screenshots 14, 17, 20. |
| K-03 | Info | The IDE was seen building with the global 3.47.9 SDK | Owner: point the IDE's Flutter SDK path at `.fvm/flutter_sdk` |
| K-04 | Issue | If the GitHub repo is public, `MASTER_INSTRUCTIONS.md` and `docs/INITIAL_ANALYSIS.md` restate parts of the brief (API table, starter JSON, wireframe descriptions), although the PDF itself is excluded | RESOLVED (D-26): repo is PRIVATE, scan clean, push approved after commit 1 (Prompt 10). |
| R-01 | Regression risk | Adding breakpoints and tablet layouts (Phase 4b) touches the shared screen, cards and state | Retested: all mobile widget tests PASS (81 of 81); phone emulator rechecked (compact layout, Bangla, mark-all, empty) |
| K-09 | Info | No iOS Simulator GUI app installed: iPad simulators run headless and cannot be rotated | iPad landscape covered by the Pixel Tablet AVD + widget tests at 1194×834 dp |
| K-10 | Info | A local AVD `Pixel_Tablet_Notice` was created for testing | Owner may delete it (`avdmanager delete avd -n Pixel_Tablet_Notice`) |
| R-02 | Regression risk | A K-01 colour change touches the theme | Retest theme rows in both modes |
| R-03 | Regression risk | Moving `shared_preferences_provider` to `core/storage/` touched main, the theme controller and app_test | Retested: foundation tests 4 of 4 PASS; emulator boot OK |
| R-04 | Note | The offline check runs before the mock delay, so offline loads fail immediately (no 5 s skeleton) | Observed on the device: the error appears at once after a reload offline; it reads as a clear result, not a flash. APPROVED by owner (Prompt 14). |
| R-05 | Regression check | `app_test.dart` moved to the shared helper with the real data chain | RETEST → PASS (3 of 3) |
| K-08 | Note (minor) | Failure snackbars auto-hide after 6 s (D-38); a slow user could miss Retry. The notice stays unread, so opening it again retries. | APPROVED by owner (Prompt 14). |

## 5. Pending decisions & owner actions

| Item | Ref | Owner action |
|---|---|---|
| Original ChatGPT prompts for the instruction files | `AI_USAGE_LOG.md` | Supply verbatim |
| **Tablet milestone review** | Gate | **Ready now.** Review before optional features and submission work. |

Resolved in Prompts 9–10 (no longer open): prebuilt SDK (D-24), small-text colour (D-25), tablet design (D-21), repo visibility and push (D-26).

## 6. Next phase (after owner review): optional features and submission

Optional O-01–O-03 (as the owner chooses), README completion (decisions, cuts, more time), final phone screenshot set + 30 s recording (S-06, S-07), final compliance audit (CLAUDE.md §12).
Owner action (K-03): point the IDE's Flutter SDK at `.fvm/flutter_sdk`.

## 7. Last relevant change & next steps

- **Prompt 14 (refinements + tablet):** D-35 / K-08 / offline behaviour approved; D-39 revised (Bangla 12 h with day period); card-shaped skeleton (D-42); armed debug indicator (D-43); chevron (D-44); faded-read contrast fix (D-45); empty state via the commented-out line and mark-all rollback verified on device; adaptive tablet layout (D-46) with breakpoints, medium column, expanded side panel; 14 new tests; device checks on phone resize/rotation, Pixel Tablet AVD, iPad simulators (D-47).
- **Prompt 13 (mobile UI):** design system (palette roles, `AppColors`/`AppSizes`/`AppMotion`, component themes); shared widgets (notice card, filter bar + badge, feed with pull to refresh, skeleton, message views, retry snackbar, Mark all read, menu with debug section + K-07 fix); 26 new UI strings EN/BN (36 keys total, parity tested); 15 widget tests + shared test helper; emulator walkthrough with 22 screenshots; D-35–D-41.
- **Prompt 12 (data layer):** commits `c99bbe3`, `5a0f235`.
- **Next:** owner review of the tablet milestone → optional features and submission (§6).
