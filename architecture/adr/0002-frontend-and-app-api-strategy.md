# ADR 0002: Frontend And App API Strategy

Status: Accepted
Owner: Template maintainers
Last reviewed: 2026-07-02

## Context

Agentic AI Template assumes many future projects will need a user-facing frontend for review, coordination, document, communication, approval, and workflow status use cases.

The project already distinguishes internal module-facing APIs from external APIs. Internal module-facing APIs use gRPC/Protobuf. This decision adds a client-facing frontend direction and clarifies that APIs consumed by the app should use GraphQL wherever suitable.

## Scope

This decision selects the future frontend application direction and the API protocol policy for APIs consumed by that app.

## Non-Goals

- This does not implement a frontend.
- This does not create GraphQL schemas, OpenAPI files, Protobuf files, or application source code.
- This does not pin React Native, React, TypeScript, GraphQL, Apollo, Relay, or other client/runtime versions.
- This does not replace internal gRPC/Protobuf module-facing contracts.
- This does not allow frontend code or GraphQL resolvers to bypass backend service ownership or human approval gates.

## Decision

Build the future user-facing app as a React Native application.

Use GraphQL for APIs consumed by the React Native app wherever suitable. GraphQL is preferred for app workflows that need composed views across multiple modules, client-shaped selection sets, nested data, or reduced over-fetching and under-fetching.

Use REST/OpenAPI for external integration APIs, webhook-style APIs, operational APIs, simple resource endpoints, file or binary transfer, health/readiness endpoints, and cases where GraphQL adds complexity without meaningful client benefit.

Use gRPC/Protobuf for internal module-facing APIs between business modules unless another ADR chooses otherwise.

## Alternatives Considered

- Web-only React frontend: deferred because a mobile app is a strong default for review, approval, communication, and workflow status use cases.
- Native iOS and Android apps: rejected as the default because React Native should provide faster cross-platform iteration for a learning/showcase project.
- REST-only app API: rejected because the app will likely need composed views across modules.
- GraphQL for all external APIs: rejected because REST/OpenAPI remains simpler for integrations, webhooks, operational endpoints, and file-oriented APIs.

## Consequences

### Positive

- Gives the project a clear future mobile frontend direction.
- Lets app screens request client-shaped data without creating one REST endpoint per screen.
- Preserves REST/OpenAPI for simpler external integration surfaces.
- Preserves gRPC/Protobuf for internal module-facing APIs.

### Negative

- Adds GraphQL schema, resolver, authorization, caching, and testing concerns.
- Requires care to avoid GraphQL resolvers becoming hidden business-logic owners.
- Requires frontend standards before implementation.

### Risks

- Risk: GraphQL resolvers become a boundary bypass.
  Mitigation: resolvers must call reviewed services and must not own business state, approval decisions, or persistence.
- Risk: mobile app workflows expose approval-sensitive actions too easily.
  Mitigation: GraphQL mutations that can affect legally or financially binding behavior must require backend-enforced human approval gates and audit records.

## Affected Areas

- Modules: future frontend app, API gateway/API platform, and modules exposed to app workflows.
- Agents/workers/tools: app-triggered agent workflows, worker jobs, and tool calls must preserve approval/audit boundaries.
- APIs/events/contracts: future GraphQL schema contracts, REST/OpenAPI contracts, internal gRPC/Protobuf contracts, and relevant events.
- Data/persistence: no direct frontend persistence ownership of backend business state.
- Infrastructure: future mobile build tooling, GraphQL runtime, API hosting, authentication, and observability.

## Human Approval Impact

This decision does not change the human approval policy. React Native screens and GraphQL mutations must never bypass backend approval gates before project-specific legally, financially, safety, privacy, or compliance-sensitive actions.

## Observability

Future designs must define app telemetry, GraphQL operation names, resolver traces, correlation IDs, user/session identifiers, approval audit linkage, and backend service call traces.

## Security And Privacy

Future designs must address authentication, authorization, field-level access, query depth/complexity limits, PII exposure, document access, secure local storage, mobile secrets handling, and GraphQL introspection policy by environment.

## Verification

Future implementation plans must verify:

- React Native version and toolchain choice
- TypeScript and package manager strategy
- GraphQL runtime/server/client choices
- GraphQL schema ownership and code generation policy
- resolver authorization and approval-gate enforcement
- app-facing contract tests
- frontend tests and mobile manual checks
- observability and audit linkage

## Supersession

No ADRs are superseded.

## Open Questions

- Which React Native runtime/toolchain should be used?
- Which GraphQL server and client libraries should be used?
- Should app contracts use schema-first GraphQL SDL, generated types, or another workflow?
- What is the minimum supported iOS and Android version for the future app?

## Review History

- 2026-07-01: Accepted after user direction to build a React Native app and prefer GraphQL for app-used APIs wherever suitable.
