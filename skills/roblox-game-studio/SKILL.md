---
name: roblox-game-studio
description: Entry point for ANY Roblox game work - load it first whenever the user is making, building, designing, polishing, testing, marketing or launching a Roblox game (Luau, Roblox Studio, Rojo, Blender assets, a Roblox project folder such as steal-a-peptide, or "make me a game" on Roblox). It maps each phase to the Roblox skill to use, and holds two workflows of its own - studying top devs in the genre into a checklist, and the Blender animation critic loop.
---

# Roblox game studio

## Skill map (use these, in this order, on every Roblox game)

| Phase | Skill | When |
|---|---|---|
| Idea, loops, economy, UI, monetization | `roblox-game-design` | Before building any system, and whenever a feature is proposed |
| What winners in the genre do | Workflow A below | At the start of a game and before big updates |
| Build | (code) + `graphify` if the project has a graph | - |
| Animations (Blender -> Studio) | Workflow B below | Any character/creature/tool animation |
| Any UI (HUD, shop, menus, popups) | `roblox-ui-builder` | Every time UI is created or changed |
| Game passes, dev products, shop items + icons | `roblox-monetization-setup` | When the shop needs real products |
| Game feel | `game-feel-polish` | After each core action works; for the most frequent actions first |
| Music and SFX | `roblox-audio` | When an action, area or video needs sound |
| Is it fun without rewards? | `kid-playtest-sim` | End of every gameplay build phase |
| Is it memorable / shareable? | `playground-recall-sim` | After any playable multiplayer build |
| Trailers, TikToks, Shorts, cinematics | `roblox-shorts-factory` (+ `claude-animation-studio` for motion graphics) | Marketing clips and the 30-second trailer |
| Discord, game page, thumbnails, launch | `roblox-community-launch` | Before soft launch and each update |

At the start of Roblox work, say in one line which phase this is and which skill(s) from the map you are using. At the end of a build phase, run the two sims (`kid-playtest-sim`, `playground-recall-sim`) unless the user says to skip them.

## A. Steal advice from top devs (research -> checklist)

1. **Name the genre** in one line, from the project's README/CLAUDE.md/graph so it matches the real game.
2. **List the 20 biggest Roblox games in that genre** (current or peak CCU) with developer and a source URL. Use Firecrawl search.
3. **Research the developers behind them**: interviews, DevForum posts, RDC talks, podcasts, X threads, postmortems. Use parallel research subagents when there are many. Capture each piece of advice as a quote or close paraphrase with its source URL.
4. **Cluster** into: core loop, first 60 seconds, retention, monetization, social, update cadence, thumbnails/icons/titles, performance.
5. **Checklist for THIS game**: each item = action, evidence (which devs), status (`done` / `partial` / `missing`) judged by reading the actual code or place files.
6. Save `docs/top-dev-checklist.md` (or a vault note) and rank `missing` items by impact; feed the top items into `roblox-game-design`.

Done when: every item has a cited source and a status judged against the real game.

## B. Animation critic loop (Blender -> critic -> Roblox Studio)

A separate critic reviews the animation frame by frame; the animator fixes keyframes until the critic approves. Blender can be driven through the project's `blender` MCP server (blender-mcp) when it is connected, or headless with `blender -b -P script.py`.

1. **Spec**: name (e.g. `sword_slash`), rig (R15/R6/custom), frames at 30 fps, loop or one-shot, key poses (anticipation -> action -> follow-through -> settle). Apply `game-feel-polish` timing rules.
2. **Build in Blender with Python** (`bpy`): rig, keyframes per key pose, F-curve interpolation. Save the `.blend` and the script so it is reproducible.
3. **Render review frames** to PNG plus a contact sheet (ffmpeg `tile`).
4. **Critic pass** by a different model or a fresh subagent (or Codex via the codex plugin), per frame number, against: stiff movement / no overlap; awkward or off-balance poses; bad timing (no anticipation, linear easing); unnatural transitions (snaps, pops, loop seam); interpenetration.
5. **Fix** the named keyframes and curves, re-render, repeat 3-5 until "all frames approved" or 3 passes with only cosmetic notes.
6. **Export FBX -> import into Roblox Studio** (Animation Editor / Import), publish the Animation asset, wire the asset ID into the animation script, test in Play mode.

Done when: the critic approves every frame and it plays in Studio on the real character with no Output errors.

## Common mistakes

- Building a system before checking it against `roblox-game-design`.
- Copying a top game's feature without checking it fits this game's core loop.
- Approving an animation from one still frame; loop animations whose last frame does not match the first.
- Skipping the playtest sims because the build "looks done".
- Leaving cinematic/dev-only scripts enabled in the published game.

## Quality checks

- [ ] Phase and skill(s) named at the start of the work.
- [ ] Checklist items cited and statused against the real code.
- [ ] Animations critic-approved and tested in Studio.
- [ ] Sims run at the end of each build phase.
- [ ] No secrets, cookies or API keys in scripts or docs.
