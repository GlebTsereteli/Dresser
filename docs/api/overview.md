# API Overview

## Overview

The Dresser API has five parts:

- :Setup: functions establish your naming conventions and set the global fallback sprite.
- :Dresser: stores one sprite per :State:, for characters that don't need a :Direction:.
- [Dresser4/8Dir](/api/dresserDir) store one sprite for each :State: + :Direction: pair, for 4/8-way characters.
- :Direction Macros: let you pick a :Direction: by name.
- :Config: covers library settings.

## Syntax

Setup functions are global and called once at game start. Everything else happens through one of the Dresser constructors (:Dresser:, :Dresser4Dir: or :Dresser8Dir:).

We create one with `new`, call `.Build()` to parse its sprites, and then use getters like `.Get()` and :.GetFromAngle(): to retrieve them.

Dressers use a [fluent interface](https://en.wikipedia.org/wiki/Fluent_interface), so you can chain `.Fallback()` and `.Build()` calls.

:::code-group
```gml [State Only]
// Script asset. Establishes the naming convention
DresserSetupFormat(function(_entity, _state) { // [!code highlight]
	return $"spr{_entity}{_state}";
});

// Create event. Finds sprPlayerIdle and sprPlayerRun
sprites = new Dresser("Player", ["Idle", "Run"]).Build(); // [!code highlight]

// On State change. Gets sprPlayerRun
sprite_index = sprites.Get("Run"); // [!code highlight]
```

```gml [State + Direction]
// Script asset. Establishes the naming convention
DresserSetupFormatDir(function(_entity, _state, _dir) { // [!code highlight]
	return $"spr{_entity}{_state}{_dir}";
});
DresserSetup4DirNames(["Right", "Up", "Left", "Down"]); // [!code highlight]

// Create event. Finds sprPlayerIdleRight, sprPlayerIdleUp, sprPlayerRunRight...
sprites = new Dresser4Dir("Player", ["Idle", "Run"]).Build(); // [!code highlight]

// Step event. Gets the Run sprite from the movement angle
var _angle = point_direction(0, 0, moveX, moveY);
sprite_index = sprites.GetFromAngle("Run", _angle); // [!code highlight]
```
:::

---

Anything that starts with `__` is private and can change between versions. Don't mess with it unless you know what you're doing.
