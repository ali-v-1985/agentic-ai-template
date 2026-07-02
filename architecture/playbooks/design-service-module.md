# Playbook: Design A Service Module

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## When To Use

Use this playbook before implementing a business module, platform module, or substantial service boundary.

## Scope

This playbook covers turning a conceptual capability into a reviewed service/module design with ownership, boundaries, persistence, APIs, events, approval behavior, observability, security, tests, and extraction notes.

## Non-Goals

- It does not implement application code.
- It does not create API or event contracts by itself.
- It does not approve new technology or persistence choices without any required ADR.
- It does not authorize agents, workers, or tools without their own designs.

## Inputs

- Capability or learning goal.
- Conceptual module list from the root docs.
- Relevant constitution and standards.
- Existing ADRs.
- `architecture/templates/service-module-template.md`.
- `architecture/checklists/service-module-review-checklist.md`.

## Process

1. Identify the owning business capability.
2. Confirm whether an ADR is required for boundaries, persistence, events, APIs, or technology.
3. Create a module design from the service/module template.
4. Define scope, non-goals, public API, internal services, persistence ownership, events, APIs, agents, workers, and tools.
5. Identify human approval impact using the exact approval policy terms.
6. Define observability, security, privacy, and test expectations.
7. Capture extraction notes for future microservice evaluation.
8. Review the design with the service/module checklist.
9. Resolve open questions or mark them as implementation blockers.
10. Only after review, create implementation tasks for the smallest useful vertical slice.

## Outputs

- Reviewed module design document.
- Required ADRs or ADR updates.
- Follow-up tasks for contracts, tests, and implementation.

## Review Checkpoints

- Module ownership is unambiguous.
- Dependencies do not violate modular monolith rules.
- Persistence ownership is clear.
- Approval-sensitive behavior fails closed and is auditable.
- Tests and observability are proportional to risk.

## Verification

- Confirm the design cites applicable standards and checklist.
- Confirm no application code was created during design.
- Confirm future implementation agents can identify owner, inputs, outputs, state changes, contracts, and approval requirements.
