# Agent Design Standard

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This standard applies to future AI agents and agent-mediated workflows.

Checked on 2026-07-01: Spring AI is not pinned yet; Spring AI 2.0.x is the evidence-backed candidate for Spring Boot 4.1.x unless an ADR chooses otherwise. Source: https://docs.spring.io/spring-ai/reference/getting-started.html

Python is the preferred implementation language for agents, RAG pipelines, model/provider adapters, prompt and agent evaluation harnesses, and AI experiments wherever practical. Spring AI remains a JVM/backend integration candidate, not the default runtime for every AI workflow.

ADR `architecture/adr/0001-ai-orchestration-framework.md` selects the LangChain ecosystem. Use LangChain for common agent, model, tool, prompt, RAG, and evaluation building blocks. Use LangGraph as the default orchestration runtime for stateful, multi-step, long-running, or human-in-the-loop agent workflows.

## Required Practices

- Define one clear agent goal.
- Define inputs, outputs, allowed tools, memory/RAG access, and owning module.
- Default implementation planning to Python for agent, RAG, model-adapter, and evaluation code unless the design explains why another runtime is better.
- Default framework planning to LangChain ecosystem components.
- Use LangGraph for stateful, multi-step, long-running, or human-in-the-loop orchestration unless the design explains why plain LangChain or another framework is better.
- Define how Python components integrate with Kotlin/Spring services through reviewed service, tool, API, event, or worker contracts.
- Capture prompt boundaries and model configuration.
- State which decisions are recommendations, drafts, classifications, or deterministic actions.
- Use deterministic services and tools for state changes and validation.
- Define evaluation fixtures before implementation.
- Define hallucination controls, fallback behavior, and uncertainty reporting.
- Include a human approval and audit section for any workflow that can influence legally or financially binding actions.

## Prohibited Practices

- Do not implement an agent before an agent design document exists.
- Do not choose Kotlin/Spring AI for agent or RAG implementation merely because the backend is Kotlin; justify the boundary.
- Do not introduce another Python agent orchestration framework without checking whether ADR 0001 must be superseded.
- Do not hand-roll orchestration that LangGraph should own without documenting why.
- Do not let Python components bypass service APIs, tool contracts, approval gates, authorization, observability, or audit.
- Do not let an agent own business persistence.
- Do not let an agent bypass tool contracts, service APIs, or approval gates.
- Do not store memory without provenance, retention, and privacy rules.
- Do not treat model output as fact without validation.

## Review Expectations

Agent reviews must check scope, Python-first runtime planning, LangChain/LangGraph framework fit, integration boundaries, prompt boundaries, tool use, model configuration, memory/RAG, evaluations, approval gates, audit records, failure modes, and security risks.

Use the agent template and agent review checklist.

## Related Documents

- `architecture/templates/agent-template.md`
- `architecture/standards/python-ai-runtime-standard.md`
- `architecture/checklists/agent-review-checklist.md`
- `architecture/playbooks/design-agent.md`
