---
name: drupal-hooks
description: Drupal 10.1+ and Drupal 11 OOP hooks — hook_form_alter, hook_node_presave, hook_theme, #[Hook] attribute, and when to use hooks vs event subscribers.
---

# Drupal Hooks (Drupal 10.1+ and Drupal 11)

## OOP Hooks (Preferred)

| | |
|---|---|
| **Location** | `src/Hook/MyModuleHooks.php` |
| **Namespace** | `Drupal\my_module\Hook` |
| **Attribute API** | Drupal 10.1+ |
| **Auto-registered** | Drupal 11.1+ (no services.yml needed) |
| **Manual registration** | Drupal 10.1 through 11.0: register the class in `my_module.services.yml` |
| **DI support** | Constructor injection |
| **Testable** | Yes — instantiate directly, inject mocks |

Drupal 10.1 through 11.0 supports OOP hook implementations, but does not
auto-discover classes in `src/Hook/`. Register the hook class as a service.
In Drupal 11.1 and later, classes in `src/Hook/` are auto-registered.

## Example (Best Practice)

```php
<?php

namespace Drupal\my_module\Hook;

use Drupal\Core\Form\FormStateInterface;
use Drupal\Core\Hook\Attribute\Hook;
use Drupal\Core\Session\AccountProxyInterface;
use Drupal\Core\StringTranslation\StringTranslationTrait;
use Drupal\node\NodeInterface;

final class MyModuleHooks {

  use StringTranslationTrait; // Provides $this->t().

  public function __construct(
    private readonly AccountProxyInterface $currentUser,
  ) {}

  /**
   * Implements hook_form_node_article_form_alter().
   *
   * Prefer targeted form hooks over generic form_alter — they only fire for
   * the specific form ID and avoid unnecessary processing.
   */
  #[Hook('form_node_article_form_alter')]
  public function formNodeArticleFormAlter(array &$form, FormStateInterface $form_state): void {
    $form['title']['#title'] = $this->t('Article title');
  }

  /**
   * Implements hook_form_alter().
   *
   * Use only when acting on multiple forms or the form ID is unknown at
   * development time. Check $form_id explicitly.
   */
  #[Hook('form_alter')]
  public function formAlter(array &$form, FormStateInterface $form_state, string $form_id): void {
    if ($form_id === 'node_page_form') {
      $form['title']['#description'] = $this->t('Enter a descriptive page title.');
    }
  }

  #[Hook('node_presave')]
  public function nodePresave(NodeInterface $node): void {
    if ($node->getType() === 'article') {
      // Example: stamp the current user's ID on save.
      $node->set('uid', $this->currentUser->id());
    }
  }

  #[Hook('theme')]
  public function theme(): array {
    return [
      'my_template' => [
        'variables' => ['content' => NULL],
      ],
    ];
  }

}
```

> **Note:** If a hook is not executed, verify its service registration and namespace. Classes outside `src/Hook/` require manual service registration on every version.

## services.yml

| Scenario | Required? |
|---|---|
| Class in `src/Hook/` on Drupal 10.1 through 11.0 | Yes — register manually |
| Class in `src/Hook/` on Drupal 11.1+ | No — auto-registered |
| Class outside `src/Hook/` | Yes — register manually |

When registration is needed, autowire resolves constructor dependencies by type hint:

```php
namespace Drupal\my_module\Hook;

use Drupal\Core\Hook\Attribute\Hook;
use Drupal\Core\Session\AccountProxyInterface;

final class MyModuleHooks {

  public function __construct(
    private readonly AccountProxyInterface $currentUser,
  ) {}

  #[Hook('form_alter')]
  public function formAlter(...): void {
    // ...
  }

}
```

```yaml
# my_module.services.yml
services:
  Drupal\my_module\Hook\MyModuleHooks:
    autowire: true
```

## Procedural Hooks (.module)

Auto-discovered via `my_module_hook_name()` naming. These remain the legacy
mechanism for core versions before the OOP hook API was introduced in Drupal 10.1.
For Drupal 10.1 through 11.0, prefer OOP hook classes registered as services;
for Drupal 11.1+, prefer auto-discovered OOP hook classes in `src/Hook/`.

## Hooks vs Event Subscribers

| Use Hooks When | Use Event Subscribers When |
|---|---|
| `form_alter`, entity hooks, theme hooks | reacting to dispatched Symfony events |
| extending Drupal core/contrib behavior | PSR-14 / decoupled systems |
| working with existing Drupal APIs | building loosely coupled logic |

> OOP hooks in `src/Hook/` are fully testable — instantiate the class directly and inject mocked dependencies.

## RULES (IMPORTANT)

- ALWAYS prefer OOP hooks for Drupal 10.1+ and Drupal 11.
- Register OOP hook classes manually on Drupal 10.1 through 11.0.
- Rely on automatic discovery in `src/Hook/` only on Drupal 11.1+.
- NEVER add new hooks in `.module` unless explicitly requested
- If procedural hook exists, suggest refactoring to OOP
