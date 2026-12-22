# Dresser

This page covers the `Dresser` constructor and its methods.

## Overview

A Dresser stores one sprite per :State:. It's made for characters whose sprites don't depend on a :Direction:, like in platformers or overhead shooters.

Create one with [Dresser()](#constructor), then call [.Build()](#build) to find its sprites. Get sprites during gameplay with [.Get()](#get), or all of them at once with [.GetAll()](#getall).

ℹ️ See this in action in the **Platformer** and **Overhead** [demos](https://github.com/glebtsereteli/Dresser/releases/latest/).

## `Dresser()` {#constructor}

> `new Dresser(entity, states)` ➜ :Struct:.:Dresser:

Creates a Dresser for the given :Entity: and :States:.

Call [.Build()](#build) right after the constructor to find its sprites.

| Parameter | Type | Description |
| --- | --- | --- |
| `entity` | :String: | The :Entity: name passed to the :DresserSetupFormat(): callback |
| `states` | :Array: of :String: | The :State: names passed to the :DresserSetupFormat(): callback |

:::code-group
```gml [General]
// Create event. Creates a Dresser for the player's three States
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

## Building

### `.Fallback()`

> `dresser.Fallback(sprite)` ➜ :Struct:.:Dresser:

Overrides the global :DresserSetupFallback(): sprite for this Dresser. You only need this if one Dresser should use a different fallback.

| Parameter | Type | Description |
| --- | --- | --- |
| `sprite` | :Asset.GMSprite: | The sprite to use in place of missing ones |

:::code-group
```gml [Create Event]
// Uses sprPlayerIdle wherever a sprite doesn't exist yet
var _states = ["Idle", "Run", "Jump"];
sprites = new Dresser("Player", _states).Fallback(sprPlayerIdle).Build(); // [!code highlight]
```
:::

⚠️ If you use `.Fallback()`, call it before [.Build()](#build).

---

### `.Build()`

> `dresser.Build()` ➜ :Struct:.:Dresser:

Finds and stores a sprite for every :State:, using the :DresserSetupFormat(): callback to build sprite names.

- Dressers are cached per :Entity:. The first one built decides the sprites, :States: and [fallback](#fallback), and later ones reuse them.
- Missing sprites are replaced with the [fallback](#fallback) and listed in the Output window.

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

⚠️ Before building, call :DresserSetupFormat():.

## Getters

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
```gml [Returned Struct]
{
	Idle: sprPlayerIdle,
	Run: sprPlayerRun,
	Jump: sprPlayerJump,
	// More States...
}
```
:::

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
