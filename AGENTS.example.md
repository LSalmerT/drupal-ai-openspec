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
ddev exec 'cd docroot/themes/custom/my_theme && npm run dev'
ddev exec 'cd docroot/themes/custom/my_theme && npm run build'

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

Storybook 9 + ViteJS 6, SDC components in `components/`, PostCSS, ESLint, Stylelint, Prettier.

## Key Paths

- Config sync: `<configured directory>` (the value of `$settings['config_sync_directory']`)
- Environment-specific config: `<split directories or none>` (mechanism: `<config_split, other, or none>`)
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

## PHP Design

- Prefer `final` for new concrete classes
- `private` properties by default; `readonly` for injected dependencies
- Constructor injection; no `\Drupal::service()` in classes

## Testing

- Framework: DTT ExistingSite (`weitzman\DrupalTestTraits\ExistingSiteBase`)
- Location: `tests/src/ExistingSite/`
- Run: `ddev exec vendor/bin/phpunit tests/`

## Translations

- Every custom module/theme has `translations/<machine_name>.pot`, even if empty
- POT covers all own translatable strings (PHP, JS, Twig, YAML), keeping contexts, plurals, placeholders, and references
- Update the POT in the same change that adds, changes, or removes strings; no core/contrib strings, no stale entries
- In each `<machine_name>.info.yml` set `'interface translation project': <machine_name>` and `'interface translation server pattern': modules/custom/<machine_name>/translations/<machine_name>-%language.po` (`themes/custom/...` for themes)

## Git Workflow

- Branches: `PRJ-XXX-short-description` (lowercase, hyphens), cut from and merged into `develop`
- Commits follow [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/): `<type>[scope][!]: <description>` (imperative, no trailing period), with the Jira ticket in a `Refs: PRJ-XXX` footer
- Types: `feat`, `fix`, `build`, `chore`, `ci`, `docs`, `style`, `refactor`, `perf`, `test`; mark breaking changes with `!` and/or a `BREAKING CHANGE:` footer
- PR title: `PRJ-XXX: Description`, targeting `develop`
