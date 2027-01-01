# GitHub Copilot Integration

This directory integrates GitHub Copilot in VS Code with the shared toolkit.
Skill and rule content remains in `.claude/`; this directory exposes it through
Copilot's native locations without generated copies.

## Project instructions

[`copilot-instructions.md`](copilot-instructions.md) points to the project-root
`AGENTS.md`. Generate that file using
[`AGENTS.example.md`](../AGENTS.example.md) and the prompts in the
[main README](../README.md#3-generate-your-agentsmd).

`AGENTS.md` contains project-specific conventions and an index of shared rules.
Do not concatenate skills into `copilot-instructions.md`.

## Setup

Run commands from the project root. Before creating a symlink, check that its
destination does not already exist, including as a symlink. If it exists, inspect
and merge manually instead of overwriting it.

### Skills

Expose [`.claude/skills/`](../.claude/skills/) through Copilot's native project
skill directory:

```bash
mkdir -p .github
ln -s ../.claude/skills .github/skills
```

Run this once per clone. Copilot discovers the skills and loads their full
content when relevant, not all at once. The directory symlink also preserves
supporting scripts, examples, and references.

### Rules

[`instructions/`](instructions/) contains one relative symlink per source rule
in [`.claude/rules/`](../.claude/rules/). Each link uses the
`*.instructions.md` filename recognized by Copilot. The shared source files
include `applyTo: "**"` so the current rules apply generally.

The toolkit already includes these rule links. Copying `.github/` in the adoption
workflow preserves them; do not recreate them afterward. To create missing links
in a project that does not already have them:

```bash
mkdir -p .github/instructions
for rule in .claude/rules/*.md; do
  ln -s "../../$rule" ".github/instructions/$(basename "$rule" .md).instructions.md"
done
```

A `.github/rules` directory is not a Copilot instruction location.

## Maintenance and verification

- Edit only the source rules in `.claude/rules/`; links expose updates immediately.
- Add a corresponding instruction link when adding a rule; update or remove links
  when renaming or deleting one.
- Preserve symlinks when copying or checking out the toolkit.
- Keep relative Markdown links valid from both the source and linked locations.
- If introducing scoped rules, keep Claude's `paths` and Copilot's `applyTo`
  scopes consistent.

Install additional skills into `.claude/skills/`:

```bash
npx skills add https://github.com/LSalmerT/drupal-ai-openspec --skill SKILL_NAME
```

The skill symlink exposes new skills without additional setup.
Use **Chat: Open Customizations** in VS Code to check that skills and instructions
are discovered. Filesystem links alone do not prove that a particular client
version has loaded them.

See the official [skill locations](https://code.visualstudio.com/docs/agents/reference/agent-skills-reference#_skill-locations),
[instruction formats](https://code.visualstudio.com/docs/agents/reference/custom-instructions-reference#_supported-formats-and-locations),
and the [main README](../README.md) for the full adoption workflow.
