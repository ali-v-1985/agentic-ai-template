#!/usr/bin/env bash
set -eu

mode="${1:-integrity}"

case "$mode" in
    integrity|--integrity|foundation|--foundation)
        ;;
    *)
        echo "Usage: ./scripts/verify-docs.sh [--integrity|--foundation]" >&2
        exit 2
        ;;
esac

required_files="
README.md
.gitignore
AGENTS.md
CLAUDE.md
AI_BOOTSTRAP.md
HUMAN_BOOTSTRAP.md
ARCHITECTURE_INDEX.md
CONTRIBUTING.md
.codex/agents/lead-architect.toml
.codex/agents/backend-engineer.toml
.codex/agents/frontend-engineer.toml
.codex/agents/ai-engineer.toml
.codex/agents/qa-engineer.toml
.codex/agents/devops-engineer.toml
.codex/agents/security-reviewer.toml
.codex/agents/documentation-reviewer.toml
.claude/agents/lead-architect.md
.claude/agents/backend-engineer.md
.claude/agents/frontend-engineer.md
.claude/agents/ai-engineer.md
.claude/agents/qa-engineer.md
.claude/agents/devops-engineer.md
.claude/agents/security-reviewer.md
.claude/agents/documentation-reviewer.md
prompts/README.md
prompts/templates/design-task-prompt.md
prompts/templates/implementation-task-prompt.md
prompts/templates/review-task-prompt.md
architecture/glossary.md
architecture/constitution/000-project-constitution.md
architecture/constitution/001-product-purpose.md
architecture/constitution/002-architecture-principles.md
architecture/constitution/003-technology-direction.md
architecture/constitution/004-ai-engineering-principles.md
architecture/constitution/005-agent-worker-service-boundaries.md
architecture/constitution/006-human-approval-policy.md
architecture/constitution/007-ai-assistant-operating-rules.md
architecture/adr/0001-ai-orchestration-framework.md
architecture/adr/0002-frontend-and-app-api-strategy.md
architecture/adr/0003-diagramming-and-architecture-visualization-strategy.md
architecture/standards/agent-design-standard.md
architecture/standards/api-contract-standard.md
architecture/standards/diagramming-standard.md
architecture/standards/documentation-standard.md
architecture/standards/event-contract-standard.md
architecture/standards/kotlin-coding-standard.md
architecture/standards/modular-monolith-standard.md
architecture/standards/observability-standard.md
architecture/standards/python-ai-runtime-standard.md
architecture/standards/react-native-frontend-standard.md
architecture/standards/security-standard.md
architecture/standards/service-module-design-standard.md
architecture/standards/spring-boot-standard.md
architecture/standards/testing-standard.md
architecture/standards/tool-design-standard.md
architecture/standards/worker-design-standard.md
architecture/templates/adr-template.md
architecture/templates/agent-template.md
architecture/templates/api-contract-template.md
architecture/templates/design-document-template.md
architecture/templates/event-contract-template.md
architecture/templates/service-module-template.md
architecture/templates/test-plan-template.md
architecture/templates/tool-template.md
architecture/templates/worker-template.md
architecture/playbooks/create-adr.md
architecture/playbooks/design-agent.md
architecture/playbooks/design-api-contract.md
architecture/playbooks/design-event-contract.md
architecture/playbooks/design-service-module.md
architecture/playbooks/design-tool.md
architecture/playbooks/design-worker.md
architecture/playbooks/implement-vertical-slice.md
architecture/playbooks/review-generated-code.md
architecture/playbooks/use-ai-coding-assistant.md
architecture/checklists/agent-review-checklist.md
architecture/checklists/ai-generated-code-review-checklist.md
architecture/checklists/api-review-checklist.md
architecture/checklists/architecture-review-checklist.md
architecture/checklists/event-review-checklist.md
architecture/checklists/observability-review-checklist.md
architecture/checklists/production-readiness-checklist.md
architecture/checklists/security-review-checklist.md
architecture/checklists/service-module-review-checklist.md
architecture/checklists/worker-review-checklist.md
architecture/designs/vertical-slices/example-vertical-slice.md
architecture/designs/service-modules/example-service-module.md
architecture/test-plans/example-vertical-slice-test-plan.md
architecture/diagrams/agentic-ai-template.dsl
scripts/verify-docs.sh
"

for file in $required_files; do
    if [ ! -f "$file" ]; then
        echo "Missing required file: $file" >&2
        exit 1
    fi
done

if [ "$mode" = "foundation" ] || [ "$mode" = "--foundation" ]; then
    unexpected_files=""
    while IFS= read -r -d '' file; do
        file=${file#./}
        case "$file" in
            *.md|*.dsl|.gitignore|.codex/agents/*.toml|.claude/agents/*.md|scripts/verify-docs.sh)
                ;;
            *)
                unexpected_files="${unexpected_files}
$file"
                ;;
        esac
    done < <(find . \
        -path ./.git -prune -o \
        -path ./.agents -prune -o \
        -path ./.air -prune -o \
        -type f -print0)

    if [ -n "$unexpected_files" ]; then
        echo "Unexpected non-documentation files found during documentation foundation phase:" >&2
        echo "$unexpected_files" >&2
        exit 1
    fi
fi

if ! grep -q "documentation foundation" README.md; then
    echo "README.md must preserve documentation-foundation language." >&2
    exit 1
fi

if ! grep -q "@AI_BOOTSTRAP.md" CLAUDE.md; then
    echo "CLAUDE.md must import AI_BOOTSTRAP.md." >&2
    exit 1
fi

if ! grep -q "@AGENTS.md" CLAUDE.md; then
    echo "CLAUDE.md must import AGENTS.md." >&2
    exit 1
fi

if ! grep -q "template placeholders" CLAUDE.md; then
    echo "CLAUDE.md must preserve template placeholder guidance." >&2
    exit 1
fi

for agent_file in .claude/agents/*.md; do
    description_line=$(grep -m 1 "^description:" "$agent_file")
    if ! printf "%s\n" "$description_line" | grep -q "Use only when the user explicitly asks"; then
        echo "Claude subagent description must preserve explicit-only activation language: $agent_file" >&2
        exit 1
    fi
    if printf "%s\n" "$description_line" | grep -q "Use when asked for"; then
        echo "Claude subagent description must not use broad automatic delegation language: $agent_file" >&2
        exit 1
    fi
done

if ! grep -q ".claude/agents" ARCHITECTURE_INDEX.md; then
    echo "ARCHITECTURE_INDEX.md must list Claude Code role subagents." >&2
    exit 1
fi

if ! grep -qi "human approval" architecture/constitution/006-human-approval-policy.md; then
    echo "Human approval policy language is missing or unexpectedly changed." >&2
    exit 1
fi

if ! grep -q "Structurizr DSL" architecture/adr/0003-diagramming-and-architecture-visualization-strategy.md; then
    echo "Diagramming ADR must preserve Structurizr DSL decision." >&2
    exit 1
fi

if ! grep -q "## Checked Compatibility Notes" architecture/constitution/003-technology-direction.md; then
    echo "Technology direction must include checked compatibility notes." >&2
    exit 1
fi

if ! grep -q "Checked on " architecture/constitution/003-technology-direction.md; then
    echo "Technology direction must include a checked date for compatibility/source claims." >&2
    exit 1
fi

required_technology_sources="
https://kotlinlang.org/docs/releases.html
https://spring.io/projects/spring-boot/
https://docs.spring.io/spring-ai/reference/getting-started.html
https://openjdk.org/projects/jdk/25/
https://docs.langchain.com/oss/python/langchain/overview
https://docs.langchain.com/oss/python/langgraph/overview
"

for source in $required_technology_sources; do
    if ! grep -q "$source" architecture/constitution/003-technology-direction.md; then
        echo "Technology direction is missing required source link: $source" >&2
        exit 1
    fi
done

if [ "$mode" = "foundation" ] || [ "$mode" = "--foundation" ]; then
    echo "Documentation foundation checks passed."
else
    echo "Documentation integrity checks passed."
fi
