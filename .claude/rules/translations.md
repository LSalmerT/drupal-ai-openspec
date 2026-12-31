---
applyTo: "**"
name: translations
description: Translation catalog conventions — POT files for custom modules and themes
---

# Translation Rules

- Every custom module or theme MUST contain a `translations/` directory with a `<machine_name>.pot` file, even if it has no translatable strings yet.
- Each POT file MUST include all translatable source strings defined within its own module or theme, including PHP, JavaScript, Twig, and Drupal YAML translation sources where applicable.
- Preserve translation contexts, plural forms, placeholders, and source references when extracting strings.
- Whenever translatable strings are added, changed, or removed, update the corresponding POT file as part of the same implementation.
- Keep catalogs scoped to their owning module or theme; do not include strings belonging to Drupal core or third-party dependencies.
- Verify that affected POT files cover all current translatable strings in their owning module or theme and contain no stale entries.
- All future changes MUST preserve this requirement and keep affected POT files synchronized with their source strings.

## Info file configuration

Every custom module or theme MUST declare its translation source in its `<machine_name>.info.yml` so Drupal can find the per-language `.po` files:

```yaml
'interface translation project': <machine_name>
'interface translation server pattern': modules/custom/<machine_name>/translations/<machine_name>-%language.po
```

- Set `'interface translation project'` to the module or theme machine name.
- Set the pattern path to the extension's real location: `modules/custom/<machine_name>/...` for modules and `themes/custom/<machine_name>/...` for themes.
- Keep `%language` in the file name so each language resolves to its own `<machine_name>-<langcode>.po` file.
