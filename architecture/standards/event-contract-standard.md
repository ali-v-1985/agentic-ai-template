# Event Contract Standard

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This standard applies to future event contracts. It does not authorize creating event contract files during documentation foundation phase.

## Required Practices

- Name events as facts that already happened.
- Assign one owning producer module.
- Define version, schema, examples, producer, consumers, compatibility rules, and replay behavior.
- Include correlation ID, causation ID, event ID, produced-at timestamp, and source module.
- Define idempotency expectations for consumers.
- Describe ordering requirements and what happens when ordering is not guaranteed.
- Avoid PII unless the event has a documented need, retention rule, and privacy review.
- Include approval and audit context for events related to legally or financially binding actions.

## Prohibited Practices

- Do not create event contracts without using the event contract template.
- Do not publish commands disguised as events.
- Do not break consumers without compatibility review.
- Do not use events to bypass synchronous validation or approval.

## Review Expectations

Event reviews must check schema ownership, versioning, compatibility, producer/consumer impact, replay, ordering, privacy, audit, and approval behavior.

Use the event contract template and event review checklist.

## Related Documents

- `architecture/templates/event-contract-template.md`
- `architecture/checklists/event-review-checklist.md`
- `architecture/playbooks/design-event-contract.md`
