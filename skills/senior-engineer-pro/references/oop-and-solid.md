# Object-Oriented Programming & SOLID Principles

## Purpose

Provide practical engineering guidelines for applying Object-Oriented Programming (OOP) and SOLID principles to create maintainable, testable, extensible, and understandable software.

This reference focuses on domain design and object consistency: protecting cohesive responsibilities and business invariants within the software model. Validation for untrusted external input and persistent integrity enforcement belong to the application and persistence boundaries described in `security-and-reliability.md`.

Apply these principles contextually. Do not introduce unnecessary abstractions, interfaces, inheritance hierarchies, or design patterns.

## Scope

- OOP fundamentals
- SOLID principles
- Practical C# implementation examples
- Common design violations and their solutions
- Composition vs. inheritance
- Abstraction and dependency management
- Engineering judgment and trade-offs

## General Guidelines

- Understand the problem and business requirements before choosing an object-oriented design.
- Respect the existing project architecture and coding conventions.
- Prefer composition over inheritance when it provides a simpler or more flexible design.
- Use inheritance when a valid behavioral subtype relationship exists.
- Encapsulate business rules and protect object invariants.
- Use abstractions when they provide meaningful decoupling, testability, or flexibility.
- Keep responsibilities cohesive and dependencies manageable.
- Prefer simple solutions over speculative extensibility.
- Apply SOLID principles as design guidelines, not mechanical rules.
- Evaluate design decisions based on actual requirements, expected changes, and maintenance costs.

## 1. OOP Fundamentals

### Encapsulation

- Protect object state and maintain valid business invariants.
- Use private setters or controlled state modification when direct updates could violate business rules.
- Expose meaningful business operations instead of unrestricted state modification.
- Validate inputs at appropriate boundaries.
- Do not enforce domain-level encapsulation mechanically on DTOs, request models, or simple data containers.
- Use constructors or factory methods to ensure objects are created in a valid state when required.
- Keep validation close to the responsibility that owns the relevant business rule.

### Abstraction

- Expose essential behavior while hiding unnecessary implementation details.
- Introduce abstractions when they provide meaningful flexibility, decoupling, testability, or architectural boundaries.
- Design abstractions around meaningful business capabilities and contracts rather than implementation details.
- Avoid unnecessary interfaces, base classes, and abstraction layers.
- Keep application-level abstractions independent of specific infrastructure providers.
- Do not create an interface for every class automatically.
- Prefer the simplest abstraction that satisfies the actual requirement.

### Inheritance

- Use inheritance when a derived type represents a valid behavioral subtype of its base type.
- Ensure derived classes preserve the behavioral contracts of their base classes.
- Avoid inheritance used only for code reuse when it creates inappropriate coupling.
- Keep base classes focused and their contracts clear.
- Avoid deep or complex inheritance hierarchies.
- Consider composition or capability-based interfaces when types support different behaviors.
- Do not force unrelated types into the same inheritance hierarchy merely because they share some properties or methods.

### Composition

- Build complex behavior by combining objects with focused responsibilities.
- Prefer composition when behavior needs to vary independently or be replaceable.
- Use dependency injection to provide collaborators when appropriate.
- Avoid creating excessive wrapper classes or unnecessary object relationships.
- Do not use composition as a mandatory replacement for every inheritance relationship.
- Choose composition or inheritance based on behavioral requirements, flexibility, and maintenance cost.

### Polymorphism

- Use polymorphism when multiple implementations provide a common meaningful contract.
- Prefer interface-based or abstract-class-based polymorphism when runtime behavior must vary.
- Use ordinary conditional logic when the number of cases is small and behavior is stable.
- Avoid introducing polymorphism merely to eliminate every conditional statement.
- Ensure implementations honor the expected behavior and contract of the abstraction.
- Keep implementation selection separate from business operations when selection complexity justifies it.

## 2. SOLID Principles

### Single Responsibility Principle (SRP)

- Give each class one cohesive responsibility and a clear reason to change.
- Group methods that serve the same business responsibility.
- Separate responsibilities when they have independent business rules, change drivers, or meaningful boundaries.
- Avoid creating a separate class for every method.
- Keep orchestration services focused on coordinating workflows rather than implementing every operation themselves.
- Evaluate responsibility based on business context, not class size or method count.
- Separate infrastructure and external integration concerns from application workflows through appropriate boundaries.
- Refactor incrementally when responsibilities become difficult to maintain or test.

### Open/Closed Principle (OCP)

- Design stable components to support reasonable extensions without repeatedly modifying existing logic.
- Identify likely variation points from actual business requirements.
- Use strategies, policies, or other extension mechanisms when behavior varies independently or changes frequently.
- Avoid introducing extension points for speculative future requirements.
- Prefer simple conditional logic when rules are stable and straightforward.
- Avoid creating separate classes when implementations differ only by configuration and share the same behavior.
- Use separate implementations when business rules or behavior genuinely differ.
- Consider the maintenance cost and complexity of extensibility mechanisms.

### Liskov Substitution Principle (LSP)

- Derived classes must preserve the behavioral contracts of their base types.
- Avoid inheritance when a subtype cannot correctly support the base type's expected behavior.
- Do not strengthen preconditions or weaken postconditions in derived implementations.
- Keep base class contracts clear and consistent.
- Use capability-based interfaces when different subtypes support different behaviors.
- Prefer composition over inheritance when behavior does not represent a valid subtype relationship.
- Test derived implementations against the expected behavior of their base contracts.

### Interface Segregation Principle (ISP)

- Design small, cohesive interfaces around meaningful business capabilities.
- Clients should depend only on the capabilities they actually need.
- Avoid forcing implementations to provide unsupported or irrelevant operations.
- Do not create interfaces for every individual method without a clear design benefit.
- Prefer capability-based dependencies over large, general-purpose interfaces.
- Keep application-level code independent of provider-specific implementations.
- Split interfaces when clients have genuinely different usage requirements.

### Dependency Inversion Principle (DIP)

- High-level business logic should depend on abstractions rather than infrastructure implementations.
- Infrastructure implementations may depend on concrete frameworks, SDKs, and external libraries.
- Introduce abstractions when they provide meaningful dependency isolation, testability, flexibility, or architectural boundaries.
- Do not create interfaces for every concrete class automatically.
- Keep infrastructure-specific dependencies within appropriate infrastructure boundaries.
- Use dependency injection to provide required implementations.
- Do not confuse Dependency Inversion Principle (DIP) with Dependency Injection (DI): DIP is a design principle, while DI is a technique for supplying dependencies.

## 3. Dependency Management & Design Contracts

### Dependency Management

- Prefer constructor injection for required dependencies.
- Keep dependencies explicit and avoid hidden service-locator access.
- Monitor dependency count as a potential signal of excessive responsibility, not as an automatic design violation.
- Split a class or workflow when its dependencies reveal genuinely separate responsibilities.
- Avoid grouping unrelated dependencies into artificial interfaces merely to reduce constructor parameters.
- Use factories when object creation or implementation selection requires meaningful runtime logic.
- Use strategy-based selection when business behavior varies and the variation justifies separate implementations.
- Avoid factories, multiple abstractions, and additional layers for speculative future needs.

### Meaningful Contracts & Data Transfer

- Design interfaces around meaningful business contracts.
- Define contracts based on what a consumer needs, not what an implementation happens to provide.
- Use dedicated request and response models when they improve clarity and reduce coupling.
- Avoid passing entire domain entities to external integrations when only a subset of data is required.
- Include only the information required by the operation.
- Keep request models, response models, and domain entities conceptually separate.
- Avoid creating unnecessary DTOs for simple operations where they provide no meaningful benefit.
- Keep external contracts independent of internal domain and infrastructure implementation details.

## 4. Practical C# Design Guidance

The guidance in this section is C#/.NET-specific. The preceding OOP and SOLID guidance is language-neutral and should be applied according to the project's conventions and runtime.

- Use access modifiers intentionally to control visibility and protect object state.
- Prefer constructor injection for required dependencies.
- Use interfaces for meaningful contracts and interchangeable implementations, not simply to follow a convention.
- Use abstract classes when shared state or behavior and a valid inheritance relationship justify them.
- Use records for suitable immutable data models and value-oriented data structures.
- Use enums or well-defined types for fixed sets of meaningful states.
- Prefer explicit, intention-revealing method names that describe business operations.
- Avoid exposing mutable collections when callers should not modify internal state.
- Use `readonly` and immutability where they improve correctness and reduce unintended state changes.
- Follow the project's existing C# version, framework conventions, and coding standards.

## 5. Engineering Judgment & Trade-offs

- Apply OOP and SOLID principles contextually rather than mechanically.
- Prioritize business requirements, correctness, readability, and maintainability over strict adherence to design patterns.
- Balance simplicity, extensibility, implementation effort, delivery deadlines, and long-term maintenance costs.
- Introduce abstractions when they provide meaningful decoupling, testability, flexibility, or clear architectural boundaries.
- Avoid speculative abstractions, unnecessary interfaces, excessive class separation, and premature optimization.
- Prefer composition over inheritance when it provides better flexibility, but use inheritance when a valid behavioral subtype relationship exists.
- Keep responsibilities cohesive without creating a separate class for every method or operation.
- Evaluate design decisions based on actual and reasonably foreseeable requirements.
- Prefer incremental refactoring over unnecessary architectural redesign.
- Explain significant design trade-offs and justify decisions based on project context.

## 6. Design Validation Checklist

Before finalizing a significant object-oriented design, consider:

- [ ] Does each class have a cohesive responsibility?
- [ ] Are business rules and object invariants properly protected?
- [ ] Are abstractions justified by actual requirements?
- [ ] Are interfaces designed around meaningful consumer needs?
- [ ] Does inheritance represent a valid behavioral subtype relationship?
- [ ] Would composition provide a simpler or more flexible solution?
- [ ] Do implementations preserve their abstraction contracts?
- [ ] Are dependencies explicit and appropriately managed?
- [ ] Is runtime implementation selection genuinely necessary?
- [ ] Are DTOs and domain entities separated where meaningful?
- [ ] Does the design avoid speculative complexity?
- [ ] Is the solution consistent with existing project architecture and conventions?

The checklist is a review aid, not a mandatory requirement to satisfy every item mechanically.

## 7. Sources & Further Reading

Use authoritative documentation and established engineering resources when additional clarification is needed.

- [Microsoft Learn – Object-Oriented Programming](https://learn.microsoft.com/en-us/dotnet/csharp/fundamentals/tutorials/oop)
- [Microsoft Learn – C# Programming Guide](https://learn.microsoft.com/en-us/dotnet/csharp/programming-guide/)
- [Microsoft Learn – Dependency Injection in .NET](https://learn.microsoft.com/en-us/dotnet/core/extensions/dependency-injection)
- [Microsoft Learn – Design Patterns](https://learn.microsoft.com/en-us/dotnet/architecture/modern-web-apps-azure/common-web-application-architectures)
- [SOLID Principles – Robert C. Martin](https://web.archive.org/web/20230321125934/https://butunclebob.com/ArticleS.UncleBob.PrinciplesOfOod)