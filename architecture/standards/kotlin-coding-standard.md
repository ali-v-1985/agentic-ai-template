# Kotlin Coding Standard

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This standard applies to future Kotlin backend code. It does not authorize creating Kotlin or Gradle files during documentation foundation phase.

Checked on 2026-07-01: Kotlin 2.4.0 is the baseline language version from the project technology direction. Source: https://kotlinlang.org/docs/releases.html

Java/JDK 25 is the backend JVM toolchain baseline. Future Gradle Kotlin DSL builds must configure the Java toolchain consistently with that baseline unless an ADR changes it.

## Required Practices

- Use Gradle Kotlin DSL when build files are approved.
- Configure Gradle JVM toolchains for Java 25 when build files are approved.
- Organize packages by business module first, then by layer or concern inside the module.
- Prefer immutable values and explicit domain types over primitive strings and numbers for meaningful business concepts.
- Treat nullability as a design decision. Avoid nullable state when a domain state or result type is clearer.
- Keep DTOs, persistence models, and domain models distinct unless a design explicitly justifies merging them.
- Use deterministic validation for business rules, approval gates, authorization, and state transitions.
- Use precise time, date, money, and measurement types. Do not represent money as floating point values.
- Prefer explicit error/result models at module boundaries.
- Keep coroutine use explicit and reviewed. Do not introduce asynchronous execution only because Kotlin supports it.
- Name tests around behavior and expected outcome, not implementation details.

## Prohibited Practices

- Do not create Kotlin source before the relevant design and checklist exist.
- Do not hide business behavior in extension functions that obscure ownership.
- Do not use nullable values as a substitute for modeled states.
- Do not bypass service boundaries to access another module's persistence.
- Do not encode human approval decisions as booleans without actor, timestamp, and audit context.

## Review Expectations

Future Kotlin reviews must check module ownership, nullability choices, error handling, test coverage, approval-gate enforcement, and whether deterministic code was used instead of prompt logic where appropriate.

Use the service/module template for module designs and the AI-generated code checklist for generated Kotlin.

## Related Documents

- `architecture/templates/service-module-template.md`
- `architecture/templates/test-plan-template.md`
- `architecture/checklists/service-module-review-checklist.md`
- `architecture/checklists/ai-generated-code-review-checklist.md`
