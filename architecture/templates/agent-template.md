# Agent: Name

Status: Draft | Reviewed | Approved | Superseded
Owner: [name or role]
Last reviewed: [YYYY-MM-DD]

## Goal

[Describe the agent's single primary goal.]

## Scope

[What the agent may do.]

## Non-Goals

- [What the agent must not do.]

## Inputs

[Describe input data, source, provenance, freshness, and sensitivity.]

## Outputs

[Describe structured outputs, drafts, classifications, recommendations, or tool requests.]

## Implementation Runtime

[Default to Python for agent, RAG, model-adapter, and evaluation code wherever practical. If another runtime is proposed, explain why.]

## Orchestration Framework

[Default to the LangChain ecosystem. State whether this design uses LangChain abstractions, LangGraph orchestration, or both. Use LangGraph for stateful, multi-step, long-running, or human-in-the-loop workflows unless an exception is justified.]

## Backend Integration Boundary

[Describe how the agent integrates with Kotlin/Spring services through reviewed service, tool, API, event, or worker contracts.]

## Prompt Boundaries

[Describe prompt templates, hidden instructions, output format, refusal behavior, and what must remain deterministic code.]

## Model Configuration

[Describe model/provider choices or ADR references, parameters, retry policy, and version capture.]

## Tools

[List allowed tools, side effects, authorization, validation, and error behavior.]

## Memory And RAG

[Describe retrieval sources, memory, provenance, citations, retention, and deletion behavior.]

## Human Approval Impact

[Describe whether the agent can influence legally or financially binding actions and how approval/audit is enforced.]

## Observability

[Describe logs, metrics, traces, prompt/template versions, model metadata, tool call traces, and audit events.]

## Security And Privacy

[Describe prompt injection risks, data sensitivity, tool abuse risks, authorization, and privacy controls.]

## Tests And Evaluation

[Describe evaluation fixtures, regression cases, hallucination controls, refusal tests, and approval-gate checks.]

## Failure Modes

- [Failure mode and mitigation]

## Risks

- [Risk and mitigation]

## Open Questions

- [Question]

## Review Checklist

Use `architecture/checklists/agent-review-checklist.md`.
