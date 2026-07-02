# Service Module Design Standard

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This standard defines the required content for future service and module design documents.

## Required Sections

Every service/module design must include:

- status, owner, and review history
- problem statement and scope
- non-goals
- owning business module
- dependencies and dependency direction
- public module API
- internal services and responsibilities
- state model and state changes
- persistence ownership
- events emitted and consumed
- APIs exposed or consumed, including whether each API is app-facing GraphQL, external REST/OpenAPI, or internal gRPC/Protobuf
- workers, agents, and tools involved
- human approval impact
- observability and audit requirements
- security and privacy considerations
- tests and evaluation approach
- extraction notes
- open questions

## Required Practices

- State the owner of every state change.
- State inbound and outbound dependencies and the allowed direction of each dependency.
- Identify approval-sensitive behavior using the exact human approval policy language.
- List downstream modules and contracts affected by the design.
- Use GraphQL for React Native app-facing APIs wherever suitable, REST/OpenAPI for external integration APIs, and gRPC/Protobuf for internal module-facing API contracts unless an ADR says otherwise.
- Define failure behavior before implementation.
- Link required ADRs before implementation.

## Prohibited Practices

- Do not approve a module design that lacks dependency direction, state-transition ownership, persistence ownership, events, API protocol choice, or approval behavior.
- Do not describe an agent as owning a business capability.
- Do not defer all test planning until implementation.

## Review Expectations

Use the service/module review checklist. Reviewers must confirm that the design is specific enough for a future implementation agent to work without inventing architecture.

## Related Documents

- `architecture/templates/service-module-template.md`
- `architecture/checklists/service-module-review-checklist.md`
- `architecture/playbooks/design-service-module.md`
