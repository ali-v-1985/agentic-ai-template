# Playbook: Use An AI Coding Assistant

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## When To Use

Use this playbook when asking an AI assistant to generate or modify architecture, documentation, code, tests, prompts, agents, tools, workflows, contracts, or infrastructure.

## Scope

This playbook covers how humans should brief, constrain, review, and verify AI-assisted work in this repository.

## Non-Goals

- It does not replace human review.
- It does not authorize application code before required designs and explicit user request.
- It does not override the AI bootstrap, constitution, standards, templates, or checklists.
- It does not weaken human approval policy for generated output.

## Inputs

- User goal.
- Required reading order from `AI_BOOTSTRAP.md`.
- Relevant constitution, standards, templates, playbooks, and checklists.
- Current repository state.

## Process

1. Give the AI assistant the task and point it to `AI_BOOTSTRAP.md`.
2. Require the assistant to inspect existing files before changing them.
3. Ask the assistant to identify affected modules, agents, workers, tools, APIs, events, or document types.
4. Require the assistant to check whether an ADR is needed.
5. Require the assistant to use the relevant standard, template, and checklist.
6. Keep the requested change narrowly scoped.
7. Require tests or evaluation when implementation behavior changes.
8. Require a final report covering changes, verification, and unverified risks.
9. Human-review generated work before accepting it.
10. For approval-sensitive behavior, verify the human approval policy was preserved.

## Outputs

- AI-generated proposal, documentation, or implementation.
- Verification results.
- Human review notes or follow-up tasks.

## Review Checkpoints

- The assistant read the required documents.
- The assistant did not invent missing architecture.
- The assistant did not create code before design.
- Human approval gates, audit, security, and observability were addressed.
- Generated output is specific and traceable.

## Verification

- Check git diff before accepting changes.
- Run relevant read-only or test commands.
- Confirm no unrelated files were modified.
- Confirm final report matches the actual change.
