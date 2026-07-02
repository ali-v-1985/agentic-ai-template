# AGENTS.md

## Purpose

This file is the repository-level Codex instruction entrypoint for Agentic AI Template.

Codex reads this file before work starts. Treat this file as durable repo guidance for all roles and tasks. It does not replace `AI_BOOTSTRAP.md`, `ARCHITECTURE_INDEX.md`, `CONTRIBUTING.md`, or the project constitution.

When this template is copied into a new project, replace template placeholders with project-specific names, domain terms, approval-sensitive actions, and design artifacts before implementation begins.

## Required Reading

Before meaningful work, read these files in order:

1. `README.md`
2. `ARCHITECTURE_INDEX.md`
3. `CONTRIBUTING.md`
4. `AI_BOOTSTRAP.md`
5. `architecture/glossary.md`
6. relevant constitution files
7. relevant ADRs
8. relevant standards
9. relevant templates
10. relevant playbooks
11. relevant checklists
12. relevant designs, diagrams, contracts, and test plans

## Non-Negotiable Project Rules

- Keep the project documentation-first until the user explicitly asks for implementation.
- Do not create application source code, backend code, frontend code, implemented agents, implemented workers, implemented tools, runtime contract artifacts, infrastructure, migrations, or runtime artifacts without the required approved design package. Contract design documents are allowed during documentation-first work when they follow the relevant templates, standards, and review workflow.
- Preserve the modular-monolith starting point.
- Do not create a microservice per AI agent.
- Keep business state owned by business modules and deterministic services.
- Keep agents advisory/orchestration-focused unless a reviewed design says otherwise.
- Preserve human approval gates for legally or financially binding behavior.
- Treat LLM output as untrusted until validated.
- Use C4 with Structurizr DSL for canonical architecture diagrams.
- Use Mermaid only for lightweight inline diagrams.
- Replace `[PROJECT_*]`, `[DOMAIN_*]`, `[APPROVAL_ACTION_*]`, and other placeholders before treating a copied project as implementation-ready.

## Verification

Run this before reporting documentation-foundation changes as verified:

```sh
./scripts/verify-docs.sh --foundation
```

When implementation eventually starts, use `./scripts/verify-docs.sh` for documentation integrity and the relevant future build/test commands defined by the approved design and project tooling.

## Role-Based Work

Use role perspectives when they improve review quality or task decomposition:

- Lead Architect: architecture decisions, module boundaries, ADRs, diagrams, approval gates, and system tradeoffs.
- Backend Engineer: Kotlin/Spring modular-monolith service design and deterministic backend behavior.
- Frontend Engineer: React Native app workflow, GraphQL app-facing API needs, UX safety, and approval interactions.
- AI Engineer: Python AI runtime, LangChain/LangGraph, agents, RAG, tools, prompts, evaluations, and model/provider boundaries.
- QA Engineer: test plans, fixtures, regression coverage, contract checks, approval-gate tests, and evaluation strategy.
- DevOps Engineer: CI, runtime environments, containers, Kubernetes timing, deployment, operations, and local developer workflow.
- Security Reviewer: PII, secrets, authorization, prompt injection, tool abuse, approval enforcement, audit, and dependency risk.
- Documentation Reviewer: consistency, navigation, terminology, source-backed claims, templates, checklists, and generated documentation quality.

Project-scoped custom agents for these roles live in `.codex/agents/`. Spawn them only when the user explicitly asks for role-based agents, subagents, or parallel review.

### Activation Examples

Use the current agent with a role perspective:

```text
Take the Backend Engineer role and update the [EXAMPLE_CAPABILITY] module design.
```

Spawn one project-scoped role agent:

```text
Use the backend-engineer agent to review this backend design. Return risks, missing contracts, and verification needs.
```

Spawn multiple role agents for parallel review:

```text
Spawn lead-architect, qa-engineer, security-reviewer, and documentation-reviewer agents to review this change. Wait for all of them, then summarize findings by severity.
```

Use a source-controlled prompt:

```text
Use prompts/templates/design-task-prompt.md to design the next vertical slice.
```

Durable prompts live in `prompts/`. Keep reusable design, implementation, and review prompts there instead of relying on one-off chat text.

## Reporting

For every non-trivial change, report:

- what changed
- which files were affected
- what verification ran
- what remains unverified
