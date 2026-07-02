# API Contract Standard

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This standard applies to future React Native app-facing GraphQL contracts, external REST/OpenAPI contracts, and internal gRPC/Protobuf contracts. It does not authorize creating GraphQL, OpenAPI, or Protobuf files during documentation foundation phase.

## Required Practices

- Design API contracts before implementing endpoints or RPC methods.
- Use GraphQL for React Native app-facing APIs wherever suitable.
- Use REST/OpenAPI for external integration APIs, webhooks, operational endpoints, simple resource endpoints, and file-oriented endpoints.
- Use gRPC/Protobuf for internal module-facing APIs between business modules unless an ADR chooses otherwise.
- Define API purpose, owner, protocol, authentication, authorization, request model, response model, error model, validation, examples, and idempotency behavior.
- Use consistent operation names and schema fields for GraphQL, resource-oriented names for REST APIs, and service/method names for gRPC APIs.
- Define GraphQL query, mutation, subscription, resolver, authorization, query complexity, depth, pagination, and error behavior where GraphQL is used.
- Use pagination for REST list endpoints and explicit streaming or page-token semantics for gRPC responses that can grow.
- Use structured validation errors.
- Include correlation IDs for traceability.
- Mark approval-sensitive endpoints explicitly and require recorded human approval before execution.
- Keep generated drafts separate from approved actions.

## Prohibited Practices

- Do not implement APIs before the relevant contract or documented exception exists.
- Do not use REST from the React Native app by default when GraphQL is suitable.
- Do not let GraphQL resolvers own business logic, approval decisions, or persistence.
- Do not expose internal module-facing APIs as REST by default.
- Do not expose external APIs as gRPC by default.
- Do not return LLM output as authoritative state without validation metadata.
- Do not expose approval-sensitive actions as unaudited simple POST endpoints.
- Do not leak internal exception details, prompts, secrets, or unnecessary PII.

## Review Expectations

API reviews must check protocol choice, GraphQL schema or OpenAPI or Protobuf coverage, validation, error shape, authentication, authorization, pagination or streaming semantics, query complexity, idempotency, examples, approval-sensitive behavior, and audit records.

Use the API contract template and API review checklist.

## Related Documents

- `architecture/templates/api-contract-template.md`
- `architecture/checklists/api-review-checklist.md`
- `architecture/playbooks/design-api-contract.md`
