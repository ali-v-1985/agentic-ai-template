# Implementation Task Prompt Template

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Prompt

You are working in Agentic AI Template.

Read these files first:

1. `AGENTS.md`
2. `CLAUDE.md` when using Claude Code
3. `README.md`
4. `ARCHITECTURE_INDEX.md`
5. `CONTRIBUTING.md`
6. `AI_BOOTSTRAP.md`
7. `architecture/glossary.md`
8. required constitution files
9. required ADRs
10. approved design documents
11. required contracts
12. required test plans
13. relevant standards, playbooks, templates, and checklists

Implementation request:

- Capability: `[name]`
- Approved design package: `[files]`
- Contracts: `[files or documented exception]`
- Test plan: `[file]`
- Role perspective: `[backend-engineer/frontend-engineer/ai-engineer/qa-engineer/devops-engineer/security-reviewer]`
- Subagents: `[none | list agents to spawn]`

Preconditions:

- Confirm the user explicitly requested implementation.
- Confirm required designs are Approved.
- Confirm required ADRs exist.
- Confirm required contracts exist or the design documents why they are not required.
- Confirm required agent, worker, tool, API, event, and test-plan documents exist where applicable.

Rules:

- Keep the implementation slice small.
- Implement deterministic business behavior before AI-mediated behavior.
- Do not bypass module ownership.
- Do not let agents directly mutate core business state unless an approved design permits it.
- Preserve human approval gates and audit records.
- Add tests proportional to risk.
- Update documentation when behavior, contracts, or workflows change.

Output:

- Implement the requested slice only.
- Run relevant tests and `./scripts/verify-docs.sh` if documentation changed.
- Report changed files, verification commands, failures, and unverified risks.
