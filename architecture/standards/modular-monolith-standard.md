# Modular Monolith Standard

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This standard defines how future business modules should be designed inside the initial modular monolith.

## Required Practices

- Assign each business capability to one owning module.
- Define module APIs before implementation.
- Keep persistence ownership inside the owning module.
- Communicate across modules through documented APIs, events, or application services.
- Use GraphQL for React Native app-facing APIs wherever suitable.
- Use gRPC/Protobuf for internal module-facing API contracts between business modules unless an ADR chooses otherwise.
- Use REST/OpenAPI for external integration APIs, webhooks, operational endpoints, simple resource endpoints, and file-oriented endpoints.
- Keep dependencies acyclic unless an ADR explicitly accepts the tradeoff.
- Publish events for meaningful cross-module facts, not for private implementation steps.
- Capture extraction notes for modules that may later become services.
- Keep human approval gates in the owning business workflow, with audit events visible to Audit & Approval.

## Prohibited Practices

- Do not create a microservice per AI agent.
- Do not split modules by technical layer alone.
- Do not let modules query each other's tables directly.
- Do not use events to bypass validation or authorization.
- Do not let GraphQL resolvers become hidden module owners or business logic owners.
- Do not introduce internal REST APIs between modules when a gRPC/Protobuf contract is the intended boundary.
- Do not extract a module into a service without an ADR.

## Review Expectations

Module reviews must check responsibility, dependencies, APIs, persistence ownership, event boundaries, approval gates, security, observability, tests, and extraction readiness.

Use the service/module template and service/module review checklist.

## Related Documents

- `architecture/templates/service-module-template.md`
- `architecture/checklists/service-module-review-checklist.md`
- `architecture/playbooks/design-service-module.md`
