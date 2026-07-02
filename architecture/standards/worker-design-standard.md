# Worker Design Standard

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This standard applies to future asynchronous workers, scheduled jobs, queue consumers, and long-running background workflows.

## Required Practices

- Define the trigger source: schedule, API request, event, queue, or manual operation.
- Define the owning module and service boundary.
- Use an idempotency key for every job that can be retried.
- Define retry count, backoff, timeout, and dead-letter behavior.
- Keep business state transitions in deterministic services.
- Emit documented events for meaningful state changes.
- Record correlation IDs and audit identifiers.
- Make approval-sensitive workers fail closed when approval is absent or invalid.
- Define metrics for started, succeeded, failed, retried, dead-lettered, and approval-blocked jobs.

## Prohibited Practices

- Do not implement workers before a worker design document exists.
- Do not hide business rules in retry handlers.
- Do not retry approval-sensitive external actions without a fresh approval rule.
- Do not consume events without a compatibility and replay plan.

## Review Expectations

Worker reviews must check trigger, idempotency, retries, ordering, failure modes, dead-letter handling, transactional boundaries, emitted events, metrics, logs, audit, and approval behavior.

Use the worker template and worker review checklist.

## Related Documents

- `architecture/templates/worker-template.md`
- `architecture/checklists/worker-review-checklist.md`
- `architecture/playbooks/design-worker.md`
