# API Contract: Endpoint Or Resource

Status: Draft | Reviewed | Approved | Superseded
Owner: [module or team]
Last reviewed: [YYYY-MM-DD]

## Summary

[Describe the API purpose.]

## Scope

[What this API covers.]

## Non-Goals

- [What this API must not do.]

## Audience And Protocol

- Audience: `[react-native-app-facing|external-integration|operational|internal-module-facing]`
- Protocol: `[GraphQL|REST/OpenAPI|gRPC/Protobuf]`

React Native app-facing APIs should use GraphQL wherever suitable. External integration, webhook, operational, simple resource, and file-oriented APIs should use REST/OpenAPI where GraphQL is not a better fit. Internal module-facing APIs between business modules should use gRPC/Protobuf unless an ADR says otherwise.

## Contract Location

[Path to future GraphQL schema/operation document, OpenAPI file, or Protobuf file when contracts are approved.]

## Operation, Endpoint, Or RPC

- GraphQL operation: `[query|mutation|subscription Name]`
- REST method/path: `[GET|POST|PUT|PATCH|DELETE path]`
- gRPC service/method: `[package.Service/Method]`

## GraphQL Schema And Resolver Notes

[For GraphQL APIs, describe schema fields, resolver ownership, backend service calls, authorization, query depth/complexity limits, pagination, caching, and generated type expectations.]

## Authentication And Authorization

[Describe authentication, roles, permissions, and failure behavior.]

## Request

[Describe GraphQL variables, parameters, message fields, body, validation, idempotency key, and examples.]

## Response

[Describe GraphQL payload and errors, status codes or gRPC status codes, response shape, metadata, pagination or streaming/page-token behavior, and examples.]

## Error Model

[Describe validation, auth, conflict, approval, rate-limit, external dependency, GraphQL errors, REST error responses, and gRPC status/error details.]

## Human Approval Impact

[Describe approval-sensitive behavior, required approval state, audit record, and fail-closed behavior.]

## Observability

[Describe logs, metrics, traces, correlation IDs, and audit events.]

## Security And Privacy

[Describe PII, secrets, authorization, abuse cases, retention, and redaction.]

## Tests

[Describe GraphQL schema/operation, OpenAPI or Protobuf contract, resolver/controller/RPC handler, validation, auth, approval, idempotency, pagination or streaming, and error tests.]

## Risks

- [Risk and mitigation]

## Open Questions

- [Question]

## Review Checklist

Use `architecture/checklists/api-review-checklist.md`.
