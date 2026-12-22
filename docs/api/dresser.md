# Dresser

## Overview

This section covers the `Dresser` constructor and its methods.

A Dresser stores one sprite per :State:. It's made for characters whose sprites don't depend on a :Direction:, like in side-view or rotated top-down games.

- [Dresser()](#constructor) creates a Dresser for an :Entity: and its :States:.
- [.Fallback()](#fallback) sets the sprite to use in place of missing ones.
- [.Build()](#build) finds and stores sprites for all :States:.
- [.Get()](#get) returns the sprite for a :State:.
- [.GetAll()](#getall) returns all sprites keyed by :State:.

## `Dresser()` {#constructor}

> `new Dresser(entity, states)` ➜ :Struct:.:Dresser:

Creates a Dresser for the given :Entity: and :States:. Call [.Build()](#build) right after the constructor to find its sprites.

| Parameter | Type | Description |
| --- | --- | --- |
| `entity` | :String: | The :Entity: name passed to the :DresserSetupFormat(): callback |
| `states` | :Array: of :String: | The :State: names passed to the :DresserSetupFormat(): callback |

:::code-group
```gml [General]
// Create event. Creates and builds a Dresser for player sprites
sprites = new Dresser("Player", ["Idle", "Run", "Jump"]).Build(); // [!code highlight]
```

```gml [SnowState]
// Create event. Sets up the player's States
fsm = new SnowState("Idle");
fsm.add("Idle", {
	// ...
});
fsm.add("Run", {
	// ...
});
fsm.add("Jump", {
	// ...
});

// Passes the State names straight from the state machine
sprites = new Dresser("Player", fsm.get_states()).Build(); // [!code highlight]
```
:::

## Methods

### `.Fallback()`

> `dresser.Fallback(sprite)` ➜ :Struct:.:Dresser:

Sets the sprite to use for :States: with a missing sprite, instead of the global one set with :DresserSetupFallback():.

| Parameter | Type | Description |
| --- | --- | --- |
| `sprite` | :Asset.GMSprite: | The sprite to use in place of missing ones |

:::code-group
```gml [Create Event]
// Uses sprPlayerIdle for every State that doesn't have a sprite yet
var _states = ["Idle", "Run", "Jump"];
sprites = new Dresser("Player", _states).Fallback(sprPlayerIdle).Build(); // [!code highlight]
```
:::

⚠️ Call this before [.Build()](#build).

---

### `.Build()`

> `dresser.Build()` ➜ :Struct:.:Dresser:

Finds and stores a sprite for every :State:, using the :DresserSetupFormat(): callback to build sprite names. Call it once before fetching sprites with [.Get()](#get) or [.GetAll()](#getall).

- ℹ️ Dressers are cached per :Entity:. The first one built decides the sprites, :States: and [fallback](#fallback), and later ones reuse them.
- ℹ️ Missing sprites are replaced with the [fallback](#fallback) and listed in the Output window.

:::code-group
```gml [Create Event]
// Finds sprPlayerIdle, sprPlayerRun and sprPlayerJump
sprites = new Dresser("Player", ["Idle", "Run", "Jump"]).Build(); // [!code highlight]
```
:::

:::details Output Log
Shown when :DRESSER_LOG_ENABLED: is `true` (default):

```
[Dresser] Dresser("Player"): Built 3 states: [ "Idle","Run","Jump" ].
```
:::

⚠️ Call :DresserSetupFormat(): before building Dressers.

---

### `.Get()`

> `dresser.Get(state)` ➜ :Asset.GMSprite:

Returns the sprite for the given :State:. If that sprite is missing, returns the [fallback](#fallback) instead.

| Parameter | Type | Description |
| --- | --- | --- |
| `state` | :String: | The :State: to get the sprite for. Must be one of the Dresser's :States: |

:::code-group
```gml [On State Change]
// Switches to the sprite of the new State and restarts the animation
state = "Run";
sprite_index = sprites.Get(state); // [!code highlight]
image_index = 0;
```
:::

⚠️ Call [.Build()](#build) before fetching sprites.

---

### `.GetAll()`

> `dresser.GetAll()` ➜ :Struct: of :Asset.GMSprite:

Returns a cloned :Struct: of all sprites keyed by :State:.

:::code-group
```gml [Create Event]
// Logs every State with its sprite name
var _sprites = sprites.GetAll(); // [!code highlight]
struct_foreach(_sprites, function(_state, _sprite) {
	show_debug_message($"{_state}: {sprite_get_name(_sprite)}");
});
```
:::

⚠️ Call [.Build()](#build) before fetching sprites.
