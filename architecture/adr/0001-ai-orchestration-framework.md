# ADR 0001: AI Orchestration Framework

Status: Accepted
Owner: Template maintainers
Last reviewed: 2026-07-02

## Context

Agentic AI Template prefers Python for AI-agent implementation, RAG pipelines, model/provider adapters, prompt and agent evaluation harnesses, and AI experiments wherever practical.

Future agents will need a Python framework for model integration, tools, RAG, evaluation, stateful orchestration, and human-in-the-loop workflows. The project also needs a choice that keeps AI orchestration separate from core Kotlin/Spring business ownership.

Checked on 2026-07-01:

- LangChain documentation positions LangChain as a framework for building agents and applications powered by LLMs. Source: https://docs.langchain.com/oss/python/langchain/overview
- LangGraph documentation positions LangGraph as the orchestration framework for long-running, stateful agents. Source: https://docs.langchain.com/oss/python/langgraph/overview

## Scope

This decision selects the baseline Python AI orchestration framework family for future agent, RAG, tool-calling, and evaluation designs.

## Non-Goals

- This does not pin package versions.
- This does not choose a Python version or package manager.
- This does not choose a model provider.
- This does not require implementing agents during documentation foundation phase.
- This does not let Python AI components own business persistence or bypass Kotlin/Spring service boundaries.

## Decision

Use the LangChain ecosystem as the baseline Python AI framework family.

Use LangChain for common agent framework capabilities, model/provider integrations, tool integration, prompt composition, RAG building blocks, and evaluation harness integration where appropriate.

Use LangGraph as the default orchestration runtime for stateful, multi-step, long-running, or human-in-the-loop agent workflows.

Future designs must state whether they use plain LangChain abstractions, LangGraph orchestration, or both. A design that chooses another orchestration framework must explain why and check whether a new ADR is required.

## Alternatives Considered

- Plain LangChain only: accepted for simple agents and integration tasks, but not sufficient as the default for stateful, long-running, human-in-the-loop workflows.
- LangGraph only: rejected as the whole decision because the broader LangChain ecosystem still provides useful integrations and common agent/RAG building blocks.
- Custom orchestration: rejected as a default because it would create avoidable framework work before the project has agent implementation experience.
- Other Python agent frameworks: deferred. They can be considered later through a new ADR if LangChain/LangGraph becomes a poor fit.

## Consequences

### Positive

- Aligns with the Python-first AI development direction.
- Provides a clear default for agent orchestration decisions.
- Keeps stateful orchestration and human-in-the-loop flow design explicit.
- Preserves the ability to use LangChain integrations without forcing every agent into a graph.

### Negative

- Introduces a framework family that future implementation must learn and test.
- Creates an integration boundary between Python AI components and Kotlin/Spring backend services.
- May require additional observability and evaluation conventions around LangChain/LangGraph run metadata.

### Risks

- Risk: framework APIs or best practices change before implementation.
  Mitigation: pin exact versions in future implementation design and revisit this ADR if the framework direction changes materially.
- Risk: agents become framework-shaped rather than domain-shaped.
  Mitigation: service/module ownership, approval gates, and tool contracts remain authoritative.

## Affected Areas

- Modules: AI Orchestration / AI Platform, plus any module that calls future agents.
- Agents/workers/tools: all future Python agents, RAG flows, model adapters, tool-calling flows, and evaluation harnesses.
- APIs/events/contracts: Python/Kotlin integration contracts, app-facing GraphQL APIs, internal gRPC/Protobuf APIs, external REST/OpenAPI APIs, and relevant events.
- Data/persistence: future agent memory, RAG indexes, evaluation fixtures, and audit records.
- Infrastructure: future Python runtime, dependency management, deployment, observability, and evaluation tooling.

## Human Approval Impact

This decision does not change the human approval policy. LangChain and LangGraph workflows must still enforce human approval gates before legally or financially binding actions and must preserve auditable approval records.

## Observability

Future designs must capture agent run IDs, orchestration state, model/provider metadata, prompt/template versions, tool calls, retrieval source IDs, approval decisions, correlation IDs, and audit records.

## Security And Privacy

Future designs must address prompt injection, tool abuse, data minimization, secret handling, PII handling, model/provider data exposure, RAG source provenance, and retention before implementation.

## Verification

Future implementation plans must verify:

- selected LangChain and LangGraph versions
- Python package manager and lockfile strategy
- integration contract with Kotlin/Spring services
- approval-gate behavior
- observability and audit behavior
- agent evaluation fixtures
- RAG provenance and citation behavior where applicable

## Supersession

No ADRs are superseded.

## Open Questions

- Which Python version and package manager should be used?
- Which model provider SDKs should be approved?
- Should LangSmith or another observability/evaluation tool be adopted, self-hosted, or avoided?

## Review History

- 2026-07-01: Accepted as the baseline framework direction after user preference for LangChain and review of official LangChain/LangGraph positioning.
