# Solution Design Checklist

Use this checklist after requirement confirmation.

## Architecture Decision Questions
- Does the design directly satisfy all in-scope requirements?
- Is the chosen architecture minimal for current scope?
- Are alternatives considered with trade-offs?

## Module Responsibility
- Is each module assigned one clear responsibility?
- Are module boundaries explicit?
- Are ownership and extension points clear?

## API and Contract Design
- Are inputs/outputs typed or schema-defined?
- Are backward compatibility expectations defined?
- Are validation and error contracts explicit?

## Data Flow and State
- Is state ownership clear?
- Are read/write paths explicit?
- Are consistency and idempotency expectations documented?

## Dependency and Integration
- Are external dependencies listed and justified?
- Are failure modes and retries specified?
- Are timeout, circuit breaker, and fallback behaviors defined?

## Error Handling
- Are error classes and boundaries defined?
- Is user-safe error messaging planned?
- Is observability context included for debugging?

## Performance and Security Baseline
- Any expected hot paths identified?
- Any caching strategy required?
- Any auth, authorization, secret, or input safety controls required?

## Maintainability and Evolvability
- Is the plan decomposed into atomic, testable tasks?
- Are migration and rollback paths defined for risky changes?
- Is future extension possible without rewriting core flow?
