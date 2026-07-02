# Security Review Checklist

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

Use this checklist for security, privacy, AI safety, and approval enforcement reviews. Answer each item yes, no, or not applicable.

## Secrets And Access

- [ ] Are secrets kept out of source code, logs, prompts, fixtures, and documentation examples?
- [ ] Are least-privilege permissions defined for services, workers, agents, tools, databases, queues, and external APIs?
- [ ] Are authentication and authorization checks explicit?
- [ ] Are privileged operations auditable?

## PII And Data Protection

- [ ] Are user details, domain documents, financial data where applicable, regulated data, communications, and approval records classified as sensitive where relevant?
- [ ] Are retention, deletion, redaction, and access rules defined?
- [ ] Is unnecessary data collection avoided?
- [ ] Are test fixtures privacy-safe?

## Prompt Injection And Tool Abuse

- [ ] Are untrusted external sources, documents, messages, retrieved content, and user messages treated as potentially hostile?
- [ ] Are prompt-injection controls defined?
- [ ] Are tools protected by validation, authorization, side-effect classification, and approval gates?
- [ ] Are model and tool failures handled safely?

## Human Approval And Audit

- [ ] Is human approval required before `[APPROVAL_ACTION_1]`, `[APPROVAL_ACTION_2]`, `[APPROVAL_ACTION_3]`, sending legally or financially sensitive external communication, or other project-specific approval-sensitive actions?
- [ ] Can no prompt, default config, test fixture, retry, event, or API bypass approval?
- [ ] Are audit records tamper-resistant enough for the use case?
- [ ] Does the system fail closed when audit writing fails for approval-sensitive behavior?

## Dependency And Operational Risk

- [ ] Are new runtime dependencies reviewed?
- [ ] Are external model/provider risks documented?
- [ ] Are rate limit, abuse, and denial-of-service risks considered?
- [ ] Are security tests or manual checks planned?
