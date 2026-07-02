# Playbook: Design An Agent

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## When To Use

Use this playbook before implementing any AI agent or agent-mediated workflow.

## Scope

This playbook covers designing an agent's goal, boundaries, Python-first runtime plan, LangChain/LangGraph orchestration plan, prompts, model assumptions, tools, memory/RAG, human approval impact, audit, observability, security, evaluation, and failure modes.

## Non-Goals

- It does not implement the agent.
- It does not approve model/provider choices that require an ADR.
- It does not approve a non-Python agent or RAG runtime without documented justification.
- It does not approve replacing the LangChain ecosystem without checking whether ADR 0001 must be superseded.
- It does not replace tool, service/module, worker, API, or event designs.
- It does not allow agents to own business state or final approval authority.

## Inputs

- Agent goal.
- Owning module or orchestration boundary.
- Python runtime, package, framework, and deployment constraints if known.
- LangChain and LangGraph constraints if known.
- Relevant service/module design.
- `architecture/templates/agent-template.md`.
- `architecture/checklists/agent-review-checklist.md`.
- Tool, RAG, memory, and model constraints.

## Process

1. Define the agent's single goal and non-goals.
2. Identify inputs, outputs, provenance, and sensitivity.
3. Default implementation planning to Python for agent, RAG, model-adapter, and evaluation code, or document why another runtime is better.
4. Default framework planning to LangChain ecosystem components.
5. Use LangGraph for stateful, multi-step, long-running, or human-in-the-loop orchestration, or document why plain LangChain is enough.
6. Define integration with Kotlin/Spring services through reviewed service, tool, API, event, or worker contracts.
7. Define prompt boundaries and what must remain deterministic code.
8. List allowed tools and confirm each has or needs a tool design.
9. Define memory/RAG sources, retention, citations, and freshness.
10. Capture model/provider assumptions and ADR needs.
11. Define human approval and audit behavior for legally or financially sensitive influence.
12. Define evaluation fixtures, refusal cases, hallucination controls, and regression examples.
13. Review with the agent checklist.
14. Create implementation tasks only after the design, tools, and evaluations are reviewed.

## Outputs

- Reviewed agent design.
- Runtime and backend integration boundary decision.
- LangChain/LangGraph orchestration decision.
- Required tool designs.
- Evaluation plan and fixtures.
- ADRs for model/provider decisions if needed.

## Review Checkpoints

- Agent scope is narrow and owned.
- Python is used for AI-agent/RAG/evaluation work where practical, or the exception is justified.
- LangChain/LangGraph fit is explicit, and LangGraph is used for stateful orchestration where appropriate.
- Backend integration happens through reviewed contracts.
- Tools are deterministic and reviewed.
- Model output is validated before use.
- Approval gates cannot be bypassed by agent reasoning.
- Audit and telemetry are defined.

## Verification

- Confirm prompt boundaries do not hide business rules.
- Confirm all approval-sensitive paths name the approval gate.
- Confirm evaluation cases cover unsafe, uncertain, and refusal behavior.
