# Event Review Checklist

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

Use this checklist for event contract reviews. Answer each item yes, no, or not applicable.

## Schema And Ownership

- [ ] Is the event named as a fact that already happened?
- [ ] Is there one owning producer module?
- [ ] Are version, schema, required fields, optional fields, and examples defined?
- [ ] Are event ID, correlation ID, causation ID, produced-at timestamp, and source module included?

## Compatibility And Consumers

- [ ] Are consumers listed with their reason for consuming the event?
- [ ] Are backward and forward compatibility rules defined?
- [ ] Are breaking-change and deprecation steps defined?
- [ ] Are replay, duplicate handling, idempotency, and ordering expectations documented?

## Privacy And Approval

- [ ] Is PII avoided unless explicitly needed?
- [ ] Are retention, redaction, and access controls defined for sensitive data?
- [ ] Does the event record, request, or enable approval-sensitive behavior?
- [ ] If yes, is approval context and audit linkage included?

## Verification

- [ ] Are producer and consumer contract tests planned?
- [ ] Are schema compatibility checks planned?
- [ ] Are privacy and audit checks planned?
- [ ] Can consumers handle missing, unknown, or future fields safely?
