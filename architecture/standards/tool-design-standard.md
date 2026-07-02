# Tool Design Standard

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This standard applies to deterministic tools used by agents, services, workers, or future user workflows.

## Required Practices

- Define deterministic behavior, input schema, output schema, validation, errors, side effects, and ownership.
- Classify side effects as none, read-only external access, internal state change, external communication, or approval-sensitive action.
- Define whether the tool is implemented inside the Kotlin/Spring backend, in Python AI infrastructure, or behind an external boundary, and justify the choice.
- Enforce authorization and human approval before side effects.
- Return structured errors that agents can handle safely.
- Log tool invocation metadata without leaking secrets or unnecessary PII.
- Test valid inputs, invalid inputs, authorization failures, approval failures, side-effect failures, and retries.

## Prohibited Practices

- Do not implement tools before a tool design document exists.
- Do not let tools perform hidden state changes.
- Do not let Python-side tools bypass backend service ownership, authorization, approval gates, or audit.
- Do not rely on prompts to validate tool input.
- Do not expose tools that can send legally sensitive communication without human approval.
- Do not let tools silently downgrade errors into successful outputs.

## Review Expectations

Tool reviews must check deterministic behavior, validation, side-effect classification, authorization, human approval, audit, error handling, security, and tests.

Use the tool template and agent/tool review checklists.

## Related Documents

- `architecture/templates/tool-template.md`
- `architecture/checklists/agent-review-checklist.md`
- `architecture/checklists/security-review-checklist.md`
- `architecture/playbooks/design-tool.md`
