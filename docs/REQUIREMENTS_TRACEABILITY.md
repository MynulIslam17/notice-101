# Requirements Traceability Matrix — Notice 101

An internal development control set by the project owner. It is **not** a company deliverable.
Source: `Assessment Brief.pdf`. Wording is quoted from the PDF. Status labels distinguish verified baseline behaviour, partial coverage, and unverified work.
Updated 2026-12-12 against the original four-page brief, source and existing evidence. Final results (P33–P34) apply to `2cdfc0d` on Flutter 3.50.3; earlier results to `0bbead1` (3.50.2). See the [compliance report](FINAL_COMPLIANCE_REPORT.md) and [tracker](DEVELOPMENT_TRACKER.md).

## Mandatory — functional, states, UI/UX, data

| ID | Original wording (PDF) | Ref | Class | Expected behaviour / approach | Status | Open issues |
|---|---|---|---|---|---|---|
| M-01 | "A small notice board on a single screen" / "There is no separate detail screen" | p.1 Goal; p.3 Must have | Mandatory | See evidence. | VERIFIED | One route; in-place expansion, no detail screen. Widget tests + emulator (docs/evidence/mobile_ui/03). |
| M-02 | "Fetch notices through a repository from a mock API (the local JSON file, answered after 5sec delay)" | p.3 Must have | Mandatory | Controller → repository → Dio → mock adapter → `assets/data/notices.json` | VERIFIED | Repository→Dio→mock adapter; list appears after the 5 s load on the emulator (01→02); repository tests. |
| M-03 | "Display skeleton placeholders. Keep the Mock API call enabled with a 5-second delay. Verify that skeleton loading remains visible during those 5 seconds." | p.2 Loading | Mandatory | Skeleton list (wireframe 4) while GET is pending (5 s) | VERIFIED | Skeleton on screen at ~2.5 s and ~3 s into real 5 s loads (01, cold start and reload); widget test: skeleton while loading, cards after. |
| M-04 | "Comment out the Mock API response to trigger the empty state. Verify that the empty-state UI appears correctly." | p.2 Empty | Mandatory | Empty view "No notices yet…" when the list is empty | VERIFIED | Emulator: the literal comment-out of the marked line in `fake_notice_server.dart` → build → empty state (mobile 24), then restored. E2E also covers the debug switch. Submission PNG 08 shows the empty state. |
| M-05 | "Display error message with a Retry action. Turn off the internet connection to see this state. Verify that the error state appears and Retry works after reconnecting." | p.2 Error | Mandatory | Error view plus Retry. Offline triggers it. | VERIFIED | Emulator airplane mode → error state (11); reconnect + Retry → skeleton → list (12). Widget test with simulated offline. |
| M-06 | "All three states (Loading, Empty, and Error) should be properly implemented and visually verified." | p.2 | Mandatory | See evidence. | VERIFIED | Loading/empty/error shown in submission PNGs 01, 08 and 09. |
| M-07 | "Unread is obvious without colour alone" | p.2 UI/UX | Mandatory | See evidence. | VERIFIED | "New" text label + bold title (not colour alone); widget test checks label + weight; 02. |
| M-08 | "Tapping a notice opens it in place (the card expands to show the full text) and marks it read instantly." | p.2 UI/UX; p.1 Goal | Mandatory | AnimatedSize expansion showing the full localised body. Optimistic read. | VERIFIED | Card expands in place and is marked read before the save returns (03, 04); widget test with a 300 ms save. |
| M-09 | "The unread badge counts down at once." | p.2 UI/UX | Mandatory | Badge derived from state, updated before the POST | VERIFIED | Badge 7→6 on open, 6→5 during the in-flight save (03, 04); widget test. |
| M-10 | "A failed save rolls back kindly: the item becomes unread again and a snackbar offers Retry. No raw error." | p.2 UI/UX; p.1 Goal | Mandatory | Revert, snackbar "Couldn't mark as read" + Retry | VERIFIED | Debug fail-next-save → "New" back, badge restored, card collapsed, snackbar "Couldn't mark as read" + Retry (05); Retry marks read (06). Widget test. |
| M-11 | "Pull to refresh and skeletons." | p.2 UI/UX; p.3 Must have | Mandatory | RefreshIndicator → GET via repository | VERIFIED | Pull to refresh on the emulator (13) + widget tests (success, failure with Retry snackbar). |
| M-12 | "The Unread filter shows a friendly empty view ("You're all caught up")." | p.2 UI/UX | Mandatory | See evidence. | VERIFIED | "You're all caught up" under Unread after Mark all read (09); widget test. |
| M-13 | "List with All / Unread filter chips and an unread count badge." | p.3 Must have | Mandatory | Two chips. Count on the Unread chip. | VERIFIED | All/Unread chips + count badge on the Unread chip (D-11) (02, 08); widget tests. |
| M-14 | "Optimistic mark-as-read (on open) … with rollback if the mock save fails." | p.3 Must have | Mandatory | See evidence. | VERIFIED | See M-08/M-10. |
| M-15 | "… and Mark all read, both with rollback if the mock save fails." | p.3 Must have | Mandatory | See evidence. | VERIFIED | Device: Mark all read success (09); fail-next-save → optimistic → rollback + snackbar → Retry → all read, 12 stored (mobile 27–29). Widget + controller tests. |
| M-16 | "Protect against double taps." | p.3 Must have | Mandatory | See evidence. | VERIFIED | Mark all read disabled while a save is in flight (04, D-30); widget + controller tests (one request per double tap). |
| M-17 | "Read state survives an app restart (local storage)." / "Also save the read flags in local storage, so they survive an app restart." | p.3 Must have; p.4 | Mandatory | The server serializes writes and publishes the saved flags before returning success. It re-seeds from storage on start. | VERIFIED | Emulator: `am force-stop` + relaunch keeps reads (07); stored flags read back with `run-as` match. A54 and iOS relaunch evidence also exists. P32 verified the K-25 correction with a controlled write failure. |
| M-18 | "Keep the read flags in memory inside the mock API. After a successful read, the next GET returns the new state." | p.4 | Mandatory | See evidence. | VERIFIED | `fake_notice_server_test.dart`: next GET reflects reads; mutation-checked. |
| M-19 | "Mock JSON with 12 notices in English and Bangla (category, time, read flag)." | p.3 Data; p.4 | Mandatory | 5 starter + 7 added records, same schema | VERIFIED | `notices_seed_test.dart`: 12 records, starter n_001–n_005 equal to the brief, exact field names. Rendered on phone and tablet in EN/BN. |
| M-20 | "There are no random errors: a small debug switch makes the next load or save fail once" | p.3 Data | Mandatory | Debug menu: fail-next-load, fail-next-save. Each resets after one use. | VERIFIED | Debug menu (D-12): fail next load → error state (18); fail next save → rollback (05); each fails once. Widget + data tests. |
| M-31 | Mock API contract table (4 calls, 200, shapes) | p.3 Mock API | Mandatory | See INITIAL_ANALYSIS §7 | VERIFIED | `fake_notice_server_test.dart`: 4 calls, 200, exact shapes, unread filter, `updated` count. |
| M-32 | "All data is fictional." | p.4 | Mandatory | See evidence. | VERIFIED | All records fictional (no real people/data). |

## Mandatory — stack & architecture

| ID | Original wording | Ref | Class | Approach | Status | Open issues |
|---|---|---|---|---|---|---|
| M-21 | "Latest stable Flutter, Dart 3." | p.3 Stack | Mandatory | Project-specific FVM pin, Flutter 3.50.3 / Dart 3.14.3 (D-61) | VERIFIED | P32 installed and checked the manifest’s stable tag and project pin. Revalidated in P33 (host, six-device E2E, release builds) and fresh clone in P34. |
| M-22 | "flutter_riverpod with riverpod_annotation codegen" | p.3 | Mandatory | See evidence. | VERIFIED | All providers use `@riverpod` codegen (`.g.dart` committed). |
| M-23 | "go_router" | p.3 | Mandatory | See evidence. | VERIFIED | go_router, single route `/`. |
| M-24 | "dio" | p.3 | Mandatory | Dio + custom HttpClientAdapter | VERIFIED | Dio + custom HttpClientAdapter + connectivity interceptor (D-02, D-32). |
| M-25 | "freezed" | p.3 | Mandatory | See evidence. | VERIFIED | freezed: Notice, NoticeDto, NoticeBoardState. |
| M-26 | "Bangla and English with easy_localization. No hard-coded user text." | p.3 | Mandatory | en.json / bn.json. All UI strings are keys. | VERIFIED | All UI text via `context.tr` (EN/BN parity test); Bangla screens 19–22; times/digits localised (D-39). |
| M-27 | "Folders per feature: features/<name>/{data,domain,presentation}" | p.3 | Mandatory | See evidence. | VERIFIED | `test/architecture_test.dart`: only data/domain/presentation layers. |
| M-28 | "Screens never import the data layer." | p.3 | Mandatory | See evidence. | VERIFIED | `test/architecture_test.dart`: presentation imports no data; domain imports neither. |
| M-29 | "Colours and spacing from the theme. Light and dark mode." | p.3 | Mandatory | See evidence. | VERIFIED | Colours/spacing/sizes from theme extensions; light + dark on the emulator; contrast table (tracker §3) + guideline widget tests. |
| M-30 | "Mock data only. No real API keys." | p.3 | Mandatory | Local adapter. The interceptor checks device interface status through `connectivity_plus` without network traffic. | VERIFIED | Mock data only; base URL on the reserved `.invalid` domain; no keys. |

## Submission deliverables

| ID | Original wording | Ref | Status | Notes |
|---|---|---|---|---|
| S-01 | "Git repo with at least 3 meaningful commits." | p.3 Deliverables | VERIFIED locally | 27 local commits. Reviewer-accessible destination pending (owner, K-22). Fresh clone tested at `01a376c` (P16) and `2cdfc0d` on Flutter 3.50.3 (P34). |
| S-02 | "flutter analyze clean" | p.3 | VERIFIED | Flutter 3.50.3 (P33, P34 fresh clone): no issues, 111 host tests passed. Also P32 on 3.50.2. P35 (menu-width fix): no issues, 112 host tests. |
| S-03 | "code formatted" | p.3 | VERIFIED | 65 files, zero changes on Flutter 3.50.3 (P33, P34) and 3.50.2 (P32). |
| S-04 | "README: how to run, key decisions, what you cut, and what you would do with more time." | p.3 | VERIFIED | All four sections present. Run workflow tested at `01a376c` and on the final code (P34). Current README records coverage, provenance and limitations. |
| S-05 | "AI usage log in the README: All prompts in a file one by one." | p.3 | **PARTIAL** | README links to the log. Available prompts recorded individually. Original ChatGPT prompts for the instruction files are outstanding. |
| S-06 | "Screenshots of every screen on one phone" | p.3 | VERIFIED for coverage | `docs/screenshots/` 01–18 cover all six wireframes on one Pixel 10 Pro XL emulator. P32 recaptured the release containing both fixes, built on Flutter 3.50.2. The 18 PNGs are 1344 × 2992. |
| S-07 | "plus a 30-second screen recording." | p.3 | VERIFIED | `docs/recording/notice_101_demo.mp4`, 30.0 s, 672 × 1496. Re-recorded in P36 from the final release (`f062443`, Flutter 3.50.3): splash, core flows, fixed-width menu and completed refresh. |

## Optional (Bonus)

| ID | Wording | Ref | Status |
|---|---|---|---|
| O-01 | "Category filter chips." | p.3 Bonus (also drawn on p.1) | VERIFIED (optional, Prompt 15): D-49; controller + widget tests; phone + tablet devices (bonus 01–03, 11) |
| O-02 | "Swipe to mark read or unread with undo." | p.3 Bonus | VERIFIED (optional, Prompt 15): D-48, D-51; adds `POST /notices/{id}/unread` (owner approved). Existing tests and device evidence cover both directions and Undo. P32 reproduced and verified the K-24 correction in the widget test and on the Pixel emulator; P33 on the physical A54 release (3.50.3). |
| O-03 | "Show an attachment chip when a notice has a link." | p.3 Bonus | VERIFIED (optional, Prompt 15): D-50; links detected in notice text, so the schema is unchanged; links only in added notices n_006/n_009/n_011; tests + devices (bonus 08–09, 12–13) |

## Suggested guidance

| ID | Wording | Ref | Notes |
|---|---|---|---|
| G-01 | "Suggested palette: #0891B2 #E6F6FA #0F2530 #E5484D" | p.1 | Used as theme seed colours. Dark-mode variants derived for contrast. |
| G-02 | "Mood: Calm, clear and scannable. Unread items are obvious at a glance and read items fade back." | p.1 | |
| G-03 | Wireframes 1–6 (layout, icons, copy) | p.1–2 | Visual reference. Placeholder titles are not reproduced. |

## Project-owner quality goals (not company requirements)

| ID | Goal | Source | Status |
|---|---|---|---|
| PO-01 | Adaptive layout: mobile follows the wireframes; a dedicated tablet layout (iPad / Android tablets) chosen by width; shared widgets, state and design system; portrait + landscape; EN/BN; light/dark; 48 dp targets; no overflow. Must keep M-01 (single screen) and M-08 (in-place expansion). | Owner, Prompt 8; `MASTER_INSTRUCTIONS.md` §11; D-19–D-22 | VERIFIED (Prompt 14): breakpoints 600/840, medium + expanded layouts (D-46); 11 layout tests; phone live resize + rotation, Pixel Tablet AVD portrait/landscape, iPad 11"/13" portrait (D-47); EN/BN, light/dark; state kept. P16 tablet checks cover refresh, save rollback and Mark all read. P21 also covers tablet E2E. |
