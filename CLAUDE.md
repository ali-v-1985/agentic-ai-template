# Claude Code Instructions

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-06

@AGENTS.md
@AI_BOOTSTRAP.md

## Purpose

This file configures Claude Code for Agentic AI Template and projects created from it. It is a Claude-specific adapter around the shared AI assistant rules in `AI_BOOTSTRAP.md` and the repository-level guidance in `AGENTS.md`.

Claude Code project instructions are guidance, not an enforcement layer. Preserve the project constitution, human approval policy, documentation-first phase, placeholder replacement rules, and verification workflow in every task.

When this template is copied into a new project, replace template placeholders with project-specific names, domain terms, approval-sensitive actions, and design artifacts before implementation begins.

## Required Baseline

- Treat `AI_BOOTSTRAP.md` as the project-wide AI assistant entrypoint after higher-priority system and user instructions.
- Treat `AGENTS.md` as durable repository guidance even though it is written for Codex.
- Before non-trivial work, follow the required reading order from `AI_BOOTSTRAP.md`.
- If a referenced document does not exist, report that it is missing and continue with available documents.
- Inspect existing files before proposing or making changes.

## Claude Code Operating Rules

- Keep the project documentation-first until the user explicitly asks for implementation and the required approved design package exists.
- Do not create application source code, backend code, frontend code, agents, workers, tools, runtime contracts, infrastructure, migrations, or runtime artifacts without the required approval path.
- Preserve the modular-monolith starting point, business-module ownership, deterministic service boundaries, AI advisory/orchestration boundaries, and human approval gates.
- Preserve template placeholder discipline: do not treat `[PROJECT_*]`, `[DOMAIN_*]`, `[APPROVAL_ACTION_*]`, `[EXAMPLE_*]`, or similar placeholders as approved product design.
- Use `./scripts/verify-docs.sh --foundation` before reporting documentation-foundation changes as verified.
- Use Claude Code subagents only when the user explicitly asks for role agents, subagents, or parallel review, or when the user names a role agent directly.
- Treat Claude Code subagent output as review input, not approval.
- Do not add Claude Code hooks, commands, settings files, or automation that can mutate files unless the user explicitly asks for that capability and the repository rules allow it.

## Claude Role Subagents

Project-scoped Claude Code role subagents live in `.claude/agents/`.

Use these role names consistently with the Codex role agents:

- `lead-architect`
- `backend-engineer`
- `frontend-engineer`
- `ai-engineer`
- `qa-engineer`
- `devops-engineer`
- `security-reviewer`
- `documentation-reviewer`

The Claude subagents are intentionally read-only reviewers by default. They should return findings, risks, missing contracts, verification needs, and concrete remediation steps. The main assistant or human reviewer remains responsible for deciding whether to edit files.
