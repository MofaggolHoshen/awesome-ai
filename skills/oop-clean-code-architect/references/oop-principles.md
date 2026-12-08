# OOP Principles

## Contents
- Encapsulation
- Abstraction
- Inheritance
- Polymorphism
- Composition over inheritance
- Value objects and entities

## Encapsulation

Objects own their state and guard their invariants. Callers ask the object to do something; they do not reach in and rearrange its fields.

- Make fields private. Expose read access only when needed, and write access through intention-revealing methods.
- Validate in constructors or factory methods so an instance can never exist in an invalid state.
- Return read-only views of collections (`IReadOnlyList<T>`, `readonly T[]`, copies) so callers cannot mutate internals.
- "Tell, don't ask": instead of `if (order.Status == Paid) order.Status = Shipped`, write `order.Ship()` and let the order decide.

Public setters are acceptable only for plain data carriers (DTOs, request/response models, configuration) with no invariants.

## Abstraction

Expose what something does, hide how. Create an abstraction when:

- there is a real boundary (database, HTTP, file system, clock, message bus, third-party SDK), or
- there are, or will clearly be, multiple implementations, or
- you need a seam for testing that a simpler tool cannot provide.

Do not create an interface that mirrors a single class one-to-one with no boundary behind it. It adds indirection without value. Name abstractions for the role (`IPaymentGateway`), not the implementation.

## Inheritance

Use only when all of these hold:

1. A genuine IS-A relationship exists in the domain.
2. The subtype can be used anywhere the base is expected (LSP).
3. The base class is designed for extension (clear contract, stable, small).

Warning signs: a subclass overrides a method to throw `NotSupported`, empty overrides, or you inherit just to reuse a few methods. Prefer composition for reuse. Keep hierarchies shallow (rarely more than two levels). Prefer interfaces plus composition over abstract base classes with state.

## Polymorphism

Let different implementations answer the same message. Smell: a `switch` or `if/else` chain on a type code that appears in more than one place, or that grows with every feature.

Fix: define a role (interface or abstract type), one implementation per variant, and select the implementation at one place (factory, DI registration, or a registry). Do not apply this to a single two-branch condition that is stable; a plain `if` is clearer.

## Composition over inheritance

Build objects from collaborators. A `ReportGenerator` that has an `IFormatter` and an `IDataSource` is more flexible than `PdfReportGenerator : SqlReportGenerator`. Composition lets you swap parts at runtime, test parts in isolation, and avoid the fragile-base-class problem.

## Value objects and entities

- **Value object:** defined by its values, immutable, validated on creation, compared by value (`Money`, `EmailAddress`, `DateRange`, `Quantity`). Use to kill primitive obsession and to centralize rules.
- **Entity:** defined by identity and lifecycle (`Order`, `Customer`). Owns behavior that changes its own state.

Do not model everything as a value object. Introduce one when a primitive carries rules, units, or is passed around in groups.
