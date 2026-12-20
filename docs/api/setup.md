# Setup

This page covers the functions that establish your naming conventions. Call the ones you need once at game start, before building any Dressers.

- For :Dresser:, call :DresserSetupFormat():.
- For :Dresser4Dir: or :Dresser8Dir:, call :DresserSetupFormatDir():, plus :DresserSetup4DirNames(): or :DresserSetup8DirNames(): to match.

## `DresserSetupFormat()`

> `DresserSetupFormat(callback)` ➜ :Undefined:

Sets the callback used to build sprite names for :Dresser:. It's called once per :State:, and must return the sprite name as a :String:.

| Parameter | Type | Description |
| --- | --- | --- |
| `callback` | :Function: | The function to build sprite names with. Takes `entity` and `state` :Strings: |

:::code-group
```js [camelCase]
// Script asset. Names sprites spr<Entity><State>, like sprPlayerRun
DresserSetupFormat(function(_entity, _state) { // [!code highlight]
	return $"spr{_entity}{_state}";
});
```

```js [snake_case]
// Script asset. Names sprites spr_<entity>_<state>, like spr_player_run
DresserSetupFormat(function(_entity, _state) { // [!code highlight]
	return $"spr_{_entity}_{_state}";
});
```

```js [PascalCase]
// Script asset. Names sprites <Entity><State>Sprite, like PlayerRunSprite
DresserSetupFormat(function(_entity, _state) { // [!code highlight]
	return $"{_entity}{_state}Sprite";
});
```
:::

## `DresserSetupFormatDir()`

> `DresserSetupFormatDir(callback)` ➜ :Undefined:

Sets the callback used to build sprite names for :Dresser4Dir: and :Dresser8Dir:. It's called once per :State: and :Direction:, and must return the sprite name as a :String:.

| Parameter | Type | Description |
| --- | --- | --- |
| `callback` | :Function: | The function to build sprite names with. Takes `entity`, `state` and `dir` :Strings:, where `dir` is one of the names set in :DresserSetup4DirNames(): or :DresserSetup8DirNames(): |

:::code-group
```js [camelCase]
// Script asset. Names sprites spr<Entity><State><Dir>, like sprPlayerRunNE
DresserSetupFormatDir(function(_entity, _state, _dir) { // [!code highlight]
	return $"spr{_entity}{_state}{_dir}";
});
```

```js [snake_case]
// Script asset. Names sprites spr_<entity>_<state>_<dir>, like spr_player_run_ne
DresserSetupFormatDir(function(_entity, _state, _dir) { // [!code highlight]
	return $"spr_{_entity}_{_state}_{_dir}";
});
```

```js [PascalCase]
// Script asset. Names sprites <Entity><State><Dir>, like PlayerRunRight
DresserSetupFormatDir(function(_entity, _state, _dir) { // [!code highlight]
	return $"{_entity}{_state}{_dir}";
});
```
:::

## `DresserSetup4DirNames()`

> `DresserSetup4DirNames(names)` ➜ :Undefined:

Sets the :Direction: names passed to the :DresserSetupFormatDir(): callback when building a :Dresser4Dir:.

| Parameter | Type | Description |
| --- | --- | --- |
| `names` | :Array: of :String: | The 4 unique :Direction: names, counterclockwise from right. Matches the [DRESSER_4DIR_\*](/api/macros#dresser-4dir) index order |

:::code-group
```js [Compass Short]
// Script asset. Matches sprites like sprPlayerRunE
DresserSetup4DirNames(["E", "N", "W", "S"]); // [!code highlight]
```

```js [Compass Long]
// Script asset. Matches sprites like sprPlayerRunEast
DresserSetup4DirNames(["East", "North", "West", "South"]); // [!code highlight]
```

```js [Directional]
// Script asset. Matches sprites like sprPlayerRunRight
DresserSetup4DirNames(["Right", "Up", "Left", "Down"]); // [!code highlight]
```
:::

## `DresserSetup8DirNames()`

> `DresserSetup8DirNames(names)` ➜ :Undefined:

Sets the :Direction: names passed to the :DresserSetupFormatDir(): callback when building a :Dresser8Dir:.

| Parameter | Type | Description |
| --- | --- | --- |
| `names` | :Array: of :String: | The 8 unique :Direction: names, counterclockwise from east. Matches the [DRESSER_8DIR_\*](/api/macros#dresser-8dir) index order |

:::code-group
```js [Compass Short]
// Script asset. Matches sprites like sprPlayerRunNE
DresserSetup8DirNames(["E", "NE", "N", "NW", "W", "SW", "S", "SE"]); // [!code highlight]
```

```js [Compass Long]
// Script asset. Matches sprites like sprPlayerRunNorthEast
DresserSetup8DirNames([ // [!code highlight]
	"East", "NorthEast", "North", "NorthWest",
	"West", "SouthWest", "South", "SouthEast"
]);
```

```js [Directional]
// Script asset. Matches sprites like sprPlayerRunUpRight
DresserSetup8DirNames([ // [!code highlight]
	"Right", "UpRight", "Up", "UpLeft",
	"Left", "DownLeft", "Down", "DownRight"
]);
```
:::
