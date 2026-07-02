# Documentation Standard

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This standard applies to architecture, standards, templates, playbooks, checklists, ADRs, designs, contracts, test plans, and AI-generated documentation.

## Required Practices

- Include status, owner, and last-reviewed date in durable documents.
- State scope and non-goals when a document guides future implementation.
- Link related standards, templates, playbooks, checklists, and ADRs.
- Use the diagramming standard when documentation needs architecture diagrams or workflow diagrams.
- Use consistent boundary terms: business module, service, worker, agent, tool, LLM, human approval gate, audit trail, modular monolith.
- Distinguish Kotlin/Spring backend ownership from the Python-first preference for AI-agent, RAG, evaluation, and experimentation work.
- Write rules as reviewable requirements, not vague preferences.
- Mark future-facing guidance clearly when implementation does not exist yet.
- Include human approval impact where a document can affect legally or financially binding behavior.
- Include observability, security, tests or evaluation, risks, and open questions where relevant.
- Use source links and checked dates for external version claims.

## Prohibited Practices

- Do not imply application code exists when only documentation exists.
- Do not introduce new architecture or technology choices silently.
- Do not duplicate policy in weaker wording when linking to the constitution is clearer.
- Do not leave generated documentation detached from the relevant standard or checklist.

## Review Expectations

Documentation reviews must check authority, consistency, links, terminology, approval policy, source-backed version claims, and whether future work has enough structure for humans and AI assistants.

Use the architecture review checklist for broad documentation changes.

## Related Documents

- `architecture/checklists/architecture-review-checklist.md`
- `architecture/templates/design-document-template.md`
- `architecture/playbooks/use-ai-coding-assistant.md`
- `architecture/standards/diagramming-standard.md`
