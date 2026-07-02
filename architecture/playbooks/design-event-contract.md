# Playbook: Design An Event Contract

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## When To Use

Use this playbook before publishing or consuming an event across module boundaries.

## Scope

This playbook covers event ownership, naming, schema drafting, versioning, compatibility, producer/consumer review, replay, ordering, privacy, approval context, and contract verification.

## Non-Goals

- It does not implement producers or consumers.
- It does not choose the messaging platform without any required ADR.
- It does not use events to bypass synchronous validation, authorization, or approval gates.
- It does not create commands disguised as events.

## Inputs

- Producer module design.
- Consumer needs.
- Event contract template.
- Event review checklist.
- Relevant ADRs for messaging strategy.

## Process

1. Confirm the event is a fact that happened, not a command.
2. Assign one owning producer module.
3. Draft the event contract with name, version, schema, examples, producer, consumers, and metadata.
4. Define compatibility, ordering, replay, and idempotency behavior.
5. Review PII, privacy, retention, and audit needs.
6. Identify human approval context if the event records or enables approval-sensitive behavior.
7. Review with known consumers.
8. Review with the event checklist.
9. Create producer/consumer implementation tasks only after contract review.

## Outputs

- Reviewed event contract.
- Producer and consumer impact notes.
- Contract test plan.

## Review Checkpoints

- Schema ownership is clear.
- Compatibility rules are explicit.
- Consumers can handle replay and duplicates.
- Privacy and approval context are correct.
- Audit metadata is sufficient.

## Verification

- Confirm event name reads as a past-tense fact.
- Confirm examples match the schema.
- Confirm consumers acknowledge breaking-change risk.
