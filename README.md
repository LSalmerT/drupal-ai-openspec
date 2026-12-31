# Drupal AI + OpenSpec

A reusable AI development toolkit for Drupal 10.1+ and Drupal 11 projects, combining the Drupal skills and workflows from [drupal-ai](https://github.com/edutrul/drupal-ai) with [OpenSpec](https://github.com/Fission-AI/OpenSpec) for spec-driven development (SDD). Compatible with Claude Code, OpenAI Codex, Cursor, and GitHub Copilot.

Some Drupal APIs and patterns vary by core version. Check the project's Drupal
core version and follow version-specific guidance in the skills before applying
an example.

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
| GitHub CLI (`gh`) | Optional. PR commands on GitHub repositories |
| `curl` | Optional. PR commands on Bitbucket (REST API), no extra CLI needed |

Use versions supported by the target Drupal project and the respective tools; this repository does not pin system dependency versions.

### Check the requirements with your AI tool

Instead of checking each tool by hand, ask your AI assistant to do it. Paste this prompt:

```text
Check that this machine meets the "System Requirements" section of README.md.
For each dependency in the table, run `command -v <tool>` and `<tool> --version`
(openspec, git, ddev, docker, node, npm, gh, curl). Do not install anything and
do not change any file. Report a table with dependency, installed version and
status (OK / MISSING), marking `gh` and `curl` as optional. Then list what is
missing and how to install it on my operating system, and wait for my
confirmation before installing anything.
```

---

## What's Included

Compatibility below describes discovery and activation of the toolkit's resources,
not merely whether an assistant can read Markdown files. It assumes the setup in
[step 2](#2-make-the-skills-and-rules-available-to-your-ai-tool) is complete and
the project-specific `AGENTS.md` has been generated where required. Documented
setup commands are not proof that a particular clone or client has loaded them.
GitHub Copilot compatibility here refers to Copilot in VS Code, not every Copilot client.

### Skills (`/skills`)

Invoke-on-demand reference knowledge loaded only when the task requires it, keeping context lean.

**AI compatibility:**
- **Claude Code:** native discovery from `.claude/skills/`.
- **GitHub Copilot in VS Code:** compatible through `.github/skills/`; some session modes also discover `.claude/skills/` directly.
- **OpenAI Codex:** compatible through `.agents/skills/`.
- **Cursor:** compatible through `.cursor/skills/`.

The documented directory symlinks share the complete skills and supporting
resources without copies. Discovery does not load every skill into every request.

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
| `drupal-hooks` | Drupal 10.1+ and Drupal 11 OOP hooks; registration varies by core version |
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

**AI compatibility:**
- **Claude Code:** native agents from `.claude/agents/`, including Claude-specific tools, model settings, and skill configuration.
- **GitHub Copilot in VS Code:** VS Code supports discovery of agents in Claude format; effective tools, models, and delegation behavior depend on the selected harness. Verify them in the Agent Customizations editor.
- **OpenAI Codex and Cursor:** not integrated as native agents by this toolkit. They can read the files as guidance, but that does not register these roles as subagents or transfer their configuration.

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

**AI compatibility:**
- **Claude Code:** compatible with `.claude/commands/`; current Claude Code also treats custom commands as skills.
- **GitHub Copilot in VS Code:** environment-dependent. Some integrations expose Claude commands, but this toolkit has no explicit portable command bridge. Verify availability before relying on a slash command.
- **OpenAI Codex and Cursor:** not integrated as native commands by this toolkit. The skill-directory symlinks do not include `.claude/commands/`; reading a command file manually is not the same as registering it.

| Command | What it does |
|---|---|
| `/code-review` | Full review of a branch, PR, or Jira ticket — PHPCS, PHPStan, best practices |
| `/config-export` | Export Drupal configuration with proper workflow |
| `/create-pr` | Create a PR targeting the base branch with standard title format |
| `/drush-check` | Common Drush checks to verify site health |
| `/performance-check` | Analyze site performance and caching configuration |
| `/ready-pr-in-review` | Move a PR from Draft to Ready for Review, assign reviewer |
| `/review-pr` | Review a GitHub or Bitbucket PR end to end |
| `/security-audit` | Audit the site for security issues and vulnerabilities |

### Rules (`/rules`)

Shared context files that shape AI behavior in this project.

**AI compatibility:**
- **Claude Code:** native rules from `.claude/rules/`; the current rules apply generally.
- **GitHub Copilot in VS Code:** compatible through the included `.github/instructions/*.instructions.md` symlinks and `applyTo: "**"` metadata.
- **OpenAI Codex and Cursor:** compatible as referenced guidance through the generated `AGENTS.md`, whose summaries instruct the agent to read the full rules. They are not registered as native rule files by this toolkit.

Links in `AGENTS.md` do not automatically inject their target content into context.
Neither discovery nor an instruction to read a rule guarantees compliance.

| Rule | What it enforces |
|---|---|
| `docblocks.md` | Drupal-style docblocks, `@param`/`@return`/`@throws` conventions |
| `drupal.md` | Prefer DI, follow module conventions, use Drupal patterns |
| `frontend.md` | SDC components, Twig escaping, `libraries.yml`, Storybook-first |
| `php.md` | `final` classes, `private` properties, `readonly` DI, immutability |
| `phpcs.md` | `phpcs.xml` as source of truth, flag violations during review |
| `testing.md` | DTT ExistingSite only, location, structure, what to test |
| `tooling.md` | All commands run inside DDEV |
| `translations.md` | POT catalog and `info.yml` translation settings per custom module/theme |
| `workflow.md` | Branch naming, Conventional Commits message format, PR target branch |

### OpenSpec (`/openspec`)

OpenSpec provides the spec-driven development workflow for project changes. Keep enduring product and technical requirements in `openspec/specs/`; create proposed changes in `openspec/changes/`, refine their specifications and tasks, implement the approved change, then archive it when complete.

The `openspec/` directory in this repository is only an example of an initialized project; in your project, create it with `openspec init` (see [Adopt in a New or Existing Drupal Project](#adopt-in-a-new-or-existing-drupal-project)).

**AI compatibility:**
- **Claude Code, GitHub Copilot in VS Code, OpenAI Codex, and Cursor:** compatible with the shared specification files and CLI workflow, provided the assistant can access the workspace and the required tools.
- **Tool-specific integration:** run `openspec init` and select the target tools. This example directory alone does not install or register OpenSpec commands or skills for every assistant.

### Hooks (`/hooks`)

Shell scripts triggered automatically by AI tool events (Claude Code hooks).

**AI compatibility:**
- **Claude Code:** native activation through the event registrations in `.claude/settings.json`.
- **GitHub Copilot in VS Code, OpenAI Codex, and Cursor:** not integrated as automatic session hooks by this toolkit. Their own hook capabilities do not make them consume Claude's registrations.

Other assistants with terminal access can execute the scripts explicitly, subject
to their own permissions. Claude's permission settings do not transfer to them.

- `session-start.sh` — runs on startup and resume; checks DDEV status, git branch, site health
- `session-resume.sh` — runs after `/clear` or `/compact`; re-establishes context

> **Note:** Both hooks suppress the branch name when on `develop`, treating it as the default branch. If your project uses `main` as the default, update the `BRANCH != "develop"` check in both scripts.

---

## Adopt in a New or Existing Drupal Project

These steps apply both to new Drupal projects and to projects that already exist.

### 1. Copy the AI toolkit

**Existing projects:** before copying, verify that the destination project has none of `.github/`, `.claude/`, `.codex/`, `.cursor/`, `openspec/`, `CLAUDE.md`, `AGENTS.md` or `AGENTS.example.md`. The copy commands below would overwrite or mix with them, and `openspec/` must not exist so that `openspec init` starts clean. If any exist, stop and merge manually instead of copying.

```bash
cd /path/to/your-project
ls -d .github .claude .codex .cursor openspec CLAUDE.md AGENTS.md AGENTS.example.md 2>/dev/null
```

The command above must print nothing. Then copy the toolkit:

```bash
cp -r /path/to/this-repo/.claude /path/to/your-project/.claude
cp -r /path/to/this-repo/.codex /path/to/your-project/.codex
cp -r /path/to/this-repo/.cursor /path/to/your-project/.cursor
cp -r /path/to/this-repo/.github /path/to/your-project/.github
cp /path/to/this-repo/CLAUDE.md /path/to/your-project/CLAUDE.md
```

The `openspec/` directory is not copied: you create it in step 4 with `openspec init`.

`CLAUDE.md` is preconfigured and copied above. Copy `AGENTS.example.md` as the only template input for step 3:

```bash
cp /path/to/this-repo/AGENTS.example.md /path/to/your-project/AGENTS.example.md
```

`AGENTS.md` is generated in step 3, after making the skills and rules available. Do not overwrite the preconfigured `CLAUDE.md`.

### 2. Make the skills and rules available to your AI tool

Skills live in `.claude/skills/` and are native to Claude Code, which needs no extra steps. Other tools can discover them directly or use the setup below, depending on their supported skill locations.

Run the symlink commands from the project root, once per clone. Before each
command, check that its destination does not exist, including as a symlink.
If it exists, inspect and merge manually instead of overwriting it.

**OpenAI Codex** reads repository skills from `.agents/skills/`. Symlink it to `.claude/skills/` so both tools share the same skills:

```bash
mkdir -p .agents
ln -s ../.claude/skills .agents/skills
```

`.codex/` contains the integration guide, not the native skill directory.
See [`.codex/README.md`](.codex/README.md) for setup, project instructions, and maintenance.

**Cursor** uses `AGENTS.md` for project instructions, including the summaries
and links to the shared rules. Expose the skills in its native skill directory:

```bash
mkdir -p .cursor
ln -s ../.claude/skills .cursor/skills
```

See [`.cursor/README.md`](.cursor/README.md) for setup, rule handling, and maintenance.

**GitHub Copilot in VS Code** discovers Agent Skills and loads their full content
when relevant. Symlink its native `.github/skills/` directory to `.claude/skills/`
so both tools share the same skills:

```bash
mkdir -p .github
ln -s ../.claude/skills .github/skills
```

To add more skills later, install them into `.claude/skills/` with `npx skills add https://github.com/LSalmerT/drupal-ai-openspec --skill SKILL_NAME`. The directory symlinks expose them to all three tools.

**GitHub Copilot rules.** Skills and instructions are separate: do not concatenate
skills into `.github/copilot-instructions.md` or create a `.github/rules` symlink.
Copilot's native rule files live in `.github/instructions/*.instructions.md`.
Each source rule in `.claude/rules/` includes `applyTo: "**"` for Copilot while
retaining its Claude-compatible Markdown and metadata. The toolkit includes one
relative symlink per rule, using Copilot's required `*.instructions.md` filename.
There are no generated copies.

To create these links in a project that does not already have them:

```bash
mkdir -p .github/instructions
for rule in .claude/rules/*.md; do
  ln -s "../../$rule" ".github/instructions/$(basename "$rule" .md).instructions.md"
done
```

See [`.github/README.md`](.github/README.md) for project instructions, existing rule
links, maintenance, and discovery checks.

### 3. Generate your `AGENTS.md`

`CLAUDE.md` is already preconfigured for Claude Code. This step creates only `AGENTS.md`, using `AGENTS.example.md` as its reference. Paste one of these prompts into your AI tool.

The template includes one summary and relative link for every rule in `.claude/rules/`.
Preserve these sections in the generated `AGENTS.md` so tools that read it are
instructed to read the full rules; links alone do not automatically load their contents.

**New project** (nothing to analyze yet):

```
Read `AGENTS.example.md`, then help me create `AGENTS.md` for a new Drupal project.
`CLAUDE.md` is already preconfigured; do not create, overwrite, or modify it.
Ask me one section at a time about: DDEV project name, module prefix, theme name,
custom modules, configuration sync directory, environment-specific config split
directories (if any), hosting platform, base branch, and CI/CD setup. Also ask me to
choose Drupal 10.1+ or Drupal 11. After I choose, consult the official Drupal system
requirements and ask me to choose compatible PHP and MySQL versions; present
only versions supported by that Drupal major version.
Use my answers to create `AGENTS.md` and keep it consistent with the preconfigured
`CLAUDE.md`. Include the selected Drupal, PHP, and MySQL versions and confirmed
config sync and split paths; do not assume a `config/` directory.
Read every rule in `.claude/rules/`. Preserve one section per rule in `AGENTS.md`,
with a short, accurate summary and a relative Markdown link to its full file.
Keep the instruction to read and follow the full rules, not just their summaries.
Once I confirm `AGENTS.md`, delete `AGENTS.example.md` from the project root.
```

**Existing project** (the AI analyzes the codebase first):

```
Read `AGENTS.example.md`, then analyze this existing Drupal project to create
`AGENTS.md` only. The preconfigured `CLAUDE.md` must remain unchanged.

First, extract as much information as possible from the repository itself, without
asking me. Inspect, for example: `composer.json` and `composer.lock` (Drupal core and
contrib versions and PHP constraints), `.ddev/config.yaml` (project name, PHP,
database, docroot),
`docroot/modules/custom` and `docroot/themes/custom` (module prefix, custom modules,
theme name and tooling), `settings.php` and included settings files (the
`$settings['config_sync_directory']` value), that configured sync directory, and
Config Split settings plus their environment-specific directories. Do not assume
the sync directory is named `config/`. Also inspect `phpcs.xml` and
`phpstan.neon` (coding standards), CI/CD files such as `.github/workflows` (pipelines
and hosting platform), `git log` and branches (base branch, branch naming, commit
message format), and existing tests.

Then show me what you found and mark each value as confirmed from a file or inferred.
Ask me to confirm or choose Drupal 10.1+ or Drupal 11, even if you found a version in the
repository. After I choose, consult the official Drupal system requirements and ask
me to confirm or choose compatible PHP and MySQL versions. If the repository's
configured versions are incompatible, explain that and ask me to choose supported
versions; do not silently change the configuration. For anything else you could not
find or are unsure about, ask me one question at a time.
Use the confirmed Drupal, PHP, and MySQL versions in `AGENTS.md`, and keep it
consistent with the preconfigured `CLAUDE.md`. Include the verified config sync
directory and environment-specific split paths. If they cannot be confirmed from
the repository, ask me rather than assuming a directory name.
Do not invent values. Only write `AGENTS.md` once I confirm.
Read every rule in `.claude/rules/`. Preserve one section per rule in `AGENTS.md`,
with a short, accurate summary and a relative Markdown link to its full file.
Keep the instruction to read and follow the full rules, not just their summaries.
Once I confirm `AGENTS.md`, delete `AGENTS.example.md` from the project root.
```

`AGENTS.example.md` is only an input and must not remain in the project after `AGENTS.md` is created.

### 4. Initialize and configure OpenSpec

#### 4.1 Initialize OpenSpec (new and existing projects)

Run this from the project root and follow the prompts to choose the AI tools you use:

```bash
openspec init
```

Then edit `openspec/config.yaml` to add context and rules that agents should follow when creating proposals, specifications, and tasks.

**New projects:** you are done with this step. Specifications will grow through changes as you build the project.

**Existing projects:** continue with the steps below to document the current behavior before planning new functionality.

#### 4.2 Document an existing project (existing projects only)

Open the project root as the workspace in an AI coding assistant that can inspect the repository, using its **Agent** mode or an equivalent mode that can read and create files when explicitly asked.

Run the steps in order: review the temporary context before deriving capabilities, approve the capability structure before generating specs, and remove the temporary context only after reviewing and validating the specs. Before starting, make sure no `CONTEXT.md` exists in the project root.

##### 4.2.1 Create a temporary implementation context

Ask the assistant to inspect the project and write a factual implementation analysis to `CONTEXT.md` at the project root. This temporary file helps organize the analysis; it is not an OpenSpec specification and must not be committed.

```text
Analyze the existing Drupal implementation in this workspace
and create a temporary CONTEXT.md at the OpenSpec project root.

Inspect first-party code, project-owned configuration, assets, tests, and
relevant documentation. Read the project-root README.md. Exclude Drupal core,
third-party code, vendor dependencies, generated code, and unrelated project
areas from the analysis. Describe relevant integrations with dependencies
without treating their internal implementation as project-owned behavior.

The context document must:
- Describe the project or component scope, boundaries, directory structure,
  and major Drupal components.
- Trace implemented behavior and important execution flows from entry points
  to their effects. Cite source paths relative to the workspace root and the
  relevant classes, functions, hooks, plugins, routes, themes, or services.
- Identify integrations, dependencies, configuration, data and entity usage,
  permissions and access checks, validation, error handling, side effects,
  caching, translations, and user-facing behavior where present.
- For themes, include relevant templates, libraries, assets, and rendering
  behavior. For complete sites, include interactions between project-owned
  custom components where they can be verified from the repository.
- Summarize existing tests and the behavior they cover; do not treat missing
  tests as proof that behavior does not exist.
- Clearly distinguish behavior confirmed by code from documentation claims,
  assumptions, and questions that cannot be resolved from the repository.
- Treat source code as authoritative and README files as supporting context.
- Be comprehensive but concise: describe behavior rather than copying source
  code. Do not include secrets or sensitive values.
- Be written in English.

Do not propose improvements or refactoring. Do not modify application code or
anything under openspec/. Create or modify only CONTEXT.md at the OpenSpec
project root. If that file already exists, stop and ask before replacing or
reusing it.

After writing the context, report its path, the areas inspected, and any
unverified behavior or limitations.
```

Review `CONTEXT.md` against the cited source. Correct factual errors and make sure important uncertainties remain clearly marked before continuing.

##### 4.2.2 Analyze and approve the capability structure

Using the reviewed context as an index, ask the assistant to identify the existing capabilities. It must still check the source code and must not create or modify files during this step:

```text
Analyze the existing Drupal implementation in this workspace.
Use the project-root CONTEXT.md as an analysis aid and relevant README.md files
as supporting documentation. Verify findings against the actual source code.

Identify current functional capabilities and group them into cohesive domains
suitable for separate OpenSpec specifications.

Requirements:
- Treat project-owned source code as the source of truth. Do not treat Drupal
  core, third-party modules, vendor dependencies, or generated code as
  project-owned behavior.
- Distinguish confirmed behavior from assumptions or behavior that cannot be
  verified.
- Identify relevant business rules, routes, permissions and access checks,
  input validation, configuration, translations, error conditions, and
  component interactions where applicable.
- For themes, include relevant template rendering, libraries, assets, and
  front-end behavior. For complete sites, include cross-component behavior
  only when supported by repository evidence.
- For each proposed capability, cite paths relative to the workspace root and
  relevant functions, classes, hooks, plugins, templates, or other symbols.
- Group related behavior into the smallest practical set of cohesive
  specifications; avoid duplicate or overly broad capabilities.
- Do not propose improvements, refactoring, or behavior that is not implemented.
- Do not create, edit, or delete any files.

Return a proposed directory structure with one
openspec/specs/<capability>/spec.md per capability. For each, explain its scope,
source evidence, and any unresolved questions. The openspec/ directory is at the
OpenSpec project root.

Wait for my approval before creating or modifying any files.
```

Review the proposed capability boundaries and directory names. Correct omissions or overlaps, resolve important questions, and explicitly approve the structure before continuing. The context file helps locate evidence but does not replace verification against the implementation.

##### 4.2.3 Create the approved specifications

Only after approving the structure, ask the assistant to create the initial specification files directly under `openspec/specs/`:

```text
Using the approved capability structure from the previous step, create the
initial OpenSpec specification files under openspec/specs/. Create one spec.md
file for each approved capability, using its approved directory path.

Requirements:
- Use the project-root CONTEXT.md as an analysis aid, but re-read and cite the
  relevant source code before documenting each capability.
- Document only behavior currently implemented in this project. Treat
  project-owned source code as authoritative and relevant README.md files as
  supporting context.
- Follow the OpenSpec spec.md format: use a Requirements section, named
  Requirement headings, and named Scenario headings.
- Write requirements as testable statements using SHALL. Write scenarios with
  explicit GIVEN, WHEN, and THEN conditions.
- Cover relevant permissions and access checks, validation rules, configuration,
  translations, error conditions, and component interactions only when
  confirmed by the implementation.
- Do not invent behavior or silently turn assumptions into requirements. List
  anything that cannot be verified in your final report instead.
- Create spec files only under openspec/specs/. Do not modify application code,
  OpenSpec configuration, change artifacts, or other files.
- Write all specification content in English.

This is a documentation-only task. Preserve the project's existing behavior.
Before finishing, report the files created, any behavior that could
not be confirmed, and confirm that no files outside openspec/specs/ were changed.
```

Creating these initial specs directly is appropriate because they record verified existing behavior; they do not propose a functional change.

##### 4.2.4 Review, validate and fix the specifications

Validation checks the structure and format of the specifications; it does not guarantee that they reflect the real behavior of the code. Run it, then add an AI review against the implementation:

```bash
openspec validate --specs --strict
git status --short
git diff -- openspec/specs
```

`git diff` shows changes to tracked files but not new untracked specs, so also inspect the generated files directly.

```text
Review every specification under openspec/specs/ against the actual Drupal
implementation.

Identify:
- Requirements that are not supported by the code.
- Existing behavior missing from the specifications.
- Incorrect assumptions about Drupal permissions.
- Incorrect validation or error-handling scenarios.
- Contradictions between specifications.

Do not modify any files.
Return a review report grouped by severity.
```

Use the assistant to resolve the reported points, then run `openspec validate --specs --strict` again before continuing.

##### 4.2.5 Remove the temporary context file

After the specifications are reviewed and pass validation, remove `CONTEXT.md` from the project root, if and only if it was created in this workflow. The reviewed `openspec/specs/` content is the durable record of existing behavior.

```text
Remove the project-root CONTEXT.md only if it was created as the temporary
context file in this workflow. Do not remove or modify any other file.
Confirm that the temporary file is gone and the OpenSpec specification files
remain unchanged.
```

You do not need to specify the entire application before using OpenSpec. Adopt it capability by capability, then use a separate OpenSpec change for each new feature, significant fix, or architectural update.

### 5. Set up team mappings and Git provider access

The PR commands (`/create-pr`, `/review-pr`, `/ready-pr-in-review`, `/code-review`) work with **GitHub** and **Bitbucket Cloud** (Bitbucket Data Center / Server is not supported). The provider is detected automatically from `git remote get-url origin`; the operations for each provider are documented in [`.claude/data/git-providers.md`](.claude/data/git-providers.md).

**Team mappings.** The commands map each Git user to a Jira name/email for reviewer assignment and Jira sync. Without it, those steps won't work.

```bash
cp .claude/data/mappings.example.json .claude/data/mappings.json
```

Edit `mappings.json` and keep only the section for your provider under `git_to_jira`. The key is the GitHub username, or the Bitbucket Cloud `account_id`.

**Provider access.**

- **GitHub:** authenticate the GitHub CLI with `gh auth login`.
- **Bitbucket:** no CLI is required; [`.claude/scripts/bitbucket-api.sh`](.claude/scripts/bitbucket-api.sh) calls the REST API with `curl`. Export these variables in your shell (never commit them):

| Variable | Used for |
|---|---|
| `BITBUCKET_API_TOKEN` | Required. Bitbucket Cloud API token or access token |
| `BITBUCKET_EMAIL` | Atlassian account email (Basic auth). Omit when using a Bearer access token |

Bitbucket has no PR labels, so label steps are skipped there. Read-only API calls run without prompting; any write (create, comment, approve, update) asks for confirmation.

**Jira access.** No Jira CLI is required; [`.claude/scripts/jira-api.sh`](.claude/scripts/jira-api.sh) calls the Jira Cloud REST API with `curl` (custom domains work). Export these variables in your shell (never commit them); the operations are documented in [`.claude/data/jira.md`](.claude/data/jira.md). If they are missing, the Jira steps are skipped and listed as manual actions.

| Variable | Value |
|---|---|
| `JIRA_BASE_URL` | Site URL, e.g. `https://jira.example.com` |
| `JIRA_EMAIL` | Atlassian account email |
| `JIRA_API_TOKEN` | Atlassian API token |

### 6. Adjust `settings.json`

Review `.claude/settings.json` and update the `permissions` block to match your toolchain. The defaults assume DDEV + GitHub CLI; Bitbucket and Jira access go through `.claude/scripts/bitbucket-api.sh` and `.claude/scripts/jira-api.sh` (read-only `GET` allowed, writes prompt).

### 7. Adjust workflow rules

Edit `.claude/rules/workflow.md` to match your branch naming, commit format, and PR conventions. Replace `PRJ` with your Jira project key. By default it defines:

| Area | Default behavior |
|---|---|
| Base branch | `develop`; feature branches are cut from and merged back into it. `main` is the release branch and is not a PR target unless instructed |
| Branch names | `PRJ-XXX-short-description`: Jira ticket prefix, lowercase, hyphens only |
| Commit messages | [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/): `<type>[scope][!]: <description>` in imperative mood, with the Jira ticket in a `Refs: PRJ-XXX` footer and breaking changes marked with `!` or `BREAKING CHANGE:` |
| Pull requests | Title `PRJ-XXX: Description`, targeting `develop`, with the Jira ticket linked in the body; `/ready-pr-in-review` moves it through review |

---

## Upstream Project

This repository is a fork and adaptation of [drupal-ai](https://github.com/edutrul/drupal-ai), created by [Eduardo Telaya](https://eduardotelaya.com) ([LinkedIn](https://www.linkedin.com/in/edutrul/)). The upstream copyright and MIT license notice are preserved in [`LICENSE`](LICENSE).

---

## About This Project

Drupal AI + OpenSpec is a reusable AI configuration and OpenSpec starter for adapting across Drupal projects; it is not a Drupal application.

The `.claude/`, `.codex/`, and `openspec/` directories are intended to be adapted for each project's Drupal codebase.
