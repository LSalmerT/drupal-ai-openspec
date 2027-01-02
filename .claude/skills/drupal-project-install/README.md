# drupal-project-install skill — Developer Notes

## When to use this skill

Use when working with:

- Installing a new Drupal 10 or 11 project with DDEV
- Adding Drupal to a repository that already contains Git, AI instructions,
  or OpenSpec files
- Creating the recommended Composer layout with a public `web/` directory
- Configuring private configuration sync and downloaded locale translations
- Verifying the installed site and protecting non-public files

This is not an upgrade, migration, or database replacement workflow. Read
[SKILL.md](./SKILL.md) for the complete procedure and safeguards.

## Mental Model

| Concept | Detail |
|---|---|
| Version selection | Confirm the Drupal release and its supported PHP, database, and Drush versions |
| Execution environment | Start DDEV first; run Composer, PHP, and Drush inside it |
| Existing repository | Keep root files, `.git`, `.ddev`, and staged changes in place |
| Scaffold | Generate `drupal/recommended-project` in a unique empty temporary directory inside DDEV |
| Integration | Transfer all generated contents, including dotfiles; inspect and reconcile collisions |
| Public root | DDEV serves `web/`; Composer and private directories remain outside it |
| Private paths | Confirm sync and locale paths rather than assuming project defaults |
| Locale compatibility | Check the selected core's supported setting or configuration and effective stream path |
| Completion | Verify bootstrap, public page, private-file HTTP protection, translations, and cleanup |

## Example Prompts

- Install a new Drupal 11 project with DDEV in this existing repository,
  preserving all root files and using `web/` as the document root.
- Set up Drupal 10 with compatible PHP, MySQL, and Drush versions. Ask me
  to confirm the project name and private configuration paths first.
- Install Drupal with Spanish as an additional language and keep downloaded
  `.po` files in a versionable directory outside `web/`.
- Use the temporary Composer scaffold workflow without moving Git or AI
  configuration, and verify that private files cannot be accessed over HTTP.

## Workflow

1. Read project instructions, inspect existing files/database, and confirm
   project choices against official release requirements.
2. Configure DDEV for `web/` and verify its running services.
3. Generate and validate the Composer project in an empty temporary directory.
4. Integrate without blind overwrites; verify skipped collisions and add
   compatible Drush.
5. Configure and verify private sync and locale storage.
6. Install only into a confirmed new/disposable database; configure approved
   languages and front-page behavior, then export configuration.
7. Check the site and HTTP protection, remove only the verified temporary
   scaffold, and update project documentation.

## Safeguards and Scope

- Do not install host tools without approval or overwrite an existing site.
- Keep preconfigured `CLAUDE.md` unchanged unless explicitly requested.
- Do not hard-code credentials or publish one-time login links.
- Report dependency audit findings; do not bypass security blocking.
- A successful translation update alone does not prove files were downloaded.
- Root downloaded `.po` files are separate from custom extension POT catalogs.
- Do not add custom modules, themes, CI, hosting, commits, or OpenSpec archiving
  unless separately requested.

## Reuse in Other Projects

Copy the entire `drupal-project-install/` directory into the destination
project's `.claude/skills/`. The skill is self-contained and does not require
this repository's project name, paths, or OpenSpec change.

Confirm destination-specific values each time. Drupal 10/11 compatibility
depends on the selected release; this is not a claim that every runtime
combination has been tested.

## Sources

- [Drupal system requirements](https://www.drupal.org/docs/getting-started/system-requirements)
- [PHP requirements](https://www.drupal.org/docs/getting-started/system-requirements/php-requirements)
- [Database requirements](https://www.drupal.org/docs/getting-started/system-requirements/database-server-requirements)
- [Composer project templates](https://www.drupal.org/docs/develop/using-composer/starting-a-site-using-drupal-composer-project-templates)
- [Drush compatibility](https://www.drush.org/13.x/install/)
- [Locale path change record](https://www.drupal.org/node/3571594)
