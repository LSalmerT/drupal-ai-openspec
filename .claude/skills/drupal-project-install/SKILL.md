---
name: drupal-project-install
description: Install a new Drupal 10 or 11 project with DDEV in an existing repository. Preserve root files, generate a temporary Composer scaffold, integrate it with a web/ docroot, configure private config and translations, and verify the site.
---

# Install a Drupal Project with DDEV

Use for a **new** Drupal 10 or 11 installation, including repositories that
already contain Git metadata, AI instructions, or OpenSpec planning files.
This is not an upgrade, migration, or database replacement workflow.

This skill is self-contained: copy this entire directory into another
project's `.claude/skills/`. No source-project names, paths, or OpenSpec change
are required.

## 1. Confirm the project and compatible versions

Read the destination project's instructions and full linked rules if present.
Inspect the worktree, existing Composer files, DDEV configuration, and database
state before making changes. Stop if the target already has a Drupal site;
do not overwrite it or reinstall its database.

Ask for missing decisions rather than inheriting values from another project:

- Drupal major and desired release constraint: `^10` or `^11` for compatible
  stable releases, or an explicitly requested supported release.
- DDEV project name, PHP version, database engine and version, and site name.
- Configuration sync path and downloaded locale translation path.
- Additional languages, default language, and public front-page behavior.

Consult the official requirements for the **selected minor release** before
offering PHP/database versions. A major-version minimum alone does not prove
that a newer PHP version is supported. Do not copy a fixed PHP/MySQL combination
from the source project.

Sources:

- [Drupal system requirements](https://www.drupal.org/docs/getting-started/system-requirements)
- [PHP requirements](https://www.drupal.org/docs/getting-started/system-requirements/php-requirements)
- [Database requirements](https://www.drupal.org/docs/getting-started/system-requirements/database-server-requirements)
- [Composer project templates](https://www.drupal.org/docs/develop/using-composer/starting-a-site-using-drupal-composer-project-templates)
- [Drush compatibility](https://www.drush.org/13.x/install/)

Check Docker and DDEV availability. Do not install host tools without approval.
Run Composer, PHP, and Drush **inside DDEV** throughout this workflow.

## 2. Configure and start DDEV first

The final layout is:

```text
repository/
  .ddev/
  composer.json
  composer.lock
  vendor/
  config/sync/       # Example confirmed private sync path
  translations/      # Example confirmed private locale download path
  web/
    index.php
    core/
    modules/
    themes/
    sites/default/
```

The repository root is the Composer project root; only `web/` is public.
Use `drupal/recommended-project`, not `drupal/legacy-project`.

Run from the repository root, replacing placeholders with confirmed values:

```bash
ddev config --auto --project-name=<project-name> \
  --project-type=<drupal10-or-drupal11> --docroot=web \
  --php-version=<compatible-php> --database=<engine>:<version>
ddev start
ddev describe
```

Ensure `web/` exists before starting. DDEV may generate settings under
`web/sites/default/`; preserve them during integration. Verify running services,
docroot, PHP, and database values before Composer.

## 3. Generate in an empty temporary directory

**Never move the existing repository files aside.** Even `.ddev/` makes the
repository root unsuitable for Composer `create-project`.

Allocate a unique empty directory inside the running web container:

```bash
ddev exec mktemp -d /tmp/drupal-scaffold.XXXXXX
```

Record the exact returned path and use it in the next command:

```bash
ddev exec composer create-project \
  'drupal/recommended-project:<confirmed-constraint>' <exact-temporary-path>
```

Use `ddev exec composer` here; DDEV's `composer create-project` wrapper can
reject an explicit directory argument. All existing root files, `.git`, its
index, and `.ddev` remain in place.

Verify Composer succeeds and the temporary project contains `composer.json`,
`composer.lock`, `vendor/`, `web/index.php`, and `web/core/`. Validate Composer
from that directory and inspect dependency audit results. Do not suppress
advisories or disable security blocking to force success. Report issues and
obtain approval before accepting exceptions or changing dependency constraints.
Do not transfer an incomplete scaffold after failure.

## 4. Integrate without overwriting existing content

Inventory generated files, **including hidden files**, and destination
collisions before transfer. Preserve existing Git metadata, staged changes,
project guidance, and AI/OpenSpec configuration. Keep preconfigured
`CLAUDE.md` unchanged unless explicitly asked to edit it.

If `rsync` is available inside DDEV, a non-overwriting initial copy is:

```bash
ddev exec rsync -a --ignore-existing <exact-temporary-path>/ /var/www/html/
```

This is only the first integration step: `--ignore-existing` skips collisions.
Compare source/destination files and reconcile every skipped file deliberately,
especially `.gitignore`, documentation, and settings. Do not use `--delete`,
blind overwrite, or a glob that misses dotfiles. Transfer contents, not the
temporary directory itself; there must be no extra directory level.

Verify the final files and preservation of existing content. Ignore generated
dependencies/core and local settings according to the destination repository's
policy, without ignoring `composer.lock`, exported configuration, or downloaded
`.po` files that the user wants versioned. Never commit secrets.

Add a Drush release compatible with the selected Drupal/PHP versions:

```bash
ddev composer require 'drush/drush:<compatible-constraint>'
ddev composer validate
ddev drush --version
```

Do not assume the latest Drush preserves the project's CLI: Drush 15 requires
`dr` instead of `drush`. For a project requiring `ddev drush`, select a compatible
release retaining that interface; Drush 13 was verified with Drupal 11/PHP 8.4,
but is not a blanket choice for every Drupal 10/PHP combination.

After verifying the final project, remove **only the exact temporary directory
allocated above** inside DDEV. Do not clean broad paths such as `/tmp`,
the workspace, or the repository root. Retain the scaffold if integration fails.

## 5. Configure private sync and locale storage

Confirm paths; do not assume every destination uses `config/sync`.
For the example root paths above, add these settings to the active
`web/sites/default/settings.php`:

```php
$settings['config_sync_directory'] = dirname($app_root) . '/config/sync';
$settings['locale_translation_path'] = dirname($app_root) . '/translations';
```

Create the directories and verify they resolve outside `web/`. Account for
DDEV/local overrides so later includes cannot silently replace these paths.
Keep local database credentials and hash salts untracked.

**Locale version compatibility:** Drupal 11.4+ supports
`locale_translation_path`. Inspect the selected core's
`TranslationsStream::getDirectoryPath()` before relying on that setting in
other releases. Older cores use `locale.settings:translation.path`; after
enabling Locale, set that configuration to the confirmed root directory and
export it. Do not add an unsupported setting and assume it took effect.
Verify the effective `translations://` stream directory as well as settings.

[Locale path change record](https://www.drupal.org/node/3571594)

Downloaded core/contrib `.po` files in the root translation directory are
distinct from custom extension POT catalogs. Preserve the destination's
per-extension catalog and translation-source rules.

## 6. Install and verify languages

Confirm the database is disposable/new before installation: `site:install`
can drop existing tables. Use the web installer or interactive Drush with
the confirmed profile/recipe and site name:

```bash
ddev drush site:install <profile-or-recipe> --site-name=<site-name>
```

Use a secure interactive or untracked mechanism for administrator credentials;
do not hard-code them in commands, documentation, or tracked files. One-time
login links from `ddev drush uli` are also sensitive.

Enable Locale and a confirmed additional language only if needed:

```bash
ddev drush en locale -y
ddev drush language:add <language-code>
ddev drush locale:update
```

Do not re-add an existing language or change the default language implicitly.
Verify downloaded `.po` files actually exist in the confirmed root directory
and `git check-ignore` does not exclude them. Without an additional language
and available updates, a successful command alone does not prove download
storage works.

Check the installed front page anonymously. Some Drupal 11 installations
default to `/admin/welcome`, returning 403 for visitors. Ask before changing
the front page; do not grant anonymous administration access. If a basic page
is requested, verify its content type exists first. On supporting cores, the
`page_content_type` recipe can supply it; use an absolute container path with
`ddev drush recipe`. Validate the node before saving.

Export configuration after approved site/language/front-page changes. Content
is stored in the database, not recreated by configuration import.

## 7. Completion checks and documentation

- `ddev composer validate` succeeds; report `ddev composer audit` findings.
- `ddev drush status` reports the intended core, successful bootstrap, database,
  URI, and Drupal root under `web/`.
- DDEV reports the confirmed PHP/database versions and `web` docroot.
- Sync and effective locale paths resolve to the confirmed private directories.
- Additional language downloads are present and versionable when requested.
- Public front page returns HTTP 200 and expected Drupal content.
- Actual requests to Composer files, vendor code, Git metadata, sync files,
  downloaded translations, and private settings reveal no contents.
- Temporary scaffold is removed, existing files and staged changes preserved.
- README and project-specific AI paths describe the final layout; local links
  resolve. Explicitly generic examples need not be rewritten.

If private settings return 200, inspect contents rather than assuming they are
protected. For DDEV Nginx, explicitly deny the active site's settings using a
snippet in `.ddev/nginx/`, for example for the default site:

```nginx
location ^~ /sites/default/settings {
    return 403;
}
```

Adapt for multisite paths. Run `ddev restart`, `ddev exec nginx -t`, and repeat
HTTP checks: private settings should return 403/404 while the front page works.
Do not rely on Apache `.htaccess` to protect Nginx.

Document selected versions, start/install commands, root/private paths,
language updates, access protection, and any approved exceptions. Do not claim
tests passed unless executed, and do not add custom modules/themes, CI, hosting,
commits, or OpenSpec archiving unless separately requested.
