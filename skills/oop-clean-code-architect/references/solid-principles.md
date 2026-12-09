# SOLID Principles

## Contents
- S: Single Responsibility
- O: Open/Closed
- L: Liskov Substitution
- I: Interface Segregation
- D: Dependency Inversion
- Applying SOLID without over-engineering

## S: Single Responsibility

A class has one reason to change, meaning one stakeholder or one axis of change.

Symptoms: name ends in `Manager`, `Helper`, `Processor`, `Utils` and does many things; many unrelated dependencies in the constructor (more than ~5 is a prompt to look); methods that never touch the same fields; tests that need heavy setup.

Fix: split by responsibility (validation, persistence, orchestration, formatting, notification). Keep an orchestrating class thin: it coordinates collaborators and contains little logic itself.

Not a license to create one-method classes for everything. A class may have several methods if they serve one responsibility.

## O: Open/Closed

Extend behavior by adding new code, not by editing stable code.

Symptoms: every new variant adds another `else if` in the same method; a `switch` on type repeated across the codebase.

Fix: introduce a role (strategy) and one implementation per variant; select via DI, registry, or factory. Apply when variation is real and recurring. A stable two-case conditional does not need it.

## L: Liskov Substitution

Code using the base type must work unchanged with any subtype.

Symptoms: subtype throws `NotImplemented`/`NotSupported`; callers check `is`/`instanceof` before calling; subtype tightens input validation or weakens output guarantees; classic Square/Rectangle problems.

Fix: rethink the hierarchy. Split the base into smaller contracts, use composition, or make the types siblings under a common interface.

## I: Interface Segregation

Clients should not depend on methods they do not use.

Symptoms: implementations with empty or throwing methods; an interface with 10+ members mixing reads and writes and admin operations.

Fix: split into role interfaces (`IOrderReader`, `IOrderWriter`). Let a class implement several. Do not over-split: an interface that is always used whole by every client is fine.

## D: Dependency Inversion

High-level policy must not depend on low-level detail; both depend on abstractions. Abstractions are owned by the high-level side.

Symptoms: business class instantiates `SqlConnection`, `HttpClient`, `File`, `DateTime.Now`, or a concrete vendor SDK directly; domain layer references infrastructure packages.

Fix: define the interface where it is consumed (domain/application layer), implement it in infrastructure, inject through the constructor. See `dependency-injection.md`.

## Applying SOLID without over-engineering

SOLID is a set of forces to balance, not a quota of interfaces. Before adding an abstraction, ask: what concrete change does this make cheaper? If you cannot name one, skip it (KISS/YAGNI). When two principles pull apart (for example, OCP vs. simplicity), prefer the simpler design now and refactor when the second variant arrives.
