# Anti-Patterns and Code Smells

## Contents
- Structural
- Design
- Data and state
- Flow and control
- Over-engineering

## Structural

**God class / God service.** One class that knows and does too much; huge, many dependencies, vague name (`OrderManager`).
Fix: identify responsibilities, extract cohesive collaborators, leave a thin orchestrator.

**Fat controller / smart UI.** Business rules live in a controller, React component, or code-behind.
Fix: controllers translate HTTP to a use case call and back; components render and dispatch; logic moves to application/domain code or hooks/services.

**Utility dumping ground.** `Utils`, `Helpers`, `Common` static classes growing without a theme.
Fix: move behavior to the type it belongs to or a well-named focused class.

## Design

**Primitive obsession.** Strings and decimals standing in for concepts (email, money, id) and long primitive parameter lists.
Fix: value objects or typed IDs that validate themselves.

**Anemic domain model with scattered rules.** Entities are bags of getters/setters; rules sit in many services.
Fix: move rules next to the data they govern. (A simple CRUD app may legitimately stay simple; do not force a rich domain where there are no rules.)

**Inheritance for reuse.** Subclassing to borrow code, producing fragile hierarchies.
Fix: composition and delegation.

**Type-switch / repeated conditionals.** The same `switch(kind)` in several places.
Fix: polymorphism or strategy with a single selection point.

**Feature envy.** A method uses another object's data more than its own.
Fix: move the method to the object whose data it uses.

**Shotgun surgery.** One change requires edits in many classes.
Fix: consolidate the scattered responsibility into one place.

**Leaky abstraction.** Interfaces that expose implementation details (SQL, HTTP status, vendor types).
Fix: shape the interface around the caller's needs.

## Data and state

**Public mutable state / public setters** on types with invariants. Fix: private state, behavior methods.

**Global mutable state / singletons with state.** Fix: inject scoped dependencies; make shared state explicit and thread-safe.

**Temporal coupling.** Methods that must be called in a secret order (`Init()` then `Run()`). Fix: constructor or factory guarantees a ready object.

**Shared mutable collections** returned directly. Fix: expose read-only views or copies.

## Flow and control

**Deep nesting / arrow code.** Fix: guard clauses, early returns, extraction.

**Boolean flag parameters.** Fix: two methods, an enum, or a strategy.

**Swallowed exceptions / empty catch.** Fix: handle, translate with context, or let it propagate.

**Null as signal.** Fix: exceptions, result types, optional types, or null-object where appropriate.

**Long methods / long parameter lists.** Fix: extract methods; introduce parameter objects.

**Magic numbers and strings.** Fix: named constants, enums, configuration.

## Over-engineering

**Interface-per-class.** One implementation, no boundary. Fix: delete the interface; add it when needed.

**Speculative generality.** Hooks, flags, and abstractions "for the future". Fix: remove; build when the requirement exists.

**Pattern worship.** Factories of factories, visitors for two cases. Fix: simplify to the smallest design that separates responsibilities.

**Premature DRY.** Merging code that merely looks similar into a parameter-laden mega-function. Fix: duplicate until the real shared concept appears.

**Layer ceremony.** Pass-through services and mappers that add nothing. Fix: collapse layers that carry no logic, within the project's architectural rules.
