# Security Standard

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This standard applies to future application security, privacy, model safety, tool safety, and approval enforcement.

## Required Practices

- Store secrets outside source code.
- Use least-privilege access for services, workers, agents, tools, databases, queues, and external APIs.
- Treat user details, domain documents, financial data where applicable, regulated data, communications, and approval records as sensitive.
- Validate and authorize every API, worker action, tool call, and state transition.
- For GraphQL APIs, enforce resolver authorization, field-level access rules where needed, and query depth/complexity limits.
- Defend against prompt injection in user text, external sources, documents, messages, and retrieved content.
- Separate generated drafts from approved actions.
- Enforce human approval before legally or financially binding actions.
- Preserve audit records for approval-sensitive behavior.
- Review dependency risk before adding runtime libraries or model integrations.
- Define data retention and deletion expectations before storing personal or financial data.

## Prohibited Practices

- Do not commit secrets, credentials, API keys, tokens, or private documents.
- Do not pass untrusted retrieved content into prompts without prompt-injection controls.
- Do not let tools send external communication or submit financial/legal actions without approval.
- Do not expose raw model prompts, hidden instructions, or sensitive context unnecessarily.
- Do not weaken approval policy in demos or tests.

## Review Expectations

Security reviews must check secrets, PII, authorization, prompt injection, model/tool abuse, dependency risk, retention, audit, and human approval enforcement.

Use the security review checklist.

## Related Documents

- `architecture/checklists/security-review-checklist.md`
- `architecture/constitution/006-human-approval-policy.md`
- `architecture/templates/agent-template.md`
- `architecture/templates/tool-template.md`
