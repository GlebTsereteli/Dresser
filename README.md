<h1 align="center">Dresser v1.0.0</h1>
<p align="center">
  Sprite logistics for <a href="https://releases.gamemaker.io/release-notes/2026/1"> GameMaker LTS 2026.1</a>
</p>

<br/>

Dresser is a [Free and Open Source](https://en.wikipedia.org/wiki/Free_and_open-source_software) GameMaker library that parses your character sprites automatically by naming convention, stores them, and serves up the right one for each state and direction. It supports side view, 4/8-directional, and overhead perspectives.

Just like a real-life dresser, the library keeps your sprites organized so you can take the right one when needed. Getting dressed is up to you. That separation is what makes Dresser compatible with any animation setup and state machine.

* ℹ️ Dresser is distributed as a GameMaker prefab instead of a classic `.yymps` local package and can be installed directly inside the IDE. See [Installation](Documentation.md#installation) for instructions. @TODO docs
* ℹ️ Refer to [Setup](#setup) and [Examples](#examples) below to get started, and to the [Documentation](Documentation.md) for details and full API reference. @TODO docs. The library also comes with full JSDoc.
* ℹ️ Open the `Dresser Demo` project in this repo to see Dresser working in a platformer, 4/8-directional top-downs, and an overhead shooter.

# Setup

Call these once at game start to establish the naming convention Dresser uses to parse your sprites.

```js
// Sprite names for state-only definitions. For directionless games, like platformers
DresserSetupFormat(function(_entity, _state) {
    return $"spr{_entity}{_state}"; // spr<Player><Run>
});

// Sprite names for state+directional definitions. For 4/8-directional games
DresserSetupFormatDir(function(_entity, _state, _dir) {
    return $"spr{_entity}{_state}{_dir}"; // spr<Player><Attack><NE>
});

// Direction names used in 4/8-directional sprite names, counterclockwise in index order
DresserSetup4DirNames(["Right", "Up", "Left", "Down"]);
DresserSetup8DirNames(["E", "NE", "N", "NW", "W", "SW", "S", "SE"]);
```

Any naming convention works, as long as the callback returns the sprite name as a string. For an entity `"Player"` and a state `"Run"`:

```js
return $"spr{_entity}{_state}"; // sprPlayerRun
return $"s_{string_lower(_entity)}_{string_lower(_state)}"; // s_player_run
return $"{_entity}{_state}Sprite"; // PlayerRunSprite
```

> [!WARNING]
> Sprites are looked up by name. Turn off `Automatically remove unused assets when compiling` in your game options, or they'll be stripped from the game at compile time.

# Examples

### Platformer

Build a definition from your entity and state names, then get a sprite for the current state.

```js
// Create event. Parses sprPlayerIdle, sprPlayerRun and sprPlayerJump
sprites = new Dresser("Player", ["Idle", "Run", "Jump"]).Build();

// Every time a state is entered. Pick the sprite for it and restart the animation
sprite_index = sprites.Get(state);
image_index = 0;

// Draw event. Mirror with your own facing value (1 is right, -1 is left)
draw_sprite_ext(sprite_index, image_index, x, y, facing, 1, 0, c_white, 1);
```

### 4-Directional

Directional definitions resolve a sprite for every state + direction combination.

```js
// Create event. Parses sprEnemy<State><Dir> for every state and direction
sprites = new Dresser4Dir("Enemy", ["Idle", "Chase", "Attack"]).Build();
dir = DRESSER_4DIR_DOWN;

// Chase state. Turn to face the player, snapped to 4 directions
var _angle = point_direction(x, y, objPlayer.x, objPlayer.y);
dir = round(_angle / 90) mod 4;
sprite_index = sprites.Get(state, dir);
```

### 8-Directional

Skip the direction math with `.GetFromAngle()`, snapping the given angle to the closest direction.

```js
// Create event. Parses sprNpc<State><Dir> for every state and direction
sprites = new Dresser8Dir("Npc", ["Idle", "Follow"]).Build();

// Follow state. Face the player using the angle towards them
var _angle = point_direction(x, y, objPlayer.x, objPlayer.y);
sprite_index = sprites.GetFromAngle(state, _angle);
```

# Features

- **Automatic Parsing**. Sprites are found by your own naming convention (like `sprPlayerRun`, `s_player_run` or `PlayerRunSprite`), configured once with a format callback.
- **State Machine Agnostic**. States are plain names, so Dresser works with [SnowState](https://github.com/sohomsahaun/SnowState), custom FSMs, or no state machine at all. Just pass in the state names you already use.
- **State and Directional Definitions**. `Dresser` for state-only sprites (platformers, overhead), `Dresser4Dir` and `Dresser8Dir` for sprites per state and direction (top-down, isometric).
- **Build-Time Validation**. Every missing sprite is reported together in one error per entity at build time, so you can fix them all in one go.
- **Fast Lookups**. Everything is resolved at build time, so `.Get()` is a direct lookup with no string building or memory allocation. Definitions are also cached per entity, so building them in every instance's Create event only parses sprites once.

# Credits
- Created and maintained by [Gleb Tsereteli](https://github.com/GlebTsereteli).
- Initially created as a submission for [TabularElf](https://tabelf.link/)'s [Cookbook Jam #7](https://www.gamemakerkitchen.com/cookbooks/cookbook-7/).
- Platformer demo assets: [Fantasy Knight](https://aamatniekss.itch.io/fantasy-knight-free-pixelart-animated-character) by [Nauris Amatnieks](https://aamatniekss.itch.io).
- 4-directional demo assets: [Adventurer 2D Top-Down](https://xzany.itch.io/top-down-adventurer-character) by [Mattz Art](https://xzany.itch.io).
- 8-directional demo assets: [8 Directional Fox Character](https://hormelz.itch.io/8-directional-fox-character) by [Hormelz](https://hormelz.itch.io).
- Overhead demo assets: [Animated Top Down Survivor Player](https://opengameart.org/content/animated-top-down-survivor-player) by [rileygombart](https://opengameart.org/users/rileygombart).
