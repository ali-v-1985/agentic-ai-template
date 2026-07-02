# Agent Review Checklist

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

Use this checklist for AI agent and agent-mediated workflow designs. Answer each item yes, no, or not applicable.

## Scope And Ownership

- [ ] Does the agent have one clear goal?
- [ ] Are scope and non-goals explicit?
- [ ] Is the owning module or orchestration boundary identified?
- [ ] Does the agent avoid owning business persistence or final approval authority?

## Runtime And Integration

- [ ] Does the design use Python for agent, RAG, model-adapter, and evaluation work wherever practical?
- [ ] If the design does not use Python for those AI concerns, is the exception justified?
- [ ] Does the design use the LangChain ecosystem unless an exception is justified?
- [ ] Does the design use LangGraph for stateful, multi-step, long-running, or human-in-the-loop orchestration?
- [ ] If the design uses plain LangChain without LangGraph, is the workflow simple enough to justify that?
- [ ] Is the Python/Kotlin backend integration boundary explicit?
- [ ] Does the agent integrate through reviewed service, tool, API, event, or worker contracts?
- [ ] Does no Python component bypass backend ownership, authorization, approval gates, observability, or audit?

## Prompt, Model, Memory, And RAG

- [ ] Are prompt boundaries and output formats defined?
- [ ] Are deterministic rules kept out of prompts when code should own them?
- [ ] Are model/provider assumptions and version-capture requirements documented?
- [ ] Are memory and RAG sources, provenance, retention, freshness, and citation rules defined?
- [ ] Are prompt-injection controls described for untrusted external sources, documents, messages, or retrieved content?

## Tools

- [ ] Are all allowed tools listed?
- [ ] Does each tool have or require a reviewed tool design?
- [ ] Are tool inputs, outputs, validation, side effects, authorization, errors, and audit behavior clear?
- [ ] Can the agent handle tool errors safely?

## Human Approval And Audit

- [ ] Can the agent influence `[APPROVAL_ACTION_1]`, `[APPROVAL_ACTION_2]`, `[APPROVAL_ACTION_3]`, sending legally or financially sensitive external communication, or another project-specific approval-sensitive action?
- [ ] If yes, is a human approval gate required before action?
- [ ] Are generated drafts clearly separated from approved actions?
- [ ] Are agent run, model, prompt, tool call, retrieval, and approval audit records defined?

## Evaluation And Failure Modes

- [ ] Are evaluation fixtures defined before implementation?
- [ ] Do evaluations cover hallucination controls, uncertainty, refusals, unsafe requests, and approval-gate behavior?
- [ ] Are fallback and escalation paths defined?
- [ ] Are observability and security checks included?
