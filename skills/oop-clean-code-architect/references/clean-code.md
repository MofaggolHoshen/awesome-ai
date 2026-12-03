# Clean Code

## Contents
- Naming
- Functions and methods
- Control flow
- Error handling
- Comments
- DRY, KISS, YAGNI
- Testability

## Naming

- Names reveal intent: `CalculateOverdueFee`, not `Process`. Classes are nouns, methods are verbs.
- Avoid vague words: `Manager`, `Helper`, `Util`, `Data`, `Info`, `Handler` (unless it is a true handler in the project's vocabulary).
- Use the domain's language so code, tests, and conversation match.
- Booleans read as questions: `isActive`, `hasPermission`.
- Do not encode types in names (`strName`), and keep consistent casing per language convention.

## Functions and methods

- Do one thing, at one level of abstraction. If you can extract a block and name it meaningfully, do.
- Aim for short methods (roughly under 20 lines is a good prompt, not a law).
- Few parameters: three or fewer is comfortable. More than that suggests a parameter object or value object.
- Avoid boolean flag parameters that switch behavior (`Save(order, true)`); split into two methods or use an enum/strategy.
- Prefer returning values over mutating arguments. Separate commands (change state) from queries (return data).
- Avoid hidden side effects and temporal coupling (methods that must be called in a certain order).

## Control flow

- Use guard clauses and early returns to flatten nesting. Keep nesting to two levels where possible.
- Replace complex conditions with named predicates: `if (order.IsEligibleForRefund())`.
- Replace type-code switches with polymorphism when they recur (see `oop-principles.md`).
- Prefer clear loops/LINQ/array methods over clever one-liners.

## Error handling

- Fail fast on invalid input; validate at boundaries.
- Throw specific exceptions or return explicit results; do not return `null` to signal failure when an option/result type or exception is clearer.
- Never swallow exceptions silently. Catch only where you can handle or add context; otherwise let them propagate.
- Do not use exceptions for ordinary control flow.
- Preserve the original exception (inner exception/cause) when wrapping.
- Always honor cancellation tokens / abort signals in async code and pass them down.

## Comments

Code should explain itself. Comments are for why (constraints, trade-offs, links to specs), not what. Delete commented-out code. Keep public API docs accurate (XML docs, JSDoc, docstrings) where the project uses them.

## DRY, KISS, YAGNI

- **DRY:** one authoritative place for each business rule. Duplicated code that changes together should be unified. Code that looks alike but changes for different reasons should stay separate. Wrong abstraction costs more than duplication.
- **KISS:** pick the most straightforward solution that works and stays readable. Cleverness is a cost.
- **YAGNI:** build what the requirement needs now. Extension points are added when the second use case appears, unless the boundary is obviously external.

## Testability

Design for tests: dependencies injected, side effects at the edges, pure logic in the middle, no hidden globals (static state, `DateTime.Now`, `Math.random`, singletons). Wrap time, randomness, and I/O behind small abstractions when business logic depends on them. Write tests that describe behavior, with clear arrange/act/assert.
