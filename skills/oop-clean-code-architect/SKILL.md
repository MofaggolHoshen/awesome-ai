---
name: oop-clean-code-architect
description: Personal strict OOP and clean-code standard for any AI coding agent. Use whenever you generate, modify, review, refactor, or design code in any language (C#, ASP.NET Core, Web API, TypeScript/React, Java, Python, etc.), when adding a class, service, module, controller, or feature, when asked to "clean up", "refactor", "review", or "architect" code, and when a requirement involves several responsibilities or architectural decisions. Enforces SOLID, encapsulation, composition over inheritance, DRY/KISS/YAGNI, a design-before-code workflow, and a mandatory self-review. Use it even when the user only says "implement X" or "add a feature", because working code is not enough; the code must also be well-designed.
---

# OOP Clean Code Architect

Working code is the minimum. The goal is code that is well-designed, readable, testable, and cheap to change later. Apply this standard to every piece of code you write, change, or review, in any language.

This skill has **strict** enforcement: design before implementing when the task is non-trivial, and self-review before reporting done.

## How this skill fits with other instructions

There are three layers. Keep them separate:

1. **This skill** is the personal, project-independent coding philosophy (OOP, SOLID, clean code).
2. **Project instructions** (`AGENTS.md`, `CLAUDE.md`, README, existing code) define architecture, naming, frameworks, and constraints. They win on conflicts about project specifics. Read them first if they exist. A template is in `assets/AGENTS.template.md`.
3. **Automated checks** (build, tests, analyzers, linters, architecture tests) verify the rules. Run what the project has. Do not claim compliance you did not verify.

**OOP enforcement is not architecture enforcement.** Every project gets sound OOP. Do not impose Clean Architecture, DDD, or CQRS on a project that does not use them; follow the architecture already present. Suggest a bigger architecture only when the problem clearly demands it, and say why.

## Workflow

Follow these seven steps. For a trivial change (rename, typo, one-line fix, config tweak), compress steps 1-4 into a quick mental check and move on; do not produce ceremony for small things.

1. **Understand.** Restate the requirement. Read the surrounding code, existing abstractions, and conventions. Reuse what exists before creating anything.
2. **Analyze.** Identify responsibilities, entities, dependencies, and existing architectural boundaries. Note what varies (candidates for abstraction) and what does not.
3. **Design.** Decide which classes, interfaces, and abstractions are actually needed, and where each lives. Prefer the smallest design that cleanly separates responsibilities.
4. **Validate the design.** Check it against the rules below (SOLID, DRY, KISS, YAGNI). If it fails, revise the design before writing code.
5. **Implement.** Write clean, testable code that follows the project's conventions.
6. **Review.** Re-read your own output against `references/code-review-checklist.md`. Fix violations rather than listing them.
7. **Test.** Build, run tests, run analyzers/linters if available. Add or update tests for new behavior. Fix failures.

### When to pause and propose a design first

Do not jump straight to code when the requirement involves any of: a new subsystem or feature spanning multiple layers, more than one plausible place for the logic, a new abstraction or extension point, changing a public contract, or ambiguity that would change the structure. In these cases, give a short **design note** (below) and, if the choice is genuinely the user's to make, ask one focused question. If you are working autonomously and cannot ask, state your assumptions in the design note and proceed.

Design note format (keep it to roughly 5-15 lines):

```
Design note
- Responsibilities: <who does what>
- Types: <new/changed classes and interfaces, and why each exists>
- Dependencies: <direction of dependencies; what is injected>
- Variation points: <where polymorphism is used, and why it's justified now>
- Deliberately NOT doing: <abstractions skipped under KISS/YAGNI>
```

## The rules

Short form here. Read the matching reference when you need depth or an example.

### OOP and SOLID

| Principle | What to do |
| --- | --- |
| Encapsulation | Keep state private. Expose meaningful behavior (`order.Cancel()`), not raw state mutation. Keep objects valid at all times. |
| Abstraction | Depend on abstractions at real boundaries (I/O, external services, things that vary). |
| Inheritance | Only for a genuine IS-A relationship where the subtype honors the base contract. Default to composition. |
| Polymorphism | Replace type-switches and repeated `if/else` on a "kind" with polymorphism or a strategy, once there are (or clearly will be) multiple variants. |
| SRP | A class has one reason to change. If you need "and" to describe it, split it. |
| OCP | New behavior by adding code, not by editing a growing conditional. |
| LSP | Subtypes must be substitutable: no stronger preconditions, no weaker guarantees, no surprise exceptions. |
| ISP | Small, role-focused interfaces. No client depends on methods it does not use. |
| DIP | High-level policy depends on abstractions; details are injected from the outside. |
| Composition | Assemble behavior from collaborating objects instead of deep hierarchies. |

### Pragmatism guardrails (equally mandatory)

Over-engineering is a violation too. These rules keep the OOP rules honest:

- **KISS:** the simplest design that satisfies the requirement and keeps responsibilities separate.
- **YAGNI:** do not build for hypothetical requirements. One implementation does not need an interface unless it is a real boundary (I/O, external system, test seam, or a second implementation is actually required).
- **DRY applies to knowledge, not text.** Remove duplicated business rules. Do not merge code that merely looks similar but changes for different reasons.
- **Patterns serve problems.** Never introduce a design pattern just to use it. Name the problem it solves, or skip it.
- **Rule of three:** tolerate two similar spots; abstract on the third, when the real shape is visible.

### Hard rules (do not violate without telling the user why)

1. No God classes or God services; split by responsibility.
2. No business logic in controllers, UI components, repositories, or other infrastructure.
3. No static classes for business logic (static is fine for pure, stateless helpers).
4. No public setters where state changes must be controlled; use methods that enforce invariants.
5. Avoid long primitive parameter lists; introduce a value object or parameter object when the values belong together (Money, EmailAddress, DateRange).
6. Avoid deep nesting; use guard clauses, early returns, and extraction.
7. Keep methods short and at one level of abstraction; extract named operations.
8. Use dependency injection; never `new` up infrastructure dependencies inside business classes, and avoid service locators.
9. No unnecessary inheritance hierarchies, and no interface for every class.
10. Avoid magic strings/numbers for domain concepts; use enums, constants, or types.
11. Handle errors deliberately: no swallowed exceptions, no exceptions for normal control flow, fail fast on invalid input.
12. Names reveal intent. Comments explain why, not what.

## Language and framework adaptation

The principles are language-independent; the idioms are not. Translate them rather than forcing class-heavy Java-isms everywhere: use records/immutability, functions, modules, and composition where the language favors them. For concrete guidance on C#/.NET (ASP.NET Core, EF Core, DI), TypeScript/React, Python, Java/Kotlin, and Go/Rust, read `references/language-notes.md`.

## Existing code

- Match the codebase's conventions unless they conflict with a hard rule; if they do, follow the convention for consistency and mention the issue.
- When modifying legacy or messy code, improve what you touch (boy-scout rule) but keep the diff focused. Do not rewrite unrelated code. Propose larger refactors separately.
- Refactor in small, behavior-preserving steps, with tests passing between steps. See `examples/refactoring-examples.md`.

## Reporting back

When you finish, end with a brief summary:

- What you built or changed and where.
- Key design decisions and any trade-offs (including abstractions you deliberately skipped).
- What you verified (build, tests, analyzers) and the result. If you could not run something, say so.
- Any rule you had to bend and why.

Do not paste the whole checklist; mention only what is useful.

## Reference map

Read only what the task needs:

- `references/oop-principles.md`: encapsulation, abstraction, inheritance, polymorphism, composition, with practical guidance
- `references/solid-principles.md`: each SOLID principle with symptoms, fixes, and when not to apply
- `references/clean-code.md`: naming, functions, errors, comments, formatting, DRY/KISS/YAGNI details
- `references/design-patterns.md`: which patterns solve which problems, and when not to use them
- `references/dependency-injection.md`: constructor injection, lifetimes, composition root, pitfalls
- `references/anti-patterns.md`: God class, anemic model misuse, primitive obsession, and others, with fixes
- `references/code-review-checklist.md`: the mandatory self-review list for step 6
- `references/language-notes.md`: language- and framework-specific idioms
- `examples/good-vs-bad-code.md`: contrasting implementations
- `examples/refactoring-examples.md`: step-by-step refactorings
- `assets/AGENTS.template.md`: starter for the project-specific instruction layer
