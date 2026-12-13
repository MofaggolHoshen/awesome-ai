### Behavior-Driven Testing Principles

- Prioritize business requirements and observable behavior over implementation details.
- Write tests that verify expected outcomes and important system guarantees.
- Avoid coupling tests unnecessarily to internal method calls, private members, or implementation structure.
- Allow implementation and internal architecture to evolve without breaking tests unnecessarily.
- Use code coverage as a diagnostic metric, not as the primary measure of test quality.
- Test important technical guarantees, such as security, concurrency, transactions, and data integrity, where applicable.
- Prefer meaningful assertions that detect real behavioral regressions.

### Test Doubles & Dependency Isolation

- Use mocks, stubs, or fakes to isolate dependencies when writing unit tests.
- Choose test doubles based on testing intent rather than mocking every dependency by default.
- Avoid excessive mocking that makes tests tightly coupled to implementation details.
- Use real infrastructure components in integration tests when their actual behavior needs verification.
- Use controlled environments, test servers, or provider sandboxes for external service integration tests.
- Do not assume that mocked behavior guarantees real dependency compatibility.
- Keep test setup simple, deterministic, and maintainable.

### Database Integration Testing

- Prefer the same database engine and compatible version used in production when testing database-specific behavior.
- Use a dedicated test database isolated from production and development data.
- Apply actual database migrations to validate schema compatibility.
- Verify persisted state using database queries rather than relying only on tracked entities or mocked repositories.
- Test important database behavior, including constraints, transactions, relationships, and concurrency where applicable.
- Ensure test data isolation and reliable cleanup.
- Use EF Core InMemory or SQLite only when their limitations are acceptable for the specific test objective.
- Avoid assuming that tests against an alternative database provider guarantee compatibility with the production database.
- Prevent integration tests from accessing or modifying production databases.