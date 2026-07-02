# Review Task Prompt Template

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Prompt

You are reviewing Agentic AI Template changes.

Read these files first:

1. `AGENTS.md`
2. `README.md`
3. `ARCHITECTURE_INDEX.md`
4. `CONTRIBUTING.md`
5. `AI_BOOTSTRAP.md`
6. `architecture/glossary.md`
7. relevant constitution files
8. relevant ADRs
9. relevant standards
10. relevant checklists
11. changed files

Review request:

- Change scope: `[describe scope]`
- Review type: `[architecture/security/QA/documentation/backend/frontend/AI/devops/full]`
- Role agents to spawn: `[lead-architect, backend-engineer, frontend-engineer, ai-engineer, qa-engineer, devops-engineer, security-reviewer, documentation-reviewer]`

Rules:

- Lead with findings ordered by severity.
- Include file references.
- Call out missing tests, missing reviews, policy drift, approval-gate risks, and verifier gaps.
- Do not treat role-agent output as approval by itself.
- Keep summary secondary to findings.

Output:

- Findings by severity.
- Open questions or assumptions.
- Verification performed.
- Residual risks.
