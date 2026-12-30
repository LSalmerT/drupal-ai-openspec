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

## Code Standards

PHP: Drupal + DrupalPractice PHPCS on `docroot/modules/custom/`, `docroot/themes/custom/`, `docroot/sites/default/settings.php`. PHPStan level 5, Rector (custom modules only). LF line endings, 2-space indent (4 for composer).
