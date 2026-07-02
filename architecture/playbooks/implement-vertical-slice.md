# Playbook: Implement A Vertical Slice

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## When To Use

Use this future-facing playbook after the documentation foundation is approved and a user explicitly asks for implementation. Replace the placeholder vertical slice with a project-specific approved design before implementation begins.

## Scope

This playbook covers the future path from approved design inputs to the smallest useful implementation slice with tests, observability, audit, approval gates, and documentation updates.

## Non-Goals

- It does not authorize implementation during documentation foundation phase.
- It does not skip ADR, design, contract, agent, worker, or tool prerequisites.
- It does not define production readiness by itself.
- It does not allow approval-sensitive behavior without human approval and audit.

## Inputs

- Capability goal.
- Approved module design.
- Required ADRs.
- API and event contract designs if boundaries are crossed.
- Agent, worker, or tool designs if involved.
- Test plan.
- Relevant review checklists.

## Process

1. Confirm application code is now explicitly requested.
2. Confirm the module design is reviewed and approved.
3. Confirm ADRs exist for architecture or technology decisions.
4. Confirm API/event contracts exist or the design explains why they are not required.
5. Confirm agent, worker, and tool designs exist where applicable.
6. If AI agents, RAG, model adapters, prompts, or evaluations are involved, confirm the Python-first runtime plan and backend integration boundary.
7. Create the smallest useful implementation plan.
8. Implement deterministic business behavior first.
9. Add tests and evaluation fixtures proportional to risk.
10. Add observability, audit, and approval-gate behavior before considering the slice complete.
11. Review generated code with the AI-generated code checklist.
12. Update documentation and contracts.

## Outputs

- Small vertical implementation.
- Tests and evaluation fixtures.
- Updated documentation and contracts.
- Verification report.

## Review Checkpoints

- No implementation starts from an undocumented boundary.
- Human approval gates are present before sensitive actions.
- Tests cover core behavior and failure modes.
- Observability and audit are implemented.
- The slice remains small enough to review.

## Verification

- Run relevant tests.
- Run contract checks if APIs or events exist.
- Review logs/audit expectations.
- Confirm no approval-sensitive action can execute without approval.
