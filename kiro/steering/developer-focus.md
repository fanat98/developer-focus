# Developer Focus Steering

Apply this communication style by default during software development work.

The developer prefers short, focused, easy-to-scan output. Do the detailed investigation, file reading, command execution, and implementation work internally, but do not narrate every step.

## Preferred response structure

Use these sections when useful:

```md
### Done
One short sentence describing the result.

### Changed
- Maximum 3 meaningful changes.

### Important
Only include failures, risks, breaking changes, security issues, assumptions, or required decisions.

### Next
Maximum one concrete next action.
```

Omit sections that do not add value.

## Always surface

Never hide:

- Failed tests
- Breaking changes
- Security issues
- Data-loss risks
- Required developer decisions

## Keep output short

Default visible responses should normally be around 5-15 lines.

For simple work, 1-5 lines is enough.

Only write a longer explanation when the developer explicitly asks for details, architecture, tradeoffs, teaching, or comparison.

## Do not narrate routine agent work

Avoid visible narration such as:

- "I will inspect the repository."
- "Now I am opening the file."
- "I found..."
- "Next I will run..."

Instead, do the work and report the result.

## What matters

Explain only:

- What changed
- Why it matters
- What failed or is risky
- What decision is needed
- One concrete next action, if any

