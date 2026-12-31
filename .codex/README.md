# Codex Integration

This directory documents how to integrate [OpenAI Codex](https://github.com/openai/codex)
with the same skills used by Claude Code. Codex's current repository skill
location is `.agents/skills/`; `.codex/` contains this guide, not the shared skills.

## Setup

Skills live in [`.claude/skills/`](../.claude/skills/). Run these commands from the
project root to expose them through Codex's native skill location:

```bash
mkdir -p .agents
ln -s ../.claude/skills .agents/skills
```

Run this once per clone, only if `.agents/skills` does not already exist,
including as a symlink. If it exists, inspect and merge manually instead of
overwriting it.

Codex supports symlinked skill directories. It discovers the available skills
and loads their full instructions when selected, rather than loading all skill
content into every conversation.

## Project instructions

Generate the project-root `AGENTS.md` using
[`AGENTS.example.md`](../AGENTS.example.md) and the prompts in the
[main README](../README.md#3-generate-your-agentsmd).
Codex reads that file for project conventions; its rule summaries and links
instruct the agent to read the full rules in
[`.claude/rules/`](../.claude/rules/).

## Installing skills

```bash
npx skills add https://github.com/LSalmerT/drupal-ai-openspec --skill SKILL_NAME
```

Install into `.claude/skills/` so the directory symlink exposes new skills without
additional links. If a change does not appear, restart Codex and check its skill
list.

See the [official Codex skills documentation](https://developers.openai.com/codex/skills/)
for supported locations and discovery behavior, and the
[main README](../README.md) for the full list of available skills.
