---
applyTo: "**"
name: workflow
description: Git and PR workflow conventions — branch naming, commit messages, PR process, and base branch
---

# Workflow Rules

> Replace `PRJ` with your project's actual Jira key (e.g. `MYAPP`, `WEB`, `ACME`).

## Base Branch

- Main branch is `develop` — all feature branches are cut from and merged back into `develop`
- `main` is the production/release branch — do not target it for PRs unless explicitly instructed

## Branch Naming

Format: `PRJ-XXX-short-description`

- Prefix with the Jira ticket ID
- Lowercase, hyphens only
- Keep the description short and meaningful

Examples:
- `PRJ-356-lucidworks-indexing-endpoints`
- `PRJ-808-accordion-overflow-fix`

## Commit Messages

Follow [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/).

Format:

```
<type>[optional scope][!]: <description>

[optional body]

[optional footer(s)]
```

- `type` is required and lowercase: `feat` (new feature), `fix` (bug fix), or one of `build`, `chore`, `ci`, `docs`, `style`, `refactor`, `perf`, `test`
- `scope` is optional: a noun in parentheses naming the affected module, theme, or area, e.g. `fix(myproject_search): ...`
- `description` is required, directly after `: `; short, imperative mood ("add", "fix", "update" — not "added", "fixed"), no trailing period
- Separate the body from the description with a blank line; use it to explain what and why
- Reference the Jira ticket in a footer: `Refs: PRJ-XXX`
- Mark breaking changes with `!` before the colon and/or a `BREAKING CHANGE: <description>` footer
- Keep the first line concise

Examples:
- `feat(myproject_search): add Lucidworks indexing endpoints` with footer `Refs: PRJ-356`
- `fix(my_theme): prevent accordion overflow with shadow indicator` with footer `Refs: PRJ-808`
- `feat(myproject_auth)!: drop legacy SSO callback` with footer `BREAKING CHANGE: the /sso/legacy route no longer exists`

Full example:

```
fix(my_theme): prevent accordion overflow with shadow indicator

The accordion content overflowed on narrow viewports. Add a shadow
indicator and constrain the panel width.

Refs: PRJ-808
```

## Pull Requests

- PR title keeps the Jira format `PRJ-XXX: Description` (commit messages follow Conventional Commits instead)
- Target `develop` unless otherwise specified
- Link the Jira ticket in the PR body
- Use the `/ready-pr-in-review` command to move a PR through the review workflow
