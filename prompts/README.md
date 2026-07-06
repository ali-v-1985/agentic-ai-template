# Prompts

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Purpose

This directory stores durable prompts that are worth keeping in source control for repeatable design, review, and future implementation tasks.

Prompts here are operating artifacts. They must preserve the project constitution, approval policy, documentation-first phase, and required review workflow.

## Directory Structure

- `prompts/templates/`: reusable prompt templates
- `prompts/design/`: prompts for specific design tasks
- `prompts/implementation/`: prompts for future implementation tasks after approval
- `prompts/review/`: prompts for review workflows

## Rules

- Keep prompts specific, reviewable, and traceable to project documents.
- Include required reading.
- Name expected role agents or role perspectives explicitly.
- State whether subagents should be spawned.
- Require verification and reporting.
- Do not use prompts to bypass ADRs, designs, contracts, test plans, human approval gates, or review checklists.
- Do not store secrets, credentials, private documents, PII, or personal financial data in prompts.

## Usage

Use a prompt by pasting or referencing it in a Codex or Claude Code task. Example:

```text
Use prompts/templates/design-task-prompt.md to create the next design package for `[EXAMPLE_CAPABILITY]`.
```

For role-based review:

```text
Use prompts/templates/review-task-prompt.md. Spawn lead-architect, qa-engineer, security-reviewer, and documentation-reviewer agents. Wait for all results, then summarize findings by severity.
```
