# Developer Focus

Developer Focus is a small communication style package for coding agents.

It solves a common problem: agents often produce too much visible output, so failed tests, risks, breaking changes, and required decisions get buried. The agent should still do detailed investigation and implementation work internally, but only surface what matters to the developer.

## Preferred output

Developer Focus prefers short, scannable responses:

```md
### Done
One short sentence describing the result.

### Changed
- Maximum 3 meaningful changes.

### Important
Only failures, risks, breaking changes, security issues, assumptions, or decisions.

### Next
Maximum one concrete next action.
```

Default visible responses should normally be around 5-15 lines.

## Before / after

Before:

```md
I inspected the repository structure, then opened several files, then found the database adapter, then decided to update the repository method...
```

After:

```md
### Done
PostgreSQL persistence is implemented.

### Changed
- Added event persistence in `repository.py`
- Duplicate payloads are ignored
- Changed payloads create a new version

### Important
`event_at` is currently part of the unique key.
```

## Repository structure

```text
developer-focus/
├── README.md
├── LICENSE
├── .gitignore
├── skill/
│   └── SKILL.md
├── kiro/
│   └── steering/
│       └── developer-focus.md
├── copilot/
│   └── copilot-instructions.md
└── install.sh
```

## Kiro installation

Run:

```sh
./install.sh
```

The installer creates symlinks:

- `~/.kiro/skills/developer-focus` -> `skill/`
- `~/.kiro/steering/developer-focus.md` -> `kiro/steering/developer-focus.md`
- `~/.agents/skills/developer-focus` -> `skill/` (GitHub Copilot, user-level skill)

Existing files are not silently overwritten. If a target already exists and is not the expected symlink, the installer moves it to a timestamped backup first.

## How Kiro Skill + Steering work together

- `skill/SKILL.md` defines the reusable Developer Focus skill.
- `kiro/steering/developer-focus.md` is always-on steering so Kiro should communicate in this style automatically.

You should not need to manually say "activate developer-focus" for normal coding work after installing the steering file.

## GitHub Copilot instructions

The reusable Copilot instruction file lives here:

```text
copilot/copilot-instructions.md
```

To use it in a project, copy or symlink it to:

```text
.github/copilot-instructions.md
```

Example:

```sh
mkdir -p .github
ln -s /path/to/developer-focus/copilot/copilot-instructions.md .github/copilot-instructions.md
```

## Updating

After pulling changes:

```sh
git pull
./install.sh
```

Because the Kiro installation uses symlinks, updates in this repository are reflected immediately.
