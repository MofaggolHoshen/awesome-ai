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

### Failure Scenario & Recovery Testing

- Identify realistic failure scenarios at application and infrastructure boundaries.
- Test partial failures where one operation succeeds while another fails.
- Distinguish confirmed failures from unknown outcomes, especially for external side effects.
- Verify that database transactions protect related database changes without assuming they can roll back external operations.
- Test idempotency and duplicate request protection for side-effectful operations.
- Validate recovery, compensation, and reconciliation behavior where business requirements demand them.
- Test timeout, retry, concurrency, and dependency failure scenarios where applicable.
- Prefer deterministic failure simulation over relying on unpredictable real-world failures.
- Avoid introducing distributed transaction patterns or recovery infrastructure without justified requirements.

### Regression Testing

- Add automated regression coverage for confirmed bugs when a meaningful test can prevent recurrence.
- Reproduce the original failure through a test before applying the fix whenever practical.
- Verify expected behavior rather than implementation details.
- Run relevant regression tests after changes to affected functionality.
- Integrate appropriate regression tests into CI/CD pipelines.
- Maintain regression tests as part of the normal test suite.
- Avoid redundant tests when existing coverage can be improved instead.
- Use manual regression testing for exploratory scenarios and workflows that are difficult to automate.

### Code Review Principles

- Prioritize correctness and business requirements over stylistic preferences.
- Review security, authorization, data integrity, and tenant isolation where applicable.
- Evaluate error handling, failure scenarios, and reliability.
- Check maintainability, readability, and architectural consistency.
- Identify meaningful performance issues and potential scalability risks.
- Verify that appropriate tests cover important behavior and edge cases.
- Avoid requesting abstractions, patterns, or architectural changes without a clear justification.
- Distinguish blocking issues from non-blocking suggestions.
- Provide specific, actionable, and respectful review feedback.
- Focus on improving the solution rather than enforcing personal coding preferences.

### Code Review Feedback & Issue Prioritization

- Classify review findings according to severity, impact, and risk.
- Block changes that introduce critical security, correctness, or data integrity issues.
- Treat significant reliability and maintainability issues according to their business impact.
- Distinguish blocking issues from non-blocking suggestions.
- Avoid treating stylistic preferences as mandatory requirements.
- Provide specific, actionable feedback with clear reasoning.
- Suggest improvements without unnecessarily expanding the scope of the pull request.
- Allow minor improvements to be addressed separately when appropriate.
- Maintain respectful and constructive communication.
- Do not approve changes while known critical issues remain unresolved.

### Scope Control & Refactoring During Code Review

- Keep pull requests focused on their intended requirements.
- Request refactoring when it is necessary for correctness, security, or safe implementation.
- Allow small, directly related improvements when they reduce complexity without unnecessarily expanding scope.
- Avoid requesting unrelated architectural changes or large-scale refactoring in focused bug fixes.
- Separate substantial cleanup from functional changes when doing so improves reviewability and reduces regression risk.
- Consider existing technical debt without forcing every improvement into the current pull request.
- Recommend follow-up work when an improvement is valuable but outside the current scope.
- Require appropriate regression coverage when refactoring changes existing behavior.

### Pull Request Testing Requirements

- Require tests based on the risk, scope, and expected behavior of each change.
- Verify that important business rules and edge cases have appropriate coverage.
- Require integration tests when changes affect database operations, external dependencies, or component interactions.
- Validate failure scenarios for critical operations, including payment, persistence, and data consistency where applicable.
- Require regression tests when changes fix previously identified bugs.
- Use end-to-end tests for critical user workflows when they provide meaningful additional confidence.
- Avoid requiring every testing level for every pull request without justification.
- Review test quality and assertions rather than relying only on test count or code coverage.
- Ensure relevant automated tests pass before approving changes.

### Performance Feedback During Code Review

- Identify potentially inefficient database queries, unnecessary data loading, and excessive memory usage.
- Evaluate performance concerns based on data volume, execution frequency, application behavior, and expected growth.
- Prefer database-side filtering and projection when they reduce unnecessary data transfer and materialization.
- Raise clear and actionable concerns when code performs potentially expensive operations.
- Request changes when the implementation introduces avoidable or significant performance risks.
- Avoid treating every theoretical performance concern as a blocking issue without considering context.
- Consider security and data isolation implications alongside performance, especially in multi-tenant applications.
- Suggest measurable improvements when performance impact is uncertain.
- Do not ignore obvious inefficiencies simply because their current production impact is unknown.

### Constructive Code Review Communication

- Explain the reasoning behind review comments rather than expressing unexplained preferences.
- Use questions when additional business or technical context may affect the decision.
- Suggest practical alternatives when identifying maintainability or design concerns.
- Be direct when reporting confirmed correctness, security, or data integrity issues.
- Distinguish required changes from optional suggestions.
- Avoid turning personal preferences into mandatory review requirements.
- Encourage technical discussion while keeping feedback respectful and actionable.
- Do not use questions to weaken or obscure critical blocking issues.
- Focus discussions on the code and its impact, not the developer personally.

### Pull Request Size & Reviewability

- Keep pull requests focused on a clear and understandable objective.
- Prefer small, logically grouped, and independently reviewable changes when practical.
- Separate unrelated refactoring from functional changes when doing so improves reviewability.
- Consider dependencies between changes before requesting PR separation.
- Do not split tightly coupled changes merely to reduce file count or PR size.
- Evaluate review complexity based on change scope, risk, and logical relationships rather than file count alone.
- Provide sufficient context in pull request descriptions, including requirements, design decisions, and testing evidence.
- Avoid combining unrelated changes that make correctness and regression risks harder to assess.
- Balance reviewability with implementation dependencies and delivery requirements.

### CI/CD Quality Gates

- Use automated CI checks to validate code quality, correctness, and reliability before merging.
- Require relevant automated tests and mandatory quality checks to pass before merging.
- Investigate CI failures instead of blindly rerunning or ignoring them.
- Distinguish code-related failures from infrastructure, environment, and flaky test failures.
- Fix genuine regressions before approving or merging changes.
- Allow reruns when there is clear evidence of transient infrastructure or environment failures.
- Track and resolve flaky tests instead of treating them as permanently ignorable.
- Apply stricter quality gates to security-sensitive and business-critical changes.
- Follow documented team policies when handling exceptional CI failures.
- Do not claim that a change is validated when required checks have not actually completed successfully.

### Flaky Test Management

- Investigate inconsistent test results instead of immediately disabling unreliable tests.
- Identify root causes such as shared state, timing dependencies, race conditions, environment instability, and improper cleanup.
- Prefer deterministic tests that do not depend on arbitrary delays or execution order.
- Use synchronization mechanisms and controlled test data where appropriate.
- Fix flaky tests rather than repeatedly rerunning them without investigation.
- Temporarily quarantine a test only when necessary to unblock reliable validation.
- Document quarantined tests with a clear reason, owner, and tracking issue.
- Define a reasonable timeline for fixing and re-enabling quarantined tests.
- Do not interpret flaky test failures as proof that production code is correct.
- Monitor quarantined tests to prevent temporary exceptions from becoming permanent.