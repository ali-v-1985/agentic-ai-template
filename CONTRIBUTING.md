# Contributing

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This guide defines the review workflow for documentation, architecture, contracts, tests, prompts, and future implementation work in Agentic AI Template and projects created from it.

## Current Phase

Agentic AI Template is still documentation-first. Do not add application source code, backend code, frontend code, implemented agents, implemented workers, implemented tools, runtime contract artifacts, infrastructure, migrations, or generated runtime artifacts unless the user explicitly asks for implementation and the required design package exists. Design documents for contracts, agents, workers, tools, APIs, and events are allowed when they follow the relevant templates, standards, and review workflow.

When using this repository as a template, replace placeholders and placeholder planning artifacts before treating a copied project as implementation-ready.

## Required Reading

Before meaningful changes, read:

1. `README.md`
2. `ARCHITECTURE_INDEX.md`
3. `AGENTS.md`
4. `AI_BOOTSTRAP.md`
5. relevant constitution files
6. relevant ADRs
7. relevant standards
8. relevant templates
9. relevant playbooks
10. relevant checklists
11. relevant designs, contracts, diagrams, and test plans

## Document Status

Use these statuses consistently:

- Draft: written but not reviewed enough to guide implementation.
- Reviewed: checked by a human or AI reviewer against the relevant checklist, but not yet approved as an implementation prerequisite.
- Approved: accepted as a source for future implementation or review.
- Superseded: replaced by a newer document.
- Rejected: not accepted; kept only for decision history when useful.

Only documents marked Approved should be treated as implementation-ready prerequisites.

## Change Workflow

1. Define the capability, decision, or documentation gap.
2. Check whether an ADR is required.
3. Use the relevant template, standard, playbook, and checklist.
4. Keep the change scoped to the requested work.
5. Update `ARCHITECTURE_INDEX.md` when adding durable navigation targets.
6. Update `README.md`, `AI_BOOTSTRAP.md`, or `HUMAN_BOOTSTRAP.md` only when the change affects project-wide onboarding or operating rules.
7. Add or update diagrams according to `architecture/standards/diagramming-standard.md` when a visual model is needed.
8. Run `./scripts/verify-docs.sh --foundation` before documentation-foundation review. After implementation starts, run `./scripts/verify-docs.sh` for documentation integrity.
9. Report what changed, what was verified, and what remains unverified.

## Review Expectations

Reviewers should check:

- alignment with the constitution
- ADR coverage for decisions
- boundary clarity
- human approval and audit behavior
- security and privacy posture
- observability expectations
- test and evaluation coverage
- diagram source-of-truth rules
- source links for external version claims
- whether future agents can act without inventing missing architecture

Use the closest checklist in `architecture/checklists/`.

## AI-Generated Work

AI-generated work must name the documents read, keep changes scoped, avoid invented architecture, preserve human approval gates, and report verification. Generated implementation must be reviewed with `architecture/checklists/ai-generated-code-review-checklist.md`.

Project-scoped Codex role agents live in `.codex/agents/`. Project-scoped Claude Code role subagents live in `.claude/agents/`. Use them for explicit role-based or parallel review requests; do not treat role-agent or subagent output as approval by itself.

## Source-Controlled Prompts

Durable prompts live in `prompts/`.

Use source-controlled prompts for repeatable design, implementation, and review workflows. Prompt files must name required reading, role perspectives or role agents, expected artifacts, verification, and reporting expectations.

Reusable templates live in `prompts/templates/`. Task-specific prompts should live under `prompts/design/`, `prompts/implementation/`, or `prompts/review/`.

Example role activation:

```text
Take the Backend Engineer role and update the [EXAMPLE_CAPABILITY] module design.
```

Example parallel role review:

```text
Spawn lead-architect, qa-engineer, security-reviewer, and documentation-reviewer agents to review this change. Wait for all of them, then summarize findings by severity.
```

Claude Code uses the same role names under `.claude/agents/`.

## Git Hygiene

Keep commits reviewable and focused. Do not mix unrelated refactors with architecture decisions or design packages.
