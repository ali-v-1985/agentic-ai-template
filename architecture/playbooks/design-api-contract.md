# Playbook: Design An API Contract

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## When To Use

Use this playbook before implementing a React Native app-facing GraphQL API, an external REST/OpenAPI API, or an internal gRPC/Protobuf API.

## Scope

This playbook covers API purpose, audience, protocol choice, ownership, request/response shape, GraphQL schema and resolver design, validation, error model, authentication, authorization, idempotency, pagination or streaming semantics, approval behavior, observability, security, and contract review.

## Non-Goals

- It does not implement endpoints.
- It does not create GraphQL, OpenAPI, or Protobuf files before contracts are approved.
- It does not approve bypassing module boundaries.
- It does not permit approval-sensitive actions without recorded human approval.
- It does not approve internal REST APIs or external gRPC APIs without an ADR-backed exception.
- It does not approve REST app APIs when GraphQL is suitable without a documented exception.

## Inputs

- Owning module design.
- API contract template.
- API review checklist.
- Security and approval requirements.

## Process

1. Define endpoint purpose and owner.
2. Confirm whether the API is React Native app-facing, external integration/operational, or internal module-facing.
3. Use GraphQL for React Native app-facing APIs wherever suitable, REST/OpenAPI for external integration or operational APIs, and gRPC/Protobuf for internal module-facing APIs unless an ADR says otherwise.
4. Confirm the API belongs in the current module boundary.
5. Draft GraphQL operation or REST method/path or gRPC service/method, request, response, validation, errors, auth, idempotency, examples, and pagination or streaming semantics.
6. For GraphQL, define schema ownership, resolver ownership, backend service calls, query complexity/depth limits, field-level authorization, caching, and generated types.
7. Identify approval-sensitive behavior and required audit records.
8. Define observability and correlation ID behavior.
9. Review security and privacy exposure.
10. Review with consumers.
11. Review with the API checklist.
12. Create GraphQL, OpenAPI, or Protobuf and implementation tasks only after contract review.

## Outputs

- Reviewed API contract design.
- GraphQL, OpenAPI, or Protobuf follow-up task when contracts are approved.
- Contract, validation, auth, approval, and error test plan.

## Review Checkpoints

- Endpoint purpose is clear.
- Audience and protocol are correct: React Native app-facing GraphQL where suitable, external REST/OpenAPI, internal gRPC/Protobuf.
- Request and response shapes are stable.
- GraphQL resolvers call backend services and do not own business logic.
- Error model is structured.
- Approval-sensitive actions cannot execute without approval.
- Examples are realistic and privacy-safe.

## Verification

- Confirm no endpoint leaks prompts, secrets, PII, or internal stack details.
- Confirm idempotency is defined for commands.
- Confirm implementation tasks cite the contract.
