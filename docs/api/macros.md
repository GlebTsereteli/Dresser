# Direction Macros

This page covers the macros that name :Direction: indices for :Dresser4Dir: and :Dresser8Dir:.

## Overview

Pass these macros to `.Get()` to pick a :Direction: by name.

Usually you'd calculate the :Direction: from the movement angle, or let :.GetFromAngle(): do it for you. Use these macros to set default :Directions:, or for any other custom logic that isn't tied to regular angle-to-direction calculations.

## `DRESSER_4DIR_*`

:Direction: indices for :Dresser4Dir:, going counterclockwise from right in 90° steps.

Names in :DresserSet4DirNames(): must follow the same order.

| Macro | Index | Angle |
| --- | --- | --- |
| `DRESSER_4DIR_RIGHT` | `0` | 0° |
| `DRESSER_4DIR_UP` | `1` | 90° |
| `DRESSER_4DIR_LEFT` | `2` | 180° |
| `DRESSER_4DIR_DOWN` | `3` | 270° |

:::code-group
```gml [Create Event]
sprites = new Dresser4Dir("Player", ["Idle", "Run"]).Build(); // [!code highlight]

state = "Idle";
dir = DRESSER_4DIR_DOWN; // Starts the player facing down [!code highlight]
sprite_index = sprites.Get(state, dir); // [!code highlight]
```
:::

## `DRESSER_8DIR_*`

:Direction: indices for :Dresser8Dir:, going counterclockwise from east in 45° steps.

Names in :DresserSet8DirNames(): must follow the same order.

| Macro | Index | Angle |
| --- | --- | --- |
| `DRESSER_8DIR_EAST` | `0` | 0° |
| `DRESSER_8DIR_NORTH_EAST` | `1` | 45° |
| `DRESSER_8DIR_NORTH` | `2` | 90° |
| `DRESSER_8DIR_NORTH_WEST` | `3` | 135° |
| `DRESSER_8DIR_WEST` | `4` | 180° |
| `DRESSER_8DIR_SOUTH_WEST` | `5` | 225° |
| `DRESSER_8DIR_SOUTH` | `6` | 270° |
| `DRESSER_8DIR_SOUTH_EAST` | `7` | 315° |

:::code-group
```gml [Create Event]
sprites = new Dresser8Dir("Player", ["Idle", "Run"]).Build(); // [!code highlight]

state = "Idle";
dir = DRESSER_8DIR_SOUTH_EAST; // Starts the player facing south-east [!code highlight]
sprite_index = sprites.Get(state, dir); // [!code highlight]
```
:::
