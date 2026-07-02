# Service Module Review Checklist

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

Use this checklist for service and business module designs. Answer each item yes, no, or not applicable.

## Responsibility

- [ ] Does the module have one clear owning business capability?
- [ ] Are scope and non-goals explicit?
- [ ] Are services, policies, validators, repositories, workers, agents, and tools assigned to the correct boundary?
- [ ] Does the module avoid owning responsibilities that belong to another module?

## Dependencies

- [ ] Are inbound and outbound dependencies listed?
- [ ] Are dependency directions compatible with the modular monolith?
- [ ] Are cross-module calls made through documented APIs, events, or service interfaces?
- [ ] Do React Native app-facing APIs use GraphQL wherever suitable?
- [ ] Do internal module-facing API contracts use gRPC/Protobuf unless an ADR documents an exception?
- [ ] Do external integration, webhook, operational, simple resource, and file-oriented APIs use REST/OpenAPI where GraphQL is not a better fit?
- [ ] Does the design avoid direct access to another module's persistence?

## Persistence, APIs, And Events

- [ ] Is persistence ownership clear?
- [ ] Are state transitions named and owned by deterministic services?
- [ ] Are exposed APIs identified?
- [ ] Is each API marked as app-facing GraphQL, external REST/OpenAPI, or internal gRPC/Protobuf?
- [ ] Are emitted and consumed events identified?
- [ ] Are contract needs and compatibility concerns documented?

## Human Approval And Audit

- [ ] Does the module identify legally or financially binding actions?
- [ ] Are approval gates defined before `[APPROVAL_ACTION_1]`, `[APPROVAL_ACTION_2]`, `[APPROVAL_ACTION_3]`, sending legally or financially sensitive external communication, or other project-specific approval-sensitive actions?
- [ ] Are approval audit records defined?
- [ ] Does missing or invalid approval block the action?

## Tests And Extraction

- [ ] Are unit, integration, contract, architecture, and approval-gate tests planned where relevant?
- [ ] Are observability and security requirements testable?
- [ ] Are future microservice extraction notes captured without committing to extraction?
- [ ] Is implementation blocked until required designs and ADRs are reviewed?
