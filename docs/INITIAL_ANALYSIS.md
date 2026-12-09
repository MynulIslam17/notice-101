# Notice 101 — Initial Analysis & Implementation Plan

Status: Plan **approved in principle** by the project owner (Prompt 3, 2026-12-09). **Revisions:** D-05 (offline: connectivity_plus instead of the DNS lookup) and D-15 (project-specific SDK instead of a global upgrade). Notice content (§8) is under owner review. `docs/DECISION_LOG.md` is the current record, and this document is the original analysis.
Source of truth: `Assessment Brief.pdf` (4 pages). This analysis read both the extracted text and the rendered page images.
Labels used below: **[CO]** = company requirement (PDF) · **[PO]** = project-owner instruction (CLAUDE.md / MASTER_INSTRUCTIONS.md) · **[REC]** = engineering recommendation.

Requirement IDs (e.g. `M-03`) refer to `docs/REQUIREMENTS_TRACEABILITY.md`. Decision IDs (`D-xx`) refer to `docs/DECISION_LOG.md`.

---

## 1. Page-by-page analysis

**Page 1: Scope, Goal, Design direction, Screens (3 wireframes)**
- Scope: whole brief in one file. "Finishing the core well beats starting everything." AI use is allowed, but the candidate "must be able to know about every file and every design choice".
- Goal: a notice board on **a single screen**. Unread notices stand out. Tapping opens the notice **in place** and marks it read straight away. A failed save "must roll back kindly".
- Design: mood is "Calm, clear and scannable. Unread items are obvious at a glance and read items fade back." The palette `#0891B2 #E6F6FA #0F2530 #E5484D` is labelled **"Suggested"**.

**Page 2: States (3 wireframes), UI/UX requirements**
- Loading: skeleton placeholders, Mock API "with a 5-second delay", and the skeleton must stay visible for those 5 s.
- Empty: "Comment out the Mock API response to trigger the empty state." Verify the UI.
- Error: an error message plus Retry. "Turn off the internet connection to see this state." Retry must work after reconnecting.
- Expected result: all three states implemented **and visually verified**.
- UI/UX: unread must be obvious without colour alone. A tap expands the card to show the full text and marks it read instantly. The badge counts down at once. A failed save rolls back (the item becomes unread again) and a snackbar offers Retry, with no raw error. Pull to refresh and skeletons. The Unread filter's empty view says "You're all caught up".

**Page 3: Must have, Bonus, Data, Stack and rules, Deliverables, Mock API**
- Must have: a repository fetching from a mock API (local JSON, "answered after 5sec delay"; Dio mock adapter or plain fake class). All/Unread chips plus an unread count badge. Pull to refresh. Optimistic mark-as-read (on open) and Mark all read, both with rollback and double-tap protection. In-place expansion with no detail screen. Read state survives restart (local storage).
- Bonus: category filter chips; swipe read/unread with undo; an attachment chip when a notice has a link.
- Data: 12 notices in EN + BN (category, time, read flag). No random errors. A debug switch makes the next load or save fail once.
- Stack: latest stable Flutter, Dart 3, flutter_riverpod + riverpod_annotation codegen, go_router, dio, freezed, easy_localization. Folders are `features/<name>/{data,domain,presentation}`, and screens never import data. No hard-coded user text. Colours and spacing come from the theme. Light and dark mode. Mock data only, no real API keys.
- Deliverables: Git repo with at least 3 meaningful commits; `flutter analyze` clean; formatted code; README (how to run, key decisions, what you cut, more time); AI log; screenshots of every screen on one phone; a 30 s recording.
- Mock API: a fake API that answers "after about half a second", plus a 4-row contract table (§7).

**Page 4: Keep the Read State, starter JSON**
- Read flags are kept in memory in the mock API. The next GET after a successful read returns the new state. Flags are also saved to local storage so they survive a restart. All data is fictional. The page has 5 starter records (§8).

## 2. Wireframe visual analysis

| # | Wireframe | What it shows | Notes |
|---|---|---|---|
| 1 | Notices | "Notices" heading, "Mark all read" text action (primary colour), chips All (filled) / Unread / Exams / Classes (outlined, wrapping to 2 rows). Cards have a light-accent square icon tile, a bold title, "2 h ago · Exams" metadata and a "New" label at the right in primary colour. Read cards (Holiday notice, Fee reminder) are faded grey with no "New" label. | No unread **count badge** is drawn, although the text requires one (M-05). Times are **relative** ("2 h ago", "Yesterday", "Mon", "Sun"), but the data is time-only (A-05). Titles differ from the starter JSON (placeholder content). |
| 2 | Notice opened (in place) | The first card has lost its "New" label (now read). Grey placeholder lines below it represent the body text. The other cards are pushed down. | The body lines are drawn just outside the card border. The text says "the card expands", which is what we follow. |
| 3 | Save failed (rollback) | The first card shows "New" again and is collapsed. A dark snackbar reads "Couldn't mark as read" with an orange/amber "RETRY" action. | Only 2 cards are drawn (simplification). The RETRY colour is amber, not the palette red. |
| 4 | Loading | Heading only (no chips or action). 5 skeleton rows: a square tile plus two bars. | Skeletons, not a spinner. |
| 5 | Empty | Heading. A centred circle in light accent with a megaphone. "No notices yet" / "New notices from your school show up here". | |
| 6 | Error | Heading. A centred circle in light red tint with a warning triangle. "Couldn't load notices" / "Check your connection and try again." A filled primary "Retry" button. | |

Language, theme and debug controls do not appear in any wireframe (A-08).

## 3. Mandatory requirements (company)
See the matrix: **M-01 … M-30** (functional / states / UI-UX / data / stack / architecture) and **S-01 … S-07** (submission).

## 4. Optional features (company "Bonus")
O-01 category filter chips · O-02 swipe read/unread with undo · O-03 attachment chip for linked notices.

## 5. Suggested design guidance (not strictly mandatory)
G-01 palette (`#0891B2` primary, `#E6F6FA` light accent, `#0F2530` dark foreground, `#E5484D` error) · G-02 mood (calm/clear/scannable, read items fade) · G-03 wireframe layout and icons · G-04 wireframe English copy.

## 6. Technology & architecture constraints
M-21 latest stable Flutter + Dart 3 · M-22 flutter_riverpod + riverpod_annotation codegen · M-23 go_router · M-24 dio · M-25 freezed · M-26 easy_localization (BN + EN), no hard-coded user text · M-27 feature folders data/domain/presentation · M-28 screens never import data · M-29 colours and spacing from theme, light and dark · M-30 mock data only, no real API keys.

**Environment finding:** installed Flutter is **3.47.9 / Dart 3.13.7**. `flutter upgrade --verify-only` reports the **latest stable is 3.50.2**. M-21 therefore needs an upgrade (decision Q1).

## 7. Exact mock API contract (p.3)

| Call | Returns | Notes |
|---|---|---|
| `GET /notices` | `200` with `{ server_time, notices: [...] }` | All notices |
| `GET /notices?filter=unread` | `200` with the same shape | Only notices with `is_read: false` |
| `POST /notices/{id}/read` | `200` with `{ id, is_read: true }` | Marks one notice as read |
| `POST /notices/read-all` | `200` with `{ updated: <count> }` | Marks all notices as read |

Not specified (implementation choices, D-09): `server_time` format (proposed ISO-8601 UTC); failure status and payload (proposed `503` with `{ "error": "simulated_failure" }`, never shown to the user); unknown id (`404`); unknown route (`404`).

## 8. Starter JSON analysis (p.4)
Fields: `id, category, title_en, title_bn, body_en, body_bn, published_at, is_read`. Categories used: `classes`, `general`, `exams`.

| id | category | title_en | published_at | is_read |
|---|---|---|---|---|
| n_001 | classes | Class rescheduled | 09:45:00 | false |
| n_002 | general | Holiday notice | 11:59:59 | true |
| n_003 | exams | Exam reminder | 16:00:01 | false |
| n_004 | general | App update available | 17:30:00 | true |
| n_005 | classes | Live class recording available | 19:00:00 | true |

**Bangla text extraction warning:** the PDF *text layer* corrupts the Bangla. Conjuncts such as "ক্লা" are dropped, and letters are split ("সে র", "পরি বর্তন"). Below is a transcription from the **rendered page image**. The project owner should confirm it (Q6):

| id | title_bn | body_bn |
|---|---|---|
| n_001 | ক্লাসের সময় পরিবর্তন | আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে। |
| n_002 | ছুটির বিজ্ঞপ্তি | জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে। |
| n_003 | পরীক্ষার অনুস্মারক | মডেল টেস্ট ২ আগামীকাল সকাল ১০টায় শুরু হবে। ১০ মিনিট আগে প্রস্তুত থাকুন। |
| n_004 | অ্যাপের নতুন সংস্করণ এসেছে | সর্বশেষ ফিক্স ও ফিচার পেতে অ্যাপ আপডেট করুন। |
| n_005 | লাইভ ক্লাসের রেকর্ডিং পাওয়া যাচ্ছে | গতকালের ইংরেজি ক্লাসের রেকর্ডিং এখন পাওয়া যাচ্ছে। |

`published_at` is a **time of day only**. There is no date, so we must not invent dates (A-05).

### Proposed 7 additional fictional records (n_006–n_012), clearly marked as additions (Q5)
These use the same schema and only the existing three categories. Four of the titles match wireframe titles so the screenshots line up. In the asset they will be marked as added by the candidate. JSON allows no comments, so the marking goes in a README note and a decision log entry.

| id | category | title_en / title_bn | body_en / body_bn | published_at | is_read |
|---|---|---|---|---|---|
| n_006 | exams | Exam routine published / পরীক্ষার রুটিন প্রকাশিত | The half-yearly exam routine is now available. Check the date for each subject. / অর্ধবার্ষিক পরীক্ষার রুটিন এখন পাওয়া যাচ্ছে। প্রতিটি বিষয়ের তারিখ দেখে নিন। | 08:30:00 | false |
| n_007 | classes | New live class added / নতুন লাইভ ক্লাস যোগ হয়েছে | A new Physics live class has been added for Thursday at 7 PM. / বৃহস্পতিবার সন্ধ্যা ৭টায় পদার্থবিজ্ঞানের একটি নতুন লাইভ ক্লাস যোগ করা হয়েছে। | 10:15:00 | false |
| n_008 | general | Fee reminder / ফি পরিশোধের অনুস্মারক | Please pay this month's course fee by the 10th. / অনুগ্রহ করে ১০ তারিখের মধ্যে এই মাসের কোর্স ফি পরিশোধ করুন। | 12:30:00 | true |
| n_009 | exams | Exam results published / পরীক্ষার ফলাফল প্রকাশিত | Results for Model Test 1 are now available in your profile. / মডেল টেস্ট ১-এর ফলাফল এখন আপনার প্রোফাইলে পাওয়া যাচ্ছে। | 13:45:00 | false |
| n_010 | classes | Class cancelled / ক্লাস বাতিল | Today's Chemistry class is cancelled. A make-up class will be announced soon. / আজকের রসায়ন ক্লাস বাতিল করা হয়েছে। শিগগিরই মেকআপ ক্লাসের ঘোষণা দেওয়া হবে। | 14:20:00 | true |
| n_011 | general | Study materials uploaded / পাঠ্য উপকরণ আপলোড করা হয়েছে | New practice sheets for Chapter 3 are now available. / অধ্যায় ৩-এর নতুন অনুশীলনী শিট এখন পাওয়া যাচ্ছে। | 15:10:00 | false |
| n_012 | exams | Exam syllabus updated / পরীক্ষার সিলেবাস হালনাগাদ | Chapter 5 has been added to the Biology syllabus for the final exam. / চূড়ান্ত পরীক্ষার জীববিজ্ঞান সিলেবাসে অধ্যায় ৫ যোগ করা হয়েছে। | 18:15:00 | false |

Result: 12 notices, 7 unread initially (n_001, n_003, n_006, n_007, n_009, n_011, n_012).

## 9. Contradictions, ambiguities & unspecified details

| ID | Issue | PDF refs | Type | Proposed resolution |
|---|---|---|---|---|
| A-01 | Mock delay: **5 s** (p.2 Loading; p.3 Must have) vs **"about half a second"** (p.3 Mock API) | p.2, p.3 | CONFLICTING | **GET = 5 s** (two explicit mentions, one tied to a verification step). **POST = 500 ms**, so optimistic save/rollback is quick to demo. Both live in one config object. (D-03, **Q2**) |
| A-02 | 12 notices requested vs 5 starter records | p.3 Data, p.4 | AMBIGUOUS | Keep all 5 exactly, add 7 fictional ones (§8), and disclose this. (D-04, **Q5**) |
| A-03 | "Turn off the internet" error test vs a local mock API that never touches the network | p.2 Error, p.3/p.4 | CONFLICTING | A Dio **interceptor** checks real reachability with `InternetAddress.lookup` (dart:io, no new package). If the device is offline, the mock request fails with a connection error, which leads to the error state, and Retry works after reconnecting. This is separate from the deterministic "fail next load/save" debug switch. Limitation: the iOS simulator shares the Mac's network. (D-05, **Q3**) |
| A-04 | "Comment out the Mock API response" for the empty state | p.2 Empty | AMBIGUOUS | One clearly marked line in the mock server, `notices` source list. Commenting it out returns `{server_time, notices: []}` (200), which shows the empty state, not an error. Optionally also a debug toggle "Return empty list" for screenshots. (D-06, **Q4**) |
| A-05 | Wireframe shows relative times ("2 h ago", "Yesterday"), but `published_at` is time-only | p.1, p.4 | AMBIGUOUS | Show a localised **clock time** (e.g. "9:45 AM" / "সকাল ৯:৪৫"). Do not invent dates or relative times. (D-10) |
| A-06 | Unread count badge is required but not drawn in the wireframes | p.2, p.3 | UNSPECIFIED | Count bubble on the **Unread chip** ("Unread 7"). (D-11) |
| A-07 | Category chips in the wireframe vs "Bonus (optional)" | p.1, p.3 | CONFLICTING (resolved by text) | Optional. Only All/Unread are mandatory. Phase 6 if time allows. |
| A-08 | No placement given for language toggle, theme toggle or debug switch | p.3 | UNSPECIFIED | A single overflow (⋮) menu in the header with: Language, Theme, Debug controls. This keeps the wireframe header intact. (D-12) |
| A-09 | Dio is in the required stack, but a "plain fake class is fine" | p.3 | AMBIGUOUS | Use **Dio with a custom `HttpClientAdapter`** that answers from an in-memory fake server. Real Dio requests and responses, no extra mock package. (D-02) |
| A-10 | Unread filter: GET `?filter=unread` vs filtering on the client | p.3 | UNSPECIFIED | **Q7.** Recommendation: one `GET /notices` feeds the list and the badge. The Unread chip filters locally, so switching chips does not show a 5 s skeleton each time. `?filter=unread` is fully implemented in the mock API and repository and covered by tests. Alternative: the Unread chip calls the endpoint. |
| A-11 | Opening an unread notice while the **Unread** filter is active: it becomes read, so does it vanish? | p.2 | UNSPECIFIED | Keep it visible (expanded) until the filter changes or a refresh happens, so the text does not disappear mid-read. (D-13) |
| A-12 | Rollback while expanded: wireframe 3 shows the card collapsed again | p.1 | UNSPECIFIED | On rollback, collapse the card and restore "New", matching wireframe 3. |
| A-13 | Several cards expanded at once? | p.1–2 | UNSPECIFIED | Allow several. A tap toggles the card. |
| A-14 | Ordering of notices | — | UNSPECIFIED | Newest `published_at` first. |
| A-15 | Refresh while a save is in flight | p.3 | UNSPECIFIED | After fetching, re-apply pending optimistic reads on top of the server data, then resolve normally. |
| A-16 | "AI usage log in the README: All prompts in a file one by one" | p.3 | AMBIGUOUS | A separate `AI_USAGE_LOG.md`, plus a README "AI usage" section that summarises it and links to it. |
| A-17 | "Screenshots of every screen", but the app has one screen | p.3 | AMBIGUOUS | Capture each illustrated state (6) plus unread-empty, Bangla and dark mode, all on one device. |
| A-18 | Default locale / theme | — | UNSPECIFIED | English by default, Bangla via the menu, persisted by easy_localization. Theme follows the system by default, with a manual System/Light/Dark choice persisted. |
| A-19 | Storage mechanism | p.4 | UNSPECIFIED | `shared_preferences` (one new package) storing `{id: is_read}` as JSON. |
| A-20 | Debug UI text and "no hard-coded user text" | p.3 | — | Localise the debug labels too. |
| A-21 | Should the PDF and the owner's instruction files be in the Git repo? | [PO] CLAUDE.md §9 | — | Add `Assessment Brief.pdf` to `.gitignore` (**Q8**). |

No conflict was found between CLAUDE.md / MASTER_INSTRUCTIONS.md and the PDF. MASTER §18 says to create CLAUDE.md after approval, but it already exists, which is harmless.

## 10. Existing project vs PDF (read-only inspection)
- Default `flutter create` counter app (`lib/main.dart`, `test/widget_test.dart`). No dependencies beyond `cupertino_icons` and `flutter_lints`.
- **Not a Git repository** (S-01 needs `git init`).
- Flutter 3.47.9 is not the latest stable (3.50.2).
- `android/app/src/main/AndroidManifest.xml` has **no INTERNET permission** (only debug and profile do). The offline check (A-03) needs it in main for release/profile builds.
- `README.md` is the template text. There is no `assets/` folder yet.

## 11. Requirement Traceability Matrix
See `docs/REQUIREMENTS_TRACEABILITY.md`.

## 12. Proposed architecture (minimal, feature-first)

> **Superseded (Prompt 12):** the current folder organization is D-31 / `MASTER_INSTRUCTIONS.md` §11 *Approved Project Structure*. The tree below is the original proposal.

```
lib/
  main.dart                          # bootstrap: easy_localization, SharedPreferences, ProviderScope overrides (composition root)
  app/
    app.dart                         # MaterialApp.router, themes, locale
    router.dart                      # go_router: single route '/'
    theme/app_theme.dart             # ColorScheme from palette, light/dark, AppSpacing ThemeExtension
    settings/                        # theme-mode controller (small, persisted)
  features/notices/
    domain/
      notice.dart                    # @freezed Notice (+ fromJson), NoticeCategory enum
      notice_repository.dart         # abstract NoticeRepository + @riverpod provider (overridden in main)
      notice_failure.dart            # NoticeFailure (load / save / offline), no raw messages
      mock_debug_controls.dart       # abstract "fail next load / fail next save" + provider (overridden in main)
    data/
      mock/fake_notice_server.dart   # in-memory flags, routing, debug "fail next", persistence calls
      mock/mock_notice_adapter.dart  # Dio HttpClientAdapter -> fake server, applies delays
      mock/connectivity_interceptor.dart  # offline -> DioException (A-03)
      mock/mock_api_config.dart      # delays (GET 5s, POST 500ms), flags
      read_state_store.dart          # shared_preferences {id:is_read}
      notice_repository_impl.dart    # Dio calls, JSON -> Notice, DioException -> NoticeFailure
                                     # FakeNoticeServer implements the domain MockDebugControls
    presentation/
      notice_board_controller.dart   # @riverpod AsyncNotifier: list, filter, optimistic ops, in-flight sets, rollback
      notice_board_state.dart        # @freezed state (notices, filter, pending ids, keepVisible ids)
      notice_board_screen.dart
      widgets/ notice_card.dart, filter_bar.dart, notice_skeleton.dart, state_views.dart (empty/error/caught-up), app_menu.dart
assets/
  data/notices.json
  translations/en.json, bn.json
test/  (unit: fake server + repository + controller; widget: states, expand, rollback)
```

**Dependency rule:** `presentation` → `domain` only. `data` → `domain`. `main.dart` (the composition root) wires data into domain by overriding the repository provider and the debug-controls provider. A grep check (`grep -r "notices/data" lib/features/notices/presentation` must return nothing) is part of verification.

**Data flow:** Screen → Controller (Riverpod) → `NoticeRepository` (domain interface) → `NoticeRepositoryImpl` → `Dio` → `ConnectivityInterceptor` → `MockNoticeAdapter` → `FakeNoticeServer` (memory flags, seeded from `notices.json` with persisted flags laid over them) → `ReadStateStore` (shared_preferences, written **only after a successful save**).

**Optimistic flow (single):** tap → if unread and not in flight, set read locally, add to `pendingIds`, badge decreases → `POST` → on success remove from pending; on failure revert that id (unread), collapse, and show a snackbar "Couldn't mark as read" with Retry, which re-runs the same op.
**Mark all:** snapshot the currently unread ids → set all read → `POST read-all` → on failure restore exactly that snapshot and show a snackbar with Retry. The button is disabled while in flight or when nothing is unread.

## 13. Dependencies & codegen (proposed; versions resolved by `flutter pub add` at install time and then recorded)
- dependencies: `flutter_riverpod`, `riverpod_annotation`, `go_router`, `dio`, `freezed_annotation`, `json_annotation`, `easy_localization`, `shared_preferences`, `intl` (declared because DateFormat is used directly; it already arrives via easy_localization).
- dev: `build_runner`, `riverpod_generator`, `freezed`, `json_serializable`, `flutter_lints` (existing).
- Revised (D-05): `connectivity_plus` replaces the DNS lookup (approved, Prompt 4).
- Not included: http_mock_adapter, mocktail, riverpod_lint/custom_lint, google_fonts. The device's own Bangla fonts will be used, and a font is bundled only if rendering problems show up.
- Codegen: `dart run build_runner build --delete-conflicting-outputs`. Generated `*.g.dart` / `*.freezed.dart` files are committed so the project runs straight after `pub get` (D-14).

## 14. Implementation sequence
1. **Foundation:** upgrade Flutter (if approved), `git init` + `.gitignore`, deps, folder skeleton, theme, router, easy_localization with en/bn, analyze clean. → *Commit 1*
2. **Data & state:** notices.json (12), fake server, adapter, interceptor, read store, repository, controller, unit tests. → *Commit 2*
3. **Mandatory UI:** board, chips, badge, cards, expansion, optimistic and rollback snackbars, mark all, pull to refresh, skeleton/empty/error/caught-up, menu (language/theme/debug), widget tests. → *Commit 3*
4. **Verification:** analyze, format, tests, manual runs on one emulator (both themes, both languages, restart, offline). Fixes and doc updates. → *Commit 4*
5. **Optional** (only if 1–4 are verified): O-01 category chips first (cheapest, in the wireframe).
6. **Submission:** README, AI log, screenshots, 30 s recording, final compliance report. → *Commit 5*

## 15. Testing & verification plan
- **Unit:** fake server contract (paths, statuses, shapes, `?filter=unread`, `updated` count, fail-once resets, persistence round trip, restart re-seeding); repository mapping and error mapping; controller (optimistic update, rollback to the exact snapshot, double-tap guard, refresh during pending, badge count).
- **Widget:** skeleton visible at t=4.9 s with fake async; empty view; error view plus Retry; tap expands and shows the full body, removes "New" and decreases the badge; save failure gives rollback plus a snackbar with Retry; Unread empty shows "You're all caught up"; Bangla locale renders the localised strings.
- **Manual / visual (required evidence):** the 6 wireframe states plus unread-empty in EN/BN and light/dark; offline via airplane mode on the Android emulator, then reconnect and Retry; app restart keeps reads; a failed save does not persist across restart.
- **Static:** `flutter analyze` (0 issues), `dart format --set-exit-if-changed .`, import-rule grep, no hard-coded string literals in widgets (review plus grep for `Text('`).

## 16. Submission checklist
S-01 Git ≥3 meaningful commits · S-02 analyze clean · S-03 formatted · S-04 README (run / decisions / cut / more time) · S-05 AI_USAGE_LOG.md linked from README · S-06 screenshots of every state on one phone · S-07 30 s screen recording.

## 17. Decisions requiring approval → see the summary in the chat response and `docs/DECISION_LOG.md` (Q1–Q8).
