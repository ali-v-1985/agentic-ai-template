# React Native Frontend Standard

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This standard applies to the future React Native app, mobile app architecture, frontend state, navigation, app-facing GraphQL use, frontend tests, and mobile observability.

It does not authorize creating frontend source files, package files, lockfiles, native project files, or app directories during documentation foundation phase.

## Runtime And Packaging Baseline

Before the first React Native implementation starts, an ADR or approved implementation design must choose:

- React Native version and runtime/toolchain
- React and TypeScript versions
- package manager and lockfile strategy
- navigation library
- GraphQL client and code generation strategy
- mobile test tooling
- minimum supported iOS and Android versions
- app build and signing approach

## Required Practices

- Use React Native for the future user-facing app.
- Use TypeScript for frontend application code unless an ADR says otherwise.
- Use GraphQL for app-facing APIs wherever suitable.
- Keep legally or financially binding behavior enforced by backend approval gates, not by client-only state.
- Keep app state, server state, cached data, and local drafts clearly separated.
- Treat all mobile input as untrusted and validate again in backend services.
- Use generated types for GraphQL operations when a GraphQL workflow is selected.
- Keep GraphQL operations named, reviewable, and tied to user workflows.
- Avoid storing secrets, approval credentials, or sensitive documents in insecure local storage.
- Add tests for navigation, critical screens, GraphQL operation behavior, validation, error states, approval flows, and offline/cache behavior where relevant.
- Capture app telemetry, GraphQL operation names, correlation IDs, approval flow events, and user-visible failures.

## Prohibited Practices

- Do not create frontend code before a frontend/app design exists.
- Do not use REST from the React Native app by default when GraphQL is suitable.
- Do not let the app call internal gRPC/Protobuf module APIs directly.
- Do not encode human approval as client-only state.
- Do not let GraphQL client cache state substitute for backend source-of-truth state.
- Do not store secrets, tokens, PII, domain documents, financial documents, regulated data, or other sensitive documents without a reviewed storage and retention design.

## Review Expectations

React Native reviews must check app architecture, GraphQL use, type safety, navigation, state boundaries, accessibility, mobile security, offline/cache behavior, approval gates, observability, and tests.

Use the API contract template for app-facing GraphQL contract design and the AI-generated code checklist for generated frontend code.

## Related Documents

- `architecture/adr/0002-frontend-and-app-api-strategy.md`
- `architecture/templates/api-contract-template.md`
- `architecture/checklists/api-review-checklist.md`
- `architecture/checklists/security-review-checklist.md`
- `architecture/checklists/ai-generated-code-review-checklist.md`
