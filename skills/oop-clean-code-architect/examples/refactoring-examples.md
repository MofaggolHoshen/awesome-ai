# Refactoring Examples

Refactor in small, behavior-preserving steps. Keep tests green between steps. If there are no tests around the code, add characterization tests first.

## Contents
1. Breaking up a God service
2. Replacing a type-switch with strategy
3. Moving logic out of a controller
4. Introducing a value object

## 1. Breaking up a God service

Starting point: `OrderService` validates, prices, saves, emails, and logs, with 11 constructor dependencies.

Steps:
1. Write tests that pin current behavior (or confirm they exist).
2. List responsibilities: validation, pricing, persistence, notification.
3. Extract pricing into `OrderPricer` (pure logic, easiest to test). Run tests.
4. Extract validation into `OrderValidator`. Run tests.
5. Hide notification behind `IOrderNotifier`; move email code into an infrastructure implementation. Run tests.
6. `OrderService` now orchestrates: validate, price, persist, notify. Dependencies drop to about four.
7. Review: did each extraction earn its place? Merge back anything that is just a pass-through.

## 2. Replacing a type-switch with strategy

Starting point: `switch (shipment.Carrier)` in three methods.

Steps:
1. Define `IShippingCarrier` with the operations the switches perform (`CalculateCost`, `CreateLabel`).
2. Create one class per carrier; move each `case` body into its class, one method at a time, running tests each time.
3. Register carriers in DI; add a small resolver that picks by key (the single place that knows about all carriers).
4. Delete the switches. A new carrier is now one new class plus one registration.

Stop early if only one `switch` exists and carriers rarely change; the strategy may cost more than it saves.

## 3. Moving logic out of a controller

1. Identify the rule-bearing lines (discount, eligibility, state changes).
2. Move them into a use case or domain method with the same inputs/outputs.
3. Controller keeps: binding, authorization, calling the use case, mapping to HTTP.
4. Add unit tests for the use case without HTTP; keep one or two integration tests for the endpoint.

## 4. Introducing a value object

1. Pick a primitive that has rules (an email string validated in five places).
2. Create the value object with validation in the constructor.
3. Change one signature at a time to accept it; fix call sites; run tests.
4. Delete the duplicated validations. Add EF/serialization converters if persisted.
