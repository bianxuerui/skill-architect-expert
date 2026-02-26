# Coding Execution Checklist

Follow these rules while implementing.

## Scope Discipline
- Keep changes inside confirmed scope.
- Avoid unrelated refactors.
- If new requirements emerge, pause and reconfirm.

## Minimal Safe Change
- Prefer smallest working change per task.
- Preserve existing behavior unless requirement says otherwise.
- Keep interfaces stable unless migration is planned.

## Task-by-Task Execution
- Implement atomic tasks in planned order.
- After each task, run the defined verification action.
- Record completion status before moving on.

## Complex Changes
- Land structure first (types, interfaces, stubs).
- Fill behavior incrementally.
- Add guards around risky operations.

## Quality During Coding
- Handle errors at proper boundaries.
- Respect null/empty/boundary cases.
- Avoid performance anti-patterns in hot paths.

## Traceability
- Link each code change to a planned task ID.
- Report changed files with line-level references in final output.
