# Diagramming Standard

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This standard applies to future architecture diagrams, workflow diagrams, module diagrams, agent/worker/tool diagrams, deployment diagrams, and lightweight documentation diagrams.

## Required Practices

- Follow `architecture/adr/0003-diagramming-and-architecture-visualization-strategy.md`.
- Use the C4 model for architecture diagrams where context, boundaries, containers, components, deployment, or runtime relationships matter.
- Store canonical Structurizr DSL architecture diagram sources under `architecture/diagrams/`.
- Use Mermaid only for lightweight inline diagrams such as simple flows, sequence sketches, state sketches, playbook steps, or local documentation illustrations, embedded in the document they support.
- Keep all diagram sources text-based and reviewable.
- Name diagrams after the view they represent, such as system context, container, component, dynamic workflow, or deployment view.
- Link diagrams to the relevant ADRs, standards, designs, contracts, and checklists.
- Show business module, service, worker, agent, tool, LLM, human, API, event, and persistence boundaries explicitly when they are relevant.
- Show human approval gates and audit boundaries for workflows that can lead to legally or financially binding behavior.
- Mark generated exports as generated artifacts if SVG, PNG, Mermaid, PlantUML, or other rendered formats are committed later.

## Prohibited Practices

- Do not use image-only diagrams as the architecture source of truth.
- Do not use Mermaid C4 syntax as the canonical architecture diagram source while it remains experimental.
- Do not create decorative diagrams that do not clarify ownership, boundaries, flow, decisions, risks, or implementation planning.
- Do not let diagrams weaken or contradict ADRs, constitution files, standards, contracts, or approval policy.
- Do not include secrets, credentials, private documents, raw prompts with sensitive data, unnecessary PII, or personal financial data in diagram sources.
- Do not edit generated exports as if they were canonical source.

## Review Expectations

Diagram reviews must check purpose, C4 level, source format, ownership, boundary accuracy, approval gates, audit boundaries, security/privacy concerns, and consistency with source documents.

Use the architecture review checklist for broad diagram changes.

## Related Documents

- `architecture/adr/0003-diagramming-and-architecture-visualization-strategy.md`
- `architecture/checklists/architecture-review-checklist.md`
- `architecture/standards/documentation-standard.md`
