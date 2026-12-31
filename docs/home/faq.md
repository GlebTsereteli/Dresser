# Frequently Asked Questions

This page contains answers to frequently asked questions about Dresser.

## What platforms does Dresser support?

| Platform | Status | Notes |
| --- | --- | --- |
| Windows | ✅ Supported | |
| macOS | ✅ Supported | |
| Linux | ✅ Supported | |
| GX.games | ✅ Supported | |
| HTML5 | ❌ Not planned | Use WASM with GX.games |
| Android | 🚧 Likely | Untested |
| iOS | 🚧 Likely | Untested |
| PS5 | 🚧 Likely | Untested |
| Xbox | 🚧 Likely | Untested |
| Nintendo Switch | 🚧 Likely | Untested |

## What versions of GameMaker does Dresser support?

Dresser supports GameMaker version [LTS 2026.1.1](https://releases.gamemaker.io/release-notes/2026/1) and above.

## How is Dresser distributed? Is there a `.yymps` package?

Dresser is a prefab, installed through GameMaker's [Package Manager](https://manual.gamemaker.io/lts/en/IDE_Tools/Package_Manager.htm) from the [GameMaker Kitchen](https://www.gamemakerkitchen.com/) registry. There's no `.yymps` local package.

Unlike local packages, prefabs aren't copied into your project. This keeps Dresser out of your Asset Browser and makes updating easy, with nothing to re-import.

See :Installation: to get started.

## How is Dresser licensed? Can I use it in commercial projects?

Dresser is licensed under the [MIT license](https://github.com/glebtsereteli/Dresser/blob/main/LICENSE), granting you full freedom to use it for any purpose, including commercial projects. The only requirement is to include a copy of [the license](https://github.com/glebtsereteli/Dresser/blob/main/LICENSE) with your game.

Mentioning my name (Gleb Tsereteli) in your game's credits would be greatly appreciated and would totally make my day, but it's entirely optional 🙂

## How is Dresser versioned?

Dresser follows the [Semantic Versioning](https://semver.org/) (often called **SemVer**) versioning scheme using the `vMAJOR.MINOR.PATCH` format, where:
- **MAJOR** increases when incompatible API changes are introduced. Updating to a new major version may require you to update your code.
- **MINOR** increases when new features are added in a backward-compatible way, so it's always safe to update.
- **PATCH** increases when backward-compatible bug fixes are made. These are also always safe to update to.

## How do I update to the latest version of Dresser?

See [Updating](/home/gettingStarted#updating) in Getting Started.

## Is Dresser a good fit for my game?

Dresser works best when you have lots of sprites following a consistent naming pattern. That's usually the case for characters with several :States: (and :Directions: for top-down games).

If your game only has a handful of character sprites, setting `sprite_index` to those sprite references directly is likely all you need.

## Does Dresser play animations?

No. Dresser parses your sprites and serves up the right one based on :State: (and :Direction: for top-down games). Animating them is up to you, so Dresser works with any animation setup.

## Do I need a state machine to use Dresser?

*Technically* no, but you **really should** have one.

:States: are plain strings, so a simple variable like `state = "Idle"` changed with a few basic `if/else` statements is the bare minimum.

For any :Entity: with multiple distinct behaviors though, use a proper state machine. Ideally a struct-based one with Enter events for each :State:, since that's the perfect place to switch sprites (among many other things).

Two places to start:
- Use [SnowState](https://github.com/sohomsahaun/SnowState). You can pass its :State: list straight to Dresser with [.get_states()](https://github.com/sohomsahaun/SnowState/wiki/SnowState#get_states).
- Make your own by following [State Machines, the struct-based approach](https://gm48.net/resource/28/state-machines-the-struct-based-approach).

## Can I use Dresser for things other than characters?

Sure. Anything with several :States: works (like doors, chests or buttons), as long as its sprites follow your naming convention:

:::code-group
```gml [Door]
// Script asset. Names sprites spr<Entity><State>, like sprDoorOpen
DresserSetFormat(function(_entity, _state) { // [!code highlight]
	return $"spr{_entity}{_state}";
});

// Create event. Finds sprDoorClosed, sprDoorOpening and sprDoorOpen
sprites = new Dresser("Door", ["Closed", "Opening", "Open"]).Build(); // [!code highlight]
```
:::

## Can I mirror sprites instead of having art for every direction?

Yeah, totally.
- For :Dresser:, it's the classic platformer setup: all sprites face right by default and you mirror them in the Draw event with a `facing` variable (`1` for right, `-1` for left).
- For :Dresser4Dir: and :Dresser8Dir:, you reuse the right-facing sprites for left :Directions: and mirror those in the Draw event too. See [Mirroring](/api/dresserDir#mirroring) for more details.

## Does Dresser work with sprites loaded at runtime?

No. Dresser finds sprites by their asset names, so it only works with sprites that are part of your project. Sprites loaded with [sprite_add()](https://manual.gamemaker.io/lts/en/GameMaker_Language/GML_Reference/Asset_Management/Sprites/Sprite_Manipulation/sprite_add.htm) can't be found that way.

## Bugs & Feature Requests

- Found a bug? Please open a :New Issue: on GitHub with the `bug` label.
- Got a feature request for something you'd like to see added? Please open a :New Issue: on GitHub with the `feature` label.
