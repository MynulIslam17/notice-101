# Final Compliance Report — Notice 101

Reviewed on December 12, 2026 against all four pages of the original `Assessment Brief.pdf`, the source, historical test evidence, and existing media. Final update P34: local `main` holds the two minimal production fixes (`bc555ef`), the Flutter 3.50.3 pin (`83db888`), the refreshed media (`2cdfc0d`) and the finalized documentation. Historical and current results are distinguished below.

**Pass** has supporting evidence. **Partial** identifies an open part of a requirement or a handoff gap. **Missing** means a required item is absent. **Not Verified** means the available evidence cannot establish the result.

## Platforms and evidence

| Coverage | Result and provenance |
|---|---|
| macOS host | P21 at `0bbead1` on Flutter 3.50.2 / Dart 3.14.2. Analysis clean, zero formatting changes, 109 host tests passed. |
| Android phone and tablet emulators | P21 E2E passed on Pixel 10 Pro XL and Pixel Tablet. Earlier manual Android checks include airplane mode and Retry. |
| iPhone and iPad simulators | P21 E2E passed on iPhone 18 Pro and iPad Pro 11-inch and 13-inch. Separate relaunch evidence covers stored read state, language and theme. |
| Physical Android | P22 E2E and release verification on the Galaxy A54. P23 owner-reported manual acceptance includes TalkBack, gestures, network loss and recovery, zoom, rotation and attachment copy. See [A54 evidence](evidence/physical_device). |
| Fresh clone | P16 at `01a376c`. FVM setup, analysis, format, 107 tests and Android launch passed. |
| P35 menu width fix, Flutter 3.50.3 | Header menu fixed at 280 dp (K-27, D-63). Analysis clean, 66 files 0 changed, **112 host tests passed**; E2E passed on the Android phone and tablet emulators; menu width checked on the phone in all states, both languages and themes. |
| P34 fresh clone, Flutter 3.50.3 | Clone of `2cdfc0d`: pinned SDK installed, no tracked changes after `pub get`, analysis clean, 65 files 0 changed, 111 host tests passed. |
| **P33 on Flutter 3.50.3 (current pin)** | Analysis clean, source format 0 changed, **111 host tests passed**. E2E passed on all six devices: Pixel 10 Pro XL and Pixel Tablet emulators, iPhone 18 Pro, iPad Pro 11-inch and 13-inch simulators, and the physical Galaxy A54. Android release and iOS `--no-codesign` builds succeeded; the A54 release passed a fresh install and the exact Unread swipe sequence (K-24). |
| P32 on Flutter 3.50.2 | 111 host tests passed, analysis clean, 65 files formatted with zero changes. Android release rebuilt and verified on the Pixel emulator. Both Android emulator E2Es passed, plus iPhone 18 Pro and both iPad simulator E2Es. |

The E2E test drives the real app UI with the 5-second mock load and local storage. Separate device checks establish persistence after an actual relaunch. [E2E source](../integration_test/app_flow_test.dart)

## Requirement audit

| # | Brief (page) | Requirement | Status | Evidence / note |
|---|---|---|---|---|
| 1 | Goal (p.1) | Single screen; unread stand out; tap opens in place and marks read at once; failed save rolls back kindly | PASS | One route `/` only, no `Navigator.push`/dialogs/pages in `lib`; E2E on six devices (P21–P22; final code on 3.50.3, P33) |
| 2 | Design (p.1) | Calm, scannable; unread obvious; read items fade back | PASS | D-40/D-45; contrast tables (P13/P14) |
| 3 | Design (p.1) | Suggested palette | PASS with note | Hue kept; small text and filled controls use `#0E7490` because `#0891B2` is 3.68:1 on white (D-25/D-35, approved) |
| 4 | Screens (p.1) | Wireframes 1–3: Notices, opened in place, save failed + "Couldn't mark as read · Retry" | PASS with note | Screenshots 02, 03, 04. Times show the clock time ("6:15 PM"), not "2 h ago": the data has times only (D-10, approved) |
| 5 | States (p.2) | Loading: skeleton, 5 s delay, visible for 5 s | PASS | E2E asserts skeleton at 3 s and list only after ≥ 5 s, on Android, iPhone, iPad; screenshot 01 |
| 6 | States (p.2) | Empty: comment out the mock response → empty UI | PASS | Literal comment-out verified on the phone (P14); debug switch on all devices (E2E); screenshot 08 |
| 7 | States (p.2) | Error: message + Retry; internet off; Retry works after reconnecting | PASS with note | Airplane mode → error → reconnect → Retry on the Android phone and tablet emulators (P13–P16) and physical A54 (P22–P23). The iOS E2E used the fail-next-load switch. |
| 8 | UI/UX (p.2) | Unread obvious without colour alone | PASS | Bold title + "New" label + border; semantics "New" |
| 9 | UI/UX (p.2) | Opens in place, marks read instantly, badge counts down at once | PASS | E2E badge 7→6 immediately; widget tests |
| 10 | UI/UX (p.2) | Failed save: unread again + snackbar Retry, no raw error | PASS | E2E all devices; no exception text reaches the UI (source check: no `toString`/messages of errors in presentation) |
| 11 | UI/UX (p.2) | Pull to refresh; skeletons; Unread filter → "You're all caught up" | PASS | E2E all devices; screenshots 06, 07 |
| 12 | Must have (p.3) | Repository + mock API from local JSON, 5 s delay; Dio mock adapter or fake class | PASS | Dio custom adapter → fake server (D-02); repository contract in domain |
| 13 | Must have (p.3) | All / Unread chips, unread count badge, pull to refresh | PASS | E2E; screenshots 02, 05, 07 |
| 14 | Must have (p.3) | Optimistic mark-as-read and Mark all read, both with rollback; double-tap protection | PASS | E2E (both rollbacks + Retry); controller tests for double taps (D-08, D-30) |
| 15 | Must have (p.3) | Expand in place, no detail screen; read state survives restart | PASS | Android force-stop restart (P13, P15, P16 screenshot 17); iPhone + both iPads relaunch (P17) |
| 16 | Bonus (p.3) | Category filter chips | PASS | E2E all devices; D-49 |
| 17 | Bonus (p.3) | Swipe read/unread with undo | PASS | E2E across six devices (both directions and Undo). P32 reproduced and fixed K-24, then verified the exact sequence in a widget test and on the Pixel emulator; P33 repeated it on the physical A54 release on 3.50.3. |
| 18 | Bonus (p.3) | Attachment chip when a notice has a link | PASS | E2E all devices (chip + "Link copied"); D-50 (approved); screen-reader fix K-14 |
| 19 | Data (p.3) | 12 notices EN + BN (category, time, read flag) | PASS | Seed test; starter n_001–n_005 verbatim (D-04) |
| 20 | Data (p.3) | No random errors; debug switch fails next load or save once | PASS | Server tests; E2E; switches are one-shot (empty-list toggle is separate, D-06/D-52) |
| 21 | Stack (p.3) | Latest stable Flutter, Dart 3 | PASS | The project FVM pin matches the verified [official stable release](https://storage.googleapis.com/flutter_infra_release/releases/releases_macos.json), 3.50.3 / Dart 3.14.3. Global SDK unchanged. Revalidated on 3.50.3 in P33 (host, six-device E2E, release builds). |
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
| 32 | Read state (p.4) | In-memory flags in the mock API; next GET reflects them; saved to local storage | PASS | Server and repository tests, plus restart checks on Android and iOS. P32 reproduced and fixed K-25, then passed the controlled write failure test. |
| 33 | Read state (p.4) | All data fictional | PASS | `.example` links, invented notices |
| 34 | Deliverables (p.3) | Git repo, ≥ 3 meaningful commits | PASS locally | 27 commits on local `main`, including separate foundation, data, UI, test, fix and documentation milestones. Delivery location pending (owner). |
| 35 | Deliverables (p.3) | Clean analysis and formatted code | PASS | Final code on Flutter 3.50.3: clean analysis and no format changes (P33, P34 fresh clone, P35 with 66 files and 112 host tests). Also P32 on 3.50.2. |
| 36 | Deliverables (p.3) | README with how to run, decisions, cuts, and more time | PASS | All four sections present. Fresh clone of the final code on Flutter 3.50.3 (P34). |
| 37 | Deliverables (p.3) | README links a log with all AI prompts recorded individually | **Partial** | Link and available prompt texts verified. The original ChatGPT prompts are outstanding. |
| 38a | Deliverables (p.3) | Screenshots of every screen on one phone | PASS | 18 reviewed 1344 × 2992 PNGs from one Pixel 10 Pro XL emulator on the corrected release (Flutter 3.50.2; app code unchanged since, P33 review). |
| 38b | Deliverables (p.3) | 30-second screen recording | PASS | Exact 30.0 s, re-recorded from the final release (P36). Branded splash, required core flows, fixed-width menu and completed refresh. |
| 39 | Scope (p.1) | Owner can explain submitted files and design choices | Not Verified | README and decision log support interview preparation. |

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

## Confirmed regressions

| ID | Baseline result | Fix and verification |
|---|---|---|
| K-24 | The widget test and Pixel release showed a collapsed read card still visible under Unread after open, swipe unread, then swipe read. | Swipe-to-read clears the retained visibility for that card. The widget test and exact Pixel release sequence passed. |
| K-25 | With a controlled write failure, the failed read flag was restored in memory but persisted by the overlapping successful write. | The fake server runs saves in order and publishes a flag map after its write succeeds. The restart and live GET agreed in the controlled regression test. |

The 63 affected tests passed on Flutter 3.50.2, as did the full 111-test host suite. On Flutter 3.50.3 (P33) both regression tests were rechecked against the unfixed code (they fail) and the fixed code (they pass), the full suite passed 111 tests, and K-24 passed on the physical A54 release build. [Verification history](DEVELOPMENT_TRACKER.md)

## Media review

All 18 replacement PNGs opened at 1344 × 2992. The state coverage is complete and the controls are legible. Image 07 shows the refresh indicator. Image 10 shows loading after Retry. Separate device evidence establishes completed recovery and relaunch persistence.

| Files | Reviewed states |
|---|---|
| 01–04 | Skeleton, notices, opened notice, save rollback and Retry |
| 05–07 | Unread filter, caught up, refresh in progress |
| 08–10 | General empty, offline error, retry loading |
| 11–14 | Exams filter, swipe, Undo result, attachment |
| 15–18 | English dark, Bangla dark, retained state after relaunch, debug menu |

The 18 screenshots were captured from the Android release containing K-24 and K-25 on Flutter 3.50.2. Since then only the SDK pin, one regenerated provider hash and the fixed menu width changed; screenshot 18 already shows the final menu width, and the app was retested on 3.50.3 (P33, P35), so the screenshots still represent the final app.

The recording was re-recorded in P36 from the release build of the final code (`f062443`, Flutter 3.50.3) on the same Pixel 10 Pro XL emulator, then trimmed to exactly 30.0 s at 672 × 1496. Frames checked every second, and every 0.5 s around the refresh: launch and branded splash, about 5 s of skeleton, notice expansion with the badge going from 7 to 6, the settings menu at its fixed width, the armed save failing with the notice back to unread and a Retry snackbar, Retry, Unread (5 left), Mark all read, caught up, All, and a pull to refresh whose indicator clears at about 27.8 s before the list scrolls. [Screen captures](screenshots) · [Recording](recording/notice_101_demo.mp4)

## Submission handoff

| Required item | Location | Readiness |
|---|---|---|
| Git repository, source, project config and history | Repository root, local `main` (all work committed, P34) | Local history meets the brief. Reviewer repository and access pending (owner). The cached `origin/main` has diverged from local `main`; the remote is not usable as delivery evidence. |
| Clean analysis and format | Evidence above and in [README](../README.md) | Pass in P33 on the corrected working tree with Flutter 3.50.3 (also P32 on 3.50.2). |
| README | [README.md](../README.md) | Complete. |
| Prompt log linked from README | [AI_USAGE_LOG.md](../AI_USAGE_LOG.md) | Partial. Original ChatGPT prompts outstanding. |
| One-phone screenshots | [docs/screenshots](screenshots) | Ready. P32 recaptured the corrected release; reviewed P33. |
| 30-second screen recording | [docs/recording/notice_101_demo.mp4](recording/notice_101_demo.mp4) | Ready. 30.0 s, re-recorded from the final release (P36). |

Tests, selected device evidence and the traceability matrix can support the submission. The assessment PDF, agent instructions, initial analysis, working tracker and full decision log are internal materials. Signed installables and a separate audit report are outside the brief's deliverable list.

## Result

The app meets every mandatory functional, state, UI/UX, stack and mock API requirement, plus all three bonus features, with evidence on the final code and the latest stable Flutter (3.50.3). README, screenshots and the recording are ready. Two items still need the owner: the original ChatGPT prompts for the AI usage log (or acceptance of the disclosed gap), and a reviewer-accessible repository. Everything is committed locally; nothing has been pushed or submitted.
