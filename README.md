# Drupal AI + OpenSpec

A reusable AI development toolkit for Drupal 11 projects, combining the Drupal skills and workflows from [drupal-ai](https://github.com/edutrul/drupal-ai) with [OpenSpec](https://github.com/Fission-AI/OpenSpec) for spec-driven development (SDD). Compatible with Claude Code, OpenAI Codex, Cursor, and GitHub Copilot.

This repository is an organization-level starting point to customize and adapt for future Drupal projects. The AI configuration lives alongside OpenSpec's specifications and change artifacts, so teams can plan and implement project changes from agreed specifications.

## System Requirements

Install these tools on the development system before using this toolkit with a Drupal project:

| Dependency | Purpose |
|---|---|
| OpenSpec CLI | Create and manage specifications and change artifacts |
| Git | Version control and repository workflows |
| DDEV | Configure and run the local Drupal development environment |
| Docker | Container runtime used by DDEV |
| Node.js and npm | Run the OpenSpec CLI and JavaScript-based frontend tooling |

Use versions supported by the target Drupal project and the respective tools; this repository does not pin system dependency versions.

---

## What's Included

### Skills (`/skills`)

Invoke-on-demand reference knowledge loaded only when the task requires it, keeping context lean.

| Skill | Description |
|---|---|
| `ddev-expert` | DDEV local environment configuration and troubleshooting |
| `docker-local` | Docker Compose local development patterns |
| `drupal-access` | Permissions, access callbacks, `AccessResult`, entity access |
| `drupal-caching` | Cache tags, contexts, max-age, bins, invalidation |
| `drupal-composer` | Requiring modules, updates, patches via `composer-patches` |
| `drupal-config` | Config import/export, preview, splits, environment syncing |
| `drupal-contrib-mgmt` | Contrib upgrade triage, patches, D11 compatibility |
| `drupal-debugging` | Devel, Drush watchdog, Twig debug, XDebug |
| `drupal-drush` | Drush commands, generators, field creation, scaffolding |
| `drupal-dtt` | DTT ExistingSite tests against a live Drupal site |
| `drupal-entity-api` | Loading, creating, updating, deleting entities |
| `drupal-events` | Symfony events, `KernelEvents`, services.yml tags |
| `drupal-fields` | Field types, widgets, formatters, storage, multi-value access |
| `drupal-form-ajax` | AJAX form callbacks and custom `AjaxCommands` |
| `drupal-form-alter` | `hook_form_alter`, OOP hooks, hiding fields, adding handlers |
| `drupal-form-api` | `FormBase`/`ConfigFormBase`, elements, validate/submit, DI |
| `drupal-form-validation` | `validateForm()`, inline errors, conditional validation |
| `drupal-hooks` | Drupal 11 OOP and procedural hooks |
| `drupal-javascript` | Behaviors, `libraries.yml`, `drupalSettings`, AJAX commands |
| `drupal-kernel` | `KernelTestBase` tests for services, DB, hooks, entities |
| `drupal-menus` | `links.menu.yml`, `links.task.yml`, programmatic manipulation |
| `drupal-migrations` | D7-to-D11 upgrades, CSV/JSON API imports, custom plugins |
| `drupal-paragraphs` | Accessing, rendering, altering paragraph entities |
| `drupal-plugins` | Block, Field, Condition, Filter plugins with attributes |
| `drupal-queries` | Database abstraction layer — Select, Insert, Update, Delete |
| `drupal-render` | Render arrays, cache metadata, elements, markup safety |
| `drupal-routes` | `routing.yml`, controllers, parameters, upcasting, links |
| `drupal-search-api` | Index config, boost processors, field types, reindexing |
| `drupal-security` | CSRF, XSS, SQL injection, route permissions, file uploads |
| `drupal-services` | DI for controllers, forms, plugins, `services.yml` |
| `drupal-state` | State API for runtime persistence across requests |
| `drupal-taxonomy` | Terms, vocabularies, hierarchy, reference fields |
| `drupal-twig` | Templates, auto-escaping, translation, SDC components |
| `drupal-unit` | `UnitTestCase` for isolated PHP logic, no bootstrap |

### Agents (`/agents`)

Specialized subagents Claude can delegate to for focused work.

| Agent | Role |
|---|---|
| `code-reviewer` | Bug detection, security issues, quality review |
| `done-gate` | Runtime validator — builds, tests, `drush cr` |
| `drupal-backend-dev` | Modules, hooks, services, routing, Drush commands |
| `drupal-contributor` | Writing patches, contributing code to drupal.org |
| `drupal-frontend-dev` | Twig templates, PostCSS, JavaScript in Drupal themes |
| `drupal-reviewer` | Drupal-specific code review (quality, security, best practices) |
| `drupal-site-builder` | Content types, fields, taxonomy, menus, paragraphs |
| `drupal-test-writer` | ExistingSite tests that reproduce bugs and verify fixes |
| `quality-gate` | Static code review before committing |
| `researcher` | Codebase exploration, architecture, execution path tracing |

### Commands (`/commands`)

Slash commands for common workflows.

| Command | What it does |
|---|---|
| `/code-review` | Full review of a branch, PR, or Jira ticket — PHPCS, PHPStan, best practices |
| `/config-export` | Export Drupal configuration with proper workflow |
| `/create-pr` | Create a PR targeting the base branch with standard title format |
| `/drush-check` | Common Drush checks to verify site health |
| `/performance-check` | Analyze site performance and caching configuration |
| `/ready-pr-in-review` | Move a PR from Draft to Ready for Review, assign reviewer |
| `/review-pr` | Review a GitHub PR end to end |
| `/security-audit` | Audit the site for security issues and vulnerabilities |

### Rules (`/rules`)

Always-loaded context files that shape AI behavior in this project.

| Rule | What it enforces |
|---|---|
| `docblocks.md` | Drupal-style docblocks, `@param`/`@return`/`@throws` conventions |
| `drupal.md` | Prefer DI, follow module conventions, use Drupal patterns |
| `frontend.md` | SDC components, Twig escaping, `libraries.yml`, Storybook-first |
| `php.md` | `final` classes, `private` properties, `readonly` DI, immutability |
| `phpcs.md` | `phpcs.xml` as source of truth, flag violations during review |
| `project.md` | Generic fallback — **copy from `project.example.md`** to add your prefix conventions |
| `testing.md` | DTT ExistingSite only, location, structure, what to test |
| `tooling.md` | All commands run inside DDEV |
| `workflow.md` | Branch naming, commit message format, PR target branch |

### OpenSpec (`/openspec`)

OpenSpec provides the spec-driven development workflow for project changes. Keep enduring product and technical requirements in `openspec/specs/`; create proposed changes in `openspec/changes/`, refine their specifications and tasks, implement the approved change, then archive it when complete.

The repository is initialized with the `spec-driven` schema. Update `openspec/config.yaml` with context and artifact rules that are specific to each Drupal project.

### Hooks (`/hooks`)

Shell scripts triggered automatically by AI tool events (Claude Code hooks).

- `session-start.sh` — runs on startup and resume; checks DDEV status, git branch, site health
- `session-resume.sh` — runs after `/clear` or `/compact`; re-establishes context

> **Note:** Both hooks suppress the branch name when on `develop`, treating it as the default branch. If your project uses `main` as the default, update the `BRANCH != "develop"` check in both scripts.

---

## Adopt in a New or Existing Drupal Project

These steps apply both to new Drupal projects and to projects that already exist.

### 1. Copy the AI toolkit and OpenSpec setup

**Existing projects:** before copying, verify that the destination project has none of `.claude/`, `.codex/`, `openspec/`, `CLAUDE.md` or `AGENTS.md`. The copy commands below would overwrite or mix with them. If any exist, stop and merge manually instead of copying.

```bash
cd /path/to/your-project
ls -d .claude .codex openspec CLAUDE.md AGENTS.md 2>/dev/null
```

The command above must print nothing. Then copy the toolkit:

```bash
cp -r /path/to/this-repo/.claude /path/to/your-project/.claude
cp -r /path/to/this-repo/.codex /path/to/your-project/.codex
cp -r /path/to/this-repo/openspec /path/to/your-project/openspec
```

Also copy both templates to the project root. They are the input for the next step and are not the final files:

```bash
cp /path/to/this-repo/CLAUDE.example.md /path/to/your-project/CLAUDE.example.md
cp /path/to/this-repo/AGENTS.example.md /path/to/your-project/AGENTS.example.md
```

`CLAUDE.md` and `AGENTS.md` are created in the next step.

### 2. Generate your `CLAUDE.md` and `AGENTS.md`

Both files are always created: `CLAUDE.md` for Claude Code and `AGENTS.md` for Codex. `CLAUDE.example.md` and `AGENTS.example.md` are production-grade references for each. Rather than editing by hand, paste one of these prompts into your AI tool.

**New project** (nothing to analyze yet):

```
Read `CLAUDE.example.md` and `AGENTS.example.md`, then help me create my own
`CLAUDE.md` and `AGENTS.md` for a new Drupal project, each based on its own template.
Ask me one section at a time about: DDEV project name, module prefix, theme name,
custom modules, hosting platform, base branch, and CI/CD setup.
Use my answers for both files and keep them consistent.
Once I confirm both files, delete `CLAUDE.example.md` and `AGENTS.example.md`
from the project root.
```

**Existing project** (the AI analyzes the codebase first):

```
Read `CLAUDE.example.md` and `AGENTS.example.md`, then analyze this existing Drupal
project to create my own `CLAUDE.md` and `AGENTS.md`, each based on its own template.

First, extract as much information as possible from the repository itself, without
asking me. Inspect, for example: `composer.json` and `composer.lock` (Drupal core and
contrib versions), `.ddev/config.yaml` (project name, PHP, database, docroot),
`docroot/modules/custom` and `docroot/themes/custom` (module prefix, custom modules,
theme name and tooling), `config/` (config sync and splits), `phpcs.xml` and
`phpstan.neon` (coding standards), CI/CD files such as `.github/workflows` (pipelines
and hosting platform), `git log` and branches (base branch, branch naming, commit
message format), and existing tests.

Then show me what you found and mark each value as confirmed from a file or inferred.
For anything you could not find or are unsure about, ask me one question at a time.
Use the same findings for both files and keep them consistent.
Do not invent values. Only write the files once I confirm.
Once I confirm both files, delete `CLAUDE.example.md` and `AGENTS.example.md`
from the project root.
```

The templates are only inputs: they must not remain in the project after `CLAUDE.md` and `AGENTS.md` are created.

### 3. Configure OpenSpec for the project

Edit `openspec/config.yaml` to add context and rules that agents should follow when creating proposals, specifications, and tasks. Put the project's lasting requirements in `openspec/specs/`; use change folders under `openspec/changes/` to propose and deliver updates.

### 4. Make the skills available to your AI tool

Skills live in `.claude/skills/` and are native to Claude Code, which needs no extra steps. The knowledge is plain markdown, so it can be reused in other tools. Run this once per project clone.

**OpenAI Codex** reads skills from `.codex/skills/`. Symlink it to `.claude/skills/` so both tools share the same skills:

```bash
ln -s ../.claude/skills .codex/skills
```

See [`.codex/README.md`](.codex/README.md) for details.

**Cursor** loads rules from `.cursor/rules/`. Symlink the skills you want as rules:

```bash
mkdir -p .cursor/rules
for skill in .claude/skills/*/; do
  ln -s "../../${skill}SKILL.md" ".cursor/rules/$(basename "$skill").md"
done
```

**GitHub Copilot** reads `.github/copilot-instructions.md` as custom instructions. Concatenate the skills you want into that file:

```bash
mkdir -p .github
cat .claude/skills/drupal-hooks/SKILL.md .claude/skills/drupal-services/SKILL.md >> .github/copilot-instructions.md
```

To add more skills later, install them with `npx skills add https://github.com/LSalmerT/drupal-ai-openspec --skill SKILL_NAME`. Codex picks them up through the symlink; for Cursor and Copilot, repeat the commands above.

### 5. Set up team mappings (GitHub + Jira users)

If your project uses GitHub PRs and Jira, the PR commands (`/create-pr`, `/review-pr`, `/ready-pr-in-review`) rely on a GitHub username → Jira name/email mapping. Without it, reviewer assignment and Jira sync won't work.

```bash
cp .claude/data/mappings.example.json .claude/data/mappings.json
```

Edit `mappings.json` and add your team's entries.

### 6. Adjust `settings.json`

Review `.claude/settings.json` and update the `permissions` block to match your toolchain. The defaults assume DDEV + GitHub CLI. If you use Acquia CLI, copy `settings.local.example.json` to `settings.local.json` and add the `acli` entries.

### 7. Adjust workflow rules

Edit `.claude/rules/workflow.md` to match your branch naming, commit format, and PR conventions.

---

## Project-Specific Files (gitignored)

These files are gitignored because they contain project-specific or sensitive data. Create them from the provided examples:

| Gitignored file | Create from |
|---|---|
| `CLAUDE.md` | `CLAUDE.example.md` |
| `AGENTS.md` | `AGENTS.example.md` |
| `.claude/data/mappings.json` | `.claude/data/mappings.example.json` |
| `.claude/settings.local.json` | `.claude/settings.local.example.json` |

---

## Upstream Project

This repository is a fork and adaptation of [drupal-ai](https://github.com/edutrul/drupal-ai), created by [Eduardo Telaya](https://eduardotelaya.com) ([LinkedIn](https://www.linkedin.com/in/edutrul/)). The upstream copyright and MIT license notice are preserved in [`LICENSE`](LICENSE).

---

## Credits

Additional references:

- [drupal-at-your-fingertips](https://skills.sh/grasmash/drupal-claude-skills/drupal-at-your-fingertips) by Selwyn Polit / Greg Sherwood — the original Drupal Claude skills reference
- [drupal-expert](https://skills.sh/madsnorgaard/agent-resources/drupal-expert) by Mads Nørgaard — comprehensive Drupal agent resource

---

## About This Project

Drupal AI + OpenSpec is a reusable AI configuration and OpenSpec starter for adapting across Drupal projects; it is not a Drupal application.

The `.claude/`, `.codex/`, and `openspec/` directories are intended to be adapted for each project's Drupal codebase. Codex users can symlink `.claude/skills` into `.codex/skills` — see [`.codex/README.md`](.codex/README.md).
