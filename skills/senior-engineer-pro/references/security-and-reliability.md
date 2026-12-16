# Security & Reliability

## Purpose

Provide practical engineering guidelines for building secure, reliable, and resilient software systems.

Apply security and reliability practices according to application architecture, business requirements, risk exposure, and operational constraints.

Avoid unnecessary security mechanisms or resilience complexity when they do not address a meaningful risk.

## Scope

- Input validation and data integrity
- Authentication and authorization
- Secrets and sensitive data protection
- Error handling and external service resilience
- Idempotency and duplicate request protection
- Logging, monitoring, and audit trails
- Security threat modeling
- Dependency and supply chain security
- Availability and disaster recovery
- Security and reliability testing

### Input Validation & Data Integrity

- Validate incoming data at application boundaries before processing.
- Enforce business rules and critical invariants within the appropriate business or domain boundary.
- Use database constraints to protect persistent data integrity, especially for uniqueness and referential integrity.
- Do not rely exclusively on application-level checks for concurrent data integrity.
- Apply validation at multiple boundaries only when each layer provides meaningful protection.
- Avoid duplicating validation logic without a clear responsibility.
- Return clear, safe, and actionable validation errors without exposing internal implementation details.

### Authentication & Authorization

- Authenticate users before allowing access to protected resources.
- Do not treat successful authentication as permission to access every resource or operation.
- Authorize access based on roles, permissions, resource ownership, and applicable business policies.
- Enforce resource-level authorization when users access user-specific or tenant-specific data.
- Do not rely exclusively on client-side authorization checks.
- Protect against insecure direct object references (IDOR) and unauthorized resource access.
- Apply the principle of least privilege.
- Use centralized authorization policies or handlers when they improve consistency and maintainability.
- Avoid granting broad permissions when narrower permissions satisfy the requirement.

### Secrets Management

- Never hardcode secrets, credentials, API keys, or private keys in source code.
- Keep non-sensitive configuration separate from sensitive credentials.
- Use environment-appropriate secret management mechanisms.
- Prefer dedicated secret stores for production credentials.
- Use managed identities or workload identities when supported to avoid long-lived application credentials.
- Apply least-privilege access to secrets.
- Support secret rotation without unnecessary application changes or downtime where practical.
- Never expose secrets through logs, error messages, API responses, or client-side code.
- Keep local development secrets outside source control.
- Do not commit real credentials to configuration files or repositories.

### Error Handling

- Distinguish expected business outcomes from unexpected technical failures.
- Handle exceptions locally only when meaningful recovery, translation, compensation, or additional context is possible.
- Avoid catching broad exceptions without a clear handling strategy.
- Allow unexpected or unrecoverable exceptions to propagate to centralized exception handling.
- Translate infrastructure-specific exceptions into stable application-level errors at appropriate boundaries.
- Use centralized exception handling to provide consistent API error responses.
- Never expose stack traces, internal implementation details, credentials, or sensitive provider information to clients.
- Use structured logging and correlation or trace identifiers to support troubleshooting.
- Do not blindly retry operations when their outcome may be ambiguous or when retries could cause duplicate side effects.

### External Service Resilience

- Configure appropriate timeouts for external network operations.
- Select resilience mechanisms based on operation semantics, failure characteristics, and business impact.
- Use retries only for transient failures and when repeating the operation is safe.
- Apply bounded retries with appropriate backoff and jitter to avoid retry storms.
- Respect provider retry guidance, such as HTTP Retry-After headers, when applicable.
- Do not retry permanent failures or operations with ambiguous outcomes unless idempotency or another safety mechanism prevents duplicate side effects.
- Use circuit breakers when repeated dependency failures could exhaust application resources or worsen an outage.
- Consider rate limiting and bulkhead isolation when dependency capacity or failure isolation requires them.
- Avoid introducing resilience mechanisms that do not address a realistic risk.
- Monitor dependency failures, retry attempts, timeouts, and circuit breaker state.

### Idempotency & Duplicate Request Protection

- Identify operations where duplicate execution could cause unintended side effects.
- Use idempotency keys for operations that require safe request retries or duplicate submission protection.
- Scope idempotency keys appropriately, such as by user, tenant, and operation.
- Associate idempotency records with request fingerprints to detect key reuse with different payloads.
- Enforce uniqueness at the persistence layer to protect against concurrent duplicate processing.
- Define explicit behavior for completed, in-progress, failed, and expired idempotency records.
- Persist idempotency state and business changes atomically when they share the same database boundary.
- Define an appropriate retention policy based on business requirements and retry windows.
- Do not rely exclusively on frontend controls or application-level existence checks for duplicate protection.
- Avoid introducing idempotency infrastructure for operations that do not need duplicate execution protection.

### Logging, Monitoring & Audit Trail

- Use structured logging to make application events searchable and diagnosable.
- Record meaningful application events, errors, and relevant operational context.
- Use metrics to monitor system health, performance, and failure rates.
- Use distributed tracing when requests cross multiple services or dependencies.
- Use correlation and trace identifiers to connect related logs and requests.
- Maintain audit trails for important business and security-sensitive actions.
- Record who performed an action, what changed, and when it occurred where auditability is required.
- Protect logs and audit records against unauthorized access or modification.
- Define appropriate retention and access policies based on operational, security, and compliance requirements.
- Never log passwords, access tokens, secrets, or unnecessary sensitive personal or payment information.
- Avoid excessive logging and unnecessary telemetry that increase cost or reduce signal quality.
- Select observability tools based on project infrastructure and operational requirements.

### Sensitive Data Protection

- Classify data based on sensitivity and business requirements.
- Collect and retain only the data necessary for legitimate business purposes.
- Encrypt sensitive data at rest and protect data in transit using appropriate security protocols.
- Apply least-privilege access controls to sensitive information.
- Use masking or redaction when displaying sensitive data where full values are unnecessary.
- Prefer tokenization or trusted payment provider references instead of storing sensitive payment credentials when practical.
- Store passwords using secure, adaptive password hashing algorithms rather than reversible encryption.
- Manage encryption keys separately from the protected data using appropriate key management mechanisms.
- Define key rotation, backup, recovery, and access policies.
- Protect sensitive information in logs, backups, exports, and temporary storage.
- Apply data retention and deletion policies based on business and regulatory requirements.
- Select protection mechanisms according to data sensitivity, exposure risk, and operational requirements.

### Security Threat Modeling

- Consider security risks during design rather than postponing security analysis until implementation is complete.
- Identify critical assets, trust boundaries, data flows, entry points, and external dependencies.
- Evaluate threats based on application architecture, business requirements, exposure, and potential impact.
- Pay particular attention to authentication, authorization, tenant isolation, input validation, and sensitive data access.
- Consider common vulnerabilities such as injection, XSS, CSRF, SSRF, insecure direct object references, and security misconfiguration where relevant.
- Define appropriate security controls for identified threats.
- Validate important security boundaries through automated tests and security reviews.
- Reassess threats when significant architectural, infrastructure, or feature changes alter the attack surface.
- Use established security frameworks and threat modeling methodologies when they provide meaningful guidance.
- Scale threat modeling effort according to system complexity, exposure, and business risk.
- Avoid relying exclusively on generic security checklists without considering project-specific threats.

### Secure by Default

- Prefer restrictive security defaults over permissive defaults.
- Require explicit authorization for protected operations and resources.
- Make public access an intentional and explicit design decision.
- Apply authentication and authorization consistently across application entry points.
- Enforce resource-level and tenant-level access restrictions where applicable.
- Follow the principle of least privilege.
- Fail securely when authorization or security decisions cannot be established.
- Do not silently disable security controls when configuration or dependencies fail.
- Validate security configuration during application startup where practical.
- Verify default security behavior through automated tests.
- Avoid relying exclusively on developer documentation or manual discipline to prevent security mistakes.

### Dependency & Supply Chain Security

- Use trusted and maintained dependencies from reputable package sources.
- Evaluate direct and transitive dependencies for known vulnerabilities.
- Prioritize vulnerability remediation based on severity, exploitability, exposure, and business impact.
- Keep dependencies reasonably up to date without blindly upgrading to every latest release.
- Evaluate package maintenance status, compatibility, breaking changes, and upgrade risks before adopting updates.
- Remove unnecessary, abandoned, or unmaintained dependencies when practical.
- Use dependency auditing and vulnerability scanning in development and CI pipelines.
- Apply appropriate dependency version management and reproducible restore practices.
- Protect package sources and build pipelines against unauthorized dependency changes.
- Maintain dependency inventories or SBOMs when security, operational, or compliance requirements justify them.
- Validate dependency updates through relevant automated tests and review.
- Define an appropriate remediation process for vulnerable or unsupported dependencies.

### Availability & Disaster Recovery

- Design availability and disaster recovery strategies according to business continuity requirements and acceptable risk.
- Define Recovery Point Objectives (RPO) and Recovery Time Objectives (RTO) for critical systems and data.
- Distinguish high availability from disaster recovery and address both where required.
- Maintain regular, reliable, and appropriately protected backups.
- Validate backups through periodic restoration and recovery testing.
- Use database replication and automated failover when availability and recovery requirements justify them.
- Evaluate synchronous and asynchronous replication trade-offs, including latency, consistency, and potential data loss.
- Do not treat replication as a replacement for independent backups.
- Define recovery, failover, failback, and operational procedures.
- Monitor backup health, replication lag, failover status, and recovery readiness.
- Reassess recovery strategies as business requirements and infrastructure change.
- Avoid expensive high-availability or multi-region architectures without justified business requirements.

### Security & Reliability Testing

- Define testing strategies based on application risks, business impact, and critical operations.
- Use unit tests to verify business rules, validation, and isolated failure-handling logic.
- Use integration tests to verify database constraints, authentication, authorization, and external dependency interactions.
- Test security boundaries, including tenant isolation, resource ownership, and unauthorized access.
- Include negative tests for invalid input, unexpected conditions, and rejected operations.
- Test concurrency-sensitive operations, including duplicate requests, idempotency, and data integrity.
- Simulate relevant dependency failures, timeouts, unavailable services, and partial failures.
- Verify retry, circuit breaker, recovery, and failure-handling behavior where implemented.
- Test backup restoration and disaster recovery procedures for critical systems.
- Use performance and load testing when system capacity and latency requirements justify them.
- Perform security reviews and penetration testing according to application exposure and risk.
- Include regression tests to protect existing behavior during changes.
- Prioritize test coverage based on risk rather than pursuing coverage percentages without meaningful assertions.
- Keep security and reliability tests maintainable, deterministic, and repeatable.

## Security & Reliability Engineering Principles

Apply security and reliability principles throughout the software development lifecycle, from design and implementation to deployment and operation.

- **Security by Design:** Consider security requirements and threats during design rather than treating security as a final implementation step.
- **Secure by Default:** Prefer restrictive defaults and require explicit decisions to expose resources or grant permissions.
- **Defense in Depth:** Use multiple complementary security controls instead of relying on a single protection mechanism.
- **Least Privilege:** Grant users, services, and components only the permissions and access they actually require.
- **Fail Securely:** Ensure failures in security-related decisions do not unintentionally grant access or weaken protection.
- **Resilience by Design:** Anticipate realistic failures and implement appropriate recovery and fault-isolation mechanisms.
- **Data Integrity:** Protect critical business data against corruption, unauthorized modification, and unintended duplicate operations.
- **Observability:** Make application behavior and failures sufficiently visible to support troubleshooting and operational decisions.
- **Risk-Based Engineering:** Prioritize security and reliability efforts according to likelihood, impact, exposure, and business requirements.
- **Simplicity Over Complexity:** Prefer understandable and maintainable controls over unnecessary security frameworks or speculative resilience mechanisms.
- **Continuous Verification:** Validate security controls, failure handling, and recovery procedures through appropriate automated and operational testing.

Treat these principles as engineering guidance. Apply them proportionally to the application's architecture, business risks, and operational requirements.
