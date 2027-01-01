# Cursor Integration

This directory documents how to use the shared toolkit with Cursor without
copying skill or rule content.

## Setup

Run commands from the project root. Before creating a symlink, check that its
destination does not already exist, including as a symlink. If it exists, inspect
and merge manually instead of overwriting it.

### Skills

Skills live in [`.claude/skills/`](../.claude/skills/). Expose the complete skill
directories through Cursor's project skill location:

```bash
mkdir -p .cursor
ln -s ../.claude/skills .cursor/skills
```

Run this once per clone. Keeping the complete directories preserves each
`SKILL.md` file and its supporting scripts, examples, and references. Skills are
loaded when relevant, rather than being treated as always-on rules.

### Project rules

Generate the project-root `AGENTS.md` using
[`AGENTS.example.md`](../AGENTS.example.md) and the prompts in the
[main README](../README.md#3-generate-your-agentsmd).
Cursor supports `AGENTS.md` as project instructions. Its rule summaries and
links instruct the agent to read the full shared rules in
[`.claude/rules/`](../.claude/rules/).

Do not expose `SKILL.md` files as plain `.md` rules in `.cursor/rules/`.
Cursor's native project rules use `.mdc` filenames and Cursor-specific activation
metadata; a directory symlink alone does not adapt that format.
This integration uses `AGENTS.md` for rules instead of maintaining another copy.

## Installing and maintaining skills

```bash
npx skills add https://github.com/LSalmerT/drupal-ai-openspec --skill SKILL_NAME
```

Install into `.claude/skills/` so the existing symlink exposes the new skill
without additional links. Edit shared rules only in `.claude/rules/` and keep the
`AGENTS.md` summaries and links current.

Verify skill discovery in Cursor's settings and confirm that `AGENTS.md` is
included in the agent's instructions. Preserve symlinks when copying or checking
out the toolkit.

See the [main README](../README.md) for the complete adoption workflow.
