# Good vs Bad Code

## Contents
1. Type-switch vs strategy (payments)
2. Public setters vs encapsulated entity
3. Primitive obsession vs value object
4. Fat controller vs thin controller
5. Deep nesting vs guard clauses
6. Over-engineering (what not to do)

## 1. Type-switch vs strategy (payments)

**Bad:** violates OCP and mixes orchestration with provider details.

```csharp
public class PaymentService
{
    public void Pay(string type, decimal amount)
    {
        if (type == "Stripe") { /* Stripe logic */ }
        else if (type == "PayPal") { /* PayPal logic */ }
    }
}
```

**Better:** depend on an abstraction; add providers by adding classes.

```csharp
public interface IPaymentProvider
{
    Task ProcessPaymentAsync(decimal amount, CancellationToken ct);
}

public sealed class StripePaymentProvider : IPaymentProvider { /* ... */ }
public sealed class PayPalPaymentProvider : IPaymentProvider { /* ... */ }

public sealed class PaymentService
{
    private readonly IPaymentProvider _provider;
    public PaymentService(IPaymentProvider provider) => _provider = provider;

    public Task PayAsync(decimal amount, CancellationToken ct)
        => _provider.ProcessPaymentAsync(amount, ct);
}
```

If the provider is chosen per request, inject a resolver (keyed services or `IPaymentProviderResolver`) and keep the selection in one place. Use `Money` instead of a bare `decimal` once currency matters (see 3).

When NOT to do this: a stable single provider with no foreseeable second one. Keep a direct, simple implementation behind one boundary interface if I/O needs a test seam.

## 2. Public setters vs encapsulated entity

**Bad:**

```csharp
public class Order
{
    public OrderStatus Status { get; set; }
    public List<OrderLine> Lines { get; set; } = new();
}
// anywhere: order.Status = OrderStatus.Shipped;
```

**Better:**

```csharp
public sealed class Order
{
    private readonly List<OrderLine> _lines = new();
    public OrderStatus Status { get; private set; } = OrderStatus.Draft;
    public IReadOnlyList<OrderLine> Lines => _lines;

    public void AddLine(Product product, int quantity)
    {
        if (Status != OrderStatus.Draft)
            throw new InvalidOperationException("Only draft orders can be changed.");
        if (quantity <= 0)
            throw new ArgumentOutOfRangeException(nameof(quantity));
        _lines.Add(new OrderLine(product.Id, quantity, product.Price));
    }

    public void Ship()
    {
        if (Status != OrderStatus.Paid)
            throw new InvalidOperationException("Only paid orders can ship.");
        Status = OrderStatus.Shipped;
    }
}
```

## 3. Primitive obsession vs value object

**Bad:** `void Register(string email, string phone, decimal amount, string currency)`

**Better:**

```csharp
public readonly record struct Money(decimal Amount, string Currency)
{
    public Money
    {
        if (Amount < 0) throw new ArgumentOutOfRangeException(nameof(Amount));
        if (string.IsNullOrWhiteSpace(Currency)) throw new ArgumentException("Currency required.", nameof(Currency));
    }
}

public sealed record EmailAddress
{
    public string Value { get; }
    public EmailAddress(string value)
    {
        if (!value.Contains('@')) throw new ArgumentException("Invalid email.", nameof(value));
        Value = value;
    }
}
```

## 4. Fat controller vs thin controller

**Bad:** controller validates business rules, queries the database, calculates discounts, sends email.

**Better:**

```csharp
[HttpPost]
public async Task<IActionResult> Create(CreateOrderRequest request, CancellationToken ct)
{
    var result = await _createOrder.HandleAsync(request.ToCommand(), ct);
    return result.IsSuccess ? CreatedAtAction(nameof(Get), new { id = result.Value }, null)
                            : Problem(result.Error);
}
```

The controller translates HTTP and delegates. The use case holds orchestration; the domain holds rules.

## 5. Deep nesting vs guard clauses

**Bad:**

```csharp
if (user != null) {
    if (user.IsActive) {
        if (order != null) {
            // real work
        }
    }
}
```

**Better:**

```csharp
if (user is null) throw new ArgumentNullException(nameof(user));
if (!user.IsActive) return Result.Fail("User inactive");
if (order is null) return Result.Fail("Order missing");
// real work
```

## 6. Over-engineering (what not to do)

**Bad:** `IGreetingProvider`, `GreetingProvider`, `GreetingProviderFactory`, `IGreetingProviderFactory` for code that returns "Hello". Violates KISS and YAGNI.

**Better:** a plain method. Add abstraction when a real second implementation or I/O boundary appears.
