# Testing Standard

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This standard defines current documentation-phase checks and future implementation test expectations.

## Documentation-Phase Checks

- Verify required foundation documents exist.
- Verify root docs still state that application code has not started.
- Verify human approval policy language is preserved.
- Verify technology direction is explicit and source-linked.
- Verify no implementation files are introduced during documentation-only work.

## Future Required Test Levels

- Unit tests for deterministic business rules and validation.
- Integration tests for persistence, messaging, APIs, and external tool adapters.
- Contract tests for app-facing GraphQL APIs, external REST/OpenAPI APIs, internal gRPC/Protobuf APIs, and events.
- Architecture tests for module dependency rules.
- Approval-gate tests for allowed, denied, missing, expired, and audit-failure cases.
- Agent evaluations for prompt behavior, tool-use behavior, refusals, and hallucination controls.
- RAG evaluations for retrieval quality, provenance, freshness, and citation behavior.
- Python-based evaluation harnesses for agents, prompts, model adapters, and RAG flows wherever practical.
- Generated-code review tests for regression coverage around AI-authored changes.

## Prohibited Practices

- Do not rely only on manual testing for approval-sensitive behavior.
- Do not use mocked approvals as proof that real approval audit exists.
- Do not accept agent behavior without evaluation fixtures.
- Do not implement Python agent, RAG, or evaluation harnesses without a reviewed design and test plan.
- Do not skip contract checks when GraphQL APIs, REST APIs, gRPC APIs, or events cross module boundaries.

## Review Expectations

Every future design must include a test plan proportional to risk. Reviewers must verify that tests cover failure modes, security, observability, approval gates, and generated-code risks.

Use the test plan template and relevant review checklist.

Python AI tests and evaluation harnesses must also follow `architecture/standards/python-ai-runtime-standard.md`.

## Related Documents

- `architecture/templates/test-plan-template.md`
- `architecture/checklists/ai-generated-code-review-checklist.md`
- `architecture/checklists/architecture-review-checklist.md`
