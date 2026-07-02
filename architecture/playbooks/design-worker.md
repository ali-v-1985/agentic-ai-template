# Playbook: Design A Worker

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## When To Use

Use this playbook before implementing scheduled jobs, queue consumers, event handlers, or asynchronous workflows.

## Scope

This playbook covers worker triggers, inputs, ownership, idempotency, retries, dead-letter behavior, transactional boundaries, emitted events, approval behavior, observability, security, and tests.

## Non-Goals

- It does not implement workers.
- It does not define event contracts without the event contract playbook and template.
- It does not move business rules from services into workers.
- It does not authorize retries that bypass approval or duplicate side effects.

## Inputs

- Worker goal and trigger.
- Owning service/module design.
- Event or job payload description.
- `architecture/templates/worker-template.md`.
- `architecture/checklists/worker-review-checklist.md`.

## Process

1. Identify trigger source and owning module.
2. Define input payload, validation, provenance, and sensitivity.
3. Define idempotency key and duplicate handling.
4. Define retry, timeout, backoff, and dead-letter policy.
5. Identify service calls and state transitions.
6. Define emitted events and compatibility needs.
7. Define human approval behavior and fail-closed rules.
8. Define logs, metrics, traces, audit records, and alerts.
9. Review with the worker checklist.
10. Create implementation tasks after design review and contract review.

## Outputs

- Reviewed worker design.
- Event/job contract follow-ups.
- Test plan for retries, idempotency, dead-letter handling, and approval behavior.

## Review Checkpoints

- Retry behavior cannot duplicate side effects.
- Business rules remain in services.
- Dead-letter handling includes operator visibility.
- Approval-sensitive actions are blocked without valid approval.
- Metrics and audit are defined.

## Verification

- Confirm worker design names all state changes and owners.
- Confirm idempotency covers replay and retries.
- Confirm no worker implementation exists before review.
