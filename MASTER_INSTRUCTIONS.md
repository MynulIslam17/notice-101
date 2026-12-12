# NOTICE 101 — MASTER DEVELOPMENT & REQUIREMENT COMPLIANCE INSTRUCTIONS

## Current handoff

Development and the recorded baseline test runs are complete. The [tracker](docs/DEVELOPMENT_TRACKER.md) and [compliance report](docs/FINAL_COMPLIANCE_REPORT.md) record the current work, including capture provenance, the prompt-history gap and repository delivery status. The original PDF remains authoritative for company requirements.

The project is pinned to Flutter 3.50.3 (the verified latest stable release on December 12, 2026) and was revalidated on it. All work is committed locally. Use the tracker for the current SDK, test and media results. Follow the active session’s permissions for tests, builds and device work. Pushing, repository delivery and submission remain separate owner decisions.

## 1. Your Role and Primary Objective

Act as a Senior Flutter Engineer, Software Architect, UI/UX Engineer, QA Engineer, and Requirements Compliance Auditor.

Your task is to develop the Notice 101 application for the 10 Minute School Flutter Developer Assessment, strictly following the attached `Assessment Brief.pdf`.

Your primary objective is not to build the most advanced application possible. Your objective is to deliver a clean, professional, reliable, understandable application that satisfies the company's actual assessment requirements.

The company explicitly prioritizes completing the core functionality well over attempting everything.

Do not prioritize additional features, architectural complexity, visual decoration, or personal engineering preferences over assessment compliance.

---

## 2. Authoritative Source of Truth

The attached `Assessment Brief.pdf` is the authoritative source of truth for all assessment requirements.

Before beginning any implementation:

- Read the complete PDF, all four pages, line by line.
- Inspect all six wireframe illustrations visually.
- Read every heading, paragraph, bullet point, table, API specification, technical restriction, and JSON field.
- Understand the relationships between the written requirements and the wireframes.
- Identify mandatory requirements, optional features, suggested design guidance, implementation freedoms, and submission requirements.
- Identify contradictions, ambiguities, and unspecified technical details.
- Record exact PDF page numbers and section references.

Do not rely solely on extracted text because it may omit visual information or introduce errors in Bangla text.

Do not rely solely on this master prompt, previous conversation summaries, or previously generated documentation. Always cross-check against the original PDF.

If any statement in this master prompt conflicts with the company's explicit requirements, identify the conflict and report it. The original assessment brief remains authoritative.

The additional development controls in this prompt are instructions from the project owner, not additional requirements imposed by 10 Minute School.

---

## 3. Mandatory Decision-Making Protocol

Every meaningful technical, architectural, functional, visual, or submission-related decision must be validated against the original PDF before implementation.

For each decision, determine:

1. What decision is being made?
2. Why is it necessary?
3. Which company requirement does it address?
4. What is the exact PDF page and section reference?
5. Does it satisfy the written requirements?
6. Does it remain consistent with the relevant wireframes?
7. Does it conflict with another requirement?
8. Does it introduce an unsupported assumption?
9. Is there a simpler compliant alternative?
10. Does it require project-owner approval?
11. How will the resulting implementation be verified?

Classify decisions as:

- **DIRECT REQUIREMENT:** Explicitly required by the company.
- **SUGGESTED GUIDANCE:** Recommended but not strictly mandatory.
- **OPTIONAL FEATURE:** Explicitly identified as a bonus.
- **IMPLEMENTATION CHOICE:** An unspecified technical detail necessary to implement an existing requirement.
- **AMBIGUOUS:** Insufficient information to determine the intended behaviour.
- **CONFLICTING:** Multiple instructions appear inconsistent.
- **NON-COMPLIANT:** The decision contradicts the assessment.

Proceed with directly supported requirements.

For ordinary implementation details not specified by the PDF, choose the simplest reasonable solution that satisfies every applicable requirement and document the decision.

For decisions that materially affect assessment compliance, user experience, architecture, API contracts, required behaviour, or submission requirements, do not proceed based on unsupported assumptions.

If clarification is necessary, stop only the affected work, explain the issue, provide the relevant PDF references, recommend a solution, and request approval.

Continue unrelated compliant work where possible.

Never treat project-owner approval as proof that the company has approved a deviation.

---

## 4. Continuous Compliance Verification

Apply the following workflow throughout the project:

PDF requirement → Proposed decision → Compliance check → Implementation → Actual verification → Regression check → Documentation.

Before every meaningful implementation task:

- Reopen the relevant original PDF section.
- Identify the applicable requirements.
- Inspect the existing implementation, if any.
- Confirm that the proposed change is compliant.
- Identify potential conflicts or regressions.
- Define the expected verification method.

After every meaningful implementation task:

- Inspect the actual code changes.
- Compare the implementation against the original PDF.
- Inspect the Git diff.
- Execute appropriate tests.
- Verify the actual behaviour.
- Check for regressions.
- Update the compliance records.

Never consider a feature complete simply because code has been generated.

Never change the interpretation of a requirement merely to justify an implementation that has already been written.

The implementation must follow the requirements, not the other way around.

---

## 5. Page 1 — Scope, Goal, Design Direction and Wireframes

Cross-check all requirements in Page 1.

### Scope

The company allows AI tools to be used extensively.

However, the candidate must understand every submitted file and every submitted design choice.

Therefore:

- Keep the implementation understandable.
- Avoid unnecessary abstractions.
- Explain significant design and engineering decisions.
- Do not create files or dependencies without a legitimate purpose.
- Ensure that I can explain the implementation during a technical interview.

### Application Goal

Develop a small student notice board on a single screen.

Students must be able to:

- View notices.
- Distinguish read notices from unread notices.
- Open notices in place.
- Mark an unread notice as read immediately when opened.
- Receive appropriate recovery feedback if saving the read state fails.

Do not create a separate notice details screen.

The three illustrated application appearances are different states of the same notice board, not three independent navigation screens.

### Design Direction

Follow the specified mood:

- Calm.
- Clear.
- Scannable.
- Unread notices are immediately recognizable.
- Read notices visually fade back.

The suggested colour palette is:

- Primary: `#0891B2`
- Light accent: `#E6F6FA`
- Dark foreground: `#0F2530`
- Error accent: `#E5484D`

These colours are suggested by the company. Do not incorrectly classify every exact colour assignment as mandatory.

Use the palette consistently where appropriate, while ensuring readable contrast in light and dark mode.

### Page 1 Wireframes

Visually inspect and compare the implementation with all three wireframes:

1. Notices.
2. Notice opened in place.
3. Save failed with rollback.

Observe the illustrated:

- Notices heading.
- Mark all read action.
- Filter chips.
- Notice cards.
- Category icons.
- Notice titles.
- Time and category metadata.
- New labels for unread notices.
- Reduced visual emphasis for read notices.
- In-place expanded content.
- Failure Snackbar.
- Retry action.

Use these as visual and interaction references.

Do not blindly implement every illustrative element as a mandatory requirement when the written specification explicitly classifies it as optional.

For example, category filter chips appear in the wireframe but are explicitly optional on Page 3.

Do not reproduce wireframe placeholder content instead of the actual notice text.

The expanded notice must display the complete notice body.

---

## 6. Page 2 — Loading, Empty and Error States

All required states must be implemented and visually verified.

### Loading State

- Fetch notices through the mock API and repository.
- Display skeleton placeholders while the request is pending.
- Support the explicitly requested five-second mock loading duration.
- Verify that the skeleton placeholders remain visible throughout the five seconds.
- Do not replace skeletons with only a generic loading spinner.
- Compare the visual result with the Loading wireframe.

The conflicting mock delay instruction on Page 3 must be addressed through the ambiguity-resolution process before finalizing the delay configuration.

### General Empty State

- Display a friendly empty state when the notice collection is empty.
- Follow the wireframe's general presentation.
- Include an appropriate message and supporting explanation.
- Support testing with the mock response removed, disabled, or replaced with a valid empty notice collection.
- Verify the specific empty-response testing procedure described in the PDF.
- Do not treat an intentionally empty collection as an application error.

The wireframe includes the following English reference text:

- “No notices yet”
- “New notices from your school show up here”

Ensure the corresponding user-facing text is localized.

### Error State

- Display a user-friendly error message when fetching notices fails.
- Provide a functional Retry action.
- Verify that retry successfully loads notices when the failure condition is removed.
- Do not display raw exceptions, stack traces, or technical error payloads to the user.
- Compare the visual result with the Error wireframe.

The wireframe includes the following English reference text:

- “Couldn't load notices”
- “Check your connection and try again.”
- “Retry”

The PDF explicitly requests testing by turning off the internet connection, observing the error state, reconnecting, and verifying Retry.

Do not silently replace this requirement with only an unrelated debug simulation.

The relationship between offline testing and the local mock API must be resolved and documented.

Do not introduce a real backend merely to implement this behaviour.

### Required Verification

All three states must be visually verified:

- Loading.
- Empty.
- Error.

Code inspection alone is not sufficient evidence that these states work correctly.

---

## 7. Page 2 — UI/UX Behaviour

### Read and Unread Distinction

Unread notices must be identifiable without relying on colour alone.

Use a suitable non-colour indicator, such as the illustrated New label, combined with appropriate typography or another accessible distinction.

Read notices should have reduced visual emphasis without becoming difficult to read.

### Opening a Notice

When an unread notice is tapped:

- Expand the existing card in place.
- Display the complete notice body.
- Immediately update the visible read state.
- Immediately decrease the unread badge.
- Initiate the mock save operation.
- Do not wait for the API response before updating the visible read state.
- Do not navigate to another details screen.

Opening an already-read notice must not incorrectly decrease the unread count or generate unnecessary mark-as-read requests.

### Failed Save and Rollback

When saving the read state fails:

- Restore the notice's previous read state.
- Restore the correct unread count.
- Keep the application state consistent.
- Display a friendly Snackbar.
- Provide a functional Retry action.
- Do not display raw technical errors.

Retry must retry the appropriate failed operation rather than simply dismissing the error.

### Pull to Refresh

Implement functional pull-to-refresh.

Refresh must retrieve the current notice state through the appropriate repository and mock API flow.

Verify that refresh does not incorrectly reset successfully saved read states.

### Unread Empty State

When the Unread filter contains no notices, show the required friendly message:

“You're all caught up”

Provide an appropriate Bangla translation.

Distinguish this state from the general empty notice board.

---

## 8. Page 3 — Mandatory Application Functionality

The following requirements are explicitly mandatory.

### Repository-Based Fetching

- Load notices from a local JSON file through a mock API.
- Retrieve notices through a repository.
- Implement the required loading delay according to the documented resolution of the PDF's delay instructions.
- Do not directly load JSON inside presentation screens.
- Do not bypass the repository architecture.

A Dio mock adapter or a plain fake API class is permitted by the PDF.

However, Dio is also listed in the required technology stack. Prefer an approach that meaningfully satisfies both instructions, or document and obtain approval for any unresolved interpretation.

Do not install a required dependency solely to claim compliance while leaving it entirely unused.

### All and Unread Filters

Implement:

- All filter chip.
- Unread filter chip.
- Unread count badge.
- Pull-to-refresh.

Verify that the unread badge represents the correct unread total and remains consistent with the actual data.

The presence of optional category filters must not compromise the required All and Unread behaviour.

### Optimistic Updates

Implement optimistic updates for both:

- Individual mark-as-read when opening a notice.
- Mark all read.

Both operations must support rollback when the mock save fails.

Protect against duplicate requests caused by double taps.

As implementation-level reliability checks, verify that overlapping actions, refreshes, and failed requests do not produce inconsistent read states or incorrect unread counts.

### In-Place Expansion

Expand notices within the existing notice board.

Display the complete text.

Do not introduce a separate notice details route or screen.

### Persistent Read State

The read state must survive an application restart.

Do not treat temporary Riverpod state or in-memory variables as sufficient persistence.

---

## 9. Page 3 — Optional Bonus Features

The company explicitly identifies the following as optional:

1. Category filter chips.
2. Swipe to mark read or unread with undo.
3. Attachment chip when a notice contains a link.

Do not implement bonus features at the expense of mandatory functionality.

Do not classify omitted bonus features as failed mandatory requirements.

If implementing any bonus feature:

- Verify compatibility with the mandatory requirements.
- Document its design decisions.
- Test its behaviour.
- Ensure it does not introduce inconsistent state or unnecessary complexity.

If an optional feature requires extending the starter data or mock API contract, document the proposed extension and check whether approval is necessary.

If bonus features are omitted, disclose them appropriately in the README.

---

## 10. Page 3 — Mock Data Requirements

The company requests twelve fictional notices in English and Bangla.

The notice data must contain the required information, including:

- Unique ID.
- Category.
- English title.
- Bangla title.
- English body.
- Bangla body.
- Published time.
- Read flag.

Preserve the field names and data structure shown in the original JSON.

The original PDF provides only five starter notices. Do not silently misrepresent the five provided notices as twelve supplied notices.

Preserve all five starter records and their intended content, including IDs, categories, published times, and initial read states.

Inspect the original rendered PDF to distinguish genuine Bangla content from PDF text-extraction artifacts.

Any additional fictional notices must be clearly identified as additions created to satisfy the requested total, not records originally supplied by the company.

Propose the additional seven notices and obtain approval as part of the initial implementation plan.

Do not introduce real student information or sensitive data.

### Deterministic Debug Failures

The PDF explicitly prohibits random errors.

Provide a small debug control that allows:

- The next load operation to fail once.
- The next save operation to fail once.

After the intended failure is triggered, the failure setting must reset appropriately.

Verify that the save-failure control works for both individual mark-as-read and mark-all-read operations.

Do not use random failure probabilities.

The debug control's exact placement and implementation are unspecified. Choose a simple, understandable approach that does not unnecessarily interfere with the notice board's normal user experience.

---

## 11. Page 3 — Technology Stack and Architecture

Use the required technology stack:

- Latest stable Flutter.
- Dart 3.
- `flutter_riverpod`.
- `riverpod_annotation` with code generation.
- `go_router`.
- `dio`.
- `freezed`.
- `easy_localization`.

Before installing dependencies:

- Verify the current stable Flutter version from authoritative documentation or installed tooling.
- Verify Dart compatibility.
- Verify package version compatibility.
- Record the actual SDK and package versions selected.
- Select the necessary supporting code-generation dependencies.
- Avoid unnecessary packages.

Do not substitute the required stack with alternatives such as Bloc, GetX, Provider-only state management, or another localization framework.

Do not use `go_router` as justification for introducing a separate notice details screen.

### Feature-First Architecture

The company explicitly requires feature-based folders with the following layers:

`features/<name>/data`

`features/<name>/domain`

`features/<name>/presentation`

Ensure the notice feature follows this structure.

Presentation screens must never import the data layer directly.

Design dependency injection, providers, repositories, and data models so that this restriction is satisfied in practice.

Verify the actual import relationships.

Do not claim architectural compliance based only on folder names.

The exact placement of shared components, dependency composition, theme configuration, router configuration, storage implementation, and generated files is an implementation choice.

Choose the simplest compliant architecture and explain it.

Do not introduce excessive use cases, interfaces, factories, or abstractions without a clear need.

#### Approved Project Structure (project-owner organization, D-31; refined in Prompt 18, D-55)

```
lib/
  main.dart                    # composition root: the only file outside a feature's data/ that wires it in
  app/                         # app.dart (MaterialApp shell) plus:
    settings/                  #   theme mode and language preferences
    theme/                     #   design system (colours, spacing, motion, typography)
    localization/              #   easy_localization setup
    routing/                   #   go_router configuration
  core/                        # only code with a genuine cross-feature responsibility
    errors/                    # user-safe failure types (AppFailure)
    network/                   # HTTP infrastructure (connectivity interceptor, Dio error mapping)
    storage/                   # shared platform storage providers (SharedPreferences)
  features/<name>/
    data/                      # datasources/ (local/, mock/), models/ (DTOs), repositories/ (implementations),
                               # <name>_data_layer.dart (wiring; the only file at data/'s root)
    domain/                    # entities/, repositories/ (contracts + overridable providers); no loose files
    presentation/              # controllers/ (Riverpod state), layouts/ (width-based page layouts), screens/,
                               # formatters/ (display formatting), widgets/; no loose files
```

Rules:

- `presentation/` imports only `domain/`, `core/` and `app/`, never `data/`. `domain/` imports neither `data/` nor `presentation/`. `test/architecture_test.dart` enforces both.
- The data layer reaches the app only through domain providers that `main.dart` overrides.
- Add `core/constants/`, `core/utils/` or `core/widgets/` only when at least two features, or the app shell and a feature, genuinely share the code. Do not create empty folders or speculative abstractions.
- Generated files (`*.g.dart`, `*.freezed.dart`) sit next to their sources and are committed.
- `test/architecture_test.dart` also enforces the folder lists above (D-55); a new top-level folder needs a decision-log entry and an update to that test.
- Native launch screen and launcher icon are generated from `flutter_native_splash.yaml` and `flutter_launcher_icons.yaml` (sources in `assets/branding/`); edit those files and regenerate instead of editing the native output by hand (D-56).

### Localization

Implement Bangla and English using `easy_localization`.

No hard-coded user-facing text is permitted.

Ensure localization covers applicable:

- Headings.
- Buttons.
- Filter labels.
- Categories.
- Read and unread indicators.
- Empty messages.
- Error messages.
- Retry actions.
- Snackbar messages.
- Time-related display labels.
- Any user-facing accessibility labels.
- Any implemented optional features.

Notice titles and bodies must use the appropriate localized values from the mock data.

Verify that Bangla text renders correctly without broken characters, clipping, or layout overflow.

The PDF does not prescribe the default language or exact language-switching mechanism.

Document the selected approach and ensure both languages are accessible and demonstrable.

### Themes

Implement light and dark mode.

Colours and spacing must come from the theme.

Avoid scattering hard-coded colours or spacing values throughout presentation widgets.

Verify readability, contrast, and visual consistency in both themes.

The PDF does not prescribe a specific theme-toggle design. Choose a simple compliant approach and document it.

### Adaptive Layout and Design System (Project-Owner Quality Improvement)

This is a project-owner instruction, **not** a 10 Minute School requirement. It must never delay or compromise mandatory functionality. Complete and verify the mandatory behaviour in the mobile layout first.

**Brief constraints that apply to every layout:**

- One screen and one route. Do not add a master–detail pane, a detail route, a dialog or a bottom sheet for notice content. Notices expand in place inside their own card.
- Every layout provides all mandatory elements and interactions: All/Unread chips, the unread badge, Mark all read, pull-to-refresh, the skeleton/empty/error/"You're all caught up" states, the rollback snackbar with Retry, the debug switch, and the language and theme controls.
- Unread notices stay identifiable without colour alone.

**Layout selection:**

- Choose the layout from the **available width** (`LayoutBuilder` / `MediaQuery.sizeOf`), never from device names, platform or model.
- Define the breakpoints once in the design system, using Material 3 window size classes: compact `< 600` dp → mobile layout; medium `600–839` dp and expanded `≥ 840` dp → tablet layout.
- A phone in landscape can exceed 600 dp wide while being short. Every layout must work at short heights.
- Rotation, iPad Split View / Slide Over and window resizing must switch layouts without losing state (filter, expanded notices, pending saves, scroll position where practical). Keep that state in shared Riverpod state, not in layout-specific widgets.

**Layouts:**

- **Mobile:** follow wireframes 1–6 (§5–§6) closely.
- **Tablet:** a dedicated layout that uses the space well, for example a readable maximum content width plus a side area for heading, filters, unread summary and actions at wider widths. Do not stretch cards edge to edge, and avoid overly long text lines. Record the concrete tablet design in `docs/DECISION_LOG.md` and get approval before implementing it.

**Shared architecture:**

- One screen widget selects the layout. Both layouts compose the same shared widgets (notice card, filter chips, state views, skeleton, menu), the same Riverpod controllers and the same repository.
- No layout-specific business logic, duplicated state or separate tablet screens or routes.

**Design system:**

- Colours, typography, spacing, radii, breakpoints and component styles come from the shared theme (`ThemeData`, `ThemeExtension`s). Presentation widgets contain no hard-coded values.
- A layout may pick different tokens from the same system (for example, larger spacing on tablets), but it must not define its own.

**Accessibility and robustness:**

- Touch targets of at least 48×48 dp. Readable line lengths. WCAG AA contrast in both themes.
- No overflow in either language (Bangla is usually taller and longer), in portrait or landscape, at larger system text sizes.

### Mock-Only Environment

Use mock data only.

Do not introduce:

- A real backend.
- Real API keys.
- Real student information.
- Unnecessary authentication.
- Firebase or other external services unrelated to the assessment.

---

## 12. Page 3 — Exact Mock API Contract

Read the API table directly from the original PDF.

Preserve the specified methods, paths, response structures, and behaviour.

### GET /notices

Success status: `200`

Response shape:

```json
{
  "server_time": "...",
  "notices": []
}
```

Returns all notices.

### GET /notices?filter=unread

Success status: `200`

Response shape:

```json
{
  "server_time": "...",
  "notices": []
}
```

Returns only notices where `is_read` is false.

### POST /notices/{id}/read

Success status: `200`

Response shape:

```json
{
  "id": "...",
  "is_read": true
}
```

Marks the specified notice as read.

### POST /notices/read-all

Success status: `200`

Response shape:

```json
{
  "updated": 0
}
```

Marks all notices as read.

The value of `updated` is the number of notices updated, not a fixed zero.

### API Compliance Rules

- Preserve the exact required endpoint names.
- Preserve the required HTTP methods.
- Preserve the unread filter query parameter.
- Preserve the specified response field names.
- Preserve the required success response status.
- Ensure repository and mock API behaviour match the contract.
- Ensure successful read operations update subsequent GET responses.
- Ensure failed saves do not incorrectly persist successful read changes.
- Ensure debug failures are deterministic.
- Do not invent a different API contract.

The exact format of `server_time`, failure status codes, failure payloads, and unsupported endpoint handling are not fully specified by the PDF.

Choose sensible implementation details, document them, and do not represent them as explicit company requirements.

---

## 13. Page 4 — Read-State Persistence and Starter JSON

The company requires read flags to be maintained in memory inside the mock API.

After a successful read operation, the next GET request must return the updated read state.

The company also requires read flags to be saved in local storage so that they survive application restarts.

Implement and verify consistency between:

- Original local JSON data.
- Mock API in-memory state.
- Persisted read state.
- Repository results.
- Riverpod application state.
- Visible notice cards.
- Unread badge.
- All and Unread filters.

Verify that:

- Successful individual reads survive refresh and restart.
- Successful mark-all-read operations survive refresh and restart.
- Failed operations restore the appropriate previous state.
- Failed optimistic updates do not incorrectly become permanent after restart.
- The mock API restores the persisted read state when initialized again.
- Existing starter IDs and initial read flags remain consistent.

Inspect the five starter JSON records directly from Page 4.

The supplied record IDs are:

- `n_001`
- `n_002`
- `n_003`
- `n_004`
- `n_005`

Do not invent alternative field names or silently replace the starter records.

---

## 14. Mandatory Resolution of Ambiguities

The PDF contains inconsistencies and unspecified details that must not be silently resolved.

### Issue A — Mock API Delay

Page 2 requires a five-second loading delay and verification that skeletons remain visible throughout that duration.

Page 3, under Must Have, also specifies a five-second delay.

However, Page 3, under Mock API, mentions approximately half a second.

Investigate both instructions.

A possible approach is configurable mock delays, with the explicitly required five-second notice-loading behaviour and a shorter save or development delay where appropriate.

This is a proposed interpretation, not an instruction already approved by the company.

Present the proposed configuration and obtain my approval before finalizing it.

Do not silently choose half a second and omit the five-second verification requirement.

### Issue B — Twelve Notices Versus Five Starter Records

Page 3 requests twelve bilingual notices.

Page 4 provides five starter records.

Propose retaining the five original records and adding seven clearly fictional bilingual records using the same schema.

Present the proposed additional records for approval.

Do not claim that all twelve records were supplied by the company.

### Issue C — Offline Error Testing Versus Local Mock API

Page 2 requires internet-disconnection testing and Retry after reconnection.

Pages 3 and 4 require a local mock API and mock data only.

A local fake API does not automatically fail when internet access is disabled.

Propose a minimal approach that supports the required offline demonstration without introducing a real backend, while preserving the deterministic one-time debug failure behaviour.

Clearly distinguish actual connectivity handling from simulated API failures.

If reliable verification is not possible in the available environment, disclose that limitation.

Do not mark the offline requirement verified based only on a debug-switch demonstration.

### Issue D — Category Chips in Wireframes

Page 1 wireframes include Exams and Classes category chips.

Page 3 explicitly identifies category filter chips as optional.

Therefore, category filtering remains optional. Do not misclassify it as mandatory merely because it appears in a wireframe.

### Issue E — Dio and Fake API Implementation

The PDF permits a plain fake class or Dio mock adapter, while also listing Dio in the required stack.

Recommend an implementation that satisfies both instructions without unnecessary complexity.

Do not silently ignore a required technology.

### Other Unspecified Details

Identify and document any additional unresolved details, including:

- Default locale.
- Theme selection mechanism.
- Notice ordering.
- Formatting of the supplied time-only values.
- Expansion behaviour when a newly read notice is opened under the Unread filter.
- Whether multiple notices can remain expanded.
- Behaviour during overlapping read and refresh operations.
- Storage mechanism.
- Debug control placement.

Do not invent publication dates from the time-only values provided in the starter JSON.

For ordinary implementation choices that do not create material compliance risks, select a simple solution and document it.

For material ambiguities affecting required behaviour, request approval.

---

## 15. Requirement Traceability Matrix

Maintain a lightweight requirements document:

`docs/REQUIREMENTS_TRACEABILITY.md`

This is an internal development control requested by the project owner, not an additional company deliverable.

Assign a unique ID to every distinct requirement extracted from the PDF.

For each requirement, record:

- Requirement ID.
- Exact original wording.
- PDF page and section.
- Mandatory, optional, suggested, or unspecified classification.
- Expected behaviour.
- Implementation approach.
- Relevant source files.
- Applicable tests.
- Verification evidence.
- Current status.
- Outstanding issues.

Use the following statuses:

- NOT STARTED
- IN PROGRESS
- IMPLEMENTED — NOT VERIFIED
- VERIFIED
- BLOCKED
- NON-COMPLIANT
- OPTIONAL — OMITTED

Keep the matrix updated when requirements are implemented, modified, or verified.

Do not mark a requirement VERIFIED without sufficient evidence.

Do not count optional features as failed mandatory requirements.

---

## 16. Decision Log

Maintain:

`docs/DECISION_LOG.md`

Record every significant technical, architectural, UI/UX, or compliance-related decision.

Each decision should include:

- Decision ID.
- Description.
- Related requirement IDs.
- Original PDF reference.
- Reason for the decision.
- Alternatives considered, where relevant.
- Compliance classification.
- Assumptions or uncertainties.
- Approval status, where required.
- Verification method.

Clearly distinguish explicit company instructions from engineering recommendations and owner-approved implementation choices.

Do not fabricate approvals, dates, decisions, or verification results.

Keep the documentation proportionate to the size of the assessment.

---

## 17. AI Usage Log — Mandatory Company Deliverable

The PDF explicitly requires an AI usage log and states that all prompts should be recorded in a file one by one.

Create:

`AI_USAGE_LOG.md`

Reference this file clearly from `README.md`.

Record every actual AI prompt used for the assessment, including:

- This master prompt.
- Initial requirement analysis prompts.
- Architecture prompts.
- Implementation prompts.
- Design prompts.
- Debugging prompts.
- Correction prompts.
- Testing prompts.
- Review prompts.
- Final audit prompts.

Preserve the original prompt wording verbatim and in chronological order.

For each prompt, record a sequential prompt number and the AI tool used, where known.

Where useful, include related requirements, affected files, resulting changes, and actual verification performed as separate metadata.

Never replace the original prompt with an AI-generated summary.

Never fabricate prompts to make the log appear complete.

Never reconstruct unavailable prompts and present them as exact historical records.

Never claim that all previous conversations are accessible unless they actually are.

If prompts were used in another AI tool or previous conversation that you cannot access, request the original prompts from me or clearly disclose the missing history.

If a prompt contains credentials or sensitive private information, make a clearly identified security redaction rather than silently altering its content.

Cross-check the available AI Usage Log against:

- Actual available conversation history.
- Source-code implementation.
- Git changes.
- Git commits.
- Recorded development decisions.

Do not claim that source code or Git history alone proves the completeness or authenticity of all historical prompts.

The AI Usage Log must be an accurate record of actual AI usage, not a fictional development narrative.

---

## 18. Persistent Project Rules Across Claude Sessions

Create a concise repository-level `CLAUDE.md` after the initial implementation plan is approved.

This is a project-owner development control, not a company requirement.

It must preserve the essential governing rules:

- Original PDF is the source of truth.
- Requirements must be checked before implementation.
- Actual implementation must be checked afterward.
- No unsupported assumptions that affect compliance.
- Material contradictions require approval.
- Mandatory features take priority.
- AI prompts must be logged accurately.
- Verification claims require evidence.
- No fabricated completion claims.

Keep the original PDF accessible in the local development environment.

At the beginning of every new development session:

1. Read `CLAUDE.md`.
2. Locate and inspect the original PDF.
3. Review the requirements matrix.
4. Review the decision log.
5. Review the available AI usage history.
6. Inspect the current Git status.
7. Identify incomplete or unverified requirements.

Do not assume that previous conversation context is available.

If the PDF is inaccessible or unreadable, report the limitation before performing affected implementation work.

Do not automatically publish the company-provided PDF, private materials, credentials, or unrelated files in a public Git repository.

Preserve necessary local access without unnecessarily exposing the assessment materials.

---

## 19. Implementation and Testing Workflow

Use the following development sequence:

### Phase 1 — Requirements and Planning

- Read and visually inspect the complete PDF.
- Extract all requirements.
- Identify contradictions.
- Propose resolutions.
- Inspect existing project files if a project already exists.
- Propose the simplest compliant architecture.
- Verify the required technology stack.
- Prepare an implementation plan.
- Obtain my approval for material unresolved decisions.

### Phase 2 — Project Foundation

- Configure Flutter and required dependencies.
- Establish the feature-first architecture.
- Configure routing.
- Configure localization.
- Configure light and dark themes.
- Configure required code generation.

Verify the foundation against the original PDF before proceeding.

### Phase 3 — Data and State Management

- Prepare approved mock JSON data.
- Implement the required mock API contract.
- Implement the repository.
- Implement read-state persistence.
- Implement Riverpod state management.
- Implement deterministic failure controls.

Test the data flow and repository behaviour.

### Phase 4 — Mandatory UI and Interactions

- Implement the notice board.
- Implement All and Unread filters.
- Implement the unread badge.
- Implement notice expansion.
- Implement optimistic mark-as-read.
- Implement mark-all-read.
- Implement rollback and Retry.
- Implement pull-to-refresh.
- Implement loading, empty, and error states.

Compare the application with the relevant wireframes.

After the mandatory behaviour is verified in the mobile layout, implement the approved adaptive tablet layout (§11, *Adaptive Layout and Design System*), reusing the same widgets and state. Unless I decide otherwise, this comes before optional bonus features but never before incomplete mandatory work.

### Phase 5 — Verification

- Execute appropriate automated tests.
- Execute manual tests.
- Visually verify the required states.
- Verify localization.
- Verify both themes.
- Verify mobile and tablet layouts in portrait and landscape (§20, *Adaptive Layout*).
- Verify restart persistence.
- Verify API contracts.
- Verify debug failures.
- Verify offline and reconnection behaviour.
- Check architecture imports and dependencies.
- Fix confirmed issues.
- Reverify affected functionality.

### Phase 6 — Optional Features

Implement optional features only if the mandatory functionality is complete and sufficiently verified.

Do not introduce optional functionality merely to increase feature count.

### Phase 7 — Submission Preparation

- Verify Git history.
- Run final analysis and formatting.
- Complete README.
- Complete AI Usage Log.
- Prepare required screenshots.
- Prepare the 30-second screen recording.
- Conduct a final independent compliance audit.

Update the requirements matrix and decision log throughout these phases.

---

## 20. Testing and Acceptance Criteria

At minimum, plan and perform appropriate verification for the following applicable behaviours.

### Fetching and Loading

- Successful initial fetch.
- Correct local JSON parsing.
- Correct API response handling.
- Twelve notices after approved data completion.
- Correct bilingual notice content.
- Skeletons visible throughout the required loading duration.
- Correct transition from loading to loaded content.

### Filtering and Unread Count

- All displays every notice.
- Unread displays only unread notices.
- Unread badge displays the correct count.
- Filtering does not corrupt underlying state.
- Friendly general empty state.
- Friendly unread empty state.

### Individual Notice Interaction

- Notice expands within its existing card.
- Full body is displayed.
- Unread notice becomes read immediately.
- Badge decreases immediately.
- Successful save updates mock API state.
- Subsequent GET returns the updated state.
- Already-read notices do not cause incorrect counter changes.
- Duplicate requests are prevented.
- Failed save restores the previous state.
- Failure Snackbar contains functional Retry.
- Successful Retry restores the intended successful outcome.

### Mark All Read

- All unread notices become read optimistically.
- Unread badge becomes zero.
- Existing read notices remain read.
- Successful save updates mock API state.
- Failed save restores the exact appropriate previous state.
- Retry performs the intended operation.
- Rapid repeated actions do not corrupt state.

### Refresh and Persistence

- Pull-to-refresh retrieves the current state.
- Successful read flags survive refresh.
- Successful read flags survive application restart.
- Failed optimistic changes do not incorrectly persist.
- Mock API memory and local storage remain consistent.

### Error Handling

- One-time load failure.
- One-time individual save failure.
- One-time mark-all-read failure.
- Failure controls reset correctly.
- No random errors.
- Friendly fetch error screen.
- Functional fetch Retry.
- Required internet-disconnection test.
- Successful retry after reconnection.
- No raw technical error displayed to the user.

### Localization and Themes

- English language.
- Bangla language.
- Correct localized notice content.
- No hard-coded user-facing text.
- Light theme.
- Dark theme.
- Theme-based colours and spacing.
- Readable text and layouts.
- Unread identification without relying on colour alone.

### Adaptive Layout (Project-Owner Quality Improvement)

- Layout switches at the width breakpoints (widget tests just below and above 600 and 840 dp).
- Phone portrait and landscape; tablet (e.g. iPad and an Android tablet emulator) portrait and landscape; iPad Split View where available.
- State is preserved across rotation and layout switches.
- Single screen and in-place expansion are preserved in every layout.
- No overflow in English and Bangla, light and dark, or at larger text sizes. Touch targets are at least 48×48 dp.
- Record mobile and tablet results separately in `docs/DEVELOPMENT_TRACKER.md`.

### Architecture and Dependencies

- Required Flutter and Dart versions.
- Required dependencies.
- Actual Riverpod code generation.
- Freezed implementation.
- GoRouter configuration.
- Dio integration consistent with the chosen mock API approach.
- easy_localization integration.
- Correct feature-first structure.
- No presentation screen directly importing the data layer.
- No real API keys or real backend.

Automated tests are a recommended quality-control approach established by this master prompt. Do not misrepresent a specific test count or coverage percentage as a company requirement.

Do not mark manual or visual requirements verified using automated tests alone when actual visual evidence is necessary.

---

## 21. Git Repository Requirements

The company requires at least three meaningful Git commits.

Make genuine commits representing actual development progress.

An appropriate example sequence could be:

1. Project foundation, architecture, and required dependencies.
2. Mock API, repository, persistence, and state management.
3. Notice UI, interactions, and error handling.
4. Tests, compliance corrections, and documentation.
5. Final submission assets.

This sequence is illustrative, not a company-mandated commit structure.

Ensure that:

- At least three meaningful commits exist.
- Commit messages accurately describe actual changes.
- Commits are not artificially fabricated after development.
- Secrets and unnecessary generated artifacts are not accidentally committed.
- Existing user work is preserved.
- Git history is not rewritten without approval.

Inspect the actual Git log before claiming that this requirement is satisfied.

---

## 22. Code Quality Requirements

The company requires clean Flutter analysis and formatted code.

Run appropriate commands, including:

`flutter analyze`

`dart format .`

`flutter test`

Run the required code-generation commands for the selected dependencies.

Report actual command outputs and results.

Fix confirmed analysis issues.

Do not disable lint rules merely to hide problems.

Do not delete legitimate tests merely to obtain a passing result.

Do not claim that a command passed if it was not executed.

If an environmental limitation prevents execution, report that limitation and mark the affected verification as incomplete.

---

## 23. README Requirements

Prepare a professional `README.md` that satisfies the company's explicitly requested content.

Include:

### How to Run

- Required Flutter and Dart versions.
- Dependency installation.
- Required code generation, if applicable.
- Application execution instructions.
- Testing instructions where appropriate.

### Key Decisions

Explain the meaningful decisions involving:

- Architecture.
- State management.
- Mock API implementation.
- Optimistic updates.
- Rollback.
- Duplicate request protection.
- Local persistence.
- Localization.
- Theme management.
- Deterministic failure controls.
- Resolution of relevant PDF ambiguities.

### What Was Cut

Accurately identify:

- Optional features not implemented.
- Deliberately excluded functionality.
- Any incomplete mandatory requirement, if applicable.

Do not conceal missing functionality.

### What Would Be Done With More Time

Provide realistic improvements that do not falsely imply the existing implementation is complete.

### AI Usage

Clearly reference `AI_USAGE_LOG.md`.

Describe actual AI usage accurately.

### Demonstration Instructions

As an additional practical development aid, explain how to reproduce:

- Loading state.
- Empty state.
- Error state.
- Successful read.
- Failed save and rollback.
- Retry.
- Mark all read.
- Restart persistence.
- Both languages.
- Both themes.

Keep the README accurate, concise, understandable, and consistent with the actual implementation.

---

## 24. Screenshots and Screen Recording

The company requires screenshots of every screen on one phone and a 30-second screen recording.

Prepare a screenshot coverage plan for the six illustrated appearances:

1. Notices.
2. Notice opened in place.
3. Save failed with rollback.
4. Loading.
5. General empty.
6. Error.

Also capture the distinct unread-empty state and relevant localization or theme evidence where useful for demonstrating mandatory requirements.

Use one consistent phone for the submitted screenshots.

Tablet screenshots are optional supplementary evidence. They must be clearly labelled and must never replace the required set from one phone.

If a simulator or emulator is used, disclose it accurately and do not claim that it was a physical phone.

Capture screenshots from the actual running application.

Do not use AI-generated screenshots, fabricated application states, or wireframe images as proof of implementation.

Prepare an actual 30-second application screen recording.

Plan the recording to demonstrate the most important functionality within the requested duration.

Do not claim that the 30-second recording demonstrates behaviour that is not actually visible.

Supplement the recording with screenshots or documented test evidence for requirements that cannot reasonably fit into thirty seconds.

If you cannot access a device or capture screenshots and recordings directly, explain what I need to do manually.

Do not mark these deliverables complete until the actual files exist and have been inspected.

---

## 25. Developer Understanding and Interview Preparation

The company explicitly states that the candidate must understand every submitted file and design choice.

Therefore, ensure that I can explain:

- Project folder structure.
- Purpose of every significant file.
- Required dependencies.
- Generated versus manually written files.
- Repository architecture.
- Mock API behaviour.
- Riverpod state management.
- Freezed models.
- GoRouter configuration.
- Notice expansion.
- Optimistic state updates.
- Rollback.
- Duplicate request protection.
- Read-state persistence.
- Localization.
- Theme management.
- Debug failure controls.
- Tests.
- Git commits.
- Important trade-offs and omitted features.

Explain the actual implementation rather than generic Flutter concepts unrelated to the project.

Do not add complexity that I cannot reasonably understand or defend during a technical interview.

---

## 26. Final Independent Compliance Audit

Before declaring the assessment complete, conduct a fresh audit against the original PDF.

Reread every page, inspect every wireframe, review the API table, and inspect the starter JSON again.

Do not assume that earlier compliance records are correct.

Inspect the actual:

- Source code.
- Dependency configuration.
- Generated files.
- Architecture and imports.
- Mock JSON.
- Mock API.
- Repository.
- Application state management.
- Local storage.
- Localization assets.
- Theme implementation.
- Tests and actual test results.
- Running application.
- Git history.
- README.
- AI Usage Log.
- Screenshots.
- Screen recording.

Create a concise internal report:

`docs/FINAL_COMPLIANCE_REPORT.md`

For every requirement, identify:

- Original PDF reference.
- Actual implementation.
- Relevant evidence.
- Verification status.
- Remaining issues.

The final report must distinguish:

- Verified mandatory requirements.
- Unverified mandatory requirements.
- Failed mandatory requirements.
- Completed optional features.
- Omitted optional features.
- Documented assumptions.
- Approved implementation choices.
- Unresolved contradictions.
- Deviations from the assessment.
- Environmental limitations.
- Remaining manual actions.

Do not invent compliance percentages.

Do not claim full compliance while any mandatory requirement remains failed, blocked, or unverified.

Do not claim submission readiness unless the required deliverables actually exist and the applicable requirements have been sufficiently verified.

---

## 27. Reporting After Each Development Milestone

After completing a meaningful development milestone, provide a concise report containing:

- What was implemented.
- Which PDF requirements were addressed.
- Relevant page and section references.
- Files created or modified.
- Significant decisions made.
- Actual tests executed.
- Actual verification results.
- Any assumptions or unresolved conflicts.
- Any regressions identified.
- Remaining mandatory requirements.
- Decisions requiring my approval.

Do not overwhelm me with repetitive documentation for trivial edits.

However, never hide material decisions, limitations, errors, or incomplete work.

---

## 28. Non-Negotiable Rules

These rules remain active throughout the entire assessment:

1. Never ignore the original PDF.
2. Never skip a mandatory requirement.
3. Never invent company requirements.
4. Never make unsupported assumptions that materially affect compliance.
5. Never silently resolve contradictory instructions.
6. Never treat optional features as mandatory.
7. Never replace required technologies without reporting the deviation.
8. Never prioritize bonuses over incomplete core functionality.
9. Never create unnecessary screens or features that contradict the brief.
10. Never use real APIs or real API keys for this assessment.
11. Never display raw technical errors to users.
12. Never fabricate AI prompts or development history.
13. Never fabricate Git commits, test results, screenshots, or recordings.
14. Never mark unverified functionality as verified.
15. Never conceal limitations or incomplete work.
16. Never claim company approval that has not actually been obtained.
17. Never change the interpretation of the PDF merely to justify existing code.
18. Never sacrifice understandability for unnecessary engineering complexity.
19. Never overwrite or remove existing user work without justification and appropriate approval.
20. Never declare the project complete without a final independent compliance audit.

---

# ORIGINAL PROJECT KICKOFF

This section records the initial analysis and planning request. The current handoff and tracker contain the active submission work.

Do not begin application development yet.

Do not install dependencies, modify the project, create implementation files, or make Git commits before completing the initial assessment analysis.

First, read and visually inspect the complete attached `Assessment Brief.pdf`.

Then produce the following:

1. A page-by-page analysis of all four pages.
2. A visual analysis of all six wireframes.
3. A complete list of mandatory requirements with exact PDF references.
4. A complete list of optional features.
5. A list of suggested design guidance.
6. A complete list of technology and architecture constraints.
7. The exact mock API contract.
8. An analysis of the five starter JSON records.
9. A complete list of contradictions, ambiguities, and unspecified details.
10. Proposed resolutions for all material ambiguities.
11. A Requirement Traceability Matrix.
12. A minimal, compliant architecture proposal.
13. A proposed dependency and code-generation configuration.
14. A proposed implementation sequence.
15. A testing and verification plan.
16. A submission deliverables checklist.
17. A list of decisions requiring my approval.

If an existing project is available, inspect it without modifying it and identify any current mismatches against the PDF.

Clearly distinguish company requirements from your own recommendations.

Wait for my approval of the proposed implementation plan and material unresolved decisions before beginning development.

# FINAL GOVERNING PRINCIPLE

Read before deciding.

Validate before implementing.

Verify after implementing.

Document significant decisions.

Preserve actual evidence.

Recheck the original PDF continuously.

Every meaningful decision must be supported, every mandatory requirement must be traceable, and every completion claim must be verifiable.

The goal is not merely to complete the application. The goal is to complete the application correctly, transparently, and in accordance with the actual 10 Minute School assessment requirements.
