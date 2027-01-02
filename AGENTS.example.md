# MY_PROJECT Drupal [10.1+ or 11]

Drupal <selected version> / PHP <compatible version> / MySQL <compatible version> / DDEV (`my-project`)
All PHP/Drush commands run inside DDEV. Main branch: `develop`.
Use APIs and patterns compatible with the selected Drupal and PHP versions, and
database features compatible with the selected MySQL version.

## Commands

```bash
# Cache / config
ddev drush cr && ddev drush cim && ddev drush cex && ddev drush updb

# Frontend (my_theme theme)
ddev exec 'cd web/themes/custom/drupaltest && npm run dev'
ddev exec 'cd web/themes/custom/drupaltest && npm run build'

# Code quality (run before PR)
ddev phpcs && ddev phpstan

# Tests
ddev exec vendor/bin/phpunit tests/
```

## Custom Modules (`docroot/modules/custom/`)

- `myproject_media` — Custom media source + field formatter
- `myproject_analytics` — `window.dataLayer` for GTM/analytics
- `myproject_auth` — SSO / OpenID Connect helpers
- `myproject_content` — Default content + test users export/import
- `myproject_icons` — Icon media entities from YAML
- `myproject_linkit` — Custom Linkit matchers for CTA links
- `myproject_menu` — Menu alterations
- `myproject_paragraphs` — Paragraph alterations
- `myproject_schema` — JSON-LD structured data in `<head>`
- `myproject_search` — Search API functionality
- `myproject_tables` — Responsive table wrappers + captions

## Custom Theme (`docroot/themes/custom/my_theme/`)

## Key Paths

- Config sync: `<configured directory>` (the value of `$settings['config_sync_directory']`)
- Composer project root: repository root
- Drupal document root: `web/`
- Environment-specific config: `<split directories or none>` (mechanism: `<config_split, other, or none>`)
- Downloaded locale translations: root `translations/` (the value of
  `$settings['locale_translation_path']`); keep `.po` files versionable
- Tests: `tests/src/ExistingSite/` (DTT / `ExistingSiteBase`)
- Drush commands: `drush/Commands/MyProject/`
- Patches: `patches/` via `cweagans/composer-patches`

## Patched Contrib Modules

- `drupal/default_content` (2), `drupal/paragraphs_ee` (1), `drupal/tb_megamenu` (1)

## Naming Conventions

- Modules: `myproject_` prefix. Constants: `MYPROJECT_`. Functions: `_myproject_` prefix.
- Prefer placing code in an existing relevant module over creating a new one.

## Code Standards

PHP: Drupal + DrupalPractice PHPCS on `docroot/modules/custom/`, `docroot/themes/custom/`, `docroot/sites/default/settings.php`. PHPStan level 5, Rector (custom modules only). LF line endings, 2-space indent (4 for composer).

## Project Rules

Before analyzing, generating, or modifying code, read and follow the full rule
files linked below. These summaries are an index, not a replacement for the
rules. Do not assume your AI tool automatically loads `.claude/rules/`.

### DocBlocks

Use Drupal-style docblocks for classes, public methods, and non-trivial protected
methods. Describe intent and complex array shapes; use inline `@var` only for
non-obvious types and document relevant exceptions.

Full rule: [DocBlock Rules](.claude/rules/docblocks.md).

### Drupal

Use dependency injection, existing module conventions, and APIs supported by the
project's actual Drupal version. Use the `drupal-hooks` skill for OOP hooks:
register hook classes explicitly on Drupal 10.1+ and 11.0; auto-discovery in
`src/Hook/` starts with Drupal 11.1. Do not use procedural hooks.

Full rule: [Drupal Rules](.claude/rules/drupal.md).

### Frontend

Build SDC components in Storybook before integrating them into Drupal. Use
translated, escaped Twig output and library-managed assets; lint JavaScript and
CSS and format with Prettier.

Full rule: [Frontend Rules](.claude/rules/frontend.md).

### PHP Design

Prefer `final` concrete classes, private properties, readonly injected
dependencies, and constructor injection. Preserve clear typing, encapsulation,
and immutability.

Full rule: [PHP Rules](.claude/rules/php.md).

### PHPCS

Treat `phpcs.xml` as the source of truth for Drupal and DrupalPractice standards.
Respect excluded rules, follow existing patterns, and flag potential violations
during review.

Full rule: [PHPCS Rules](.claude/rules/phpcs.md).

### Testing

Use DTT ExistingSite tests extending `weitzman\DrupalTestTraits\ExistingSiteBase`
in the project-root `tests/src/ExistingSite/`, against the live DDEV site. Test
observable behavior and integration, not isolated internals; do not add Unit,
Kernel, or Functional tests.

Full rule: [Testing Rules](.claude/rules/testing.md).

### Tooling

Run Drush, Composer, PHPCS, PHPStan, and PHP binaries inside DDEV:
`ddev drush`, `ddev composer`, `ddev phpcs`, `ddev phpstan`, and
`ddev exec vendor/bin/phpunit`. DDEV management commands need no extra prefix.

Full rule: [Tooling Rules](.claude/rules/tooling.md).

### Translations

Every custom module/theme must have `translations/<machine_name>.pot` covering
all its own translatable strings, with contexts, plurals, placeholders, and source
references preserved. Synchronize catalogs with source changes and declare the
translation project and per-language server pattern in its `.info.yml`.

Full rule: [Translation Rules](.claude/rules/translations.md).

### Git Workflow

Use `PRJ-XXX-short-description` branches from `develop` and target `develop` in
PRs. Follow Conventional Commits with a `Refs: PRJ-XXX` footer; use
`PRJ-XXX: Description` for PR titles and link the Jira ticket.

Full rule: [Workflow Rules](.claude/rules/workflow.md).
