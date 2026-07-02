# AI-Generated Code Review Checklist

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

Use this checklist for future AI-generated code, tests, prompts, contracts, configuration, or infrastructure. Answer each item yes, no, or not applicable.

## Provenance And Scope

- [ ] Is the user request clear?
- [ ] Did the AI assistant read the required project documents?
- [ ] Is the generated change limited to the requested scope?
- [ ] Are unrelated changes absent or clearly justified?
- [ ] Are required ADRs, designs, standards, templates, and checklists cited?

## Architecture Fit

- [ ] Does the change preserve the modular monolith?
- [ ] Are business module, service, worker, agent, tool, LLM, and human responsibilities respected?
- [ ] Does AI agent, RAG, model-adapter, or evaluation code use Python where practical, or justify a different runtime?
- [ ] Does generated AI orchestration code use the LangChain ecosystem and LangGraph where stateful orchestration is needed?
- [ ] Do Python components integrate through reviewed backend contracts rather than bypassing service ownership?
- [ ] Does deterministic code own validation, state transitions, authorization, and approval enforcement?
- [ ] Are GraphQL, REST, gRPC, and event contracts reviewed where required?

## Tests And Evaluation

- [ ] Are meaningful tests included or updated?
- [ ] Do tests cover success, failure, validation, authorization, and edge cases?
- [ ] Are agent, prompt, RAG, or tool evaluations included where relevant?
- [ ] Are generated tests reviewed for shallow assertions or duplicated implementation logic?

## Human Approval And Audit

- [ ] Does the change preserve approval gates for `[APPROVAL_ACTION_1]`, `[APPROVAL_ACTION_2]`, `[APPROVAL_ACTION_3]`, sending legally or financially sensitive external communication, and other project-specific approval-sensitive actions?
- [ ] Does no generated code, prompt, fixture, retry, API, event, or configuration bypass approval?
- [ ] Are audit records created and linked to relevant actions?
- [ ] Does approval-sensitive behavior fail closed?

## Security And Observability

- [ ] Are secrets, PII, authorization, prompt injection, dependency, and tool abuse risks addressed?
- [ ] Are logs, metrics, traces, correlation IDs, audit records, and alerts included where relevant?
- [ ] Does generated output avoid leaking prompts, secrets, credentials, or sensitive documents?
- [ ] Were relevant verification commands run and reported?
