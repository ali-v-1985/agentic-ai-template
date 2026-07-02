# Worker: Name

Status: Draft | Reviewed | Approved | Superseded
Owner: [name or role]
Last reviewed: [YYYY-MM-DD]

## Purpose

[Describe the asynchronous work performed.]

## Scope

[What the worker owns.]

## Non-Goals

- [What the worker must not own.]

## Trigger

[Schedule, event, queue, API request, manual action, or other source.]

## Input Event Or Job

[Describe payload, schema, validation, provenance, and sensitivity.]

## Idempotency

[Define idempotency key, duplicate handling, and replay behavior.]

## Processing Steps

1. [Step]
2. [Step]
3. [Step]

## Retry And Dead-Letter Policy

[Describe retries, backoff, timeout, dead-letter handling, and operator review.]

## State Changes

[Describe state transitions and owning services.]

## Emitted Events

[List events and when they are emitted.]

## Human Approval Impact

[Describe approval-sensitive behavior, required approvals, audit records, and fail-closed behavior.]

## Observability

[Describe logs, metrics, traces, correlation IDs, audit records, and alerts.]

## Security And Privacy

[Describe authorization, data sensitivity, secrets, PII, and abuse cases.]

## Tests And Evaluation

[Describe unit, integration, event contract, idempotency, retry, dead-letter, approval, and audit tests.]

## Risks

- [Risk and mitigation]

## Open Questions

- [Question]

## Review Checklist

Use `architecture/checklists/worker-review-checklist.md`.
