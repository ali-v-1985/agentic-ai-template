# Spring Boot Standard

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Scope

This standard applies to future Spring Boot backend implementation. It does not authorize creating Spring Boot files during documentation foundation phase.

Checked on 2026-07-01: Spring Boot 4.1.0 is the project baseline shown by the official Spring Boot project page. Source: https://spring.io/projects/spring-boot/

Java/JDK 25 is the backend JVM toolchain baseline. Future implementation must validate Java 25 against Spring Boot 4.1.0, Kotlin 2.4.0, Gradle, Spring AI, and required dependencies before creating build files or backend code.

## Required Practices

- Use constructor injection for dependencies.
- Use Java/JDK 25 for future Gradle toolchains, local runtimes, CI jobs, and backend container images unless an ADR changes it.
- Bind configuration through typed configuration properties.
- Keep environment-specific values in profiles or external configuration, not in source code.
- Validate external input at API and service boundaries.
- Keep controller, service, repository, worker, tool, and agent integration responsibilities distinct.
- Keep transactions in deterministic service boundaries, not in controllers, prompts, or agents.
- Use Actuator and Micrometer conventions when observability is implemented.
- Make approval-sensitive endpoints and workers fail closed when approval state is missing or invalid.
- Document every runtime dependency and check whether an ADR is required before introducing it.

## Prohibited Practices

- Do not generate Spring Boot code before a service/module design exists.
- Do not put business rules in controllers.
- Do not let agents write directly through repositories.
- Do not expose actuator, debug, or operational endpoints without an explicit security decision.
- Do not rely on default profile behavior for approval-sensitive actions.

## Review Expectations

Future Spring Boot reviews must check configuration, layering, transactions, validation, dependency policy, observability, security, and approval-gate behavior.

Use the service/module template for backend modules and the production-readiness checklist before demos that resemble deployment.

## Related Documents

- `architecture/templates/service-module-template.md`
- `architecture/templates/api-contract-template.md`
- `architecture/checklists/service-module-review-checklist.md`
- `architecture/checklists/production-readiness-checklist.md`
