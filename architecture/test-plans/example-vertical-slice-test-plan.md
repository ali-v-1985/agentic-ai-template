# Test Plan: [EXAMPLE_VERTICAL_SLICE]

Status: Draft
Owner: Template maintainers
Last reviewed: 2026-07-02

## Template Note

This is a placeholder test plan. Replace it with a project-specific test plan before implementation begins.

Use `architecture/templates/test-plan-template.md`, `architecture/standards/testing-standard.md`, and the relevant review checklists.

## Scope

This plan covers `[EXAMPLE_VERTICAL_SLICE]`.

Replace placeholders with the real capability, boundaries, contracts, fixtures, commands, and unverified risks.

## Test Levels

- Unit tests: `[coverage]`
- Integration tests: `[coverage]`
- Contract tests: `[coverage]`
- Architecture tests: `[coverage]`
- End-to-end or workflow tests: `[coverage]`
- Agent evaluation: `[coverage, if applicable]`
- RAG evaluation: `[coverage, if applicable]`
- Manual checks: `[coverage]`

## Approval-Gate Tests

Approval-sensitive actions must include at least:

- allowed approval
- denied approval
- missing approval
- expired approval
- revoked approval where relevant
- audit-write failure
- ambiguous or stale generated output

Replace `[APPROVAL_ACTION_1]`, `[APPROVAL_ACTION_2]`, and `[APPROVAL_ACTION_3]` with concrete domain actions.

## Fixtures

Fixtures must be privacy-safe and source-backed where applicable.

Define:

- valid inputs
- invalid inputs
- hostile or prompt-injection inputs
- authorization edge cases
- external source provenance examples
- model output edge cases if AI is involved

## Verification Commands

- `./scripts/verify-docs.sh --foundation`
- `[future build/test command]`
- `[future contract verification command]`
- `[future AI evaluation command]`

## Residual Risk

- `[UNVERIFIED_RISK_1]`
- `[UNVERIFIED_RISK_2]`
- `[UNVERIFIED_RISK_3]`
