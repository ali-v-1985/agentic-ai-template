# AI Bootstrap

This file is the required entrypoint for every AI coding assistant working on Agentic AI Template or a project created from it.

Read this file before generating architecture, code, tests, documentation, prompts, agents, tools, workflows, or infrastructure. If your tool supports persistent project instructions, treat this file as the highest-priority project instruction after system and user messages.

## Required Reading Order

Before making changes, read these documents in order:

1. `AGENTS.md`
2. `README.md`
3. `ARCHITECTURE_INDEX.md`
4. `CONTRIBUTING.md`
5. `architecture/glossary.md`
6. `architecture/constitution/000-project-constitution.md`
7. `architecture/constitution/001-product-purpose.md`
8. `architecture/constitution/002-architecture-principles.md`
9. `architecture/constitution/003-technology-direction.md`
10. `architecture/constitution/004-ai-engineering-principles.md`
11. `architecture/constitution/005-agent-worker-service-boundaries.md`
12. `architecture/constitution/006-human-approval-policy.md`
13. `architecture/constitution/007-ai-assistant-operating-rules.md`
14. Existing ADRs in `architecture/adr/`
15. Relevant standards in `architecture/standards/`
16. Relevant templates in `architecture/templates/`
17. Relevant playbooks in `architecture/playbooks/`
18. Relevant review checklists in `architecture/checklists/`
19. Existing contracts in `contracts/events/`, `contracts/graphql/`, `contracts/openapi/`, and `contracts/grpc/`
20. Existing module, agent, worker, tool, vertical-slice, diagram, and test-plan documents

If a referenced file does not exist yet, do not invent its content silently. State that it is missing and continue with the documents that do exist.

## Template Instantiation Rules

This repository is a template. Before implementation begins in a copied project:

- Replace `[PROJECT_NAME]`, `[PROJECT_DOMAIN]`, `[PRIMARY_USER]`, `[CORE_ENTITY]`, `[EXAMPLE_CAPABILITY]`, and related placeholders.
- Replace placeholder conceptual modules and agents with project-specific drafts.
- Replace placeholder approval-sensitive actions with concrete domain actions.
- Replace placeholder design, test-plan, and diagram files with project-specific artifacts.
- Re-run `./scripts/verify-docs.sh --foundation`.

Do not treat placeholder content as approved product design.

## Non-Negotiable Project Rules

Projects created from this template start as modular monoliths. Do not split the system into microservices unless an approved ADR says to do so.

Do not create a microservice per AI agent. Business modules own capabilities. Workers execute asynchronous jobs. Agents perform reasoning and orchestration. Tools perform deterministic actions. LLMs reason, summarize, classify, extract, and draft. Humans approve legally or financially binding actions.

Do not generate application code until the user explicitly asks for implementation. Documentation, templates, standards, and design documents come first.

Do not silently change the requested technology direction:

- Kotlin
- Java/JDK 25
- Kotlin 2.4.0
- Gradle Kotlin DSL
- Spring Boot 4.1.0
- Spring AI
- React Native for the future user-facing app
- Python for AI agent development, RAG, evaluations, and AI experiments wherever practical
- LangChain ecosystem for Python AI framework and orchestration
- GraphQL for React Native app-facing APIs wherever suitable
- REST/OpenAPI for external integration and operational APIs
- gRPC/Protobuf for internal module-facing APIs
- PostgreSQL
- Kafka or equivalent event/message infrastructure
- Docker
- Kubernetes later
- C4 model with Structurizr DSL for future architecture diagrams

If a requested version is unavailable, incompatible, unreleased, or problematic, stop and report the issue with evidence. Recommend options, but do not change versions without approval or an ADR.

Kotlin and Spring Boot remain the core backend modular-monolith direction. Python is preferred for future AI-agent implementation, RAG pipelines, model/provider adapters, prompt and agent evaluation harnesses, and AI experiments wherever practical. Python AI components must still use reviewed service, tool, API, event, or worker contracts and must not bypass approval gates or core business-state ownership.

Java/JDK 25 is the backend JVM toolchain baseline. Future Gradle toolchains, local runtimes, CI, and container images must use that baseline unless an ADR changes it.

Use the LangChain ecosystem as the baseline Python AI framework family. Use LangChain for common agent, model, tool, prompt, RAG, and evaluation building blocks. Use LangGraph as the default orchestration runtime for stateful, multi-step, long-running, or human-in-the-loop agent workflows. See `architecture/adr/0001-ai-orchestration-framework.md`.

The future user-facing app should be a React Native app unless a project-specific ADR changes that direction. APIs consumed by that app should use GraphQL wherever suitable, especially for composed app views and workflows spanning multiple modules. REST/OpenAPI remains the direction for external integration APIs, simple resource endpoints, webhooks, operational endpoints, and file-oriented endpoints. Internal module-facing APIs between business modules should be gRPC APIs described with Protobuf contracts. During the modular-monolith phase, implementation may still use in-process adapters where appropriate, but the cross-module contract direction is gRPC/Protobuf unless an ADR says otherwise. See `architecture/adr/0002-frontend-and-app-api-strategy.md`.

Future architecture diagrams should use the C4 model with Structurizr DSL as the canonical source under `architecture/diagrams/`. Use Mermaid only for lightweight inline diagrams. See `architecture/adr/0003-diagramming-and-architecture-visualization-strategy.md`.

## Human Approval Policy

The system must never autonomously perform legally or financially binding actions.

Human approval is mandatory before project-specific actions such as:

- `[APPROVAL_ACTION_1]`
- `[APPROVAL_ACTION_2]`
- `[APPROVAL_ACTION_3]`
- sending legally or financially sensitive external communication
- committing to domain-specific obligations with legal, financial, safety, privacy, or compliance impact

AI assistants must preserve this rule in architecture, implementation, tests, prompts, tools, workers, APIs, events, and documentation. Any feature that touches approval-sensitive actions must include an explicit approval gate and an auditable decision record.

## Domain Scope

Replace this placeholder scope in a project-specific copy.

The target project should describe:

- `[PROJECT_DOMAIN]`
- `[PRIMARY_USER]`
- `[CORE_ENTITY]`
- `[EXAMPLE_WORKFLOW_1]`
- `[EXAMPLE_WORKFLOW_2]`
- `[APPROVAL_ACTION_1]`
- `[APPROVAL_ACTION_2]`

Placeholder conceptual business modules are:

- User / Account Profile
- Intake / Request Capture
- Source / Input Processing
- Assessment / Rules
- AI Orchestration / AI Platform
- Communication / Notification
- Decision & Approval
- Workflow Execution
- Audit & Compliance

Placeholder conceptual agents are:

- User Intent Extraction Agent
- Source Processing Agent
- Option Prioritization Agent
- Eligibility / Rule Check Agent
- Evidence Summary Agent
- Risk Assessment Agent
- Coordination Agent
- Recommendation Drafting Agent
- Artifact Preparation Agent
- Compliance / Approval Review Agent

These modules and agents are conceptual placeholders until project-specific design documents and implementation tasks exist.

## AI Assistant Workflow

For every non-trivial task:

1. Read the required project documents.
2. Inspect existing files before proposing changes.
3. Identify the affected module, agent, worker, tool, event, API, or document type.
4. Check whether an ADR exists for the decision.
5. If no ADR exists and the decision changes architecture, propose or create one using the ADR template.
6. Use the relevant standard and template.
7. Keep changes narrowly scoped.
8. Generate or update tests when implementation code is changed.
9. Update documentation when behavior, boundaries, contracts, or workflow changes.
10. Run the relevant verification steps if tools are available.
11. Report what changed, what was verified, and what remains unverified.

## What Not To Do

Do not generate backend source code before the documentation foundation is approved.

Do not generate Spring Boot code before a module design exists for the requested slice.

Do not generate Python agent, RAG, model-adapter, or evaluation code before the relevant agent, tool, RAG, or test design exists.

Do not implement agents before an agent design document exists.

Do not implement tools before a tool design document exists.

Do not implement workers before a worker design document exists.

Do not create event, GraphQL, REST API, or gRPC API contracts without using the contract templates.

Do not bypass human approval gates for convenience.

Do not place business logic inside AI prompts when deterministic code is appropriate.

Do not let agents directly mutate core business state unless a service boundary explicitly permits it.

Do not use LLM output as a source of truth without validation, provenance, and review rules.

Do not introduce new frameworks, runtime dependencies, infrastructure, or architectural patterns without explaining why and checking whether an ADR is required.

## Expected Output Quality

Generated work must be specific, reviewable, and traceable.

Prefer concrete rules over general advice. Name files, modules, contracts, events, commands, and tests explicitly. When uncertain, state the uncertainty instead of filling gaps with plausible assumptions.

Every generated design should explain:

- the problem being solved
- the owning module or boundary
- inputs and outputs
- state changes
- events emitted or consumed
- human approval requirements
- observability requirements
- security considerations
- tests and evaluation approach
- open questions

## Current Phase

The project has a documentation foundation in place. Application source code, backend code, Spring Boot code, React Native frontend code, Python agent or RAG code, agents, workers, tools, API contracts, event contracts, and infrastructure implementation have not started.

The placeholder vertical-slice planning package is not approved for implementation. Implementation must not start until the user explicitly asks for it and the required design, ADRs, contracts, tests, and reviews are approved.

Run `./scripts/verify-docs.sh --foundation` before reporting documentation-foundation changes as verified. After implementation starts, run `./scripts/verify-docs.sh` for documentation integrity.
