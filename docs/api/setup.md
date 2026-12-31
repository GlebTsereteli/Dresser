# Setup

This page covers the functions that set naming conventions and the global fallback sprite.

## Overview

Call the functions you need once at game start, before building any Dressers:

- For :Dresser:, call :DresserSetFormat():.
- For :Dresser4Dir: or :Dresser8Dir:, call :DresserSetFormatDir():, plus :DresserSet4DirNames(): or :DresserSet8DirNames(): to match.
- To pick the sprite used in place of missing ones, call :DresserSetFallback():. This is optional and<img class="inline-sprite" src="/fallback.png" alt="the built-in fallback sprite"> is used by default.

## General

### `DresserSetFormat()`

> `DresserSetFormat(callback)` ➜ :Undefined:

Sets the callback used to build sprite names for :Dresser:. It's called once per :State:, and must return the sprite name as a string.

| Parameter | Type | Description |
| --- | --- | --- |
| `callback` | :Function: | The function to build sprite names with. Takes `entity` and `state` :Strings: |

:::code-group
```gml [camelCase]
// Script asset. Names sprites spr<Entity><State>, like sprPlayerRun
DresserSetFormat(function(_entity, _state) { // [!code highlight]
	return $"spr{_entity}{_state}";
});
```

```gml [snake_case]
// Script asset. Names sprites spr_<entity>_<state>, like spr_player_run
DresserSetFormat(function(_entity, _state) { // [!code highlight]
	return $"spr_{_entity}_{_state}";
});
```

```gml [PascalCase]
// Script asset. Names sprites <Entity><State>Sprite, like PlayerRunSprite
DresserSetFormat(function(_entity, _state) { // [!code highlight]
	return $"{_entity}{_state}Sprite";
});
```
:::

:::details Output Log
Shown when :DRESSER_LOG_ENABLED: is `true` (default):

```
[Dresser] DresserSetFormat(): Format set to "spr<ENTITY><STATE>".
```
:::

---

### `DresserSetFallback()`

> `DresserSetFallback(sprite)` ➜ :Undefined:

Sets the global fallback sprite, used in place of missing sprites in every Dresser. By default, Dresser uses its own built-in<img class="inline-sprite" src="/fallback.png" alt=""> sprite.

Each Dresser can override this with its own fallback via [.Fallback()](/api/dresser#fallback).

| Parameter | Type | Description |
| --- | --- | --- |
| `sprite` | :Asset.GMSprite: | The sprite to use in place of missing ones |

:::code-group
```gml [Script Asset]
// Uses sprMissing wherever a sprite can't be found
DresserSetFallback(sprMissing); // [!code highlight]
```
:::

:::details Output Log
Shown when :DRESSER_LOG_ENABLED: is `true` (default):

```
[Dresser] DresserSetFallback(): Fallback set to <sprMissing>.
```
:::

## Directional

These functions are only needed for :Dresser4Dir: and :Dresser8Dir:.

### `DresserSetFormatDir()`

> `DresserSetFormatDir(callback)` ➜ :Undefined:

Sets the callback used to build sprite names for :Dresser4Dir: and :Dresser8Dir:. It's called once for each :State: + :Direction: pair, and must return the sprite name as a string.

| Parameter | Type | Description |
| --- | --- | --- |
| `callback` | :Function: | The function to build sprite names with. Takes `entity`, `state` and `dir` :Strings:, where `dir` is one of the names set in :DresserSet4DirNames(): or :DresserSet8DirNames(): |

:::code-group
```gml [camelCase]
// Script asset. Names sprites spr<Entity><State><Dir>, like sprPlayerRunNE
DresserSetFormatDir(function(_entity, _state, _dir) { // [!code highlight]
	return $"spr{_entity}{_state}{_dir}";
});
```

```gml [snake_case]
// Script asset. Names sprites spr_<entity>_<state>_<dir>, like spr_player_run_ne
DresserSetFormatDir(function(_entity, _state, _dir) { // [!code highlight]
	return $"spr_{_entity}_{_state}_{_dir}";
});
```

```gml [PascalCase]
// Script asset. Names sprites <Entity><State><Dir>, like PlayerRunRight
DresserSetFormatDir(function(_entity, _state, _dir) { // [!code highlight]
	return $"{_entity}{_state}{_dir}";
});
```
:::

:::details Output Log
Shown when :DRESSER_LOG_ENABLED: is `true` (default):

```
[Dresser] DresserSetFormatDir(): Directional format set to "spr<ENTITY><STATE><DIR>".
```
:::

---

### `DresserSet4DirNames()`

> `DresserSet4DirNames(names)` ➜ :Undefined:

Sets the :Direction: names passed to the :DresserSetFormatDir(): callback when building a :Dresser4Dir:.

| Parameter | Type | Description |
| --- | --- | --- |
| `names` | :Array: of :String: | The 4 :Direction: names, counterclockwise from right. Matches the [DRESSER_4DIR_\*](/api/macros#dresser-4dir) index order |

:::code-group
```gml [Compass Short]
// Script asset. Matches sprites like sprPlayerRunE
DresserSet4DirNames(["E", "N", "W", "S"]); // [!code highlight]
```

```gml [Compass Long]
// Script asset. Matches sprites like sprPlayerRunEast
DresserSet4DirNames(["East", "North", "West", "South"]); // [!code highlight]
```

```gml [Directional]
// Script asset. Matches sprites like sprPlayerRunRight
DresserSet4DirNames(["Right", "Up", "Left", "Down"]); // [!code highlight]
```
:::

:::details Output Log
Shown when :DRESSER_LOG_ENABLED: is `true` (default):

```
[Dresser] DresserSet4DirNames(): Names set to [ "E","N","W","S" ].
```
:::

ℹ️ See [Mirroring](/api/dresserDir#mirroring) to learn how to reuse right-facing sprites for the left side.

---

### `DresserSet8DirNames()`

> `DresserSet8DirNames(names)` ➜ :Undefined:

Sets the :Direction: names passed to the :DresserSetFormatDir(): callback when building a :Dresser8Dir:.

| Parameter | Type | Description |
| --- | --- | --- |
| `names` | :Array: of :String: | The 8 :Direction: names, counterclockwise from east. Matches the [DRESSER_8DIR_\*](/api/macros#dresser-8dir) index order |

:::code-group
```gml [Compass Short]
// Script asset. Matches sprites like sprPlayerRunNE
DresserSet8DirNames(["E", "NE", "N", "NW", "W", "SW", "S", "SE"]); // [!code highlight]
```

```gml [Compass Long]
// Script asset. Matches sprites like sprPlayerRunNorthEast
DresserSet8DirNames([ // [!code highlight]
	"East", "NorthEast", "North", "NorthWest",
	"West", "SouthWest", "South", "SouthEast"
]);
```

```gml [Directional]
// Script asset. Matches sprites like sprPlayerRunUpRight
DresserSet8DirNames([ // [!code highlight]
	"Right", "UpRight", "Up", "UpLeft",
	"Left", "DownLeft", "Down", "DownRight"
]);
```
:::

:::details Output Log
Shown when :DRESSER_LOG_ENABLED: is `true` (default):

```
[Dresser] DresserSet8DirNames(): Names set to [ "E","NE","N","NW","W","SW","S","SE" ].
```
:::

ℹ️ See [Mirroring](/api/dresserDir#mirroring) to learn how to reuse right-facing sprites for the left side.
