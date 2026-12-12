# AI Usage Log — Notice 101

The [README](README.md) links to this record for the assessment's AI usage deliverable. Entries preserve available user prompt text, with context and outcomes outside the quoted blocks. Dates and times use Asia/Dhaka when available. The original ChatGPT instruction-authoring prompts are still outstanding.

Each entry gives the date, the tool, the prompt in its original wording, and, where the record allows, the owner's decisions, the resulting changes and the verification actually performed. Short answers the owner gave to questions during a prompt are recorded under that prompt as owner decisions.

## Recording conventions

- Keep each assessment prompt in its original wording and record it individually. Claude's paste wrappers and generated context summaries are transcript metadata.
- Preserve historical numbering. Lettered entries restore earlier messages at their recorded positions. Entry 2 is owner-supplied.
- Mark any necessary redaction explicitly with the reason.

## Missing originals

The owner confirmed in Prompt 3 that ChatGPT helped prepare `MASTER_INSTRUCTIONS.md` and `CLAUDE.md`. The original prompts from that conversation were unavailable for this review. Supply the original export or text to complete this part of the log. The Flutter starter project also predates the recorded Claude session. AI involvement in creating that starter is unknown.

## Development overview

| Prompts | Tool | Phase | Outcome | Commits |
|---|---|---|---|---|
| 1–3 | Claude Code | Requirements analysis, plan, decisions | Initial analysis, traceability matrix, decision log, tracker; no code | — |
| 4–11 | Claude Code | Foundation | FVM-pinned Flutter 3.50.2, dependencies, theme, localization, router; emulator checks | `fa293aa` |
| 12 | Claude Code | Data layer | Mock API (Dio adapter + fake server), repository, persistence, board controller | `c99bbe3`, `5a0f235` |
| 13–14 | Claude Code | Mobile UI, tablet layout | Notice board, states, rollback, adaptive layout; device evidence | `4e0c3fc`–`0207737` |
| 15 | Claude Code | Bonus features | Category chips, swipe with Undo, attachment chips | `7dff773`–`74b0a97` |
| 16–18b | Claude Code | Verification, E2E, refinements | README, screenshots, recording, E2E test, folder cleanup, splash and icon | `01a376c`–`21952af` |
| 19–23 | Claude Code | Owner changes, device testing, acceptance | Launcher label, badge label fix, six-device E2E, physical A54, owner manual acceptance | `fee071b`–`64d9939` |
| 24–32 | Claude Code (24), Codex (25–32) | Independent review and fixes | Review; K-24/K-25 reproduced and fixed; Flutter 3.50.3 pin; media recaptured | committed in P34 |
| 33–34 | Claude Code | Revalidation, finalization | Fixes rechecked; 111 tests and six-device E2E on 3.50.3; fresh clone; documentation finalized | `bc555ef`, `83db888`, `2cdfc0d`, `e28a13a` |
| 35 | Claude Code | Owner-reported UI fix | Header menu kept at one width (K-27); 112 tests; E2E on phone and tablet emulators | `f062443` |
| 36 | Claude Code | Demo video | 30 s recording re-recorded from the final release with the fixed menu | `0da0959` |
| 37 | Claude Code | README | Reorganized for reviewers: preview, adaptive layout, architecture, supplementary tablet screenshots | README commit |

The [development tracker](docs/DEVELOPMENT_TRACKER.md) holds the full test evidence; the [decision log](docs/DECISION_LOG.md) records each decision with the prompt that approved it.

---

## Prompt 1

- **Date:** 2026-12-09
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Initial requirements analysis and planning (no application code changes)

```text
Let's start by reviewing the assessment brief and our project instructions.

Read Assessment Brief.pdf, CLAUDE.md, and MASTER_INSTRUCTIONS.md carefully, including the wireframes and mock API specifications.

I'd like to understand the full requirements before we start coding. Identify the mandatory features, optional features, technical constraints, and submission requirements. Flag anything ambiguous or contradictory in the brief.

Review the existing Flutter project and suggest a simple, maintainable architecture that meets the assessment requirements without overengineering.

Provide a phased implementation plan and explain the key technical decisions.

Also, initialize the AI usage log and record this prompt verbatim.

For now, let's focus on analysis and planning. Don't modify the application code or install dependencies until we've reviewed the plan.
```

- **Resulting changes:** Created `AI_USAGE_LOG.md`, `docs/INITIAL_ANALYSIS.md`, `docs/REQUIREMENTS_TRACEABILITY.md`, `docs/DECISION_LOG.md`. No application code, dependencies or Git state changed.
- **Verification performed:** Read all 4 PDF pages, including the rendered page images. Inspected the project files. Ran `flutter --version` and `flutter upgrade --verify-only`.

---

## Prompt 2 (owner-reported; not visible in the Claude Code session transcript)

- **Date:** 2026-12-09 (after Prompt 1, per the owner)
- **Tool:** Claude Code (per the owner)
- **Note:** The owner states in Prompt 3 that they "previously replied with 'ok'". The current session's transcript does not contain this message. The wording below is as given by the owner. No implementation resulted from it (verified by file inspection in Prompt 3).

```text
ok
```

---

## Prompt 3

- **Date:** 2026-12-09
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Resolve the planning decisions, review the notice data, create the development tracker

```text
Thanks, the overall plan looks good. Before we start, I have a few points I'd like to clarify.

- Q1: Please verify the latest stable Flutter version from the official source. I have other Flutter projects on this machine, so I'd prefer a project-specific SDK rather than upgrading globally.
- Q2: Agreed. Keep the loading delay at 5 seconds and the save delay at 500ms, with both configurable.
- Q3: Can we handle the offline testing requirement without relying on an external DNS lookup? I'd like to keep the mock API self-contained and the solution reliable.
- Q4: Agreed. Keep both the empty-response testing option and the debug toggle.
- Q5 and Q6: Show me all 12 notices, including the original five, so I can review the English and Bangla content before we finalize it.
- Q7: Agreed. Client-side filtering is fine as long as the unread endpoint is implemented and tested. Make sure a notice doesn't disappear while the student is reading it.
- Q8: Agreed. Keep the assessment PDF out of the public repository.

The other UI decisions look reasonable. Keep the implementation simple and consistent with the brief.

The project instructions were prepared with ChatGPT's assistance. I'll provide the original prompts for the AI usage log separately. Please keep that as a pending task rather than reconstructing the prompts.

I'd also like to keep track of our development progress. Create a simple docs/DEVELOPMENT_TRACKER.md covering:

- Completed, ongoing and pending features.
- Implementation and testing status separately.
- Actual test results and supporting evidence.
- Known bugs and pending decisions.
- Last relevant code change and next steps.

Use the existing requirement IDs and documentation so we don't duplicate information.

Before starting a task, check whether it's already been completed or tested. If a new change affects a previously working feature, retest the affected functionality and update its status.

Add a short instruction to CLAUDE.md so the tracker is reviewed at the beginning of each session and updated as we progress.

Since I previously replied with "ok", check whether any implementation has already started. Preserve completed work and don't upgrade the global Flutter SDK without explicit approval.

For now, let's resolve the remaining decisions, review the notice data and set up the tracker before continuing with the foundation.

Please record this prompt in the AI usage log.
```

- **Resulting changes:** Created `docs/DEVELOPMENT_TRACKER.md`. Updated `docs/DECISION_LOG.md` (approvals; D-05 and D-15 revised; D-18 added), `docs/REQUIREMENTS_TRACEABILITY.md`, `docs/INITIAL_ANALYSIS.md` (revision notes), `CLAUDE.md` (§13 tracker instruction) and this log. No application code, dependencies or SDK changes.
- **Verification performed:** Confirmed that no implementation had started (file inspection, `git status`: not a repo). Fetched the official Flutter release manifest: stable is 3.50.2 / Dart 3.14.2 (2026-12-04).

---

## Prompt 4

- **Date:** 2026-12-09
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Approve FVM, connectivity_plus and the 12 notices; implement the foundation milestone

```text
Let's use FVM to pin the Flutter version without changing my global SDK. I'm also happy with connectivity_plus for offline testing, and the 12 notices look good to me.

Go ahead with the foundation milestone. Keep the setup simple, follow the approved plan, and update the development tracker with the actual changes and test results.

Once the foundation is complete, let me review it before we move on to the data layer.
```

- **Outcome:** The owner interrupted the session at the FVM install step (`brew install fvm`, rejected before it ran). Nothing was installed. Prompt 5 followed.

---

## Prompt 5

- **Date:** 2026-12-09
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Make the tracker rules in CLAUDE.md permanent; implement the foundation milestone

```text
Let's use FVM to pin the Flutter version without changing my global SDK. I'm happy with connectivity_plus for offline testing, and the 12 notices look good to me.

Before starting, check the existing tracker instructions in CLAUDE.md. Make sure they permanently cover the following:

- Review DEVELOPMENT_TRACKER.md before starting any task.
- Check existing implementation and test results to avoid repeating completed work.
- Update the tracker whenever a feature is implemented, modified, tested, or fixed.
- Track implementation and testing statuses separately.
- Record actual test results, known issues, blockers, and pending work.
- When a change affects previously verified functionality, mark the affected tests for regression testing.
- Keep the tracker updated before ending a session or moving to another milestone.
- Resume from the tracker after a new session or context compaction.

Keep these rules concise and avoid duplicating existing instructions. I shouldn't need to remind you to maintain the tracker in future prompts.

Go ahead with the foundation milestone, following the approved plan and assessment brief. Run the relevant checks and update the tracker.

Let me review the foundation before moving on to the data layer.
```

- **Note (automated continuation):** While the SDK downloaded, Claude Code scheduled its own wake-up with the text "Continue the foundation milestone: check the FVM 3.50.2 install, then pub add dependencies, codegen, analyze, format, test, update tracker, commit." That text was **written by the AI, not by the owner**. It is noted here for transparency and is not counted as an owner prompt.

---

## Prompt 6

- **Date:** 2026-12-09
- **Tool:** Claude Code (CLI), model Claude Opus 5.5

```text
is the FVM download done yet?
```

---

## Prompt 7

- **Date:** 2026-12-09
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Continue SDK-independent work while the FVM download runs

```text
While the SDK is downloading, let's continue with tasks that don't depend on it. Review the tracker and identify what we can safely complete in parallel. Keep track of anything that still needs code generation or testing once the SDK is ready. Don't repeat completed work or mark untested features as verified.
```

---

## Prompt 8

- **Date:** 2026-12-09
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Git remote setup, adaptive (mobile/tablet) design rules, tracker rules, planning

```text
While the Flutter SDK is downloading, let's take care of a few things that don't depend on it.

I've created the GitHub repository:

https://github.com/MynulIslam17/notice-101.git

Check the current local Git status and connect the remote if it hasn't already been configured. Review .gitignore before committing or pushing, especially for the assessment PDF, local SDK files, credentials and build artifacts. Preserve any existing commits and continue with meaningful commits as we complete each milestone.

I'd also like the app to have a proper adaptive layout for mobile and tablets, including iPad, rather than simply stretching the mobile UI on larger screens.

For the design, I'd prefer:

- A mobile layout that closely follows the assessment wireframes.
- A dedicated adaptive tablet layout that makes good use of the available screen space.
- Shared widgets, Riverpod state, repositories and business logic across both layouts.
- Consistent typography, colours, spacing and component styling through a shared design system.
- Layout selection based on available screen width rather than device names.
- Proper support for portrait and landscape orientations, both languages and both themes.
- Readable text, accessible touch targets and no layout overflow.

Both layouts should preserve the required single-screen structure, in-place notice expansion and all other interactions specified in the brief.

Before updating the instructions, review the current CLAUDE.md, MASTER_INSTRUCTIONS.md, decision log, development tracker and original assessment PDF.

Integrate the detailed adaptive design guidelines into the appropriate existing section of MASTER_INSTRUCTIONS.md and add a concise reference in CLAUDE.md so they remain part of our permanent development rules. Don't blindly append instructions or duplicate existing rules. Check for conflicts and preserve previously approved decisions.

Tablet support is an additional quality improvement, not an explicit company requirement. The mandatory assessment functionality should still come first.

Also review the existing tracker instructions and make sure the tracker is consistently maintained without needing reminders. It should reflect actual implementation progress, feature changes, bug fixes, test results, regression risks and pending tasks. Track mobile and tablet implementation and testing separately.

For now, focus on the Git setup, instruction updates and development planning. Don't start implementing the tablet UI yet or interfere with the SDK installation.

Continue the remaining foundation checks once the SDK is ready. Avoid repeating completed work, keep the AI usage log up to date, and let me review the verified foundation before moving on to the data layer.
```

- **Resulting changes:** Added Git remote `origin`. Added secret-file patterns to `.gitignore`. Integrated the adaptive-layout rules into `MASTER_INSTRUCTIONS.md` §11 (new subsection), §19, §20 and §24. Added the CLAUDE.md §6 reference and strengthened the §13 tracker rules. Added D-19–D-23 to the decision log and PO-01 to the matrix. Restructured the tracker (mobile/tablet columns, regression risks). No application code changes, no commits, and the SDK install was not touched.
- **Verification performed:** `git status`, `git ls-remote` (remote empty), `git check-ignore`, a `git add -n` dry run, and an inspection of the iOS iPad and orientation settings.

---

## Prompt 8a

- **Date:** 2026-12-09 12:40:41
- **Tool:** Claude Code (CLI)

```text
Continue from where you left off.
```

- **Outcome:** Continuation message recorded in the local transcript.

## Prompt 9

- **Date:** 2026-12-09
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Approve D-21, the prebuilt SDK and #0E7490; check repo visibility and content before any push; continue the foundation checks

```text
I'm happy with the proposed adaptive layout in D-21. Let's use that approach while preserving all the required notice interactions and in-place expansion.

Keep the assessment PDF excluded from Git. Before pushing, confirm the repository visibility and check whether our internal instruction files and documentation contain anything that should not be shared publicly. Don't push anything until this is resolved.

I've also approved switching to the official prebuilt Flutter package and using #0E7490 for small text where better contrast is needed. Please record these as approved decisions so they don't remain open in future reports.

Continue the remaining foundation checks, maintain the tracker and AI usage log, and avoid repeating completed work. Let me review the verified foundation before starting the data layer.
```

- **Resulting changes:** Recorded D-21 (approved), D-24, D-25 and D-26. Stopped the slow FVM GitHub clone and started downloading the official prebuilt 3.50.2 package. Checked visibility (PRIVATE) and scanned the commit candidates (clean). No push.

---

## Prompt 10

- **Date:** 2026-12-09
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Approve the push to the private repo after the foundation checks; keep the identifiers unchanged

```text
Yes, you can push to the private GitHub repository after the foundation checks pass and the first meaningful commit is created. You can include the existing instruction files and documentation, but keep the original assessment PDF, credentials and sensitive files excluded.

Keep the current GitHub username and com.yahya bundle prefix unchanged.

Continue with the approved plan, maintain the tracker and AI usage log, and let me review the verified foundation before starting the data layer.
```

- **Note (automated continuations):** While waiting on long-running builds, Claude Code scheduled its own wake-ups with the texts "Continue the foundation milestone: check the FVM 3.50.2 install, then pub add dependencies, codegen, analyze, format, test, update tracker, commit." and "Continue foundation step 7: once the app runs on emulator-5554, capture screenshots (EN/BN, light/dark), then run README steps, update tracker, commit 1, push to origin main, and stop for owner review." These were **written by the AI, not by the owner**, and are not counted as owner prompts.

---

## Prompt 11

- **Date:** 2026-12-09
- **Tool:** Claude Code (CLI), model Claude Opus 5.5

```text
is the app running on the emulator yet?
```

- **Resulting changes (foundation checks, Prompts 10–11):** Verified the project SDK (D-24 outcome). Added dependencies and removed `cupertino_icons`. Ran codegen. Migrated to `material_ui` (D-27). Switched widgets to `context.tr` (D-28, bug K-05). Fixed the test tap targets and timing. Aligned the Android tooling with the 3.50.2 template (D-29, bug K-06). Did the emulator verification and saved screenshots to `docs/evidence/foundation/`. Executed the README steps. Commit 1 + push to the private `origin`.
- **Verification performed:** `flutter analyze` (no issues), `dart format --set-exit-if-changed` (clean), `flutter test` (4/4), emulator: EN/BN, light/dark, restart persistence; 0 runtime exceptions in the run log.

---

## Prompt 12

- **Date:** 2026-12-09
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Foundation approved; data-layer milestone with refined folder organization

```text
The foundation looks good. As you proceed with the approved data layer milestone, I'd also like to refine the folder organization so the project remains clean and maintainable as it grows.

Review the existing architecture guidelines and keep the feature-first structure required by the assessment.

- Organize the shared preferences provider under core/storage/ and update the relevant imports and generated files.
- Introduce core/network/, core/errors/, constants, utilities and shared widgets only where they have a genuine shared responsibility.
- Keep feature-specific models, data sources and repository implementations inside features/notices/data/.
- Keep entities and repository contracts inside features/notices/domain/.
- Ensure the presentation layer never directly imports the data layer.
- Preserve the existing app-level theme, routing, localization and settings structure.

Continue with the 12 approved bilingual notices, mock API, deterministic failure controls, offline error handling and persistent read state according to our existing plan.

Avoid unnecessary abstractions, empty folders or unrelated refactoring. Update the architecture guidelines if needed so future development follows the same organization.

Run the relevant data-layer tests, regenerate code where necessary, and make sure all existing foundation tests still pass. Keep the tracker, decision log and AI usage log updated.

Use concise, meaningful commit messages. Let me review the completed and verified data layer before moving on to the next milestone.
```

- **Resulting changes:** Moved the SharedPreferences provider to `core/storage/`; added `core/errors/` and `core/network/`; added the notices domain, data layer (12 approved notices, mock API, fail-once debug flags, empty response, offline handling, persisted read state) and board controller/state; added 49 tests (52 total); documented MASTER §11 *Approved Project Structure* + a CLAUDE.md reference; decisions D-30–D-34; updated the matrix and tracker.
- **Verification performed:** codegen; `flutter analyze` (no issues after one doc-comment fix); `dart format`; `flutter test` 52 of 52 (after fixing one test-counting bug); mutation checks of the retry and persistence tests; emulator boot with a clean run log and logcat.

## Prompt 13

- **Date:** 2026-12-09
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Data layer approved; Phase 4 mobile UI milestone

```text
The data layer and controller look good. Let's move on to Phase 4 and build the mobile UI.

Follow the assessment wireframes and our approved design guidelines. I want the app to look polished, modern and professional, with consistent spacing, typography, colours and smooth interactions.

Connect the UI to the existing controller and verify all required interactions, including in-place expansion, unread count, filtering, optimistic updates, rollback, Retry and pull-to-refresh.

Pay particular attention to the loading skeleton, empty states, error states and the settings menu contrast issue (K-07). Verify offline recovery, deterministic failures and read-state persistence through an actual app restart.

Keep the UI components reusable so we can use them for the approved adaptive iPad layout later. Follow our existing theme, localization and accessibility rules.

Run the relevant automated tests and manually verify the mobile UI on the emulator in both languages and themes. Capture screenshots of the implemented states for my review.

Keep the tracker, decision log and AI usage log updated as usual. Avoid unrelated changes and stop after the verified mobile UI milestone so I can review the design before we proceed to the tablet layout.
```

- **Resulting changes:** Design system (palette roles, colour/size/motion tokens, component themes, D-35); reusable presentation widgets connected to the existing controller (notice card, filter chips + badge, pull-to-refresh feed, skeleton, empty/error/caught-up views, retry snackbars, Mark all read, menu with debug switches + "Reload notices"); K-07 menu fix; 26 new EN/BN strings; shared widget-test helper; 15 board widget tests; 22 emulator screenshots in `docs/evidence/mobile_ui/`; D-35–D-41; matrix and tracker updated.
- **Verification performed:** `flutter analyze` clean; `dart format` clean; `flutter test` 67 of 67 (first run: 3 failures — two test mistakes and one real dark-mode chip contrast bug, all fixed); WCAG contrast table 24 of 24; emulator walkthrough: 5 s skeleton, in-place open + badge, optimistic state, fail-next-save rollback + Retry, force-stop restart persistence, Unread filter + caught up, empty, airplane-mode error + Retry after reconnect, fail-next-load, pull to refresh, EN/BN × light/dark, 130 % font; three visual bugs found on the device and fixed.

## Prompt 14

- **Date:** 2026-12-10
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Mobile UI review feedback, remaining manual checks, adaptive tablet layout milestone

```text
I've reviewed all 22 mobile UI screenshots and I'm happy with the overall design. Let's retain the current design without any major changes.

D-35 is approved. For D-39, I'd prefer a natural Bangla 12-hour time format, consistent with our earlier decision. The six-second snackbar (K-08) and immediate offline error behaviour are also approved.

A few minor refinements from my visual review:

- Make the loading skeleton more consistent with the actual notice cards.
- Ensure the debug menu clearly indicates when a failure switch is armed.
- Consider a subtle expansion indicator if it improves usability without departing from the wireframes.
- Recheck the contrast of faded read notices in both themes.

Please complete the two remaining manual checks: Mark all read rollback and the actual comment-out method for the empty state.

Continue with the approved adaptive tablet layout, using our existing shared components, state management and design system. Verify portrait, landscape, width breakpoints, both languages, both themes and state preservation when resizing.

Follow our existing instructions, avoid repeating completed work, run regression tests and keep the tracker, decision log and AI usage log updated.

Capture the tablet screenshots and stop after the verified tablet milestone for my review. We'll address the optional bonus features and final submission requirements next.
```

- **Resulting changes:** Bangla 12-hour time with day period (D-39 revised); card-shaped skeleton (D-42); armed debug indicator with a `changes` stream on the debug controls (D-43); card chevron (D-44); grey read icon replacing the low-contrast faded icon (D-45); adaptive layout: breakpoints and window size classes in the design system, medium centred column, expanded side panel with unread summary, shared widgets/controller (D-46); 14 new tests; 8 new phone and 21 tablet screenshots; D-35, K-08 and offline behaviour recorded as approved; D-47 test setup (local Pixel Tablet AVD).
- **Verification performed:** `flutter analyze` clean; `dart format` clean; `flutter test` 81 of 81 (first run of the new layout tests: 3 test mistakes, fixed); contrast recheck (faded light icon was 2.00:1, fixed to 4.87:1); on the phone emulator: empty state by commenting out the mock response line (then restored), mark-all rollback + Retry, armed indicator, live resize across both breakpoints and rotation with state kept; on the Pixel Tablet AVD: portrait/landscape, EN/BN, light/dark, skeleton, error + Retry, empty; iPad 11"/13" simulators in portrait (found and fixed a medium-layout header misalignment). Test-harness incidents recorded in the tracker (unreproduced extra card openings on the tablet; stray taps on the phone in landscape).

## Prompt 15

- **Date:** 2026-12-10
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Optional features O-01–O-03, tracker cleanup, fresh clone check in the final checklist

```text
The tablet layout looks good. Let's move on to the three optional features: category filters, swipe to mark read/unread with Undo, and attachment chips.

Make sure they work well on both mobile and tablet without breaking the existing features. Follow our current architecture and development guidelines.

Also clean up the outdated tracker statuses, add the missing commit IDs, and keep the tablet glitch, SDK configuration issue and outstanding tests recorded. Add a fresh clone test to the final verification checklist.

Test the new features, check for regressions, update the docs and push the changes. Let me review everything before we start the submission process.
```

- **Resulting changes:** Category filter chips in the wireframe chip row (D-49); swipe to mark read/unread with Undo and a new mock endpoint `POST /notices/{id}/unread` (D-48, D-51); attachment chips from links in notice text, links added to three added notices (D-50); 13 new EN/BN strings; 24 new tests; 14 device screenshots in `docs/evidence/bonus_features/`; tracker restructured (outdated statuses fixed, commit history, outstanding tests, final checklist with a fresh clone test, SDK issue K-03 and emulator-input finding K-11 kept open); matrix O-01–O-03.
- **Verification performed:** `flutter analyze` clean; `dart format` clean; `flutter test` 105 of 105 (all earlier tests unchanged); phone emulator: chips, combined filters, swipe read/unread, Undo, attachment chip + "Link copied", Bangla, restart persistence of a swiped-unread notice, no Flutter errors in logcat; tablet emulator: side-panel chips, swipe, attachment chips, dark mode. Found that the emulator windows receive real host touch input (`getevent`), which explains the earlier tablet glitch; contaminated captures were deleted. A held adb swipe did not toggle (adb artefact suspected; widget test with a held slow drag passes).

## Prompt 16

- **Date:** 2026-12-10
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Final verification and submission preparation

```text
D-48 and D-50 approved. Let's move on to the final verification and submission preparation.

Follow our existing checklist, complete the outstanding tests, resolve the SDK issue and check the slow-swipe behaviour. Verify the release build and fresh clone setup.

Finalize the README, AI usage log, screenshots and 30-second recording. Let me know if you need anything from my side.

Update the tracker with the actual results and stop for my final review before submission.
```

- **Resulting changes:** Android Studio project Dart SDK pointed at the FVM SDK and a tracked VS Code setting (D-54; Android Studio's own Flutter SDK path left as a one-time owner setting, K-03); two bugs found on the device and fixed with tests: the attachment chip was unreachable for screen readers (K-14) and the "Return empty list" switch had a misleading label (D-52); final README; 18 final phone screenshots and a 30-second recording from the release build (D-53); tablet device checks in `docs/evidence/final_checks/`; tracker, matrix and decision log updated.
- **Verification performed:** `flutter analyze` clean; `dart format` clean; `flutter test` 107 of 107 (new chip test fails without the fix); Android release APK built and run on phone and tablet emulators; iOS release build compiled without signing; slow and held swipes toggle on the device (K-12 resolved); tablet: single and swipe rollback with Retry, Undo, pull to refresh, Mark all read, caught up, offline with Retry, Bangla; device clipboard holds the copied link; recording checked frame by frame; fresh clone of `01a376c`: install, analyze, format, 107 tests and app launch all pass. TalkBack could not be driven reliably from the emulator (inconclusive; owner check requested).

## Prompt 17

- **Date:** 2026-12-10
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Final audit against the original brief and platform verification

```text
Go ahead with the final audit against the original assessment PDF. Check all mandatory requirements, bonus features, technical requirements and submission deliverables.

Verify the app's functionality on Android, iPhone and iPad, including core interactions and error recovery. Review the existing test results first and complete any outstanding platform-specific checks.

Update the tracker with the actual results and let me know if anything is missing, unverified or needs improvement.

Let me know once everything is verified.
```

- **Resulting changes:** End-to-end test `integration_test/app_flow_test.dart` (real app, real 5 s mock API and storage, UI-driven) with the Flutter SDK's `integration_test` dev dependency; `docs/FINAL_COMPLIANCE_REPORT.md` (39-item audit against the reread brief); README testing section; iOS relaunch evidence in `docs/evidence/final_checks/`; tracker and matrix updated.
- **Verification performed:** brief reread (text and wireframes); latest Flutter stable rechecked (3.50.2); source checks (single route, no literal UI text, theme-only colours and spacing, no raw errors, no secrets, API shapes); end-to-end test PASS on Android phone and tablet emulators, iPhone 18 Pro, iPad Pro 11" and 13" simulators; iOS relaunch keeps read state, language and theme; format, analyze and 107 host tests clean. Not verifiable here: real network loss on iOS, manual screen-reader use, iPad landscape on iOS, physical devices.

## Prompt 18

- **Date:** 2026-12-10
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Final architecture and code-quality refinements, native splash screen and app icon

```text
The audit results look good. Before submission, let's make the final architecture and code quality refinements.

Keep our existing feature-first architecture and follow this folder organization:

- app/: settings, theme, localization and routing.
- core/: errors, network and storage.
- features/notices/data/: datasources (local and mock), models and repositories.
- features/notices/domain/: entities and repository contracts.
- features/notices/presentation/: controllers, layouts, screens, formatters and widgets.

Review the code for maintainability, readability, naming, separation of concerns, Riverpod usage, duplication and unnecessary complexity. Avoid overengineering.

Also add a minimal native splash screen and matching app icon using our existing colour palette, without artificial delays.

Update the imports, generated files and architecture guidelines where needed. Preserve all existing functionality and UI, run regression tests across the supported platforms, and update the tracker and documentation.

Let me review the final changes before submission.
```

**Resulting changes**

- Folder organization per the prompt (D-55): `app/localization/`, `app/routing/`; debug-controls contract moved to `domain/repositories/`; `presentation/layouts/`, `screens/`, `formatters/`; `notice_data_module.dart` renamed `notice_data_layer.dart`; imports and generated files updated; architecture test enforces the folders; `MASTER_INSTRUCTIONS.md` §11 and README updated.
- Cleanups: shared `BoardFilterBar`; one `showFeedbackSnackBar` helper behind the Retry/Undo/confirmation snackbars.
- Native splash and app icon from the palette (D-56), no artificial delay; Material Icons credit in README.
- Bug found while verifying the splash: the Android release APK could not see the network after a fresh install (pre-existing); fixed with the `INTERNET` permission (D-57, K-17).

**Verification performed**

- format, analyze: clean; 109 of 109 host tests; `build_runner` produced no unexpected diff.
- End-to-end test PASS on Android phone and tablet emulators, iPhone 18 Pro, iPad Pro 11" and 13" simulators.
- Release APK: fresh install, cleared-data launches and airplane mode checked on the phone emulator; iOS release build compiled; splash and icon checked by screenshots (Android phone, iPhone).

## Prompt 18a

- **Date:** 2026-12-10 16:49:55
- **Tool:** Claude Code (CLI)

```text
yes
```

- **Outcome:** Short reply after a tool-use interruption. The exact approval scope is unavailable.

## Prompt 18b

- **Date:** 2026-12-10 16:49:57
- **Tool:** Claude Code (CLI)

```text
yes
```

- **Outcome:** Repeated short reply. The exact approval scope is unavailable.

## Prompt 19

- **Date:** 2026-12-12 08:28:07
- **Tool:** Claude Code (CLI)

```text
I've manually changed the Android app label to "Notice 101".

Please verify the change, retest the combined status and category filters in English and Bangla, and complete the remaining splash screen checks on tablets.

Review the existing test evidence first and avoid repeating completed tests unnecessarily. Don't make any further changes without my approval. Update the tracker and report any remaining issues before submission.
```

**Resulting changes**

- No application or project changes by Claude. Only `docs/DEVELOPMENT_TRACKER.md` and this log were updated; the owner's label edit is left uncommitted.

**Verification performed**

- Label: merged release manifest shows "Notice 101" (Gradle manifest step); launcher check pending (K-21).
- Combined status + category filters on the Android phone and tablet emulators, English and Bangla: 34 of 34 checks pass.
- Splash on the Android tablet, iPad 11" and iPad 13", light and dark: pass.
- Findings reported, not fixed: K-18 (misplaced doc comment from Prompt 18), K-19 (Bangla screen-reader label digits), K-20 (splash follows system appearance).

## Prompt 20

- **Date:** 2026-12-12 09:07:08
- **Tool:** Claude Code (CLI)

```text
Yes, fix the misplaced doc comment and the Bangla screen-reader count digits, and add the relevant tests. Save the screenshots and verify the Android launcher name and dark-mode splash with a fresh release build.

Review the latest tracker and complete the remaining approved tasks. Correct any outdated documentation or missing commit references, and avoid repeating tests that are already covered.

Keep the existing filter design and splash behaviour unchanged. Run the relevant regression tests, update the tracker, commit and push the changes, and let me know if anything is still pending.

We'll do the full cross-platform testing at the end. Don't submit yet.
```

**Resulting changes**

- Unread badge: doc comment restored to `UnreadCountBadge`; screen-reader label uses the locale's digits (D-58). Bangla widget test extended. Filter design and splash unchanged.
- Owner's Android label change committed; Prompt 19 screenshots saved under `docs/evidence/`; stale prompt ranges, test counts and commit references corrected in the tracker, matrix, decision log and compliance report.

**Verification performed**

- format, analyze clean; 109 of 109 host tests; the new label checks fail with the old code (mutation check).
- Fresh release APK: label "Notice 101" (APK and launcher); dark splash on the phone emulator; badge label read on the device in English and Bangla.
- Full end-to-end run on all devices deferred to the end, as the owner asked.

**Owner decisions during this prompt** (answers to Claude's questions)

- 09:19:09, asked to end a terminal `flutter run` that held the Flutter lock: "I've stopped it"
- 09:30:58, asked whether to stop two unrelated background processes from another local project: "Stop both now (Recommended)"

## Prompt 21

- **Date:** 2026-12-12 09:56:10
- **Tool:** Claude Code (CLI)

```text
My physical Android device is connected, so include it in the final testing alongside the emulators and iOS simulators. Test the release build on the actual phone, record the results in the tracker, and let me know which checks I should perform manually.
```

**Resulting changes**

- None to the app. Build inputs checked for tampering first (after the K-22 finding). Host checks and the end-to-end test run on the five emulators/simulators; physical-device work paused for the owner's approval to stop the running `flutter run` sessions and change device settings.

## Prompt 22

- **Date:** 2026-12-12 10:12:07
- **Tool:** Claude Code (CLI)

```text
Go ahead with the physical device testing. You can stop both Flutter sessions, uninstall and reinstall Notice 101, and temporarily change airplane mode and system appearance for testing. Restore the original device settings afterwards.

Complete the remaining checks, update the tracker and let me know what I should test manually.
```

**Resulting changes**

- No app changes. Tracker updated (final test run, K-23); evidence saved in `docs/evidence/physical_device/`.

**Verification performed**

- format, analyze clean; 109 of 109 host tests at `0bbead1`.
- End-to-end test PASS on six devices: Android phone and tablet emulators, iPhone 18 Pro, iPad 11" and 13" simulators, and the physical Samsung Galaxy A54 (Android 17).
- Release APK on the A54: fresh install loads; splash light and dark; launcher "Notice 101"; combined filters EN 9/9 and BN 8/8; offline error and Retry; restart keeps state. Device settings restored (airplane off, light mode).

## Prompt 23

- **Date:** 2026-12-12 10:27:23
- **Tool:** Claude Code (CLI)

```text
I've completed the manual testing and everything works fine. I'm happy with the chip wrapping on smaller screens, so document it as intentional responsive behaviour.
Update the tracker and compliance report with my approval and manual testing results. Review the tracker for any remaining tasks and let me know what's outstanding. Don't change the app or repeat the completed tests.
```

**Resulting changes**

- Documentation only: D-59 (chip wrapping is intentional responsive behaviour, owner-approved); D-49 and the README feature line updated; tracker, compliance report and matrix record the owner's manual checks (reported by the owner) and close K-23.

**Verification performed**

- None run, as asked (no app change; completed tests not repeated).

## Prompt 24

- **Date:** 2026-12-12 10:41:14
- **Tool:** Claude Code (CLI)

```text
Now that development and testing are complete, let's do one final review before preparing the submission.

Please go through the original assessment PDF again, including the wireframes, technical requirements, mock API specifications and deliverables. Compare the requirements with our final implementation and existing test results to make sure we haven't missed anything.

I'd like you to review the following:

- **README.md:** Check whether it's professional, accurate and covers everything required, including setup instructions, architecture, technical decisions and limitations.
- **AI_USAGE_LOG.md:** Review all recorded prompts, improve the presentation and keep the formatting consistent. Preserve the original prompts, add any missing metadata that can be verified and identify the outstanding ChatGPT prompts.
- **CLAUDE.md and MASTER_INSTRUCTIONS.md:** Make sure the instructions are consistent with the final implementation and assessment requirements.
- **Project documentation:** Review the development tracker, decision log, requirements traceability matrix and final compliance report. Check for outdated information, inconsistencies, missing references or anything still unresolved.
- **Screenshots:** Open and review every submission screenshot. Make sure they are clear, cover the required app states and accurately represent the final version.
- **30-second recording:** Watch the recording and check its duration, quality, demonstrated interactions and consistency with the final app.
- **Codebase:** Review the project structure, architecture, dependencies, localization, theme system, code quality and compliance with the technical requirements.
- **Git repository:** Review the commit history, generated files, ignored files and overall repository readiness without pushing anything.

Also, distinguish between the files the company actually requires, supporting documentation and files intended only for our internal development process.

There's no need to include unrelated security incident details in the submission-facing documentation, but keep the repository status and any outstanding blockers accurate.

We've already passed 109 automated tests, end-to-end testing on six devices and my manual acceptance testing. Use those results rather than repeating completed tests unnecessarily.

I'd like a final review of every assessment requirement, marked as Pass, Partial, Missing or Not Verified, with supporting evidence and anything that still needs my attention.

Finally, give me a clear checklist of exactly what I need to submit, where each deliverable is located and whether it's ready.

For now, focus on the review and recommendations. Don't modify any files, change the app, rewrite the original prompts, push anything or submit anything without my approval.
```

- **Outcome:** Review request found in the available local transcript. A completed review for this entry was not established.

## Prompt 25

- **Date:** 2026-12-12
- **Tool:** Codex

```text
Now that development and testing are complete, let's do a final review before preparing the submission.

Read the original assessment PDF carefully, including the wireframes, technical requirements, mock API specifications and submission deliverables. Compare every requirement against the actual implementation, documentation and existing test evidence.

Please review the following:

- **README.md:** Check its completeness, professionalism, setup instructions, architecture, technical decisions, limitations and required sections.
- **AI_USAGE_LOG.md:** Review the completeness, formatting, chronological order and accuracy of the recorded prompts and outcomes. Identify presentation improvements, missing metadata and outstanding original ChatGPT prompts without rewriting the existing prompts.
- **CLAUDE.md and MASTER_INSTRUCTIONS.md:** Check whether the instructions are consistent with the final implementation and assessment requirements.
- **Project documentation:** Review the development tracker, decision log, requirements traceability matrix and final compliance report. Look for outdated information, contradictions, missing references and unresolved items.
- **Screenshots:** Open and review every submission screenshot. Check the image quality, coverage of required app states and consistency with the latest application version.
- **30-second recording:** Review the actual video, its duration, visual quality, demonstrated interactions and whether it accurately represents the final app.
- **Source code:** Review the architecture, folder structure, dependencies, naming, readability, maintainability, localization, theme system and compliance with the technical requirements. Look for unnecessary complexity, duplication and potential bugs.
- **Git repository:** Review the local commit history, generated files, ignored files and overall repository readiness without pulling or pushing anything.

Identify which files and materials are explicitly required by the company, which are useful supporting documentation and which are only intended for internal development.

There's no need to include unrelated security incident details in the submission-facing documentation, but keep the repository status and any outstanding blockers accurate.

We've already passed 109 automated tests, end-to-end testing on six devices and manual acceptance testing on a physical Android phone. Review the existing evidence rather than repeating completed tests unnecessarily.

Verify everything independently against the original assessment brief, actual source code and available evidence. Don't rely solely on previous compliance reports or assume their findings are correct.

I'd like the final report to include:

- A requirement-by-requirement assessment with Pass, Partial, Missing or Not Verified statuses and supporting evidence.
- Findings related to code quality, functionality and technical compliance.
- Documentation inconsistencies and recommended improvements.
- A review of every required submission deliverable.
- A clear list of exactly what I need to submit, its file location and readiness status.
- Any remaining issues, limitations or actions required from my side.
- An overall assessment of whether the project is ready for submission.

Separate actual issues from optional improvements. I don't want unnecessary refactoring or additional features if the existing implementation already meets the requirements.

For now, keep this strictly read-only. Don't modify any files, change the application, rewrite prompts, install dependencies, execute builds, commit, pull, push or submit anything. Report your findings and recommendations first so I can review them before approving any changes.
```

- **Outcome:** Inspected the brief, implementation, historical test evidence, local Git history, all 18 PNGs and the MP4. Identified two source-level hypotheses and submission gaps. The review was read-only.

## Prompt 26

- **Date:** 2026-12-12
- **Tool:** Codex

```text
Let's address the remaining findings and finalize the project.

Before changing anything, reproduce the two potential issues from your review. Verify the unread filter edge case using both an automated regression test and the Android emulator. For the overlapping persistence issue, use a controlled storage failure test to confirm whether the saved state can become inconsistent.

Only fix issues that are confirmed. Keep the fixes minimal and preserve the existing architecture, UI and approved behaviour.

Verify the latest stable Flutter version from the official release manifest and update the project-specific SDK through FVM without changing my global SDK or other projects. Check dependency compatibility and avoid unnecessary upgrades.

Once the changes are complete, run formatting, static analysis, automated tests and the relevant end-to-end regression tests across Android phones, tablets, iPhone and iPad. Include my physical Android device if it's available and verify the final release build.

Also address all documentation and submission findings from your independent review:

- Finalize README.md and AI_USAGE_LOG.md.
- Preserve the original prompts and improve the log's presentation and consistency.
- Review and update CLAUDE.md, MASTER_INSTRUCTIONS.md, the development tracker, decision log, requirements matrix and compliance report.
- Correct outdated information, testing claims and evidence references.
- Capture and review fresh submission screenshots from the final build.
- Record and review a new 30-second demonstration showing the current splash and required interactions, including the completed refresh.
- Check every submission deliverable against the original assessment PDF.

Before running builds, installing dependencies or connecting the physical device for testing, make sure the development environment is safe. If this cannot be established, report the blocker before proceeding.

Avoid unnecessary refactoring, additional features and unrelated changes. Keep the tracker and AI usage log updated with actual results.

At the end, provide a complete requirement-by-requirement compliance review, test results, deliverable locations and readiness statuses, and anything that still requires my attention.

Don't pull, push or submit anything. Let me review the final results first.
```

- **Outcome:** Verified 3.50.3 / Dart 3.14.3 in the official manifest. Checked local build inputs and repository status. A known-clean execution environment was unavailable. No SDK update, build, test or device connection followed.

## Prompt 27

- **Date:** 2026-12-12
- **Tool:** Codex

```text
Let's focus on the two potential bugs from your independent review first.

Reproduce the unread filter issue using an automated test and the Android emulator. Test the exact swipe sequence you identified and check whether a read notice incorrectly remains in the Unread list.

For the overlapping persistence issue, use a controlled storage failure test to verify whether the saved read state can become inconsistent.

If either issue is confirmed, apply a minimal fix, add regression tests and verify the affected functionality. If an issue cannot be reproduced, explain your findings without making unnecessary changes.

Once that's done, address all the documentation and submission findings from your previous review:

- Finalize README.md and AI_USAGE_LOG.md.
- Improve the AI usage log's presentation while preserving the original prompts.
- Review and update the tracker, decision log, requirements matrix and compliance report.
- Correct outdated information in CLAUDE.md and MASTER_INSTRUCTIONS.md.
- Capture and review the final submission screenshots.
- Record and review a new 30-second demonstration using the final app version.
- Verify every required deliverable against the original assessment PDF.

Keep the existing architecture, UI and approved functionality unchanged unless a confirmed bug requires a fix. Run the relevant tests using a known-clean development environment and record the actual results in the tracker.

Keep the current Flutter SDK unchanged for now. Avoid unrelated changes and unnecessary testing.

Finally, provide a complete report covering the bug findings, fixes, test results, submission deliverables and anything that still requires my attention.

Don't pull, push or submit anything.
```

- **Outcome:** Prepared the swipe widget test and the controlled overlapping storage failure test. Neither ran. The app and Flutter pin remained unchanged, and the test-only diff passed `git diff --check`.

## Prompt 28

- **Date:** 2026-12-12
- **Tool:** Codex

```text
I don't want the remaining submission work to be blocked by the two potential bugs.

Keep the reproduction tests prepared and record both issues as unverified for now. Don't make any production code changes based on unconfirmed findings.

Continue with the remaining documentation and deliverable corrections from your independent review. Finalize the README, AI usage log, tracker, decision log, requirements matrix, compliance report and project instruction files.

Review the existing screenshots and recording, and complete everything that doesn't require running a new build. Clearly identify anything that still needs verification or replacement.

Keep the existing Flutter SDK unchanged for now. Give me a final submission-readiness report covering all company requirements, deliverable locations and remaining tasks.

Don't pull, push or submit anything.
```

- **Outcome:** Updated the handoff documents, preserved existing prompt bodies, recorded both hypotheses as unverified and documented the reviewed media's provenance. Recorded the remaining SDK, AI history, final recording and repository delivery items.

## Prompt 29

- **Date:** 2026-12-12
- **Tool:** Codex

```text
Let's finish the project based on the remaining items in DEVELOPMENT_TRACKER.md, particularly Sections 6 and 8.

- Complete K-24 and K-25 using the prepared tests, including the Android emulator check. Fix only confirmed bugs and run the relevant regression tests.
- Resolve M-21 by updating to the verified latest stable Flutter version through FVM, keeping my global SDK unchanged.
- Run the final analysis, formatting, automated tests and affected device checks in a known-clean environment.
- Capture the final screenshots and replace the 30-second recording with the current app version.
- Finalize all required submission documents, including the README and AI usage log. Preserve the original prompts and identify only the missing information I need to provide.
- Verify all deliverable files and prepare the local repository for handoff.

Use the existing development tracker as the single source of truth. Update its existing statuses with actual results rather than creating another tracker or checklist.

Don't repeat completed work unless a change requires regression testing. Complete everything you can, rather than stopping after another review or implementation plan. If a task is blocked, continue with the other independent tasks.

At the end, report only what remains unresolved in the existing tracker and what requires my direct involvement.

Don't pull, push or submit anything without my approval.
```

- **Outcome:** Checked the local handoff state and the existing Android release artifact. Updated the tracker and supporting documentation to record the newly authorized FVM upgrade and the pending execution work. A known-clean test and capture environment and the original ChatGPT prompt texts were unavailable.

## Prompt 30

- **Date:** 2026-12-12
- **Tool:** Codex

```text
Continue from the existing development tracker and complete the remaining project tasks.

Focus on K-24 and K-25 first. Run the prepared tests and verify the unread filter issue on the Android emulator. Fix confirmed bugs and retest the affected functionality.

Complete the approved project-specific Flutter SDK update, regression testing, final screenshots, 30-second recording and outstanding submission documentation.

Use the existing tracker and update each item's status with actual results. Don't create another checklist or repeat completed work unnecessarily.

If any particular operation is blocked, continue with the other available tasks instead of stopping the entire workflow. Use a known-clean runner for build and device operations.

Keep the existing architecture and design unchanged. Don't pull, push or submit anything. Focus on completing the remaining work rather than producing another review or plan.
```

- **Outcome:** Checked for an available clean test and capture runner and compared the published Flutter and Flutter test package manifests against the installed SDK and project lockfile. No install, reproduction run, build or capture was performed. The tracker records the static compatibility evidence and outstanding execution work.

## Prompt 31

- **Date:** 2026-12-12
- **Tool:** Codex

```text
Identify the exact instruction or configuration that is preventing you from running the pending tests. Check the project instruction files, development tracker, AGENTS.md if present, conversation instructions and Codex execution permissions.

Tell me whether the restriction comes from the project documentation or your own execution policies. Identify the exact file and line number where applicable. Don't modify anything yet.
```

- **Outcome:** Read-only inspection identified the historical owner instruction and its documentation, plus the separate workspace sandbox permission. No tests ran during that inspection.

## Prompt 32

- **Date:** 2026-12-12
- **Tool:** Codex

```text
Remove the previously added known-clean environment requirement as a project-level execution gate from CLAUDE.md, MASTER_INSTRUCTIONS.md and DEVELOPMENT_TRACKER.md. Keep the historical records accurate, and retain the repository delivery blocker separately.

Continue with the outstanding project tasks, including K-24 and K-25 testing, Android emulator verification, confirmed bug fixes, the approved Flutter SDK update, regression testing and final submission deliverables.

Request the necessary sandbox permissions when required. Respect actual execution restrictions, but don't treat the earlier project-level instruction as a permanent blocker.

Follow the existing tracker, update it with actual results and focus on completing the remaining work rather than producing another review or plan.

Don't pull, push or submit anything without my approval.
```

- **Outcome:** Removed the project-level gate while retaining the repository delivery blocker. Both baseline reproductions failed, both fixes passed the targeted suite, and the Pixel emulator confirmed the swipe fix on the rebuilt Android release. The full host suite passed 111 tests and the existing E2E passed on five emulators and simulators before the FVM pin was switched to verified Flutter 3.50.3. Replaced and reviewed the 18 screenshots and exact 30-second recording from the Android release with both fixes. The tracker records evidence by SDK version.

## Prompt 33

- **Date:** 2026-12-12 12:26:12 and 12:26:24 (two messages)
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Resume after Codex's session: verify fixes, complete the SDK revalidation and update the tracker

```text
hi
```

```text
hi

Resume development from the current project state. Codex continued working on the project during your absence.

Review the latest development tracker, recent changes, and AI usage log to establish the current progress. Complete the outstanding tasks, prioritizing bug verification, necessary fixes, the approved SDK update, regression testing, and final submission deliverables.

Maintain consistency with the established architecture, coding standards, and design decisions. Avoid repeating completed work and update the existing development tracker with verified results.

Keep all changes local until I approve the final submission.
```

- **Owner decision:** 12:33:23, asked how to proceed while Codex was still running device tests: "I'll stop Codex"
- **Resulting changes:** No new app logic. The stale generated provider hash in `notice_board_controller.g.dart` was regenerated after Codex's K-24 controller fix. Tracker, decision log (D-61), README testing section and compliance report updated with the Flutter 3.50.3 results. Nothing committed or pushed.
- **Verification performed:** K-24/K-25 tests fail on the unfixed code and pass with the fixes; on Flutter 3.50.3: lockfile unchanged, analyze clean, source format unchanged, 111/111 host tests; end-to-end PASS on six devices (iPhone and iPad 13" from Codex's logged runs, the other four in this session); Android and iOS release builds; A54 release fresh install and the exact K-24 swipe sequence; screenshots and recording reviewed. Codex was still running tests at the start; the owner stopped it before device runs here.

## Prompt 34

- **Date:** 2026-12-12 14:30:59
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Finalize documentation and submission materials; commit locally

```text
The development and testing results look good. Let's finalize everything for submission.

Review the original assessment requirements and complete all remaining deliverables. Finalize the README, AI usage log, development tracker, decision log, requirements traceability matrix and compliance report.

Make sure the AI usage log accurately documents our development process, including my instructions, decisions, feedback, implementation outcomes and testing results. Keep it professional, chronological and consistent with the actual project history.

Cross-check all documentation, screenshots, the demonstration video and release artifacts against the assessment requirements. Resolve any outdated information, inconsistent references or incomplete documentation.

Clean up unnecessary temporary files, stop the testing emulators and organize the final submission materials.

Commit all finalized changes locally using meaningful commit messages. Avoid unnecessary code changes or repeating completed tests.

Finally, provide the submission readiness status, required file locations and any remaining actions that require my involvement.

Do not push or submit anything without my approval.
```

- **Resulting changes:** No app code changes. Committed locally: K-24/K-25 fixes with their tests (`bc555ef`), the Flutter 3.50.3 pin (`83db888`), the recaptured media (`2cdfc0d`), then the finalized documentation. README testing section rewritten for the final state; tracker, matrix, decision log and compliance report brought up to date; this log gained an overview table, the owner's answers to questions in Prompts 20 and 33, and Prompt 33's exact message split (checked against the session transcript). Emulators and simulators shut down; temporary files removed. Nothing pushed.
- **Verification performed:** Reread the original four-page brief. Fresh clone of `2cdfc0d` on Flutter 3.50.3: pinned SDK installed, no tracked changes after `pub get`, analyze clean, 65 files 0 changed, 111/111 tests. Completed device tests were not repeated.

## Prompt 35

- **Date:** 2026-12-12 14:40:53
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Owner-reported UI inconsistency: overflow menu width changes

```text
I noticed a minor UI inconsistency in the overflow menu. After selecting a debug option and reopening the menu, its width changes.
Investigate the cause and ensure the menu maintains a consistent width across all option states, languages and themes, without clipping content or affecting the existing functionality. Preserve the current design and avoid unnecessary changes.
```

- **Cause:** Material's popup menu sizes itself to its widest label in 56 dp steps (112–280 dp). An armed switch shows a bold label and a note line, which widened the menu from 224 to 280 dp, in English and Bangla (K-27).
- **Resulting changes:** The menu now uses a fixed 280 dp width from the theme (`AppSizes.menuWidth`, D-63), the width the armed state already had. New widget test `test/features/notices/presentation/board_menu_test.dart`. No other app change; the copy and the layout are unchanged.
- **Verification performed:** Reproduced on the phone emulator before the fix (224 → 280 dp). The new test fails without the fix and passes with it. After the fix: 280 dp on the emulator in every switch state, in English and Bangla, light and dark, and at 1.3× text (font scale restored to 1.0); screenshots show no clipping. Analyze clean, format unchanged (66 files), 112/112 host tests (twice), E2E PASS on the Android phone and tablet emulators. iOS not rerun (platform-independent layout change). The demo recording predates the fix and briefly shows the narrower menu before a switch is armed.

## Prompt 36

- **Date:** 2026-12-12 15:10:07
- **Tool:** Claude Code (CLI), model Claude Opus 5.5

```text
Re-record the demo video with the fixed menu
```

- **Resulting changes:** Replaced `docs/recording/notice_101_demo.mp4` with a new 30.0 s recording from the release build of `f062443` (Flutter 3.50.3) on the Pixel 10 Pro XL emulator, keeping the previous storyboard. README, tracker, matrix and compliance report updated. No app changes.
- **Verification performed:** Three scripted takes; the first two were discarded (taps landed before the list loaded; an idle gap). The third was trimmed to exactly 30.0 s at 672 × 1496 and checked frame by frame: splash, about 5 s of skeleton, notice opened with the badge going from 7 to 6, the settings menu at its fixed width, save failure rolled back with Retry, Retry, Unread, Mark all read, caught up, and a completed pull to refresh.

## Prompt 37

- **Date:** 2026-12-12 15:21:35
- **Tool:** Claude Code (CLI), model Claude Opus 5.5
- **Purpose:** Make the README professional and easy for a technical reviewer to navigate

```text
Refine the README.md to make it professional, visually organized and easy for a technical reviewer to navigate.

Add a prominent application preview near the beginning, showing actual mobile and tablet screenshots side by side. Highlight the adaptive layout as an additional feature and explain the existing responsive breakpoints at 600 dp and 840 dp.

Organize the README with clear sections for the project overview, features, adaptive layout, technology stack, setup instructions, architecture, project structure, technical decisions, testing, screenshots, demonstration video, trade-offs, future improvements and AI usage.

Present the project directory structure using a clean code block that accurately reflects the current codebase. Use consistent Markdown formatting, concise explanations, relative image paths and working documentation links.

Preserve all existing assessment requirements, technical decisions and verified results. Ensure that the testing and recording information reflects the latest project state.

Keep the required phone screenshots intact and present the tablet screenshots separately as supplementary evidence. Use existing screenshots where appropriate.

Avoid unnecessary badges, decorative elements, repetitive content and excessive documentation.

Update the AI usage log and development tracker accordingly, and commit the documentation changes locally. Do not modify the application code, repeat completed tests, push or submit anything.
```

- **Resulting changes:** `README.md` reorganized with a contents list and sections for overview, features, adaptive layout (breakpoint table for 600 and 840 dp), technology stack, getting started, architecture (layer diagram), project structure (tree built from the current `lib/`), key decisions, testing (table), screenshots, demo video, what was cut, future work, AI usage and credits. A phone/tablet preview sits at the top. The 18 phone screenshots are unchanged; four existing tablet and iPad captures that already include the category chips are shown separately as supplementary evidence (older tablet captures without the chips were left out). All decisions and verified results kept; the testing section now notes the Android E2E rerun after the menu fix. Tracker and this log updated. No app code changed.
- **Verification performed:** Every relative link and image checked against the tracked files (30, none missing) and every contents link against the headings (15, all match). Breakpoint values, layout widths and domain-layer imports checked in the source. No tests rerun, as asked.
