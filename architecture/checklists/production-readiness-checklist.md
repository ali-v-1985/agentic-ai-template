# Production Readiness Checklist

Status: Future-facing
Owner: Template maintainers
Last reviewed: 2026-07-02

Production readiness is not required during documentation foundation phase. Use this checklist later for demos or deployments that resemble production. Answer each item yes, no, or not applicable.

## Scope And Release Readiness

- [ ] Is the release scope documented?
- [ ] Are non-goals and known limitations documented?
- [ ] Are required ADRs, designs, contracts, and test plans approved?
- [ ] Is rollback or disablement behavior defined?

## Operations

- [ ] Are configuration, secrets, database, messaging, and external provider dependencies documented?
- [ ] Are startup, shutdown, health, readiness, and liveness expectations defined?
- [ ] Are backup, restore, migration, and data retention expectations defined where relevant?
- [ ] Are operational runbooks available for critical workflows?

## Human Approval And Audit

- [ ] Are approval-sensitive actions blocked without recorded human approval?
- [ ] Are approval audit records durable and reviewable?
- [ ] Are audit failures treated as blockers for approval-sensitive behavior?
- [ ] Are demo shortcuts prevented from bypassing approval rules?

## Security And Observability

- [ ] Are authentication, authorization, secrets, PII, dependency, and prompt-injection risks reviewed?
- [ ] Are logs, metrics, traces, correlation IDs, audit records, dashboards, and alerts ready for the release scope?
- [ ] Are model/provider limits and failures observable where AI is involved?
- [ ] Are incident response and owner contacts defined where relevant?

## Verification

- [ ] Have tests and evaluations passed?
- [ ] Have contract checks passed?
- [ ] Has generated code been reviewed?
- [ ] Are unresolved risks explicitly accepted by a human owner?
