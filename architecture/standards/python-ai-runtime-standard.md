# Python AI Runtime Standard

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This standard applies to future Python code for AI agents, LangChain/LangGraph orchestration, RAG pipelines, model/provider adapters, prompt and agent evaluation harnesses, AI experiments, and Python-side deterministic tools.

It does not authorize creating Python source files, package files, lockfiles, notebooks, or experiment directories during documentation foundation phase.

## Runtime And Packaging Baseline

Before the first Python implementation starts, an ADR or approved implementation design must choose:

- Python version
- package manager
- lockfile strategy
- dependency grouping for runtime, development, tests, and experiments
- container/runtime image baseline
- compatibility expectations for LangChain, LangGraph, model provider SDKs, vector stores, and evaluation tooling

The default recommendation is to use `pyproject.toml` as the packaging and tool configuration entrypoint, a checked-in lockfile, and a `src/` package layout. The ADR or approved implementation design that selects the Python toolchain must either adopt those defaults explicitly or document a different choice.

## Required Practices

- Keep Python AI runtime code separate from Kotlin/Spring backend source.
- Keep business state ownership in backend services and modules.
- Integrate with backend behavior through reviewed service, tool, gRPC/Protobuf, REST/OpenAPI, event, or worker contracts.
- Use LangChain ecosystem components by default and LangGraph for stateful, multi-step, long-running, or human-in-the-loop orchestration.
- Use explicit type hints for public functions, agent state, tool inputs, tool outputs, RAG records, evaluation fixtures, and integration boundaries.
- Use structured models for external inputs and outputs rather than raw dictionaries at boundaries.
- Keep prompts, prompt versions, graph definitions, tool schemas, evaluation fixtures, and RAG configuration reviewable and traceable.
- Keep deterministic validation, authorization, approval enforcement, and state transitions out of prompts.
- Use async code only where the design identifies concurrent IO or orchestration needs.
- Write tests with clear fixtures for tools, model adapters, RAG retrieval, agent decisions, graph transitions, approval gates, and failure modes.
- Record correlation IDs, agent run IDs, graph state IDs, tool call IDs, prompt/template versions, model/provider metadata, retrieval source IDs, and evaluation versions.

## Prohibited Practices

- Do not create Python code before the relevant agent, RAG, tool, or test design exists.
- Do not introduce a Python package manager, lockfile format, or runtime version without an ADR or approved implementation design.
- Do not let Python components write directly to backend-owned persistence.
- Do not call backend internals except through reviewed contracts.
- Do not store secrets in notebooks, prompts, fixtures, code, lockfiles, logs, or evaluation data.
- Do not use notebooks as production source.
- Do not treat LangChain or LangGraph output as source-of-truth business state without validation and provenance.
- Do not bypass human approval gates through graph transitions, retries, tool calls, cached state, or fixtures.

## Review Expectations

Python AI runtime reviews must check package/runtime decisions, dependency boundaries, type coverage, lint/format expectations, tests, evaluations, prompt provenance, LangChain/LangGraph graph behavior, RAG provenance, security, observability, and human approval enforcement.

Use the agent template for agent designs, the tool template for Python-side tools, and the test plan template for evaluation harnesses.

## Related Documents

- `architecture/adr/0001-ai-orchestration-framework.md`
- `architecture/templates/agent-template.md`
- `architecture/templates/tool-template.md`
- `architecture/templates/test-plan-template.md`
- `architecture/checklists/agent-review-checklist.md`
- `architecture/checklists/ai-generated-code-review-checklist.md`
