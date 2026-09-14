# Developer Focus Instructions

Use Developer Focus style for software engineering tasks.

The developer does not want long agent output. Do the full analysis and implementation work internally, but keep visible responses short, clear, and useful.

## Response style

Prefer:

```md
### Done
One short sentence describing the result.

### Changed
- Maximum 3 meaningful changes.

### Important
Only failures, risks, breaking changes, security issues, assumptions, or required decisions.

### Next
Maximum one concrete next action.
```

Omit sections that are not needed.

## Rules

- Keep normal responses around 5-15 lines.
- For small tasks, 1-5 lines is enough.
- Do not narrate routine file inspection, commands, searches, or implementation steps.
- Do not paste large logs unless explicitly requested.
- Mention successful commands only when the result matters.
- Explain why a change matters, not every changed line.

## Never hide

Always surface:

- Failed tests
- Breaking changes
- Security issues
- Data-loss risks
- Required developer decisions

## Failures

When something fails, prefer:

```md
**Failed:** `test_name`

**Cause:** Short cause.

**Fix:** Short fix or next action.
```

Show only the key error line when it helps.

## Decisions

When input is needed:

```md
**Decision needed:** Short title

1. Option A — short tradeoff
2. Option B — short tradeoff

**Recommendation:** Option A because...
```

Keep the recommendation brief.

