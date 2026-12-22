# Dresser

## Overview

This section covers the `Dresser` constructor and its methods.

A Dresser stores one sprite per :State:. It's made for characters whose sprites don't depend on a :Direction:, like in side-view or rotated top-down games.

- [Dresser()](#constructor) creates a Dresser for an :Entity: and its :States:.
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
```js [General]
// Create event. Creates and builds a Dresser for player sprites
sprites = new Dresser("Player", ["Idle", "Run", "Jump"]).Build(); // [!code highlight]
```

```js [SnowState]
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

### `.Build()`

> `dresser.Build()` ➜ :Struct:.:Dresser:

Finds and stores a sprite for every :State:, using the :DresserSetupFormat(): callback to build sprite names. Call it once before fetching sprites with [.Get()](#get) or [.GetAll()](#getall).

- ℹ️ This method returns the Dresser itself, so you can chain it after the constructor.
- ℹ️ Dressers are cached per :Entity:. The first `.Build()` for an :Entity: finds its sprites, and every future Dresser built for the same :Entity: reuses them.

:::code-group
```js [Create Event]
// Finds sprPlayerIdle, sprPlayerRun and sprPlayerJump
sprites = new Dresser("Player", ["Idle", "Run", "Jump"]).Build(); // [!code highlight]
```
:::

⚠️ Call :DresserSetupFormat(): before building Dressers.

⚠️ Every :State: needs a sprite. Missing ones are reported together in one error.

---

### `.Get()`

> `dresser.Get(state)` ➜ :Asset.GMSprite: or :Undefined:

Returns the sprite for the given :State:, or `undefined` if it's not one of the Dresser's :States:.

| Parameter | Type | Description |
| --- | --- | --- |
| `state` | :String: | The :State: to get the sprite for |

:::code-group
```js [On State Change]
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
```js [Create Event]
// Logs every State with its sprite name
var _sprites = sprites.GetAll(); // [!code highlight]
struct_foreach(_sprites, function(_state, _sprite) {
	show_debug_message($"{_state}: {sprite_get_name(_sprite)}");
});
```
:::

⚠️ Call [.Build()](#build) before fetching sprites.
