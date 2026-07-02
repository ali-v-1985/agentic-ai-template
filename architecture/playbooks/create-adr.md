# Playbook: Create An ADR

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## When To Use

Use this playbook when a decision affects module boundaries, technology choices or versions, persistence, messaging, API or event contract strategy, agent orchestration, human approval behavior, security or privacy posture, deployment architecture, or future microservice extraction.

## Scope

This playbook covers drafting, numbering, reviewing, accepting, and superseding ADRs.

## Non-Goals

- It does not replace the ADR template.
- It does not approve the decision by itself.
- It does not authorize implementation before required designs, contracts, and reviews exist.

## Inputs

- Decision proposal or problem statement.
- Relevant constitution files.
- Existing ADRs in `architecture/adr/`.
- Affected standards, designs, contracts, or checklists.

## Process

1. Confirm that the decision needs an ADR.
2. Read existing ADRs and identify supersession or conflicts.
3. Copy `architecture/templates/adr-template.md`.
4. Assign the next ADR number in sequence.
5. Write context, decision, alternatives, consequences, affected areas, approval impact, observability, security, verification, and open questions.
6. Link affected documents and contracts.
7. Request review from the relevant human owner.
8. Mark status as Accepted only after review.
9. If the ADR replaces an earlier decision, update both ADRs with supersession links.
10. Update `ARCHITECTURE_INDEX.md` if navigation needs to change.

## Outputs

- One ADR under `architecture/adr/`.
- Updated links in affected documents when needed.
- Review outcome recorded in the ADR.

## Review Checkpoints

- The decision is specific and actionable.
- Alternatives are real, not placeholders.
- Human approval impact is explicit.
- Security, privacy, observability, and verification are addressed.
- Superseded decisions are clearly marked.

## Verification

- Confirm the ADR number is unique.
- Confirm links resolve.
- Confirm any technology or version claim includes a checked date and source link.
- Confirm future implementation work can cite the ADR.
