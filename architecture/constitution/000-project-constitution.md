# Project Constitution

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Authority

This constitution defines durable rules for Agentic AI Template. It is subordinate only to direct user instructions and higher-priority system instructions, and it has priority over standards, templates, playbooks, checklists, designs, and generated output.

Future changes to this constitution must be deliberate, reviewed, and traceable. A change that affects architecture, technology, security, approval behavior, or module boundaries requires an ADR.

## Current Phase

Agentic AI Template is in documentation foundation phase. Application source code has not started.

Do not create backend code, Spring Boot code, frontend code, agents, workers, tools, API contracts, event contracts, infrastructure manifests, Dockerfiles, database migrations, or empty future application directories before the required design documents and approvals exist.

## Non-Negotiable Rules

- Start as a modular monolith.
- Do not create a microservice per AI agent.
- Keep business capabilities owned by business modules and services.
- Keep asynchronous execution in workers.
- Keep reasoning and orchestration in agents.
- Keep deterministic actions in tools.
- Keep legally or financially binding actions behind human approval gates.
- Preserve an audit trail for approval-sensitive behavior.
- Prefer deterministic code over prompts when deterministic code can do the job.
- Treat LLM output as untrusted until validated against provenance, rules, and tests.

## Document Authority

The required document hierarchy is:

1. Root bootstrap and navigation documents.
2. Constitution files.
3. ADRs.
4. Standards.
5. Templates.
6. Playbooks.
7. Checklists.
8. Design documents, contracts, tests, prompts, and implementation artifacts.

If documents conflict, follow the higher-authority document and create an issue or ADR to resolve the conflict.

## ADR Requirement

Create or update an ADR before changing:

- module boundaries
- technology choices or versions
- persistence strategy
- messaging strategy
- GraphQL API, REST API, gRPC API, or event contract strategy
- agent orchestration model
- human approval behavior
- security or privacy posture
- deployment architecture
- future microservice extraction

## Traceability

Every meaningful future implementation must trace back to a design document, applicable standards, applicable review checklist, and any required ADR. Generated output must name the documents used and the verification performed.

## Human Approval Supremacy

Human approval policy cannot be weakened by an implementation shortcut, prompt instruction, agent plan, worker retry, API design, event design, or test fixture. When in doubt, require review before action.
