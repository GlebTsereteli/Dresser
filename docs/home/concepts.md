# Concepts

This page covers the three core Dresser terms: Entity, State and Direction.

## Overview

Think of them as three questions about your character:

- [Entity](#entity). Who is it? Example: `"Player"`.
- [State](#state). What is it doing? Example: `"Run"`.
- [Direction](#direction). Where is it facing? Example: `"Right"`. For characters with directional sprites.

With a naming convention like `spr<Entity><State><Dir>`, the examples above lead to `sprPlayerRunRight`. You choose that convention yourself in :Setup:.

## Entity

An Entity is a type of character, like `"Player"` or `"Skeleton"`, or a separately animated part of one, like `"PlayerLegs"`. You pass its name when creating a Dresser, and use the same name in your sprites, like `Player` in `sprPlayerRun`.

:::code-group
```gml [Whole Character]
// Create event. "Player" is the Entity
sprites = new Dresser("Player", ["Idle", "Run"]).Build(); // [!code highlight]
```

```gml [Separate Parts]
// Create event. "PlayerBody" and "PlayerLegs" are two Entities
bodySprites = new Dresser("PlayerBody", ["Idle", "Shoot"]).Build(); // [!code highlight]
legsSprites = new Dresser("PlayerLegs", ["Idle", "Run"]).Build(); // [!code highlight]
```
:::

## State

A State is something an Entity can be doing, like `"Idle"`, `"Run"` or `"Attack"`. You list all States when creating a Dresser, then pass the current one to `.Get()` to get its sprite.

:::code-group
```gml [Create Event]
// "Idle", "Run" and "Jump" are the States
sprites = new Dresser("Player", ["Idle", "Run", "Jump"]).Build(); // [!code highlight]
state = "Idle";
```

```gml [On State Change]
// Switches to the sprite of the new State
state = "Run";
sprite_index = sprites.Get(state); // [!code highlight]
```
:::

States are plain strings, and Dresser doesn't care how you manage them. Use a state machine library like [SnowState](https://github.com/sohomsahaun/SnowState), your own struct-based state machine, or a simple variable with a `switch` statement or `if/else if` chain.

## Direction

A Direction is where an Entity is facing. Only characters with separate sprites for each facing need it, like in top-down games. Use :Dresser4Dir: or :Dresser8Dir: for those, and :Dresser: for the rest.

In code, a Direction is an index. It starts at `0` for right (or east) and goes up counterclockwise, following GameMaker's angle convention.

---

<div class="side-by-side">

| Index | :Dresser4Dir: | Angle |
| --- | --- | --- |
| `0` | Right | 0° |
| `1` | Up | 90° |
| `2` | Left | 180° |
| `3` | Down | 270° |

| Index | :Dresser8Dir: | Angle |
| --- | --- | --- |
| `0` | East | 0° |
| `1` | North-East | 45° |
| `2` | North | 90° |
| `3` | North-West | 135° |
| `4` | West | 180° |
| `5` | South-West | 225° |
| `6` | South | 270° |
| `7` | South-East | 315° |

</div>

The index is usually calculated from the movement angle, but you can also pick one by name with the :Direction Macros: (like `DRESSER_4DIR_UP`) for default values or any other custom logic. Use :.GetFromAngle(): to get the sprite for the Direction closest to an angle.

---

:::code-group
```gml [Create Event]
// Finds sprPlayerIdleRight, sprPlayerIdleUp, sprPlayerRunRight...
sprites = new Dresser4Dir("Player", ["Idle", "Run"]).Build(); // [!code highlight]
```

```gml [By Index]
// Step event. Gets the sprite for dir, calculated from the movement angle
sprite_index = sprites.Get(state, dir); // [!code highlight]
```

```gml [By Angle]
// Step event. Gets the sprite for the Direction closest to the mouse
var _angle = point_direction(x, y, mouse_x, mouse_y);
sprite_index = sprites.GetFromAngle(state, _angle); // [!code highlight]
```
:::

In sprite names, a Direction is a string like `"Right"` or `"NE"`. You set these names once with :DresserSet4DirNames(): or :DresserSet8DirNames(): in index order.

