# Agentic AI Template

Agentic AI Template is a reusable documentation-first scaffold for agentic AI and AI-assisted software engineering projects.

Use this repository as the starting point for a new product or showcase project. Replace the placeholder domain, modules, agents, approval-sensitive actions, and design examples before implementation work begins.

## Purpose

This template demonstrates practical engineering around:

- agentic AI
- AI agent orchestration
- Spring AI
- Python-based AI agent development
- tool calling
- retrieval augmented generation
- AI evaluation workflows
- human-in-the-loop workflows
- event-driven architecture
- Kotlin backend development
- modular monolith architecture
- future microservice extraction
- AI-assisted software development workflows
- autonomous coding and iteration with AI agents

The template is intentionally documentation-first. Its first goal is to provide an engineering operating system that guides future human engineers and AI coding assistants.

## Template Setup

When creating a new project from this template:

1. Rename the project in `README.md`, `AGENTS.md`, `CLAUDE.md`, `AI_BOOTSTRAP.md`, `HUMAN_BOOTSTRAP.md`, and `ARCHITECTURE_INDEX.md`.
2. Replace `[PROJECT_NAME]`, `[PROJECT_DOMAIN]`, `[PRIMARY_USER]`, `[CORE_ENTITY]`, `[EXAMPLE_CAPABILITY]`, and related placeholders.
3. Update `architecture/constitution/001-product-purpose.md` with the real product purpose, boundaries, and non-goals.
4. Update `architecture/glossary.md` with real domain terms.
5. Replace placeholder design, test-plan, and diagram files with project-specific drafts.
6. Re-run `./scripts/verify-docs.sh --foundation`.

## Current Status

The project has a documentation foundation in place.

Do not create application source code yet. Do not create backend code yet. Do not create Spring Boot code yet. Do not create React Native frontend code yet. Do not create Python agent or RAG code yet. Do not create agents yet.

The repository establishes constitution files, standards, templates, playbooks, prompts, role-agent definitions, and checklists that future humans and AI coding assistants must follow. The next work for a project created from this template is design-first vertical slice planning, not application implementation.

## Technology Direction

Initial technology constraints:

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

Do not silently change these versions or technologies. If a version is unavailable, incompatible, unreleased, or problematic, document the issue and resolve it through an explicit decision.

Kotlin and Spring Boot are the direction for the core backend modular monolith. Python is the preferred direction for AI-agent implementation, RAG pipelines, model/provider adapters, prompt and agent evaluation harnesses, and AI experiments wherever the boundary allows it. Future designs must make the Python/Kotlin boundary explicit through reviewed service, tool, API, event, or worker contracts.

Java/JDK 25 is the backend JVM toolchain baseline. Future Gradle toolchains, local runtimes, CI, and container images must use that baseline unless an ADR changes it.

Use the LangChain ecosystem as the baseline Python AI framework family. Use LangChain for common agent, model, tool, prompt, RAG, and evaluation building blocks. Use LangGraph as the default orchestration runtime for stateful, multi-step, long-running, or human-in-the-loop agent workflows.

The future user-facing app should be a React Native app unless a project-specific ADR changes that direction. APIs consumed by that app should use GraphQL wherever suitable, especially for composed app views and workflows spanning multiple modules. REST/OpenAPI remains the direction for external integration APIs, simple resource endpoints, webhooks, operational endpoints, and file-oriented endpoints. Internal module-facing APIs between business modules should be gRPC APIs described with Protobuf contracts. During the modular-monolith phase, implementation may still use in-process adapters where appropriate, but the cross-module contract direction is gRPC/Protobuf unless an ADR says otherwise.

## Architecture Direction

Projects created from this template start as modular monoliths.

The system should be designed so selected modules can later be extracted into microservices if needed. It should not start as a distributed system, and it should not create a microservice per AI agent.

Use this model:

- business modules/services own business capabilities
- workers execute asynchronous jobs
- agents perform reasoning and orchestration
- tools perform deterministic actions
- LLMs reason, summarize, classify, extract, and draft
- humans approve legally or financially binding actions

## Human Approval Policy

The system must never autonomously perform legally or financially binding actions.

Human approval is mandatory before project-specific actions such as:

- `[APPROVAL_ACTION_1]`
- `[APPROVAL_ACTION_2]`
- `[APPROVAL_ACTION_3]`
- sending legally or financially sensitive external communication
- committing to domain-specific obligations with legal, financial, safety, privacy, or compliance impact

Replace these placeholders with concrete actions for the target domain before implementation. This policy applies to application behavior, agent behavior, tool behavior, worker behavior, APIs, events, prompts, tests, and documentation.

## Conceptual Business Modules

Placeholder conceptual modules:

- User / Account Profile
- Intake / Request Capture
- Source / Input Processing
- Assessment / Rules
- AI Orchestration / AI Platform
- Communication / Notification
- Decision & Approval
- Workflow Execution
- Audit & Compliance

These modules are not implemented yet. Replace them with project-specific business modules during design-first planning.

## Conceptual Agents

Placeholder conceptual agents:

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

These agents are not implemented yet. Replace or remove them during project-specific agent design.

## Repository Map

```text
AI_BOOTSTRAP.md                 Instructions for AI coding assistants
AGENTS.md                       Repository-level Codex instructions
CLAUDE.md                       Repository-level Claude Code instructions
HUMAN_BOOTSTRAP.md              Onboarding guide for human engineers
ARCHITECTURE_INDEX.md           Navigation point for architecture documents
CONTRIBUTING.md                 Contribution and review workflow
README.md                       Project overview
architecture/glossary.md        Shared domain and architecture terminology
architecture/constitution/      Durable project rules
architecture/standards/         Engineering standards
architecture/templates/         Document and contract templates
architecture/playbooks/         Repeatable workflows
architecture/checklists/        Review checklists
architecture/designs/           Draft and approved future design documents
architecture/test-plans/        Draft and approved future test plans
architecture/diagrams/          C4/Structurizr architecture diagram sources
.codex/agents/                  Project-scoped Codex role agents
.claude/agents/                 Project-scoped Claude Code role subagents
prompts/                        Source-controlled prompt templates and task prompts
scripts/verify-docs.sh          Documentation verification command
```

Future ADRs live in `architecture/adr/`. Future application, contract, infrastructure, experiment, diagram, showcase, learning-note, and demo directories should be created only when they contain approved documentation, contracts, or implementation artifacts.

Future architecture diagrams should use the C4 model with Structurizr DSL as the canonical source under `architecture/diagrams/`. Mermaid is allowed for lightweight inline diagrams only.

The placeholder vertical-slice planning package is a scaffold only. It is not approved for implementation and must be replaced with project-specific design documentation.

Run `./scripts/verify-docs.sh --foundation` before reviewing documentation-foundation changes. After implementation starts, run `./scripts/verify-docs.sh` for documentation integrity.

## For AI Coding Assistants

Start with `AI_BOOTSTRAP.md`. Codex also uses `AGENTS.md`; Claude Code also uses `CLAUDE.md`. Follow the required reading order. Do not generate code before the relevant design, standard, template, and review checklist exist.

## For Human Engineers

Start with `HUMAN_BOOTSTRAP.md`. Use `ARCHITECTURE_INDEX.md` to find the relevant rules, standards, templates, playbooks, and checklists.
