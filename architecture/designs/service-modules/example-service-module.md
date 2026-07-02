# Service Module: [EXAMPLE_CAPABILITY]

Status: Draft
Owner: Template maintainers
Last reviewed: 2026-07-02

## Template Note

This is a placeholder service-module design. Replace it with a project-specific service-module document before implementation begins.

Use `architecture/templates/service-module-template.md`, `architecture/standards/service-module-design-standard.md`, `architecture/playbooks/design-service-module.md`, and `architecture/checklists/service-module-review-checklist.md`.

## Module Name

`[EXAMPLE_CAPABILITY]`

## Purpose

`[Describe the business capability this module owns.]`

## Ownership

This module should own:

- `[OWNED_STATE_1]`
- `[OWNED_STATE_2]`
- `[OWNED_INVARIANT_1]`
- `[PUBLIC_MODULE_API_1]`

This module should not own:

- state owned by another business module
- final human approval authority
- AI orchestration state unless the design explicitly assigns it
- external side effects that belong behind another reviewed boundary

## Dependencies

Expected dependencies:

- `[UPSTREAM_MODULE_OR_SOURCE]`
- `[DOWNSTREAM_MODULE_OR_CONTRACT]`
- AI runtime contracts where model-mediated behavior is needed
- audit and approval boundary for approval-sensitive behavior

## Events And APIs

Future designs must decide whether this module needs:

- GraphQL operations for app-facing workflows
- REST/OpenAPI endpoints for external integrations or operational APIs
- gRPC/Protobuf contracts for internal module-facing APIs
- event contracts for asynchronous workflow state

No runtime contract artifacts should be created until the project-specific design says they are required.

## Human Approval Impact

This placeholder module must not perform approval-sensitive actions without a reviewed human approval gate and audit record.

Replace `[APPROVAL_ACTION_1]`, `[APPROVAL_ACTION_2]`, and `[APPROVAL_ACTION_3]` with concrete domain actions before implementation.

## Observability

Future implementation designs should define logs, metrics, traces, correlation IDs, audit records, and alerting for important state transitions and failures.

## Security

Future implementation designs should classify sensitive data, authorization rules, prompt-injection risks, retention requirements, and model/provider exposure.

## Tests And Evaluation

Future implementation plans should define unit, integration, contract, architecture, approval-gate, security, observability, and AI evaluation coverage where applicable.

## Open Questions

- What exact capability should replace `[EXAMPLE_CAPABILITY]`?
- Which module owns each input, output, and state transition?
- Which actions require human approval?
- Which contracts must exist before implementation?
