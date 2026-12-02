# AGENTS.md (project-specific instructions)

> Starter for the project layer. The personal `oop-clean-code-architect` skill supplies the coding philosophy; this file supplies facts about THIS project. Delete what does not apply.

## Overview
- Purpose: <one sentence>
- Stack: <e.g., C# 12 / .NET 8, ASP.NET Core Web API, EF Core, PostgreSQL, React 18 + TypeScript>

## Architecture
- Style: <Clean Architecture / layered / vertical slices / simple>
- Layers and allowed dependency directions: <Domain <- Application <- Infrastructure/API>
- Where things live: <entities in /src/Domain, use cases in /src/Application, ...>

## Conventions
- Naming: <PascalCase types, camelCase locals, `I` prefix for interfaces, ...>
- Error handling: <exceptions vs Result type; ProblemDetails for API errors>
- Validation: <FluentValidation at the edge, invariants in domain>
- DI: <registration via extension methods per feature>
- Logging: <ILogger, structured, no PII>

## Constraints
- Do not add packages without asking.
- Do not change public API contracts without asking.
- <other hard constraints>

## Commands
- Build: <dotnet build>
- Test: <dotnet test>
- Lint/format: <dotnet format --verify-no-changes; npm run lint>
- Architecture tests: <dotnet test --filter Category=Architecture>

## Definition of done
- Builds, tests, and analyzers pass.
- New behavior has tests.
- Follows the oop-clean-code-architect checklist.
