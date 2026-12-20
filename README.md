<h1 align="center">Dresser v1.0.0</h1>
<p align="center">
  Sprite logistics for <a href="https://releases.gamemaker.io/release-notes/2026/1"> GameMaker LTS 2026.1</a>
</p>

<br/>

Dresser is a [Free and Open Source](https://en.wikipedia.org/wiki/Free_and_open-source_software) GameMaker library that parses your character sprites automatically by naming convention, stores them, and serves up the right one for each state and direction. It works for side view, 4/8-directional and overhead games.

Just like a real-life dresser, the library keeps your sprites organized so you can take the right one when needed. Getting dressed is up to you, and so is animating your sprites. That separation is what makes Dresser compatible with any animation setup and state machine.

---

- ℹ️ Dresser is distributed as a **prefab** instead of a classic `.yymps` local package and can be installed directly from the [Package Manager](https://manual.gamemaker.io/lts/en/IDE_Tools/Package_Manager.htm). See [Installation](https://glebtsereteli.github.io/Dresser/home/gettingStarted#installation) for instructions.
- ℹ️ See the [Example](#example) below for a short intro, and refer to the [Documentation](https://glebtsereteli.github.io/Dresser/) for details and [full API reference](https://glebtsereteli.github.io/Dresser/api/overview). The library also comes with full JSDoc.
- ℹ️ Check out the `Dresser Demo` project to see Dresser working in a platformer, 4/8-directional top-downs, and an overhead shooter.

<table>
  <tr>
    <th width="25%">Platformer</th>
    <th width="25%">4-Directional</th>
    <th width="25%">8-Directional</th>
    <th width="25%">Overhead</th>
  </tr>
  <tr>
    <td><img width="100%" alt="Platformer" src="https://github.com/user-attachments/assets/4234a188-ccc9-4bc8-b935-009d9e081408" /></td>
    <td><img width="100%" alt="4-Directional" src="https://github.com/user-attachments/assets/2b541d1c-b2c9-4962-a6c4-c053569ba497" /></td>
    <td><img width="100%" alt="8-Directional" src="https://github.com/user-attachments/assets/3ed00dac-1ad2-4d02-9796-7e2d26508cc8" /></td>
    <td><img width="100%" alt="Overhead" src="https://github.com/user-attachments/assets/d2d3dd98-f7fb-4346-8c40-0cacb88252f9" /></td>
  </tr>
</table>

# Features

- **Automatic Parsing**. Sprites are found by your own naming convention (like `sprPlayerRun`, `spr_player_run` or `PlayerRunSprite`), configured once with a [format callback](https://glebtsereteli.github.io/Dresser/api/setup).
- **States & Directions**. [Dresser](https://glebtsereteli.github.io/Dresser/api/dresser) for state-only sprites (platformers, overhead), [Dresser4Dir](https://glebtsereteli.github.io/Dresser/api/dresserDir) and [Dresser8Dir](https://glebtsereteli.github.io/Dresser/api/dresserDir) for sprites per [State](https://glebtsereteli.github.io/Dresser/home/concepts#state) and [Direction](https://glebtsereteli.github.io/Dresser/home/concepts#direction) (top-down, isometric).
- **State Machine Agnostic**. [States](https://glebtsereteli.github.io/Dresser/home/concepts#state) are plain string names, so Dresser works with [SnowState](https://github.com/sohomsahaun/SnowState), custom FSMs, or no state machine at all.
- **Build-Time Validation**. Every missing sprite is reported together in one error per [Entity](https://glebtsereteli.github.io/Dresser/home/concepts#entity) at build time, so you can fix them all in one go.
- **Fast Lookups**. Everything is resolved at build time, so `.Get()` is a direct lookup with no string building or memory allocation. Sprites are also cached per [Entity](https://glebtsereteli.github.io/Dresser/home/concepts#entity), so building a Dresser in every instance's Create event only parses them once.

# Example

```js
// Script asset. Tell Dresser how your sprites are named
DresserSetupFormat(function(_entity, _state) {
    return $"spr{_entity}{_state}";
});

// Create event. Finds sprPlayerIdle, sprPlayerRun and sprPlayerJump
sprites = new Dresser("Player", ["Idle", "Run", "Jump"]).Build();

// On State change. Get the sprite for the new State
sprite_index = sprites.Get(state);
```

For 4/8-directional games, use [Dresser4Dir](https://glebtsereteli.github.io/Dresser/api/dresserDir) or [Dresser8Dir](https://glebtsereteli.github.io/Dresser/api/dresserDir) instead. They work the same way, but you also pass the [Direction](https://glebtsereteli.github.io/Dresser/home/concepts#direction) your character is facing to get the right sprite. See [Getting Started](https://glebtsereteli.github.io/Dresser/home/gettingStarted) for the full walkthrough.

# Credits
- Created and maintained by [Gleb Tsereteli](https://github.com/GlebTsereteli).
- Initially created as a submission for [TabularElf](https://tabelf.link/)'s [Cookbook Jam #7](https://www.gamemakerkitchen.com/cookbooks/cookbook-7/).

## Demo Assets
- [Fantasy Knight](https://aamatniekss.itch.io/fantasy-knight-free-pixelart-animated-character) by [Nauris Amatnieks](https://aamatniekss.itch.io).
- [Adventurer 2D Top-Down](https://xzany.itch.io/top-down-adventurer-character) by [Mattz Art](https://xzany.itch.io).
- [8 Directional Fox Character](https://hormelz.itch.io/8-directional-fox-character) by [Hormelz](https://hormelz.itch.io).
- [Animated Top Down Survivor Player](https://opengameart.org/content/animated-top-down-survivor-player) by [rileygombart](https://opengameart.org/users/rileygombart).
