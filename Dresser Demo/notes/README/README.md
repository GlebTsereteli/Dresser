
# Dresser v1.0.0 Demo

- Made In: GameMaker **LTS 2026.1.1** (IDE **v2026.1.1.34**, Runtime **v2026.1.1.30**)
- Release Date: **2026.12.31**
- Links: [GitHub](https://github.com/glebtsereteli/Dresser) | [Documentation](https://glebtsereteli.github.io/Dresser)

## Overview

Welcome to the Dresser demo!

It has 4 playable characters in different perspectives. Each comes with movement and a state machine, with Dresser picking the sprites. The code covers setting up a naming convention, building a Dresser for each character, and switching sprites when the State or Direction changes.

The DBG panel on the left lets you pick an example and shows its description and controls. Below that is a live view of the current Dresser call and the sprite it returns.
- **Left/Right arrows**: switch between examples.
- **Tab**: toggle the panel.

## Code Structure

Every piece of code in the demo that uses the library is marked with a `@DRESSER` comment. Search for it globally with Ctrl+Shift+F to see where and how Dresser is used.
- **Setup**. `DemoInit()` in `scrInit` tells Dresser how the sprites are named. Start here.
- **Players**. Each example has its own folder in `Demo/Examples`. Players build their Dresser in the Create event and get sprites from it in their methods and FSMs (defined in User Events 0 and 1).

## Examples

### 1. Platformer

A side-view character with one sprite per State. `Dresser` picks the sprite, and the player code mirrors it left/right.
- **A/D**: run.
- **W/Space**: jump, hold to jump higher. Also jumps off walls and climbs ledges.
- **S**: drop from a ledge, or slide down walls faster.

### 2. 4-Directional

A top-down character with one sprite for each State + Direction pair, using `Dresser4Dir`.
- **WASD**: run.
- **Left Mouse**: attack, press again to chain.

### 3. 8-Directional

A top-down character with one sprite for each State + Direction pair, using `Dresser8Dir`. Dresser picks the Direction from an angle with `.GetFromAngle()`.
- **WASD**: walk.

### 4. Overhead

An overhead shooter character with one sprite per State, rotated to the aim angle. The torso and feet each have their own `Dresser`.
- **WASD**: move.
- **Mouse**: aim.
- **Left Mouse**: shoot.
- **Right Mouse**: melee.
- **R**: reload.

## Sprite Fallbacks

All sprites are present by default and no [Sprite Fallbacks](https://glebtsereteli.github.io/Dresser/api/dresser#fallback) are used. To see them in action, rename any player sprite so it no longer matches the naming convention (like `sprPlatPlayerRun` to `sprPlatPlayerHaha`) and run the demo.

The player shows a fallback sprite in that State, and the missing sprite is listed in the Output window.

## Need Help?

If you have questions or need help implementing Dresser into your game, feel free to contact me on the [GameMaker Kitchen](https://discord.gg/8krYCqr) Discord server.

## Credits

- Created and maintained by [Gleb Tsereteli](https://github.com/GlebTsereteli).
- Initially created as a submission for [TabularElf](https://tabelf.link/)'s [Cookbook Jam #7](https://www.gamemakerkitchen.com/cookbooks/cookbook-7/).

### Demo Assets

- [Fantasy Knight](https://aamatniekss.itch.io/fantasy-knight-free-pixelart-animated-character) by [Nauris Amatnieks](https://aamatniekss.itch.io).
- [Adventurer 2D Top-Down](https://xzany.itch.io/top-down-adventurer-character) by [Mattz Art](https://xzany.itch.io).
- [8 Directional Fox Character](https://hormelz.itch.io/8-directional-fox-character) by [Hormelz](https://hormelz.itch.io).
- [Animated Top Down Survivor Player](https://opengameart.org/content/animated-top-down-survivor-player) by [rileygombart](https://opengameart.org/users/rileygombart).