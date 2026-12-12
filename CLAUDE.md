# NOTICE 101 — PERMANENT PROJECT INSTRUCTIONS

## Current handoff

The app is at the submission-preparation stage. Start with the [tracker](docs/DEVELOPMENT_TRACKER.md) and [compliance report](docs/FINAL_COMPLIANCE_REPORT.md) for the tested baseline, asset provenance and remaining deliverables. `Assessment Brief.pdf` remains the source of company requirements.

The FVM upgrade to Flutter 3.50.3, the confirmed fixes, revalidation and final captures are complete and committed locally (P34). Follow the tracker for current results and respect the session’s execution permissions. Changes to production code depend on a confirmed result. Pushing, repository publication and submission are separate owner decisions.

## 1. Mandatory References

At the beginning of every session, read and understand:

- `MASTER_INSTRUCTIONS.md`
- `Assessment Brief.pdf`

Review the following files if they already exist:

- `docs/REQUIREMENTS_TRACEABILITY.md`
- `docs/DECISION_LOG.md`
- `docs/FINAL_COMPLIANCE_REPORT.md`
- `AI_USAGE_LOG.md`
- `docs/DEVELOPMENT_TRACKER.md`

Inspect the current project structure, Git status, approved decisions, implementation progress, and outstanding requirements.

Do not assume that previous conversation context is available.

## 2. Source of Truth

- `Assessment Brief.pdf` is the authoritative source of all company requirements.
- `MASTER_INSTRUCTIONS.md` defines the project owner's development and compliance workflow.
- Inspect the original PDF text, wireframes, API contracts, and starter JSON.
- Never use an AI-generated summary as a substitute for the original PDF.
- If these instructions conflict with the company brief, report the conflict before proceeding with the affected work.
- Clearly distinguish company requirements from project-owner instructions and engineering recommendations.

## 3. Mandatory Decision Validation

Before every meaningful technical, architectural, functional, visual, or submission-related decision:

1. Identify the applicable PDF page, section, and requirement ID.
2. Inspect the original requirement.
3. Evaluate the proposed decision against all relevant requirements.
4. Identify conflicts, assumptions, and regression risks.
5. Choose the simplest compliant implementation.
6. Obtain approval for material ambiguities or proposed deviations.
7. Define how the decision will be verified.

Never make unsupported assumptions that could affect assessment compliance.

Ordinary implementation details that are not prescribed by the PDF may be decided independently if they do not conflict with any requirement. Document significant choices.

## 4. Before Implementation

Before modifying any application code:

- Read the relevant sections of MASTER_INSTRUCTIONS.md.
- Cross-check the proposed implementation against the original PDF.
- Inspect existing source code and dependencies.
- Identify affected requirements.
- Confirm that the proposed change does not violate existing requirements.
- Resolve material ambiguities before proceeding.

Do not silently resolve contradictory company instructions.

Do not proceed with affected work when a material compliance issue remains unresolved.

## 5. After Implementation

After every meaningful implementation task:

- Inspect the actual source-code changes.
- Review the Git diff.
- Compare the implemented behaviour with the original PDF.
- Execute appropriate analysis and tests.
- Verify actual runtime behaviour where applicable.
- Check for regressions.
- Update the requirements matrix and decision log.
- Report actual results, limitations, and remaining issues.

Code generation alone does not constitute successful implementation.

A requirement is not VERIFIED until sufficient evidence exists.

## 6. Development Priorities

- Complete mandatory requirements before optional features.
- Follow the required Flutter technology stack.
- Follow the required feature-first architecture and the approved folder organization in `MASTER_INSTRUCTIONS.md` §11 *Approved Project Structure*.
- Preserve the specified mock API contracts.
- Follow the company's UI/UX requirements and wireframes.
- Preserve existing working functionality.
- Avoid unnecessary dependencies and overengineering.
- Do not introduce unrelated functionality.
- Do not misrepresent optional features as mandatory.
- Adaptive mobile/tablet layout is a project-owner quality goal, not a company requirement. Follow `MASTER_INSTRUCTIONS.md` §11 *Adaptive Layout and Design System*: choose the layout by width, share widgets, state and the design system, keep the single screen and in-place expansion, and build it only after the mandatory mobile behaviour is verified.

## 7. AI Usage Log Integrity

Maintain `AI_USAGE_LOG.md` throughout the project.

- Record every actual user-submitted AI prompt related to this assessment.
- Preserve original wording verbatim and in chronological order.
- Include implementation, debugging, correction, testing, and review prompts.
- Never fabricate, rewrite, or reconstruct missing historical prompts.
- Request unavailable historical prompts from the project owner or disclose the missing history.
- Clearly identify any necessary security-related redactions.
- Reference the AI Usage Log in README.md.
- Cross-check available prompts against actual implementation and Git history.

Do not claim that the log is complete unless sufficient evidence exists.

## 8. Verification and Reporting Integrity

Never fabricate:

- Test results.
- Command execution results.
- Git commits.
- Screenshots.
- Screen recordings.
- User approvals.
- Company approvals.
- Compliance evidence.

Clearly distinguish implemented, verified, unverified, blocked, and non-compliant requirements.

Do not hide failures, incomplete work, environmental limitations, or deviations.

## 9. Repository and File Safety

- Preserve existing user work.
- Do not make destructive changes without approval.
- Do not rewrite Git history without approval.
- Do not expose credentials, private data, or real API keys.
- Keep the original assessment PDF locally accessible.
- Do not publish the company-provided PDF to a public repository without authorization.
- Do not weaken or remove these permanent instructions merely to make an implementation appear compliant.

## 10. Initial Development Gate

This gate applied before implementation. The current handoff above and the tracker's remaining work govern submission preparation.

Before starting application development:

- Complete the initial PDF analysis.
- Prepare the requirement traceability matrix.
- Identify contradictions and ambiguities.
- Present the proposed architecture and implementation plan.
- Obtain project-owner approval for the plan and material unresolved decisions.

Until approval is obtained, only requirements analysis, read-only project inspection, planning, and preparation of compliance documentation are permitted.

Once the plan is approved, continue the approved implementation without repeatedly requesting approval for ordinary compliant implementation details.

## 11. Compact Instructions

When conversation context is compacted, preserve:

- The assessment PDF location.
- Permanent project rules.
- Approved implementation decisions.
- Unresolved contradictions.
- Current requirement IDs and verification status.
- Outstanding mandatory requirements.
- Actual test results and blockers.
- AI Usage Log obligations.

After context compaction, reload the relevant project instructions and original PDF sections before continuing implementation.

## 12. Final Compliance Gate

Before declaring the project complete:

- Reread the complete original Assessment Brief.pdf.
- Conduct an independent requirement-by-requirement audit.
- Inspect the actual final source code and application behaviour.
- Verify all mandatory deliverables.
- Verify Git history, README, AI Usage Log, screenshots, and screen recording.
- Report every remaining mismatch or unverified requirement.

Never declare full compliance or submission readiness without sufficient evidence.

## 13. Development Tracker (permanent; applies without being asked)

`docs/DEVELOPMENT_TRACKER.md` is the single progress record. Reference requirement and decision IDs; do not duplicate their content.

- **Start / resume:** review the tracker before any task, at the start of every session and after context compaction, and resume from its "next steps".
- **No repeated work:** check existing implementation and test results before starting a task.
- **Update on every change:** whenever a feature is implemented, modified, tested or fixed, record it in the same task, not later. Keep implementation and test status separate, and track **mobile and tablet separately**.
- **Evidence only:** record actual test results, bugs and fixes, known issues, blockers, regression risks and pending work. Never mark untested work as passing.
- **Regression:** when a change affects previously verified functionality, mark the affected tests `RETEST NEEDED` and retest them before marking them PASS again.
- **Hand-off:** bring the tracker up to date before ending a session or moving to another milestone.

# GOVERNING RULE

Read → Cross-check → Decide → Implement → Verify → Cross-check again → Document.

Every meaningful decision must be justified, every mandatory requirement must be traceable, and every completion claim must be supported by actual evidence.

The implementation must follow the original assessment requirements. Never reinterpret the assessment merely to justify existing implementation.
