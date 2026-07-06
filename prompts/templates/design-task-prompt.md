# Design Task Prompt Template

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
8. relevant constitution files
9. relevant ADRs
10. relevant standards
11. relevant templates
12. relevant playbooks
13. relevant checklists
14. relevant existing designs, diagrams, contracts, and test plans

Task:

- Design: `[name]`
- Capability or problem: `[describe capability]`
- Owning module or boundary: `[module/boundary]`
- Expected artifacts: `[design/module/agent/worker/tool/API/event/test-plan/diagram]`
- Role perspective: `[lead-architect/backend-engineer/frontend-engineer/ai-engineer/qa-engineer/devops-engineer/security-reviewer/documentation-reviewer]`
- Subagents: `[none | list agents to spawn]`

Rules:

- Do not create implementation code.
- Do not create runtime infrastructure.
- Do not create contracts unless the task explicitly asks for contract design.
- Preserve human approval policy.
- Use C4/Structurizr DSL for canonical architecture diagrams when needed.
- Use Mermaid only for lightweight inline diagrams.
- Keep the design specific enough that a future implementation agent does not invent architecture.

Output:

- Update or create the requested documentation artifacts.
- Update `ARCHITECTURE_INDEX.md` if durable navigation changes.
- Update `scripts/verify-docs.sh` if durable required files are added.
- Run `./scripts/verify-docs.sh --foundation` during the documentation-foundation phase.
- Report changed files, verification result, and remaining open questions.
