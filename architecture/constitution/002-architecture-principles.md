# Architecture Principles

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Starting Shape

Agentic AI Template starts as a modular monolith.

The system must be designed so selected modules can later be extracted into microservices if needed. It must not start as a distributed system, and it must not create a microservice per AI agent.

## Boundary Model

- Business modules and services own business capabilities.
- Workers execute asynchronous jobs.
- Agents perform reasoning and orchestration.
- Tools perform deterministic actions.
- LLMs reason, summarize, classify, extract, and draft.
- Humans approve legally or financially binding actions.

## Dependency Direction

Future modules must depend on stable contracts rather than each other's internals. A module may expose an internal API, events, or documented service interface, but it must not share owned persistence tables or hidden implementation details as an integration mechanism.

React Native app-facing APIs should be GraphQL wherever suitable. REST/OpenAPI remains the direction for external integration APIs, simple resource endpoints, webhooks, operational endpoints, and file-oriented endpoints. Internal module-facing APIs between business modules should be gRPC APIs described with Protobuf contracts. During the modular-monolith phase, an implementation may use in-process adapters where appropriate, but the reviewed cross-module contract direction is gRPC/Protobuf unless an ADR says otherwise.

## Deterministic Versus Reasoning Boundary

Use deterministic code for rules, calculations, validation, state transitions, authorization, idempotency, and approval enforcement.

Use LLMs for tasks that benefit from language understanding or reasoning, such as summarization, classification, extraction, drafting, comparison, and orchestration support. LLM output must not become source-of-truth business state without validation and provenance.

Runtime choice does not define ownership. Python is preferred for future AI-agent, RAG, evaluation, and experimentation work wherever practical, but Python components must still respect service boundaries, tool contracts, human approval gates, audit requirements, and modular monolith ownership.

## Future Extraction Criteria

A module may be considered for microservice extraction only when an ADR shows:

- clear ownership and API boundaries
- independent scaling or deployment pressure
- mature observability and operational ownership
- contract tests and event, GraphQL API, REST API, or gRPC API compatibility strategy
- human approval behavior remains enforceable and auditable

## Prohibited Architecture Moves

- Do not distribute the system to make agent boundaries look like service boundaries.
- Do not let agents directly mutate core business state unless a reviewed service boundary explicitly permits it.
- Do not share databases as an integration substitute.
- Do not introduce new runtime platforms or architectural patterns without checking ADR requirements.
