---
layout: home

hero:
  name: Dresser
  text: Sprite logistics for GameMaker
  tagline: Automatically parses sprites by naming convention and serves up the right one by <span class="accent">state</span> and <span class="accent">direction</span>.
  actions:
    - theme: brand
      text: What is Dresser?
      link: /home/whatIsIt
    - theme: alt
      text: Get Started
      link: /home/gettingStarted

features:
  - title: Automatic Parsing
    details: Sprites are found by your own naming convention, like sprPlayerRun or spr_player_run, configured with a setup format callback.
  - title: States & Directions
    details: One sprite per state for platformers and overhead games, or one for each state + direction pair for 4-directional and 8-directional games.
  - title: State Machine Agnostic
    details: States are plain string names, so Dresser works with SnowState, your own state machine, or no state machine at all.
  - title: Sprite Fallbacks
    details: Missing sprites don't crash your game. They're replaced with a fallback sprite, built-in or your own, and listed in the Output window.
  - title: Fast Lookups
    details: Everything is resolved at build time, so getting a sprite is a direct lookup with no string building or memory allocation at runtime.
  - title: Cached Per Entity
    details: Sprites are parsed once per entity and shared between instances, so it's safe to build a Dresser in every instance's Create event.
---

<hr style="border: none; border-top: 2px solid #888; margin: 3em 0;" />

<div class="demo-table">
  <table>
    <thead>
      <tr>
        <th>Platformer</th>
        <th>4-Directional</th>
        <th>8-Directional</th>
        <th>Overhead</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td><ZoomImage src="/demos/Demo01Plat.png" alt="Platformer demo" /></td>
        <td><ZoomImage src="/demos/Demo02TD4.png" alt="4-Directional demo" /></td>
        <td><ZoomImage src="/demos/Demo03TD8.png" alt="8-Directional demo" /></td>
        <td><ZoomImage src="/demos/Demo04Overhead.png" alt="Overhead demo" /></td>
      </tr>
    </tbody>
  </table>
</div>

<!--
<hr style="border: none; border-top: 2px solid #888; margin:4em 0 1em;" />

<h2 style="text-align:center; border-top: none; padding-top: 0; margin-top: 0;">Dresser Team</h2>

<script setup>
import { VPTeamMembers } from 'vitepress/theme'

const team = [
  {
    avatar: 'https://avatars.githubusercontent.com/u/50461722?v=4',
    name: 'Gleb Tsereteli',
    title: 'Developer',
    links: [
      { icon: 'github', link: 'https://github.com/GlebTsereteli' },
      { icon: 'twitter', link: 'https://x.com/GlebTsereteli' },
      { icon: 'bluesky', link: 'https://bsky.app/profile/glebtsereteli.bsky.social' },
    ]
  },
]
</script>

<VPTeamMembers :members="team" />
-->
