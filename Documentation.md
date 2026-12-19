# Dresser Documentation

Welcome to the Dresser documentation! If you're new here, start with the [README](README.md) for a quick intro and examples.

Here's what you'll find on this page:
- [Installation](#installation). Getting Dresser into your project and keeping it up to date.
- [Concepts](#concepts). Entities, states and directions, and how sprite names are parsed.
- [Setup](#setup). Teaching Dresser your naming convention.
- [Classes](#classes). Full API reference for `Dresser`, `Dresser4Dir` and `Dresser8Dir`.
- [Macros](#macros). Direction indices and configuration.
- [Examples](#examples). Real use cases for state machines, mirroring and angles.
- [Troubleshooting](#troubleshooting). Common errors and how to fix them.

# Installation

Dresser is distributed as a [prefab](https://manual.gamemaker.io/lts/en/IDE_Tools/Prefab_Library.htm), installed through GameMaker's [Package Manager](https://manual.gamemaker.io/lts/en/IDE_Tools/Package_Manager.htm). It supports GameMaker version [LTS 2026.1](https://releases.gamemaker.io/release-notes/2026/1) and above.

> [!TIP]
> New to prefabs? Check out [Libraries and the State of Prefabs](https://github.com/tabularelf/Libraries-and-the-state-of-prefabs) by [TabularElf](https://tabelf.link/) to learn more about them.

### 1. Add The GameMaker Kitchen Registry

Dresser is hosted on the [GameMaker Kitchen](https://www.gamemakerkitchen.com/) package registry. Add `https://gmpm.gamemakerkitchen.com/` as a Package Source in the Package Manager by following [this illustrated guide](https://github.com/tabularelf/Libraries-and-the-state-of-prefabs/blob/release/adding-gmk-registry.md).

### 2. Install Dresser

1. In the Package Manager, switch the Package Source to GameMaker Kitchen and find Dresser in the package list.
2. Pick the latest version and install it. Dresser now shows up in the [Prefab Library](https://manual.gamemaker.io/lts/en/IDE_Tools/Prefab_Library.htm).

### 3. Add Dresser To Your Project

Right-click Dresser in the Prefab Library and select **Add Collection Reference**. Do this for every project that uses Dresser.

Unlike `.yymps` local packages, prefabs are only referenced and not copied, so Dresser's scripts won't appear in your Asset Browser. Its public functions and macros are still available everywhere in your code though.

> [!NOTE]
> GameMaker's code editors and Feather [don't currently recognize](https://github.com/tabularelf/Libraries-and-the-state-of-prefabs#known-issues) functions and macros that come from prefabs, so there's no syntax highlighting or autocomplete for them. Your code will still compile and run though.

### 4. Disable Unused Asset Removal

Turn off **Automatically remove unused assets when compiling** in your **Game Options**.

With this option on, GameMaker removes every sprite that isn't directly mentioned in your project. Dresser finds sprites by building their names as strings, which doesn't count as a mention, so they'd get removed and reported as missing.

## Updating

1. Right-click Dresser in the Prefab Library and select **Show in Package Manager**, then install the new version.
2. Right-click it again and select **Upgrade Prefab Collection** to move your project to that version.
