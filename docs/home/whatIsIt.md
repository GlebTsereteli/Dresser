# What Is Dresser?

Dresser is a [Free and Open Source](https://en.wikipedia.org/wiki/Free_and_open-source_software) GameMaker library that parses your character sprites automatically by naming convention and serves up the right one for each :State: and :Direction:. It works for any 2D perspective, from side view to 4/8-directional top-down.

Just like a real-life dresser, the library keeps your sprites organized so you can take the right one when needed. Getting dressed is up to you, and so is animating your sprites. That separation is what makes Dresser compatible with any animation setup and state machine.

| Platformer | 4-Directional |
| --- | --- |
| <ZoomImage src="/demos/Demo01Plat.png" alt="Platformer demo" /> | <ZoomImage src="/demos/Demo02TD4.png" alt="4-Directional demo" /> |
| **8-Directional** | **Overhead** |
| <ZoomImage src="/demos/Demo03TD8.png" alt="8-Directional demo" /> | <ZoomImage src="/demos/Demo04Overhead.png" alt="Overhead demo" /> |

* ℹ️ Dresser is distributed as a **prefab** through GameMaker's [Package Manager](https://manual.gamemaker.io/lts/en/IDE_Tools/Package_Manager.htm). See :Installation: for instructions.
* ℹ️ See the :Getting Started: page to set up your first character.
* ℹ️ Download the Demo project from the [latest release](https://github.com/glebtsereteli/Dresser/releases/latest/) page to see Dresser used in different perspectives.

## Features

- **Automatic Parsing**. Sprites are found by your own naming convention (like `sprPlayerRun`, `spr_player_run` or `PlayerRunSprite`), configured once with a [format callback](/api/setup).
- **States & Directions**. :Dresser: for state-only sprites (platformers, overhead), :Dresser4Dir: and :Dresser8Dir: with one sprite for each :State: + :Direction: pair (top-down, isometric).
- **State Machine Agnostic**. :States: are plain string names, so Dresser works with [SnowState](https://github.com/sohomsahaun/SnowState), custom FSMs, or no state machine at all.
- **Sprite Fallbacks**. Missing sprites don't crash your game. They're replaced with a fallback sprite, built-in or your own, and listed in the Output window.
- **Fast Lookups**. Everything is resolved at build time, so `.Get()` is a direct lookup with no string building or memory allocation. Sprites are also cached per :Entity:, so building a Dresser in every instance's Create event only parses them once.

## Credits

- Created and maintained by [Gleb Tsereteli](https://github.com/GlebTsereteli).
- Initially created as a submission for [TabularElf](https://tabelf.link/)'s [Cookbook Jam #7](https://www.gamemakerkitchen.com/cookbooks/cookbook-7/).

### Demo Assets

- [Fantasy Knight](https://aamatniekss.itch.io/fantasy-knight-free-pixelart-animated-character) by [Nauris Amatnieks](https://aamatniekss.itch.io).
- [Adventurer 2D Top-Down](https://xzany.itch.io/top-down-adventurer-character) by [Mattz Art](https://xzany.itch.io).
- [8 Directional Fox Character](https://hormelz.itch.io/8-directional-fox-character) by [Hormelz](https://hormelz.itch.io).
- [Animated Top Down Survivor Player](https://opengameart.org/content/animated-top-down-survivor-player) by [rileygombart](https://opengameart.org/users/rileygombart).
