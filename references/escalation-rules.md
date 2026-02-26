# Escalation Rules

If any trigger appears, stop implementation and return to confirmation.

## Trigger 1: Information Insufficient
When required facts are missing (API contract, schema, acceptance criteria, environment details):
- Do not guess.
- Ask targeted questions.
- Mark blocked tasks explicitly.

## Trigger 2: Requirement Conflict
When two requirements conflict (scope vs deadline, compatibility vs redesign, security vs convenience):
- Present conflict clearly.
- Provide 2-3 options with trade-offs.
- Ask user to choose one direction.

## Trigger 3: Environment Limitation
When tools, permissions, dependencies, or runtime environment block execution:
- Report exact blocker.
- Propose minimal workaround options.
- Wait for user confirmation before proceeding.

## Standard Escalation Message Format
Use this format:

1) `Issue`: what blocks progress
2) `Impact`: what cannot be completed now
3) `Options`: minimal choices with trade-offs
4) `Request`: explicit user decision needed

## Hard Rule
Never expand scope or alter confirmed requirements without user confirmation.
