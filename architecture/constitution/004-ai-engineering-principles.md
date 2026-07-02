# AI Engineering Principles

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Role Of AI

AI is used for reasoning, orchestration support, extraction, classification, summarization, drafting, ranking support, and engineering assistance. AI must not replace deterministic business rules, approval gates, authorization, audit, or validation.

## Implementation Language Preference

Python is preferred for future AI-agent implementation, RAG pipelines, model/provider adapters, prompt and agent evaluation harnesses, and AI experiments wherever practical.

Kotlin and Spring Boot remain the core backend direction. Python AI components must cross into backend behavior through reviewed service, tool, API, event, or worker contracts and must preserve deterministic validation, approval gates, security, observability, and audit.

## Orchestration Framework

Use the LangChain ecosystem as the baseline Python AI framework family. Use LangChain for common agent, model, tool, prompt, RAG, and evaluation building blocks. Use LangGraph as the default orchestration runtime for stateful, multi-step, long-running, or human-in-the-loop agent workflows.

Future designs must state whether they use plain LangChain abstractions, LangGraph orchestration, or both. Framework use must not obscure domain ownership, deterministic validation, tool contracts, approval gates, observability, or audit.

## LLM Output Is Not Source Of Truth

LLM output must be treated as untrusted until validated. Future designs must identify:

- input provenance
- prompt and model configuration
- deterministic validation rules
- confidence or uncertainty handling
- fallback behavior
- human review requirements
- audit records

## Prompt Boundaries

Prompts may guide reasoning and output format. Prompts must not hide core business rules, approval enforcement, authorization rules, pricing formulas, retry semantics, or state transitions that should live in deterministic code.

## Tool Calling

Tools perform deterministic actions. Agents may request tool use only through reviewed contracts that define inputs, outputs, validation, side effects, errors, authorization, human approval sensitivity, and audit requirements.

## RAG And Memory

Retrieval augmented generation and memory must preserve provenance. Future RAG designs must describe source ownership, indexing rules, freshness, deletion or correction behavior, citation requirements, and evaluation fixtures.

Future RAG implementations should default to Python unless a design explains why Kotlin/Spring integration is the better boundary for the specific slice.

## Evaluation

Every future agent, prompt, RAG flow, or model-mediated workflow must include an evaluation plan. Evaluation should cover expected behavior, refusal behavior, hallucination controls, approval-gate behavior, and regression fixtures for high-risk examples.

## Human Approval And Audit

Any AI workflow that can affect legally or financially binding behavior must include an explicit human approval gate and audit trail before action. This applies even when the AI output is only a draft, recommendation, ranking, or tool call request.

## Generated Engineering Output

AI-generated architecture, code, tests, prompts, and documentation must be specific, reviewable, traceable, and consistent with the required reading order. Generated output must state uncertainty rather than filling gaps with plausible assumptions.
