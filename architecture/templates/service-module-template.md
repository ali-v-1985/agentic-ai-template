# Service Module: Name

Status: Draft | Reviewed | Approved | Superseded
Owner: [name or role]
Last reviewed: [YYYY-MM-DD]

## Owning Business Module

[Name the business module that owns this service/module design.]

## Review History

- [YYYY-MM-DD]: [reviewer and outcome]

## Purpose

[Describe the business capability owned by this module.]

## Scope

[What this module owns.]

## Non-Goals

- [What this module must not own.]

## Public Module API

[Describe commands, queries, application services, exposed operations, and whether each API is app-facing GraphQL, internal gRPC/Protobuf, or external REST/OpenAPI.]

## Internal Responsibilities

[Describe services, policies, validators, repositories, and internal collaborators.]

## Dependencies

[Describe inbound dependencies, outbound dependencies, dependency direction, allowed cross-module calls, and contracts required for each dependency.]

## State Model And State Changes

[Describe domain states, state transitions, transition owners, invariants, approval-sensitive transitions, and failure behavior.]

## Persistence Ownership

[Describe owned data, lifecycle, constraints, retention, and migration expectations.]

## Events

- Emitted events: [event names]
- Consumed events: [event names]
- Compatibility notes: [notes]

## APIs

[Describe API contracts exposed or consumed. Mark each as app-facing GraphQL, external REST/OpenAPI, or internal gRPC/Protobuf.]

## Agents, Workers, And Tools

[Describe any interactions with agents, workers, or tools and which boundary owns each action.]

## Human Approval Impact

[Describe approval-sensitive behavior, approval gates, audit records, and failure behavior.]

## Observability

[Describe logs, metrics, traces, audit events, correlation IDs, and alerting.]

## Security And Privacy

[Describe authorization, data sensitivity, secrets, PII, retention, and abuse cases.]

## Tests And Evaluation

[Describe unit, integration, contract, architecture, approval-gate, and generated-code checks.]

## Extraction Notes

[Describe whether this module may later be extracted and what must be true first.]

## Risks

- [Risk and mitigation]

## Open Questions

- [Question]

## Review Checklist

Use `architecture/checklists/service-module-review-checklist.md`.
