# Architecture Index

This is the navigation point for Agentic AI Template architecture, standards, decisions, designs, contracts, playbooks, and review checklists.

Use this file before starting architecture, implementation, documentation, or AI-assisted coding work.

## Start Here

- `README.md`: project overview, purpose, scope, current status, and template setup
- `AGENTS.md`: repository-level Codex instructions
- `CLAUDE.md`: repository-level Claude Code instructions
- `AI_BOOTSTRAP.md`: required instructions for AI coding assistants
- `HUMAN_BOOTSTRAP.md`: onboarding guide for human engineers
- `CONTRIBUTING.md`: contribution, review, and document-status workflow
- `architecture/glossary.md`: shared domain and architecture terminology

## Codex Role Agents

Project-scoped custom Codex agents live in `.codex/agents/`.

- `.codex/agents/lead-architect.toml`: architecture decisions, boundaries, diagrams, approval gates, and tradeoffs
- `.codex/agents/backend-engineer.toml`: Kotlin/Spring backend and modular-monolith service design
- `.codex/agents/frontend-engineer.toml`: React Native workflows, GraphQL needs, and approval-sensitive UX
- `.codex/agents/ai-engineer.toml`: Python AI runtime, LangChain/LangGraph, agents, RAG, prompts, tools, and evaluations
- `.codex/agents/qa-engineer.toml`: test plans, fixtures, regression coverage, contracts, approval-gate tests, and evaluations
- `.codex/agents/devops-engineer.toml`: CI, runtime environments, deployment, operations, and local workflow
- `.codex/agents/security-reviewer.toml`: PII, secrets, authorization, prompt injection, tool abuse, approval enforcement, audit, and dependency risk
- `.codex/agents/documentation-reviewer.toml`: consistency, navigation, terminology, source-backed claims, templates, checklists, and generated documentation quality

## Claude Code Role Subagents

Project-scoped Claude Code subagents live in `.claude/agents/`.

They mirror the Codex role-agent names and are configured as read-only reviewers by default:

- `.claude/agents/lead-architect.md`: architecture decisions, boundaries, diagrams, approval gates, and tradeoffs
- `.claude/agents/backend-engineer.md`: Kotlin/Spring backend and modular-monolith service design
- `.claude/agents/frontend-engineer.md`: React Native workflows, GraphQL needs, and approval-sensitive UX
- `.claude/agents/ai-engineer.md`: Python AI runtime, LangChain/LangGraph, agents, RAG, prompts, tools, and evaluations
- `.claude/agents/qa-engineer.md`: test plans, fixtures, regression coverage, contracts, approval-gate tests, and evaluations
- `.claude/agents/devops-engineer.md`: CI, runtime environments, deployment, operations, and local workflow
- `.claude/agents/security-reviewer.md`: PII, secrets, authorization, prompt injection, tool abuse, approval enforcement, audit, and dependency risk
- `.claude/agents/documentation-reviewer.md`: consistency, navigation, terminology, source-backed claims, templates, checklists, and generated documentation quality

## Source-Controlled Prompts

Durable prompts live in `prompts/`.

- `prompts/README.md`: prompt storage rules and usage examples
- `prompts/templates/design-task-prompt.md`: reusable design-task prompt template
- `prompts/templates/implementation-task-prompt.md`: reusable implementation-task prompt template
- `prompts/templates/review-task-prompt.md`: reusable review-task prompt template

## Constitution

The constitution contains durable project rules. These files should change rarely and deliberately.

- `architecture/constitution/000-project-constitution.md`: top-level project rules
- `architecture/constitution/001-product-purpose.md`: product and learning purpose
- `architecture/constitution/002-architecture-principles.md`: architectural principles
- `architecture/constitution/003-technology-direction.md`: technology constraints and version policy
- `architecture/constitution/004-ai-engineering-principles.md`: AI engineering rules
- `architecture/constitution/005-agent-worker-service-boundaries.md`: boundary definitions
- `architecture/constitution/006-human-approval-policy.md`: mandatory approval policy
- `architecture/constitution/007-ai-assistant-operating-rules.md`: rules for generated work

## ADRs

ADRs live in `architecture/adr/`.

- `architecture/adr/0001-ai-orchestration-framework.md`: LangChain ecosystem and LangGraph orchestration baseline
- `architecture/adr/0002-frontend-and-app-api-strategy.md`: React Native frontend and GraphQL app-facing API strategy
- `architecture/adr/0003-diagramming-and-architecture-visualization-strategy.md`: C4 model and Structurizr DSL diagramming strategy

Use an ADR when a decision affects:

- module boundaries
- technology choices or versions
- persistence strategy
- messaging strategy
- API or event contract strategy
- agent orchestration model
- human approval behavior
- security or privacy posture
- deployment architecture
- future microservice extraction

Use the ADR template and ADR playbook listed below.

## Standards

Standards define how future implementation work must be done.

- `architecture/standards/kotlin-coding-standard.md`
- `architecture/standards/spring-boot-standard.md`
- `architecture/standards/python-ai-runtime-standard.md`
- `architecture/standards/react-native-frontend-standard.md`
- `architecture/standards/modular-monolith-standard.md`
- `architecture/standards/service-module-design-standard.md`
- `architecture/standards/agent-design-standard.md`
- `architecture/standards/worker-design-standard.md`
- `architecture/standards/tool-design-standard.md`
- `architecture/standards/event-contract-standard.md`
- `architecture/standards/api-contract-standard.md`
- `architecture/standards/testing-standard.md`
- `architecture/standards/observability-standard.md`
- `architecture/standards/security-standard.md`
- `architecture/standards/documentation-standard.md`
- `architecture/standards/diagramming-standard.md`

## Placeholder Designs And Test Plans

Designs and test plans describe future implementation work. Draft designs are planning inputs only; they do not authorize implementation.

This template includes placeholder planning artifacts that must be replaced before implementation:

- `architecture/designs/vertical-slices/example-vertical-slice.md`: placeholder vertical-slice design package
- `architecture/designs/service-modules/example-service-module.md`: placeholder service-module design
- `architecture/test-plans/example-vertical-slice-test-plan.md`: placeholder test-plan draft

## Templates

Templates define the shape of future architecture and implementation documents.

- `architecture/templates/adr-template.md`
- `architecture/templates/design-document-template.md`
- `architecture/templates/service-module-template.md`
- `architecture/templates/agent-template.md`
- `architecture/templates/worker-template.md`
- `architecture/templates/tool-template.md`
- `architecture/templates/event-contract-template.md`
- `architecture/templates/api-contract-template.md`
- `architecture/templates/test-plan-template.md`

## Playbooks

Playbooks define process. Use them before doing repeatable work.

- `architecture/playbooks/create-adr.md`
- `architecture/playbooks/design-service-module.md`
- `architecture/playbooks/design-agent.md`
- `architecture/playbooks/design-worker.md`
- `architecture/playbooks/design-tool.md`
- `architecture/playbooks/design-event-contract.md`
- `architecture/playbooks/design-api-contract.md`
- `architecture/playbooks/use-ai-coding-assistant.md`
- `architecture/playbooks/implement-vertical-slice.md`
- `architecture/playbooks/review-generated-code.md`

## Checklists

Checklists make reviews concrete and repeatable.

- `architecture/checklists/architecture-review-checklist.md`
- `architecture/checklists/service-module-review-checklist.md`
- `architecture/checklists/agent-review-checklist.md`
- `architecture/checklists/worker-review-checklist.md`
- `architecture/checklists/api-review-checklist.md`
- `architecture/checklists/event-review-checklist.md`
- `architecture/checklists/security-review-checklist.md`
- `architecture/checklists/observability-review-checklist.md`
- `architecture/checklists/production-readiness-checklist.md`
- `architecture/checklists/ai-generated-code-review-checklist.md`

## Contracts

Future event contracts will live in `contracts/events/`.

Future OpenAPI contracts will live in `contracts/openapi/`.

Future GraphQL contracts for React Native app-facing APIs will live in `contracts/graphql/`.

Future gRPC/Protobuf contracts for internal module-facing APIs will live in `contracts/grpc/`.

React Native app-facing APIs should be GraphQL wherever suitable. External integration APIs should be REST/OpenAPI. Internal module-facing APIs between business modules should be gRPC/Protobuf. No event, GraphQL API, REST API, or gRPC API should be implemented before its contract exists or before the design explicitly explains why a contract is not required.

## Diagrams And Showcase Material

Future architecture diagrams will live in `architecture/diagrams/`.

Architecture diagrams must use the C4 model with Structurizr DSL as the canonical source format. Mermaid may be used only for lightweight inline diagrams such as simple flows, sequence sketches, state sketches, playbook steps, or local documentation illustrations. See `architecture/adr/0003-diagramming-and-architecture-visualization-strategy.md` and `architecture/standards/diagramming-standard.md`.

- `architecture/diagrams/agentic-ai-template.dsl`: placeholder C4/Structurizr workspace for the system context and container views

Future showcase architecture narratives will live in `architecture/showcase/`.

## Verification

Run `./scripts/verify-docs.sh --foundation` before reviewing documentation-foundation changes. After implementation starts, run `./scripts/verify-docs.sh` for documentation integrity.

Future learning notes will live in `docs/learning-notes/`.

Future demo scripts and walkthroughs will live in `docs/demos/`.

## Conceptual Business Modules

Placeholder conceptual modules are:

- User / Account Profile
- Intake / Request Capture
- Source / Input Processing
- Assessment / Rules
- AI Orchestration / AI Platform
- Communication / Notification
- Decision & Approval
- Workflow Execution
- Audit & Compliance

These are conceptual placeholders until corresponding service/module design documents are created.

## Conceptual Agents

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

These are conceptual placeholders until corresponding agent design documents are created.

## Human Approval Gate

Any architecture, workflow, agent, worker, tool, event, API, or UI that can lead to a legally or financially binding action must include a human approval gate and audit trail.
