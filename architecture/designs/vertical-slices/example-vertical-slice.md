# Vertical Slice: [EXAMPLE_VERTICAL_SLICE]

Status: Draft
Owner: Template maintainers
Last reviewed: 2026-07-02

## Template Note

This is a placeholder vertical-slice design. Replace it with a project-specific design package before implementation begins.

Use `architecture/templates/design-document-template.md`, relevant standards, relevant playbooks, and the closest review checklists.

## Problem

`[Describe the capability, workflow, user need, or engineering objective.]`

## Scope

In scope:

- `[IN_SCOPE_BEHAVIOR_1]`
- `[IN_SCOPE_BEHAVIOR_2]`
- `[IN_SCOPE_BEHAVIOR_3]`

Out of scope:

- application implementation before approval
- runtime contracts not requested by the design
- infrastructure not required by the slice
- approval-sensitive behavior without a human approval gate

## Owning Boundaries

Possible owning boundaries:

- `[SERVICE_MODULE]`
- `[WORKER]`
- `[AGENT]`
- `[TOOL]`
- `[API_OR_EVENT_CONTRACT]`

Replace these placeholders with concrete project boundaries.

## Workflow

1. `[PRIMARY_USER]` initiates `[EXAMPLE_WORKFLOW_1]`.
2. A deterministic service validates inputs and ownership.
3. A worker coordinates asynchronous work if needed.
4. An agent may draft, classify, extract, summarize, or compare only through reviewed contracts.
5. A human approval gate blocks `[APPROVAL_ACTION_1]` and other approval-sensitive actions.
6. Audit records connect API requests, events, workers, agents, tools, validation results, and approvals.

## Contracts

Define required contracts before implementation:

- GraphQL app-facing operations: `[required | not required | TBD]`
- REST/OpenAPI external or operational APIs: `[required | not required | TBD]`
- gRPC/Protobuf internal APIs: `[required | not required | TBD]`
- Event contracts: `[required | not required | TBD]`
- Agent/tool/worker contracts: `[required | not required | TBD]`

## Human Approval Impact

This placeholder slice must not execute approval-sensitive actions without recorded human approval.

Replace `[APPROVAL_ACTION_1]`, `[APPROVAL_ACTION_2]`, and `[APPROVAL_ACTION_3]` with concrete domain actions before implementation.

## Observability

Define correlation IDs, logs, metrics, traces, audit linkage, agent run IDs, tool call IDs, and workflow state visibility before implementation.

## Security

Classify sensitive data, authorization requirements, prompt-injection risk, external source trust, model/provider exposure, and retention expectations.

## Tests And Evaluation

Create or update a test plan before implementation. Include deterministic behavior tests, approval-gate tests, contract tests, security checks, observability checks, and AI evaluation fixtures where applicable.

## Open Questions

- What real vertical slice should replace `[EXAMPLE_VERTICAL_SLICE]`?
- Which project-specific modules, agents, workers, tools, APIs, and events are in scope?
- Which approval-sensitive actions are possible?
- Which contracts are required before implementation?
