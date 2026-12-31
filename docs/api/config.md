# Config

This page covers the macros that configure Dresser behaviors.

## Configuring

Override a macro anywhere in your project to change it:

:::code-group
```gml [Script Asset]
// Turns off Dresser's regular log messages
#macro ::com.GlebTsereteli.Dresser::DRESSER_LOG_ENABLED false // [!code highlight]
```
:::

## General

### `DRESSER_LOG_ENABLED`
> Default: `true`.

Whether to show regular log messages in the Output window (`true`) or not (`false`), like :Setup: calls and built Dressers.

```
[Dresser] DresserSetFormat(): Format set to "spr<ENTITY><STATE>".
[Dresser] DresserSet4DirNames(): Names set to [ "Right","Up","Left","Down" ].
[Dresser] Dresser("Player"): Built 3 states: [ "Idle","Run","Jump" ].
```

## Missing Sprites

These macros control how Dresser reports missing sprites.

### `DRESSER_MISSING_LOG`
> Default: `true`.

Whether to list missing sprites in the Output window (`true`) or not (`false`).

Works separately from :DRESSER_LOG_ENABLED:, so you can turn off regular messages and still see what's missing.

```
——— [Dresser] WARNING! ———————————————————————————
Dresser("Player"): Missing sprites (using global fallback <__DresserFallbackSprite> instead)
- sprPlayerRun
- sprPlayerJump
——————————————————————————————————————————————————
```

---

### `DRESSER_MISSING_POPUP`
> Default: `false`.

Whether to show missing sprites in a [show_message()](https://manual.gamemaker.io/lts/en/GameMaker_Language/GML_Reference/Debugging/show_message.htm) popup (`true`) or not (`false`). Works separately from :DRESSER_MISSING_LOG:.

⚠️ Turn this off before releasing your game.
