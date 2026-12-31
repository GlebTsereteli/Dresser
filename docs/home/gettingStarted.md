# Getting Started

Welcome to Dresser! Let's get you set up and ready to hand your first character its sprites.

We'll start by installing the library in [Installation](#installation). Then in [Setup](#setup), we'll tell Dresser how your sprites are named, build a Dresser for your character, and get sprites from it.

## Installation

Dresser is distributed as a [prefab](https://manual.gamemaker.io/lts/en/IDE_Tools/Prefab_Library.htm), installed through GameMaker's [Package Manager](https://manual.gamemaker.io/lts/en/IDE_Tools/Package_Manager.htm). There's no `.yymps` local package. Dresser supports GameMaker version [LTS 2026.1.1](https://releases.gamemaker.io/release-notes/2026/1) and above.

:::tip
New to prefabs? See [Libraries and the State of Prefabs](https://github.com/tabularelf/Libraries-and-the-state-of-prefabs) by [TabularElf](https://tabelf.link/) to learn more about them.
:::

---

### 1. Add The GameMaker Kitchen Registry

Dresser is hosted on the [GameMaker Kitchen](https://www.gamemakerkitchen.com/) package registry. Add `https://gmpm.gamemakerkitchen.com/` as a Package Source in the Package Manager by following [this illustrated guide](https://github.com/tabularelf/Libraries-and-the-state-of-prefabs/blob/release/adding-gmk-registry.md).

---

### 2. Install Dresser

1. In the Package Manager, switch the Package Source to GameMaker Kitchen and find Dresser in the package list.
2. Pick the latest version and install it. Dresser now shows up in the [Prefab Library](https://manual.gamemaker.io/lts/en/IDE_Tools/Prefab_Library.htm).

---

### 3. Add Dresser To Your Project

Right-click Dresser in the Prefab Library and select **Add Collection Reference**. Do this for every project that uses Dresser.

Unlike `.yymps` local packages, prefabs are only referenced and not copied, so Dresser's scripts won't appear in your Asset Browser. Its public functions and macros are still available everywhere in your code though.

:::info
GameMaker's code editors and Feather [don't currently recognize](https://github.com/tabularelf/Libraries-and-the-state-of-prefabs#known-issues) functions and macros that come from prefabs, so there's no syntax highlighting or autocomplete for them. Your code will still compile and run though.
:::

---

### 4. Disable Unused Asset Removal

Turn off **Automatically remove unused assets when compiling** in your **Game Options**.

:::warning
With this option on, GameMaker removes sprites that aren't directly mentioned in your project. Dresser finds sprites by name, which doesn't count, so they'd get removed and Dresser couldn't find them.
:::

---

### Updating

1. Right-click Dresser in the Prefab Library and select **Show in Package Manager**, then install the new version.
2. Right-click it again and select **Upgrade Prefab Collection** to move your project to that version.

Check the [release notes](https://github.com/glebtsereteli/Dresser/releases) first, especially for [major versions](/home/faq#how-is-dresser-versioned). Unlike `.yymps` local packages, there's nothing to back up, since your :Setup: calls and :Config: overrides live in your project.

## Setup

Once Dresser is installed, getting it running takes three steps: establish how your sprites are named, build a Dresser for your character, and get sprites from it.

Dresser finds sprites by name, so first make sure all the sprites you plan to handle with Dresser follow a consistent naming pattern.
- **State Only**. For characters in platformers or overhead shooter games, sprites are named after their :Entity: and :State: (e.g. `sprPlayerIdle`, `spr_player_attack` or `PlayerRunSprite`).
- **State + Direction**. For characters that face several :Directions: in top-down games, sprites are named after their :Entity:, :State: and :Direction: (e.g. `sprPlayerIdleE`, `spr_player_attack_ne` or `PlayerRunRight`).

We'll walk through both of these setups in every step below, so follow the one that matches your character.

---

### 1. Establish Naming Conventions

Dresser needs a callback function that builds a sprite name from an :Entity:, a :State: and (if your character has :Directions:) a :Direction:. You provide it once at game start, and Dresser uses it to work out the name of every sprite it looks up.

Any naming convention works, whatever your asset prefix (like `spr`, `s` or none) or casing style (`camelCase`, `snake_case`, `PascalCase`), as long as the function returns the sprite name as a :String:.

:::tip
A good place to call these setup functions is a script asset, since code outside of functions in a script runs at the very start of the game, before the first room is loaded.
:::

::::info State Only
Call :DresserSetFormat(): with a function that takes `entity` and `state` :Strings::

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
::::

::::info State + Direction
Call :DresserSetFormatDir(): with a function that takes `entity`, `state` and `dir` :Strings:. Then set the names of your :Directions:, in counterclockwise order:

:::code-group
```gml [4 Directions]
// Script asset. Names sprites spr<Entity><State><Dir>, like sprPlayerRunRight
DresserSetFormatDir(function(_entity, _state, _dir) { // [!code highlight]
	return $"spr{_entity}{_state}{_dir}";
});

// Names of the 4 Directions, counterclockwise from right
DresserSet4DirNames(["Right", "Up", "Left", "Down"]); // [!code highlight]
```

```gml [8 Directions]
// Script asset. Names sprites spr<Entity><State><Dir>, like sprPlayerRunNE
DresserSetFormatDir(function(_entity, _state, _dir) { // [!code highlight]
	return $"spr{_entity}{_state}{_dir}";
});

// Names of the 8 Directions, counterclockwise from right
DresserSet8DirNames(["E", "NE", "N", "NW", "W", "SW", "S", "SE"]); // [!code highlight]
```
:::
::::

::::details Output Log
Shown when :DRESSER_LOG_ENABLED: is `true` (default):

:::code-group
```[State Only]
[Dresser] DresserSetFormat(): Format set to "spr<ENTITY><STATE>".
```

```[State + Direction]
[Dresser] DresserSetFormatDir(): Directional format set to "spr<ENTITY><STATE><DIR>".
[Dresser] DresserSet4DirNames(): Names set to [ "Right","Up","Left","Down" ].
```
:::
::::

---

### 2. Build A Dresser

Create a Dresser with an :Entity: name and the list of its :States:, then call `.Build()` to parse and store sprites for all :States: (and :Directions: if you have them).

:States: must be :Strings:, matching the :State: part of your sprite names. This lets you pass the list straight from your state machine (like [.get_states()](https://github.com/sohomsahaun/SnowState/wiki/SnowState#get_states) from [SnowState](https://github.com/sohomsahaun/SnowState)).

Dressers are cached per :Entity:, so it's safe to build one in every instance's Create event.

::::info State Only
Use :Dresser: when your sprites don't depend on a :Direction:. Each :State: gets one sprite:

:::code-group
```gml [Create Event]
// Finds sprPlayerIdle and sprPlayerRun
sprites = new Dresser("Player", ["Idle", "Run"]).Build(); // [!code highlight]
```
:::
::::

::::info State + Direction
Use :Dresser4Dir: for 4 :Directions:, or :Dresser8Dir: for 8. Each :State: gets one sprite per :Direction::

:::code-group
```gml [4 Directions]
// Create event. Finds sprPlayerIdleRight, sprPlayerIdleUp, sprPlayerRunRight...
sprites = new Dresser4Dir("Player", ["Idle", "Run"]).Build(); // [!code highlight]
```

```gml [8 Directions]
// Create event. Finds sprPlayerIdleE, sprPlayerIdleNE, sprPlayerRunE...
sprites = new Dresser8Dir("Player", ["Idle", "Run"]).Build(); // [!code highlight]
```
:::
::::

#### Missing Sprites

When Dresser can't find a sprite, it uses a fallback sprite instead and lists the missing one in the Output window. This way your game keeps running, and you can add art as you go.

ℹ️ Use :DresserSetFallback(): to pick your own global fallback, and [.Fallback()](/api/dresser#fallback) to pick one per Dresser.

---

### 3. Get Sprites

Now that your naming is set up and your Dressers are built, you can ask a Dresser for the sprite of a :State: whenever you need it. Set it as your `sprite_index`, or draw it yourself with custom animation code.

::::info State Only
:::code-group
```gml [On State Change]
// Gets the sprite for the new State and restarts the animation
sprite_index = sprites.Get(state); // [!code highlight]
image_index = 0;
```
:::
::::

::::info State + Direction
Pass a :Direction: to `.Get()` along with the :State:, as an index: `0` to `3` for 4 :Directions:, or `0` to `7` for 8, counting counterclockwise from right. Use the `DRESSER_4DIR_*` and `DRESSER_8DIR_*` macros to pick one by name:

:::code-group
```gml [By Index]
// Create event. Faces down
dir = DRESSER_4DIR_DOWN;

// Step event. Gets the sprite for the current State and Direction
sprite_index = sprites.Get(state, dir); // [!code highlight]
```

```gml [By Angle]
// Step event. Gets the sprite for the Direction closest to the mouse
var _angle = point_direction(x, y, mouse_x, mouse_y);
sprite_index = sprites.GetFromAngle(state, _angle); // [!code highlight]
```
:::

The index usually comes from a facing angle. You can calculate it yourself and pass it to `.Get()`, or let :.GetFromAngle(): snap the angle to the closest :Direction: for you.
::::

---

That's it! You now have Dresser up and running. If you see a crossed-out picture icon instead of your character, check the Output window for missing sprites.

From here, check the :API Overview: to see everything Dresser can do.
