# Architecture Review Checklist

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

Use this checklist for architecture, foundation, ADR, and cross-boundary design reviews. Answer each item yes, no, or not applicable.

## Authority And Traceability

- [ ] Does the change follow the constitution?
- [ ] Are required ADRs present for architecture, technology, persistence, messaging, security, deployment, or approval changes?
- [ ] Are affected standards, templates, playbooks, and checklists linked?
- [ ] Is the current documentation-foundation phase preserved unless implementation was explicitly requested?
- [ ] Are canonical architecture diagrams using C4 and Structurizr DSL, with Mermaid limited to documented lightweight inline diagrams?

## Boundaries

- [ ] Are business module, service, worker, agent, tool, LLM, and human responsibilities clearly separated?
- [ ] Are Kotlin/Spring backend ownership and Python-first AI-agent/RAG/evaluation responsibilities clearly separated?
- [ ] Does AI orchestration follow ADR 0001 by using the LangChain ecosystem and LangGraph where stateful orchestration is needed?
- [ ] Does the design preserve the modular monolith starting point?
- [ ] Does the design avoid creating a microservice per AI agent?
- [ ] Are module dependencies and ownership clear?
- [ ] Are future extraction criteria documented where relevant?

## Contracts And Data

- [ ] Are GraphQL API, REST API, gRPC API, and event contract needs identified?
- [ ] Are React Native app-facing APIs GraphQL wherever suitable?
- [ ] Are external integration APIs REST/OpenAPI and internal module-facing APIs gRPC/Protobuf unless an ADR documents an exception?
- [ ] Are persistence ownership and data lifecycle clear?
- [ ] Are compatibility, replay, idempotency, or migration concerns addressed where relevant?

## Human Approval And Audit

- [ ] Are legally or financially binding actions identified?
- [ ] Are human approval gates explicit for approval-sensitive behavior?
- [ ] Is the audit trail defined with actor, action, timestamp, inputs, generated output, validation, and decision context?
- [ ] Does the design fail closed when approval is missing, denied, expired, or ambiguous?

## Security And Observability

- [ ] Are secrets, PII, authorization, prompt injection, and tool abuse risks addressed?
- [ ] Are logs, metrics, traces, correlation IDs, audit records, and alerting expectations defined?
- [ ] Are model, prompt, tool, and RAG telemetry needs captured where AI is involved?
- [ ] Do diagrams show approval gates, audit boundaries, trust boundaries, or telemetry boundaries where relevant?

## Verification

- [ ] Are tests, evaluations, or manual checks defined?
- [ ] Are open risks and open questions explicit?
- [ ] Can a future AI coding assistant implement or review the work without inventing missing architecture?
