# ADR 0003: Diagramming And Architecture Visualization Strategy

Status: Accepted
Owner: Template maintainers
Last reviewed: 2026-07-02

## Context

Agentic AI Template needs architecture diagrams that are useful to humans and producible by AI coding assistants. The project needs a diagram approach for conceptual architecture, module boundaries, agent/worker/tool relationships, approval gates, future deployment views, and implementation planning.

The diagram source must be text-based, reviewable in version control, compatible with documentation-first work, and suitable for future automated validation or rendering.

Checked on 2026-07-01:

- The C4 model describes software architecture using context, container, component, and code/detail views and is notation/tool independent. Source: https://c4model.com/
- Structurizr DSL is a text-based way to define a software architecture model and views. Source: https://docs.structurizr.com/dsl
- Structurizr CLI can export diagrams to formats including Mermaid, PlantUML/C4-PlantUML, DOT, D2, and others. Source: https://docs.structurizr.com/cli/export
- Mermaid provides Markdown-friendly diagrams, but Mermaid C4 syntax is marked experimental and subject to change. Source: https://mermaid.js.org/syntax/c4.html
- C4-PlantUML provides C4 diagrams using PlantUML and is useful as a rendering/export target. Source: https://github.com/plantuml-stdlib/C4-PlantUML

## Scope

This decision selects the architecture diagram framework and canonical source format for future Agentic AI Template architecture diagrams.

## Non-Goals

- This does not create application code, infrastructure, contracts, or generated images.
- This does not require installing diagram rendering tools during the documentation foundation phase.
- This does not require every document to include a diagram.
- This does not decide a hosted diagram service, CI rendering pipeline, or image publishing workflow.

## Decision

Use the C4 model as the primary architecture visualization framework.

Use Structurizr DSL as the canonical source format for architecture diagrams under `architecture/diagrams/`.

Use Mermaid only for lightweight inline diagrams where a full C4 model would be unnecessary, such as simple flows, sequence sketches, state sketches, playbook steps, or local documentation illustrations.

Do not use Mermaid C4 syntax as the canonical architecture diagram source while Mermaid C4 remains experimental.

Use PlantUML/C4-PlantUML, Mermaid, SVG, PNG, or other render formats only as generated or export targets unless a later ADR changes the source-of-truth rule.

## Alternatives Considered

- Mermaid-only diagrams: rejected as the canonical architecture approach because Mermaid is excellent for lightweight documentation diagrams but its C4 syntax is experimental and less suited to maintaining a reusable architecture model.
- C4-PlantUML as canonical source: rejected as the default because Structurizr DSL gives the project a C4-native model that can be exported to PlantUML/C4-PlantUML when needed.
- Free-form diagrams or image-only diagrams: rejected because they are harder for AI coding assistants to produce, review, diff, and keep synchronized with architecture documents.
- Structurizr DSL without C4 discipline: rejected because the project needs a consistent view model, not just a diagram syntax.

## Consequences

### Positive

- Gives future humans and AI coding assistants a clear diagram language and source-of-truth format.
- Keeps architecture diagrams text-based and reviewable.
- Supports C4 views for system context, containers, components, dynamic behavior, and deployment planning.
- Allows Mermaid for small local diagrams without weakening the architecture model.
- Keeps export/rendering choices flexible.

### Negative

- Future contributors must learn enough C4 and Structurizr DSL to create useful diagrams.
- Rendering may require the Structurizr CLI or compatible tooling when generated images are needed.
- The project needs a diagram standard before diagrams become widespread.

### Risks

- Risk: diagrams drift from architecture documents.
  Mitigation: architecture reviews must check diagrams against ADRs, standards, designs, contracts, and approval behavior.
- Risk: agents create decorative diagrams that do not add architecture value.
  Mitigation: diagrams must have a stated purpose, owner, and related source documents.
- Risk: generated exports are mistaken for editable source.
  Mitigation: Structurizr DSL is the canonical source; exports must be treated as generated artifacts unless another ADR changes this.

## Affected Areas

- Modules: all future module and system design documentation.
- Agents/workers/tools: future diagrams that show agent, worker, tool, LLM, and human approval boundaries.
- APIs/events/contracts: future diagrams that show GraphQL, REST/OpenAPI, gRPC/Protobuf, and event relationships.
- Data/persistence: future diagrams that show persistence ownership, data flow, and sensitive data boundaries.
- Infrastructure: future deployment and runtime diagrams.

## Human Approval Impact

This decision does not change the human approval policy.

Future diagrams that show workflows touching legally or financially binding behavior must show human approval gates and audit boundaries explicitly.

## Observability

This decision does not introduce runtime observability behavior.

Future diagrams should show correlation, audit, telemetry, and operational boundaries when those concerns are relevant to the view.

## Security And Privacy

Diagram sources must not include secrets, credentials, private domain documents, personal financial data, regulated data, or sensitive user details.

Future diagrams that show sensitive data movement must identify trust boundaries, authorization boundaries, and approval/audit boundaries where relevant.

## Verification

Future documentation reviews must verify:

- architecture diagrams use C4 views where appropriate
- Structurizr DSL files are the canonical source under `architecture/diagrams/`
- Mermaid diagrams are limited to lightweight inline diagrams
- generated exports are not edited as source
- diagrams match ADRs, standards, designs, contracts, and approval policy
- approval-sensitive workflows show human approval gates and audit boundaries

Future tooling may add Structurizr validation, export checks, or documentation link checks.

## Supersession

No ADRs are superseded.

## Open Questions

- Should generated diagram exports be committed, ignored, or published only in generated documentation?
- Should the project use Structurizr Lite, Structurizr CLI exports, or another rendering workflow?
- What minimum diagram set is required before the first vertical slice implementation?

## Review History

- 2026-07-01: Accepted after user direction to lock on a diagram framework that AI coding assistants can produce.
