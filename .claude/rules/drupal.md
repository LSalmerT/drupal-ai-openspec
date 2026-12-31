---
applyTo: "**"
---

# Drupal Rules

- Prefer DI; avoid `\Drupal::service()` in classes.
- Follow existing module/namespace conventions.
- Prefer placing code in an existing relevant module over creating a new one.
- Use appropriate Drupal patterns and skills/reference material.
- Check `composer.lock` or `composer.json` for the project's Drupal core version before using version-sensitive APIs or patterns.
- Treat version labels in skills and examples as requirements; use only APIs supported by the target core version.

## Hooks

- Always implement hooks using the `drupal-hooks` skill.
- OOP hook attributes require Drupal 10.1 or later.
- On Drupal 10.1+ and Drupal 11.0, register OOP hook classes explicitly in the module's `*.services.yml`; Drupal 11.1+ auto-discovers classes in `src/Hook/`.
- Do not assume a class in `src/Hook/` is auto-discovered before Drupal 11.1.
- Never use procedural hooks in `.module` files.
