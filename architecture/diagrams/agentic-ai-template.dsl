workspace "Agentic AI Template" "Placeholder C4 workspace for a project created from Agentic AI Template." {
    model {
        primaryUser = person "Primary User" "Placeholder user role for [PROJECT_NAME]."
        maintainer = person "Maintainer" "Human engineer or reviewer responsible for architecture, implementation, and approval-policy review."

        externalSources = softwareSystem "External Sources" "Placeholder websites, feeds, documents, messages, APIs, uploaded files, or third-party systems."
        modelProviders = softwareSystem "Model Providers" "External LLM and embedding providers used by future AI workflows."
        communicationTargets = softwareSystem "External Communication Targets" "Placeholder external recipients or systems reached only through reviewed and approved workflows."

        targetSystem = softwareSystem "[PROJECT_NAME]" "Placeholder system for [PROJECT_DOMAIN] with human approval gates." {
            mobileApp = container "React Native App" "Future user-facing mobile app for workflow review and approvals." "React Native"
            appApi = container "App API" "Future app-facing API layer. GraphQL wherever suitable for React Native workflows." "GraphQL"
            modularMonolith = container "Backend Modular Monolith" "Core business modules and deterministic services." "Kotlin, Spring Boot" {
                userProfile = component "User Profile Module" "Placeholder module for primary user context, preferences, permissions, and constraints." "Business module"
                assessmentRules = component "Assessment / Rules Module" "Placeholder module for advisory assessments, validation rules, evidence references, and audit references." "Business module"
                decisionApproval = component "Decision & Approval Module" "Placeholder module for approval-sensitive decisions and audit coordination." "Business module"
                exampleService = component "[EXAMPLE_CAPABILITY] Service" "Placeholder deterministic service for validated workflow state and fail-closed approval handling." "Service"
            }
            pythonAiRuntime = container "Python AI Runtime" "Future AI agents, LangGraph workflows, RAG pipelines, model adapters, and evaluations." "Python, LangChain, LangGraph"
            database = container "PostgreSQL" "Future owned business state, metadata, and audit records." "PostgreSQL"
            messageBus = container "Event Infrastructure" "Future asynchronous events and worker triggers." "Kafka or equivalent"
        }

        primaryUser -> mobileApp "Uses"
        maintainer -> modularMonolith "Reviews designs, code, tests, and operational behavior"
        mobileApp -> appApi "Requests app workflows and approval actions" "GraphQL"
        appApi -> modularMonolith "Calls reviewed backend services"
        modularMonolith -> database "Reads and writes owned business state and audit records"
        modularMonolith -> messageBus "Publishes and consumes events"
        modularMonolith -> pythonAiRuntime "Requests reviewed AI workflows through contracts"
        pythonAiRuntime -> modelProviders "Calls models through reviewed adapters"
        pythonAiRuntime -> externalSources "Retrieves or processes source-backed evidence through tools"
        modularMonolith -> externalSources "Uses reviewed deterministic adapters where needed"
        modularMonolith -> communicationTargets "Sends external communication only after required approval gates"
        modularMonolith -> primaryUser "Requests human approval before legally or financially binding actions"

        assessmentRules -> userProfile "Reads primary user context through reviewed contracts where needed"
        assessmentRules -> exampleService "Delegates workflow state and validation"
        exampleService -> decisionApproval "Requests approval and writes durable audit records before approval-sensitive actions"
        exampleService -> database "Stores owned metadata, audit references, and display eligibility"
        exampleService -> pythonAiRuntime "Requests advisory drafting or extraction through reviewed AI contracts"
        decisionApproval -> database "Stores durable audit and approval records"
    }

    views {
        systemContext targetSystem "system-context" "Placeholder system context for [PROJECT_NAME]." {
            include targetSystem
            include primaryUser
            include maintainer
            include externalSources
            include modelProviders
            include communicationTargets
            autolayout lr
        }

        container targetSystem "container-view" "Placeholder container view for future [PROJECT_NAME] implementation." {
            include *
            autolayout lr
        }

        component modularMonolith "example-capability-component-view" "Placeholder component view for [EXAMPLE_CAPABILITY]." {
            include userProfile
            include assessmentRules
            include exampleService
            include decisionApproval
            include database
            include pythonAiRuntime
            autolayout lr
        }

        theme default
    }
}
