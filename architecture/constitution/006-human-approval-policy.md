# Human Approval Policy

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Core Rule

The system must never autonomously perform legally or financially binding actions.

Human approval is mandatory before project-specific actions such as:

- `[APPROVAL_ACTION_1]`
- `[APPROVAL_ACTION_2]`
- `[APPROVAL_ACTION_3]`
- sending legally or financially sensitive external communication
- committing to domain-specific obligations with legal, financial, safety, privacy, or compliance impact

Replace these placeholders with concrete actions for the target domain before implementation work begins.

## Scope

This policy applies to application behavior, agent behavior, tool behavior, worker behavior, APIs, events, prompts, tests, documentation, generated outputs, demos, and future infrastructure.

## Approval Gate Requirements

Future designs for approval-sensitive behavior must define:

- the exact action requiring approval
- the human role allowed to approve
- information shown to the human before approval
- generated content, model output, or tool output involved
- deterministic validation performed before approval
- audit event recorded after approval or rejection
- failure behavior when approval is absent, expired, revoked, or ambiguous

## Audit Requirements

Approval audit records must capture:

- actor identity
- requested action
- approval decision
- timestamp
- source inputs and generated drafts shown to the human
- validation results
- related API request, worker job, event, agent run, and tool call identifiers where applicable

## Prohibited Behavior

- Do not auto-approve through prompts, tests, fixtures, retries, scheduled jobs, or default configuration.
- Do not treat silence, timeout, or missing review as approval.
- Do not let an agent, worker, API, event consumer, or tool perform an approval-sensitive action without a recorded human decision.
- Do not weaken approval wording in lower-authority documents.

## Review And Test Implications

Every relevant standard, template, playbook, checklist, implementation, and test plan must preserve this policy. Approval-gate tests must include at least allowed, denied, missing, expired, and audit-failure cases when implementation begins.
