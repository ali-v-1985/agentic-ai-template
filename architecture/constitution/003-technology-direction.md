# Technology Direction

Status: Active
Owner: Template maintainers
Last reviewed: 2026-07-02

## Baseline Technology Constraints

Future implementation work must start from these constraints:

- Kotlin
- Java/JDK 25
- Kotlin 2.4.0
- Gradle Kotlin DSL
- Spring Boot 4.1.0
- Spring AI
- React Native for the future user-facing app
- Python for AI agent development, RAG, evaluations, and AI experiments wherever practical
- LangChain ecosystem for Python AI framework and orchestration
- GraphQL for React Native app-facing APIs wherever suitable
- REST/OpenAPI for external integration and operational APIs
- gRPC/Protobuf for internal module-facing APIs
- PostgreSQL
- Kafka or equivalent event/message infrastructure
- Docker
- Kubernetes later

Do not silently change these versions or technologies. If a version is unavailable, incompatible, unreleased, unsupported, or problematic, document the issue and resolve it through an explicit decision.

## Checked Compatibility Notes

Checked on 2026-07-01:

- Kotlin documentation lists Kotlin 2.4.0 as released on June 3, 2026 and states that Kotlin JVM standard library release line 2.4 has an 18-month support window. Source: https://kotlinlang.org/docs/releases.html
- The official Spring Boot project page currently identifies Spring Boot 4.1.0. Source: https://spring.io/projects/spring-boot/
- The Spring AI getting started documentation currently identifies Spring AI 2.0.0 and states that Spring AI 2.0.x supports Spring Boot 4.0.x and 4.1.x. Source: https://docs.spring.io/spring-ai/reference/getting-started.html
- Spring Boot 4.1.0 is the compatibility target for the JVM backend, and Java/JDK 25 must be validated against Spring Boot, Kotlin, Gradle, and Spring AI before implementation. Source for Spring Boot baseline: https://spring.io/projects/spring-boot/
- OpenJDK identifies JDK 25 as a released JDK project. Source: https://openjdk.org/projects/jdk/25/
- LangChain documentation positions LangChain as a framework for building agents and applications powered by LLMs. Source: https://docs.langchain.com/oss/python/langchain/overview
- LangGraph documentation positions LangGraph as the orchestration framework for long-running, stateful agents. Source: https://docs.langchain.com/oss/python/langgraph/overview

## Spring AI Version Policy

Spring AI is not pinned yet in the repository. Spring AI 2.0.x is the evidence-backed candidate if the project keeps Spring Boot 4.1.0, but an ADR must choose the exact Spring AI version before implementation.

Spring AI should be treated as the JVM/backend integration candidate, not as a requirement that all agent, RAG, or evaluation work run on the JVM. The ADR must also capture selected model providers, Spring AI modules, Python integration boundaries where relevant, retry behavior, observability expectations, security controls, and evaluation strategy.

## JVM Toolchain Policy

Java/JDK 25 is the backend JVM toolchain baseline. Future Gradle toolchains, local developer runtimes, CI jobs, and backend container images must use Java 25 unless an ADR changes the toolchain baseline.

Any compatibility issue between Java 25, Kotlin 2.4.0, Gradle, Spring Boot 4.1.0, Spring AI, or a required dependency must be documented and resolved before implementation.

## Python AI Development Policy

Python is the preferred language for future AI-agent implementation, RAG pipelines, model/provider adapters, prompt and agent evaluation harnesses, and AI experiments wherever practical.

Kotlin and Spring Boot remain the core backend modular-monolith direction. Python AI components must integrate through reviewed service, tool, API, event, or worker contracts. They must not own core business persistence, bypass deterministic validation, bypass human approval gates, or become unreviewed microservices.

The LangChain ecosystem is selected by `architecture/adr/0001-ai-orchestration-framework.md`. Use LangChain for common agent, model, tool, prompt, RAG, and evaluation building blocks. Use LangGraph as the default orchestration runtime for stateful, multi-step, long-running, or human-in-the-loop agent workflows.

No Python version, package manager, LangChain version, LangGraph version, vector database, or model-provider SDK is pinned yet. Those choices require a design decision, and an ADR is required when they affect architecture, runtime dependencies, deployment, security, persistence, messaging, or approval behavior.

## API Protocol Policy

React Native app-facing APIs should use GraphQL wherever suitable, especially for composed views, nested data, and workflows that span multiple modules.

External integration APIs should use REST APIs described with OpenAPI contracts when GraphQL is not a better fit. REST/OpenAPI remains preferred for webhooks, operational endpoints, simple resource endpoints, and file-oriented endpoints.

Internal module-facing APIs between business modules should be gRPC APIs described with Protobuf contracts. During the modular-monolith phase, in-process adapters may be used where appropriate, but cross-module API design should still treat gRPC/Protobuf as the internal contract direction unless an ADR chooses otherwise.

## Frontend Policy

React Native is the future user-facing app direction. GraphQL is the preferred API style for APIs consumed by that app wherever suitable.

No React Native version, React version, TypeScript version, package manager, GraphQL server library, GraphQL client library, GraphQL code generation tool, or mobile build toolchain is pinned yet. Those choices require a design decision, and an ADR is required when they affect architecture, runtime dependencies, deployment, security, contract strategy, or approval behavior.

## Version Change Policy

An ADR is required before changing:

- Kotlin version
- Java/JDK toolchain version
- Python version, package manager, LangChain/LangGraph version, or AI framework family
- Gradle build model
- Spring Boot version
- Spring AI version
- React Native frontend direction
- React Native, React, TypeScript, GraphQL runtime, GraphQL client, or frontend package manager
- GraphQL, REST/OpenAPI, or gRPC/Protobuf protocol policy
- database technology
- event/message infrastructure
- containerization approach
- Kubernetes timing or deployment architecture
- major library or runtime dependency families

## Documentation Foundation Constraint

Do not create Gradle files, Spring Boot files, React Native files, Python source files, Dockerfiles, Kubernetes manifests, SQL migrations, event schemas, GraphQL schemas, OpenAPI files, Protobuf files, or application source files during documentation foundation work.
