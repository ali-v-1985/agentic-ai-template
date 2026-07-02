# AI Assistant Operating Rules

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Required Workflow

For every non-trivial task, an AI assistant must:

1. Read the required project documents.
2. Inspect existing files before proposing changes.
3. Identify the affected module, agent, worker, tool, event, API, or document type.
4. Check whether an ADR exists for decisions that affect architecture.
5. Use the relevant standard and template.
6. Keep changes narrowly scoped.
7. Generate or update tests when implementation code is changed.
8. Update documentation when behavior, boundaries, contracts, or workflow changes.
9. Run relevant verification steps when tools are available.
10. Report what changed, what was verified, and what remains unverified.

## Prohibited Actions

- Do not generate backend source code before the documentation foundation is approved.
- Do not generate Spring Boot code before a module design exists for the requested slice.
- Do not implement agents before an agent design document exists.
- Do not implement tools before a tool design document exists.
- Do not implement workers before a worker design document exists.
- Do not create event, GraphQL API, REST API, or gRPC API contracts without using the contract templates.
- Do not bypass human approval gates for convenience.
- Do not place business logic inside AI prompts when deterministic code is appropriate.
- Do not let agents directly mutate core business state unless a service boundary explicitly permits it.
- Do not use LLM output as a source of truth without validation, provenance, and review rules.
- Do not introduce new frameworks, runtime dependencies, infrastructure, or architectural patterns without checking whether an ADR is required.

## Generated Output Quality

Generated work must be specific, reviewable, and traceable. Prefer concrete rules over general advice. Name files, modules, contracts, events, commands, tests, prompts, and affected documents explicitly.

When uncertain, state the uncertainty instead of inventing content. If a referenced file is missing, report that it is missing and continue with available documents.

## Required Design Coverage

Every generated design should explain:

- problem being solved
- owning module or boundary
- inputs and outputs
- state changes
- events emitted or consumed
- human approval requirements
- observability requirements
- security considerations
- tests and evaluation approach
- open questions

## Reporting Rule

Final reports from AI assistants must state the scope of changes, verification performed, and any remaining risk. They must not imply implementation exists when only documentation exists.
