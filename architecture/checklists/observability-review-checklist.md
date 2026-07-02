# Observability Review Checklist

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

Use this checklist for logging, metrics, tracing, audit, and AI telemetry reviews. Answer each item yes, no, or not applicable.

## Logs And Correlation

- [ ] Are structured logs defined for important state transitions and failures?
- [ ] Are correlation IDs propagated across APIs, workers, events, agents, tools, and audit records?
- [ ] Are causation IDs included for event-driven flows?
- [ ] Are secrets, prompts with sensitive data, and unnecessary PII excluded from logs?

## Metrics And Traces

- [ ] Are request, job, event, tool, agent, approval, and audit metrics defined where relevant?
- [ ] Are latency, volume, success, failure, retry, dead-letter, and approval-blocked metrics covered?
- [ ] Are traces defined for cross-boundary workflows?
- [ ] Are dashboards or demo visibility needs identified where relevant?

## Audit Records

- [ ] Are audit records separate from ordinary logs for approval-sensitive behavior?
- [ ] Do audit records include actor, action, timestamp, input context, generated output, validation result, and decision?
- [ ] Are audit write failures handled safely?
- [ ] Are audit records linked to correlation IDs?

## AI Telemetry And Alerts

- [ ] Are model name, prompt/template version, tool call metadata, retrieval source IDs, and evaluation version captured where applicable?
- [ ] Are alerts defined for failed approvals, audit failures, dead-lettered jobs, external communication failures, and abnormal tool/model errors?
- [ ] Are observability tests or manual checks planned?
- [ ] Is telemetry privacy-safe?
