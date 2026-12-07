# Language and Framework Notes

The principles are universal; apply them in the idiom of the language. Always follow the project's existing conventions first.

## Contents
- C# / .NET / ASP.NET Core
- TypeScript / React
- Python
- Java / Kotlin
- Go / Rust / functional-leaning languages

## C# / .NET / ASP.NET Core

- **Layering (when the project uses it):** Domain (entities, value objects, domain rules) has no dependency on infrastructure; Application (use cases, interfaces it needs) depends on Domain; Infrastructure (EF Core, HTTP clients, file system) implements Application interfaces; API/Web is a thin shell. Follow the project's actual structure.
- **Controllers / minimal API endpoints:** bind, authorize, call one use case/service, map the result to HTTP. No business rules, no direct `DbContext` queries with logic (unless the project deliberately does so).
- **DI:** constructor injection, register in extension methods, correct lifetimes (`DbContext` scoped). Use `IOptions<T>` for configuration, `TimeProvider`/`IClock` for time, `IHttpClientFactory` for HTTP.
- **Async:** `async`/`await` end to end, pass `CancellationToken`, no `.Result`/`.Wait()`, suffix `Async`.
- **Types:** `sealed` by default for classes not designed for inheritance; `record`/`record struct` for value objects and DTOs; `required` and `init` for immutable data; nullable reference types on and respected.
- **Entities:** private setters, behavior methods, validation in constructors/factories; EF Core can map private setters and backing fields.
- **Validation and errors:** validate at the edge (FluentValidation or data annotations if the project uses them); domain invariants in the domain; use `ProblemDetails` for API errors; do not return entities directly from APIs (map to DTOs).
- **Mapping:** explicit mapping or the project's mapper; keep mapping out of domain.
- **Testing:** xUnit/NUnit with injected fakes; consider architecture tests (NetArchTest, ArchUnitNET) to enforce layer rules; Roslyn analyzers and `dotnet format` in CI.

## TypeScript / React

- **Separate concerns:** components render and dispatch events; hooks encapsulate stateful/side-effect logic; services/api modules talk to the network; pure functions hold business rules. Do not call `fetch` and compute business rules inline in JSX.
- **Composition over inheritance:** compose components and hooks; never class-inherit components.
- **Types:** model domain concepts with types (`type UserId = string & { __brand: 'UserId' }` where worthwhile), discriminated unions instead of type-code switches with `any`, `readonly` and immutability by default, `strict` mode, no `any` without a reason.
- **Polymorphism:** a lookup map of handlers/components keyed by variant, or discriminated unions with exhaustive `switch` (use a `never` check).
- **DI-like seams:** pass dependencies via props, context, or function parameters; inject API clients into hooks/services for testability.
- **Keep components small** with focused props; lift shared state only as far as needed; avoid prop-drilling by context or composition when it hurts.
- **Testing:** React Testing Library for behavior; unit-test pure logic separately.

## Python

- Prefer simple functions and modules where a class adds nothing; use classes when there is state plus behavior or a real abstraction.
- Use `Protocol`/ABCs for boundaries, `dataclass(frozen=True)` for value objects, type hints everywhere, constructor injection by plain arguments.
- Avoid module-level mutable state; avoid deep inheritance and mixin tangles.

## Java / Kotlin

- Constructor injection (Spring), immutability (`record`, `data class`, `val`), small interfaces, sealed types for closed variants, avoid field injection.
- Follow the framework's layering conventions (controller, service, repository) without letting services grow into God classes.

## Go / Rust / functional-leaning languages

- OOP vocabulary differs: use small interfaces/traits defined where consumed, composition via embedding/struct fields, enums/sum types for variants, and explicit error values.
- Apply SRP, DIP, and encapsulation through modules, visibility, and traits rather than class hierarchies. Do not import Java-style class towers.
