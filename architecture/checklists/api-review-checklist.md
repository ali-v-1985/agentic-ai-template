# API Review Checklist

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

Use this checklist for React Native app-facing GraphQL, external REST/OpenAPI, and internal gRPC/Protobuf API contract reviews. Answer each item yes, no, or not applicable.

## Contract Coverage

- [ ] Is the API audience React Native app-facing, external integration/operational, or internal module-facing?
- [ ] Does a React Native app-facing API use GraphQL wherever suitable?
- [ ] If a React Native app-facing API uses REST, is the exception documented?
- [ ] Does an external integration, webhook, operational, simple resource, or file-oriented API use REST/OpenAPI where GraphQL is not a better fit?
- [ ] Does an internal module-facing API use gRPC/Protobuf unless an ADR documents an exception?
- [ ] Are GraphQL operation or REST method/path or gRPC service/method, owner, request, response, status codes or GraphQL errors, and examples defined?
- [ ] Are validation rules explicit?
- [ ] Is the error model structured and consistent?
- [ ] Is pagination, page-token, or streaming behavior defined for responses that can grow?
- [ ] For GraphQL, are schema ownership, resolver ownership, field authorization, query depth/complexity limits, caching, and generated type expectations defined?

## Authentication, Authorization, And Idempotency

- [ ] Is authentication required where appropriate?
- [ ] Are authorization rules defined?
- [ ] Is idempotency defined for command endpoints?
- [ ] Are rate limit or abuse cases considered where relevant?

## Human Approval And Audit

- [ ] Can the endpoint perform `[APPROVAL_ACTION_1]`, `[APPROVAL_ACTION_2]`, `[APPROVAL_ACTION_3]`, send legally or financially sensitive external communication, or perform another project-specific approval-sensitive action?
- [ ] If yes, is recorded human approval required before execution?
- [ ] Does the endpoint fail closed when approval is missing, denied, expired, or ambiguous?
- [ ] Are audit records and correlation IDs defined?

## Security, Observability, And Tests

- [ ] Does the API avoid leaking prompts, secrets, raw PII, and internal exception details?
- [ ] Are logs, metrics, traces, and correlation IDs defined?
- [ ] Are GraphQL schema/operation, OpenAPI or Protobuf contract, validation, authorization, approval, idempotency, pagination or streaming, and error tests planned?
- [ ] Are generated drafts separated from approved actions?
