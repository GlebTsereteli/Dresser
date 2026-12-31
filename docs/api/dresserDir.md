# Dresser4/8Dir

This page covers the `Dresser4Dir` and `Dresser8Dir` constructors and their methods.

> See this in action in the **4-Directional** and **8-Directional** [demos](https://github.com/glebtsereteli/Dresser/releases/latest/).

## Overview

A directional Dresser stores one sprite for each :State: + :Direction: pair. It's made for characters with separate sprites for each facing, like in top-down games. The two work the same way and only differ in how many :Directions: they have.

Create one with [Dresser4Dir()](#constructors) or [Dresser8Dir()](#constructors), then call [.Build()](#build) to find its sprites. Get sprites during gameplay with [.Get()](#get) or [.GetFromAngle()](#getfromangle), or all of them at once with [.GetAll()](#getall).

ℹ️ If your art only covers the right side, you can [Mirror](#mirroring) it to the left.

## `Dresser4Dir()` & `Dresser8Dir()` {#constructors}

> `new Dresser4Dir(entity, states)` ➜ :Struct:.:Dresser4Dir:
>
> `new Dresser8Dir(entity, states)` ➜ :Struct:.:Dresser8Dir:

Creates a Dresser with 4 or 8 :Directions: for the given :Entity: and :States:.

Call [.Build()](#build) right after the constructor to find its sprites.

| Parameter | Type | Description |
| --- | --- | --- |
| `entity` | :String: | The :Entity: name passed to the :DresserSetFormatDir(): callback |
| `states` | :Array: of :String: | The :State: names passed to the :DresserSetFormatDir(): callback |

:::code-group
```gml [4 Directions]
// Create event. Creates a 4-directional Dresser for the player's three States
sprites = new Dresser4Dir("Player", ["Idle", "Run", "Attack"]).Build(); // [!code highlight]
```

```gml [8 Directions]
// Create event. Creates an 8-directional Dresser for the player's three States
sprites = new Dresser8Dir("Player", ["Idle", "Run", "Attack"]).Build(); // [!code highlight]
```
:::

## Building

### `.Fallback()`

> `dresser.Fallback(sprite)` ➜ :Struct:.:Dresser4Dir: or :Struct:.:Dresser8Dir:

Overrides the global :DresserSetFallback(): sprite for this Dresser. You only need this if one Dresser should use a different fallback.

| Parameter | Type | Description |
| --- | --- | --- |
| `sprite` | :Asset.GMSprite: | The sprite to use in place of missing ones |

:::code-group
```gml [4 Directions]
// Create event. Uses sprPlayerIdleDown wherever a sprite doesn't exist yet
var _states = ["Idle", "Run", "Attack"];
sprites = new Dresser4Dir("Player", _states).Fallback(sprPlayerIdleDown).Build(); // [!code highlight]
```

```gml [8 Directions]
// Create event. Uses sprPlayerIdleS wherever a sprite doesn't exist yet
var _states = ["Idle", "Run", "Attack"];
sprites = new Dresser8Dir("Player", _states).Fallback(sprPlayerIdleS).Build(); // [!code highlight]
```
:::

⚠️ If you use `.Fallback()`, call it before [.Build()](#build).

---

### `.Build()`

> `dresser.Build()` ➜ :Struct:.:Dresser4Dir: or :Struct:.:Dresser8Dir:

Finds and stores a sprite for each :State: + :Direction: pair, using the :DresserSetFormatDir(): callback to build sprite names.

- Dressers are cached per :Entity:. The first one built decides the sprites, :States: and [fallback](#fallback), and later ones reuse them.
- Missing sprites are replaced with the [fallback](#fallback) and listed in the Output window.

:::code-group
```gml [4 Directions]
// Create event. Finds sprPlayerIdleRight, sprPlayerIdleUp, sprPlayerRunRight...
sprites = new Dresser4Dir("Player", ["Idle", "Run", "Attack"]).Build(); // [!code highlight]
```

```gml [8 Directions]
// Create event. Finds sprPlayerIdleE, sprPlayerIdleNE, sprPlayerRunE...
sprites = new Dresser8Dir("Player", ["Idle", "Run", "Attack"]).Build(); // [!code highlight]
```
:::

::::details Output Log
Shown when :DRESSER_LOG_ENABLED: is `true` (default):

:::code-group
```[4 Directions]
[Dresser] Dresser4Dir("Player"): Built 3 states: [ "Idle","Run","Attack" ].
```

```[8 Directions]
[Dresser] Dresser8Dir("Player"): Built 3 states: [ "Idle","Run","Attack" ].
```
:::
::::

⚠️ Before building, call :DresserSetFormatDir():, then :DresserSet4DirNames(): for :Dresser4Dir: or :DresserSet8DirNames(): for :Dresser8Dir:.

## Getters

### `.Get()`

> `dresser.Get(state, dir)` ➜ :Asset.GMSprite:

Returns the sprite for the given :State: and :Direction:. If that sprite is missing, returns the [fallback](#fallback) instead.

Pass the :Direction: as an index, or use the :Direction Macros: to pick one by name.

| Parameter | Type | Description |
| --- | --- | --- |
| `state` | :String: | The :State: to get the sprite for. Must be one of the Dresser's :States: |
| `dir` | :Real: | The :Direction: index to get the sprite for. Must be a whole number from `0` to `3` for :Dresser4Dir:, or from `0` to `7` for :Dresser8Dir: |

:::code-group
```gml [4 Directions]
// Create event. Starts the player facing down
dir = DRESSER_4DIR_DOWN; // [!code highlight]

// Step event. Keeps the last facing when not moving
if ((moveX != 0) or (moveY != 0)) {
	dir = round(point_direction(0, 0, moveX, moveY) / 90) mod 4;
}

// Gets the sprite for the current State and Direction
sprite_index = sprites.Get(state, dir); // [!code highlight]
```

```gml [8 Directions]
// Create event. Starts the player facing south
dir = DRESSER_8DIR_SOUTH; // [!code highlight]

// Step event. Keeps the last facing when not moving
if ((moveX != 0) or (moveY != 0)) {
	dir = round(point_direction(0, 0, moveX, moveY) / 45) mod 8;
}

// Gets the sprite for the current State and Direction
sprite_index = sprites.Get(state, dir); // [!code highlight]
```
:::

⚠️ Call [.Build()](#build) before fetching sprites.

---

### `.GetFromAngle()`

> `dresser.GetFromAngle(state, angle)` ➜ :Asset.GMSprite:

Returns the sprite for the given :State: and the :Direction: closest to the given angle. If that sprite is missing, returns the [fallback](#fallback) instead.

Use it when you already have an angle, like where the player is aiming, and don't need the :Direction: index for anything else.

| Parameter | Type | Description |
| --- | --- | --- |
| `state` | :String: | The :State: to get the sprite for. Must be one of the Dresser's :States: |
| `angle` | :Real: | The angle to find the closest :Direction: for, in degrees. `0` is right, going counterclockwise |

:::code-group
```gml [Mouse Aim]
// Step event. Turns the player towards the mouse
var _angle = point_direction(x, y, mouse_x, mouse_y);
sprite_index = sprites.GetFromAngle(state, _angle); // [!code highlight]
```

```gml [Movement]
// Create event. Starts the player facing down
angle = 270;

// Step event. Keeps the last facing when not moving
if ((moveX != 0) or (moveY != 0)) {
	angle = point_direction(0, 0, moveX, moveY);
}

// Gets the sprite for the current State and angle
sprite_index = sprites.GetFromAngle(state, angle); // [!code highlight]
```
:::

⚠️ Call [.Build()](#build) before fetching sprites.

---

### `.GetAll()`

> `dresser.GetAll()` ➜ :Struct: of :Array: of :Asset.GMSprite:

Returns a cloned struct of all sprites keyed by :State:. Each :State: holds an array of sprites in :Direction: index order.

:::code-group
```gml [4 Directions]
{
	Idle: [
		sprPlayerIdleRight, // 0, Right
		sprPlayerIdleUp, // 1, Up
		sprPlayerIdleLeft, // 2, Left
		sprPlayerIdleDown, // 3, Down
	],
	Run: [
		// Same order...
	],
	// More States...
}
```

```gml [8 Directions]
{
	Idle: [
		sprPlayerIdleE, // 0, East
		sprPlayerIdleNE, // 1, North-East
		sprPlayerIdleN, // 2, North
		sprPlayerIdleNW, // 3, North-West
		sprPlayerIdleW, // 4, West
		sprPlayerIdleSW, // 5, South-West
		sprPlayerIdleS, // 6, South
		sprPlayerIdleSE, // 7, South-East
	],
	Run: [
		// Same order...
	],
	// More States...
}
```
:::

:::code-group
```gml [Create Event]
// Logs every State with the sprite names of all its Directions
var _sprites = sprites.GetAll(); // [!code highlight]
struct_foreach(_sprites, function(_state, _dirSprites) {
	var _names = array_map(_dirSprites, function(_sprite) {
		return sprite_get_name(_sprite);
	});
	show_debug_message($"{_state}: {_names}");
});
```
:::

⚠️ Call [.Build()](#build) before fetching sprites.

## Mirroring

Your art doesn't need to cover all 4 or 8 :Directions:. You can draw 3 instead of 4, or 5 instead of 8: just up, down and the ones facing right. The left side then uses the right-facing sprites mirrored horizontally (`sprPlayerRunRight` covers running left, etc).

To set this up, repeat the right-facing names for the left side in :DresserSet4DirNames(): or :DresserSet8DirNames():, then mirror those sprites when drawing.

:::code-group
```gml [4 Directions]
// Script asset. Uses the Right sprites for Left
DresserSet4DirNames(["Right", "Up", "Right", "Down"]); // [!code highlight]

// Draw event. Mirrors the player when facing left
var _xScale = (dir == DRESSER_4DIR_LEFT) ? -1 : 1; // [!code highlight]
draw_sprite_ext(sprite_index, image_index, x, y, _xScale, 1, 0, c_white, 1);
```

```gml [8 Directions]
// Script asset. Uses the NE, E and SE sprites for NW, W and SW
DresserSet8DirNames(["E", "NE", "N", "NE", "E", "SE", "S", "SE"]); // [!code highlight]

// Draw event. Mirrors the player when facing NW, W or SW
var _facingLeft = ((dir >= DRESSER_8DIR_NORTH_WEST) and (dir <= DRESSER_8DIR_SOUTH_WEST)); // [!code highlight]
var _xScale = _facingLeft ? -1 : 1;
draw_sprite_ext(sprite_index, image_index, x, y, _xScale, 1, 0, c_white, 1);
```
:::

⚠️ :Direction: names are global, so this applies to every Dresser of the same type.
