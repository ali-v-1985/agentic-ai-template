# Observability Standard

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This standard applies to future logging, metrics, tracing, audit, and AI operation telemetry.

## Required Practices

- Use correlation IDs across APIs, workers, events, agents, tools, and audit records.
- Log structured events for important state transitions and failures.
- Avoid logging secrets, raw prompts containing sensitive data, unnecessary PII, or credentials.
- Emit metrics for request volume, latency, failures, worker job state, tool calls, agent runs, approval decisions, and audit failures.
- Trace cross-boundary operations when APIs, events, workers, agents, or tools interact.
- For GraphQL APIs, record operation names, resolver traces, query complexity signals where relevant, and backend service call correlation.
- Record approval audit events separately from ordinary logs.
- Capture model name, prompt/template version, tool calls, retrieval source identifiers, and evaluation version for AI operations where applicable.
- Define alerting expectations for failed approvals, audit write failures, dead-lettered jobs, and external communication failures.

## Prohibited Practices

- Do not use logs as the only audit trail for legally or financially binding actions.
- Do not log confidential documents or raw financial details without a documented need.
- Do not make observability optional for approval-sensitive workflows.

## Review Expectations

Reviews must confirm that logs, metrics, traces, audit records, correlation IDs, AI telemetry, and alerting expectations are defined before implementation.

Use the observability review checklist.

## Related Documents

- `architecture/checklists/observability-review-checklist.md`
- `architecture/templates/service-module-template.md`
- `architecture/templates/agent-template.md`
- `architecture/templates/worker-template.md`
