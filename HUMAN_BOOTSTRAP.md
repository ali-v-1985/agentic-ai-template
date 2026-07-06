# Human Bootstrap

This file is the starting point for human engineers joining Agentic AI Template or a project created from it.

Agentic AI Template is a reusable documentation-first scaffold. It is intended to demonstrate serious engineering practice around AI-assisted software development, agentic AI, Spring AI, Python-based AI agent and RAG development, modular monolith architecture, event-driven workflows, and human approval gates in a realistic project domain.

The first objective is not to ship application code. The first objective is to establish the engineering operating system that future humans and AI coding assistants must follow.

## Template Setup

When creating a new project from this template:

1. Replace project names in the root bootstrap and navigation documents.
2. Replace `[PROJECT_DOMAIN]`, `[PRIMARY_USER]`, `[CORE_ENTITY]`, and other placeholders.
3. Rewrite `architecture/constitution/001-product-purpose.md` for the real product.
4. Rewrite `architecture/glossary.md` with real domain terms.
5. Replace placeholder modules, agents, approval-sensitive actions, designs, test plans, and diagrams.
6. Run `./scripts/verify-docs.sh --foundation`.

Do not treat placeholder content as approved product design.

## How To Read This Repository

Start with these files:

1. `README.md` for project overview and scope.
2. `ARCHITECTURE_INDEX.md` for navigation.
3. `AI_BOOTSTRAP.md` to understand the rules imposed on AI coding assistants.
4. `AGENTS.md` for repository-level Codex instructions.
5. `CLAUDE.md` for repository-level Claude Code instructions.
6. `CONTRIBUTING.md` for contribution and review workflow.
7. `architecture/glossary.md` for shared terminology.
8. `architecture/constitution/` for permanent project rules.
9. `architecture/adr/` for accepted architecture decisions.
10. `architecture/standards/` for implementation standards.
11. `architecture/templates/` before writing ADRs, designs, contracts, or test plans.
12. `architecture/playbooks/` before starting repeatable engineering work.
13. `architecture/checklists/` before review.

## Engineering Model

Projects created from this template start as modular monoliths.

Business modules own business capabilities. Workers execute asynchronous jobs. Agents perform reasoning and orchestration. Tools perform deterministic actions. LLMs reason, summarize, classify, extract, and draft. Humans approve legally or financially binding actions.

This distinction matters. It prevents the system from becoming a collection of agent-shaped services with unclear ownership and weak auditability.

Kotlin and Spring Boot are the core backend direction. Python is preferred for future AI-agent implementation, RAG pipelines, model/provider adapters, prompt and agent evaluation harnesses, and AI experiments wherever practical. That runtime preference does not change ownership boundaries or human approval requirements.

Java/JDK 25 is the backend JVM toolchain baseline for future Gradle toolchains, local runtimes, CI, and container images unless an ADR changes it.

The baseline Python AI framework family is the LangChain ecosystem. Use LangChain for common agent, model, tool, prompt, RAG, and evaluation building blocks, and use LangGraph as the default orchestration runtime for stateful, multi-step, long-running, or human-in-the-loop agent workflows.

The future user-facing app is React Native unless a project-specific ADR changes it. APIs consumed by that app should use GraphQL wherever suitable. REST/OpenAPI remains appropriate for external integration APIs, webhooks, operational endpoints, simple resource endpoints, and file-oriented endpoints. Internal module-facing APIs between business modules are gRPC/Protobuf unless an ADR chooses otherwise. During the modular-monolith phase, this can still be implemented through in-process adapters where the reviewed contract remains clear.

Future architecture diagrams use the C4 model with Structurizr DSL as the canonical source. Mermaid is reserved for lightweight inline diagrams where a full C4 model is unnecessary.

## Human Approval Policy

The system must never autonomously perform legally or financially binding actions.

Human approval is mandatory before project-specific actions such as:

- `[APPROVAL_ACTION_1]`
- `[APPROVAL_ACTION_2]`
- `[APPROVAL_ACTION_3]`
- sending legally or financially sensitive external communication
- committing to domain-specific obligations with legal, financial, safety, privacy, or compliance impact

When reviewing designs or code, treat this as a hard safety requirement, not a product preference. Replace the placeholder approval actions with concrete domain actions before implementation.

## Working With AI Coding Assistants

Use AI assistants as collaborators, not as unchecked authors.

Before asking an AI assistant to implement anything, point it to `AI_BOOTSTRAP.md` and the relevant standards, templates, playbooks, and checklists. Codex should also use `AGENTS.md`; Claude Code should also use `CLAUDE.md`. Ask it to state which files it read and which rules apply.

For meaningful changes, ask for a design or ADR first. For generated code, review boundaries, tests, observability, security, and human approval behavior before accepting the change.

Do not accept generated architecture that skips traceability. If a decision changes boundaries, persistence, messaging, runtime dependencies, deployment shape, security posture, or human approval behavior, capture it in an ADR.

## Expected Workflow

1. Define the capability or learning goal.
2. Check existing constitution, ADRs, standards, and designs.
3. Create or update an ADR if the decision affects architecture.
4. Create a design document for a module, agent, worker, tool, event, or API.
5. Review the design with the relevant checklist.
6. Implement the smallest useful vertical slice.
7. Add tests and evaluation fixtures appropriate to the risk.
8. Add observability and audit records where behavior crosses boundaries.
9. Update documentation and contracts.
10. Review generated code with the AI-generated code checklist.

## Current Project Phase

The repository has a documentation foundation in place. Application source code, backend code, Spring Boot code, React Native frontend code, Python agent or RAG code, agents, workers, tools, event contracts, API contracts, and infrastructure implementation have not started.

The placeholder vertical-slice planning package is a scaffold only. It must be replaced with a project-specific design package and reviewed with any required contracts, agent/worker/tool designs, ADRs, and test plans before implementation starts.

Run `./scripts/verify-docs.sh --foundation` before reviewing documentation-foundation changes. After implementation starts, run `./scripts/verify-docs.sh` for documentation integrity.
