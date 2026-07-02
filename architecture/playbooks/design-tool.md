# Playbook: Design A Tool

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## When To Use

Use this playbook before implementing a deterministic tool for agents, services, workers, or user workflows.

## Scope

This playbook covers deterministic tool behavior, input/output contracts, validation, side effects, authorization, approval sensitivity, errors, observability, security, and tests.

## Non-Goals

- It does not implement tools.
- It does not approve hidden side effects.
- It does not replace service/module, agent, worker, API, or event designs that depend on the tool.
- It does not let prompts substitute for deterministic validation.

## Inputs

- Tool purpose.
- Calling agent/service/worker design.
- Side-effect classification.
- `architecture/templates/tool-template.md`.
- Relevant security and agent review checklists.

## Process

1. Define deterministic behavior and owner.
2. Specify input and output schemas.
3. Define validation, authorization, and error handling.
4. Classify side effects and external dependencies.
5. Identify human approval requirements before invocation or side effects.
6. Define audit records and correlation IDs.
7. Define tests for valid, invalid, unauthorized, approval-blocked, failed, and retry cases.
8. Review with security and agent/tool checklist items.
9. Create implementation tasks only after review.

## Outputs

- Reviewed tool design.
- Test plan.
- Updates to agent or worker designs that call the tool.

## Review Checkpoints

- Behavior is deterministic and bounded.
- Tool cannot perform hidden side effects.
- Approval-sensitive actions fail closed.
- Errors are structured and safe for agents.
- Secrets and PII handling are defined.

## Verification

- Confirm every caller has permission to use the tool.
- Confirm tool output cannot be mistaken for approved action.
- Confirm implementation tasks include tests for side effects and approval blocks.
