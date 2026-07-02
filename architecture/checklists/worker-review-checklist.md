# Worker Review Checklist

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

Use this checklist for asynchronous worker, scheduled job, queue consumer, and event handler designs. Answer each item yes, no, or not applicable.

## Trigger And Ownership

- [ ] Is the trigger source defined?
- [ ] Is the owning module identified?
- [ ] Are scope and non-goals explicit?
- [ ] Does the worker call deterministic services for business state changes?

## Idempotency And Failure Handling

- [ ] Is the idempotency key defined?
- [ ] Is duplicate handling defined?
- [ ] Are retry count, backoff, timeout, and dead-letter behavior defined?
- [ ] Are ordering and replay assumptions documented?
- [ ] Are external side effects protected from duplicate execution?

## State, Events, And Transactions

- [ ] Are state transitions named and owned?
- [ ] Are transactional boundaries clear?
- [ ] Are emitted events documented?
- [ ] Are consumed event compatibility rules addressed?

## Human Approval And Audit

- [ ] Can the worker trigger or complete an approval-sensitive action?
- [ ] Does the worker fail closed when approval is missing, denied, expired, or ambiguous?
- [ ] Are approval and worker audit records linked by correlation IDs?
- [ ] Are retries blocked from bypassing approval?

## Observability And Tests

- [ ] Are metrics defined for started, succeeded, failed, retried, dead-lettered, and approval-blocked jobs?
- [ ] Are logs, traces, correlation IDs, and alerts defined?
- [ ] Are tests planned for idempotency, retries, dead-letter handling, ordering, audit, and approval behavior?
- [ ] Are operator review steps defined for dead-lettered approval-sensitive work?
