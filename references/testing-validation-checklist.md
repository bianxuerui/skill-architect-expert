# Testing and Validation Checklist

Select checks based on project language and tooling.

## Universal Baseline
- Build succeeds.
- Lint or static checks succeed.
- Core acceptance scenarios pass.
- No new critical runtime errors observed.

## Language-Oriented Validation Paths

### JavaScript / TypeScript
- Run type checking if configured.
- Run unit/integration tests if available.
- Verify async error paths and boundary cases.

### Python
- Run lint/type checks if configured.
- Run unit/integration tests if available.
- Verify exception paths and data validation.

### Java / Kotlin
- Run compile and test tasks.
- Verify nullability and contract constraints.
- Validate dependency and config resolution.

### Go
- Run build and test commands.
- Check error returns and context cancellation.
- Verify concurrency safety for shared state.

### Rust
- Run build/check/test commands.
- Validate ownership/lifetime-sensitive logic.
- Confirm error propagation and boundary checks.

## If Automated Tests Are Missing
Run a minimum manual validation set:
1. Happy-path scenario from requirement spec.
2. At least one failure-path scenario.
3. At least one boundary scenario (empty/null/zero/max).

## Validation Evidence
Record:
- Command/check executed
- Result (pass/fail)
- Notes on residual risk
