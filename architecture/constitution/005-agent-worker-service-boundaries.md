# Agent, Worker, And Service Boundaries

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Boundary Terms

Use these terms consistently across designs, standards, playbooks, and review checklists.

## Business Module

A business module owns a business capability, its domain model, its persistence boundary, its public module API, and the events it publishes. Placeholder examples include User / Account Profile, Intake / Request Capture, Source / Input Processing, Assessment / Rules, Decision & Approval, Workflow Execution, and Audit & Compliance.

## Service

A service is deterministic application logic inside a business module or platform module. Services own validation, authorization checks, state transitions, persistence coordination, and integration with workers, tools, agents, APIs, or event handlers.

## Worker

A worker executes asynchronous jobs. Workers handle scheduling, retries, backoff, idempotency, dead-letter handling, event consumption, and long-running coordination. Workers must call services for business state changes rather than owning hidden business rules.

## Agent

An agent performs reasoning and orchestration. Agents may decide what information is needed, draft outputs, classify inputs, compare options, or propose next steps. Agents do not own business data and must not bypass service APIs, approval gates, or validation.

Future agents should be implemented in Python wherever practical. This runtime preference does not make an agent a business module, service, approval authority, or owner of business persistence.

## Tool

A tool performs deterministic work behind a reviewed contract. Tools validate inputs, return structured outputs, report errors predictably, enforce side-effect rules, and record audit data when needed.

## LLM

An LLM is a model used by an agent or AI workflow for language and reasoning tasks. It is not an authority, database, approval actor, or business-rule engine.

## Human

A human is the final approval authority for legally or financially binding actions. Human decisions must be captured with enough audit context to understand who approved what, when, and based on which generated or deterministic evidence.

## Boundary Review Rule

Any future design must state which boundary owns each input, output, state change, event, tool call, and approval gate.
