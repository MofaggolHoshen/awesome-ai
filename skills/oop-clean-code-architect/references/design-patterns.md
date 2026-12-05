# Design Patterns

Patterns are named solutions to recurring problems. Start from the problem, never from the pattern. If you cannot state the problem in one sentence, do not use the pattern.

## Contents
- Quick selector
- Patterns worth knowing
- When NOT to use patterns

## Quick selector

| Problem | Consider |
| --- | --- |
| Behavior varies by "kind" and the `if/else` keeps growing | Strategy |
| Create objects whose concrete type depends on input | Factory / factory method |
| Add behavior (logging, caching, retry, auth) without touching the core class | Decorator |
| Hide a clumsy or third-party API behind your own interface | Adapter / Facade |
| Notify several parties of an event without coupling | Observer / domain events / pub-sub |
| Same algorithm skeleton, varying steps | Template method (prefer Strategy if composition fits) |
| Step-by-step object construction with many optional parts | Builder |
| Undoable / queueable / loggable operations | Command |
| Behavior depends on state with defined transitions | State |
| Abstract data access behind a collection-like interface | Repository |
| Process a request through ordered, optional steps | Chain of responsibility / middleware pipeline |

## Patterns worth knowing

**Strategy.** One interface, several implementations, chosen at runtime or by DI. The standard cure for type-switch conditionals (see the payment example in `examples/good-vs-bad-code.md`).

**Factory.** Centralizes "which concrete type?" decisions so the rest of the code depends only on the abstraction. In DI frameworks, a keyed registration or a `Func<TKey, TService>` often replaces a hand-written factory.

**Decorator.** Wraps an implementation of an interface with the same interface to add cross-cutting behavior. Good for retries, caching, logging, and metrics around a gateway or repository.

**Adapter / Facade.** Keeps vendor SDKs and awkward legacy APIs at the edge. Business code talks to your interface; the adapter translates.

**Repository.** Use when it genuinely isolates persistence from domain logic. Do not wrap an ORM in a generic `IRepository<T>` that merely re-exposes the ORM; in many projects the ORM's unit of work already is the repository. Follow the project's existing choice.

**Observer / domain events.** Decouples "something happened" from "who cares". Beware hidden control flow and ordering problems; keep handlers few and explicit.

**Builder.** For objects with many optional parameters or fluent configuration, and for readable test data. Not needed for objects with three fields.

**State.** When an object's behavior changes significantly with its state and transitions are rule-heavy. A simple enum with two states does not need it.

## When NOT to use patterns

- When a plain function or a simple `if` is clearer.
- When there is one implementation and no boundary (YAGNI).
- When the pattern adds more types than the problem has variants.
- When teammates would need a diagram to follow simple logic.

If you apply a pattern, name it in a short comment or the design note only if it helps readers; otherwise let the code speak.
