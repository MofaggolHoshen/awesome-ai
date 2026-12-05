# Dependency Injection

## Contents
- Principles
- Constructor injection
- Composition root
- Lifetimes
- Pitfalls

## Principles

A class declares what it needs; something else supplies it. This makes dependencies visible, swappable, and testable, and it is how DIP is realized in practice.

## Constructor injection

Default to constructor injection with `readonly`/`private` fields. Required dependencies are non-optional constructor parameters; guard against null if the language does not already prevent it.

```csharp
public sealed class InvoiceService
{
    private readonly IInvoiceRepository _invoices;
    private readonly IClock _clock;

    public InvoiceService(IInvoiceRepository invoices, IClock clock)
    {
        _invoices = invoices;
        _clock = clock;
    }
}
```

Use method injection for per-call data, and property injection only when a framework requires it. Constructors with many parameters (more than ~5) signal an SRP problem; split the class rather than hiding the symptom behind a bag of dependencies or a facade of facades.

## Composition root

Wire everything in one place near the application entry point (`Program.cs`, a DI module, the app bootstrap). Business classes never call the container. Group registrations by feature or layer using extension methods (`services.AddBilling()`).

## Lifetimes (.NET terms; similar ideas elsewhere)

- **Singleton:** stateless or thread-safe, shared (clock, configuration, caches).
- **Scoped:** per request/unit of work (DbContext, per-request services).
- **Transient:** lightweight, cheap, stateless, new each time.

A longer-lived service must not capture a shorter-lived one (singleton holding a scoped service is a bug).

## Pitfalls

- **Service locator** (`provider.GetService<T>()` inside business code): hides dependencies. Allowed only in framework glue or factories.
- **Static access** to time, config, or singletons: inject an abstraction instead.
- **Interface per class by reflex:** only abstract real boundaries.
- **Injecting the container or `IServiceProvider`** into regular classes.
- **Circular dependencies:** a design smell; extract the shared concern into a third type or invert one direction with an abstraction/event.
- **Leaky abstractions:** an interface that exposes vendor types forces the vendor into your domain.
