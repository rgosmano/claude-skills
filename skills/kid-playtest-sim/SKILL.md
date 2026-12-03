---
name: kid-playtest-sim
description: Simulate a young child (default 8 years old) playing a Roblox game with all coins, XP, badges, counters and rewards removed, to find out whether the actual gameplay is fun on its own, then propose and implement core-mechanic fixes. Use at the end of every gameplay build phase, whenever someone asks "is this fun?", or before adding any new reward system.
---

# Kid playtest simulation (rewards stripped)

Rewards hide boring mechanics. This skill strips them and asks whether the verbs themselves are fun.

## Step 1 — Ground the sim in the real build (not just the design doc)
If the Roblox Studio MCP is connected:
1. Start a playtest (`start_stop_play`). Use input simulation / the playtest subagent to walk the
   first 10 minutes as a new player.
2. Every ~15 s, `screen_capture` and read `console_output`. Note what's on screen and moving.
3. Disable reward feedback for the sim: set a `SimNoRewards` attribute on the workspace that the HUD,
   currency popups, badge awards and rarity labels check, so the sim sees the bare game.
If MCP isn't connected, run the sim on the design doc and say so clearly in the report.

## Step 2 — The persona
"Mia, 8. Plays on a tablet. Reads slowly and skips text. Bored after ~20 s of nothing happening.
Loves: silly physics, cute characters reacting to her, chasing and being chased, surprises, making
things change. Hates: waiting, menus, losing things she worked for, not knowing what to do."

## Step 3 — Narrate and rate
Narrate in Mia's voice, moment by moment, for 10 in-game minutes. Rate each moment:
FUN / NEUTRAL / BORED / CONFUSED / FRUSTRATED. Be honest — kids are harsh. A moment that's only fun
because a number went up is NEUTRAL at best.

## Step 4 — Report
Table: moment | rating | why (in kid terms) | fix (mechanic change, not a reward).
Then: top 3 fixes ranked by (how often the moment happens) × (how bad it is).
Fix types that work: make the world react to the player, add physical comedy, add another player
into the moment, add a visible transformation, shorten waits to zero, replace menus with physical
in-world actions.
Fixes that DON'T count: adding currency, badges, daily rewards, or popups.

## Step 5 — Implement and re-run
Implement the top fixes, re-run steps 1–4, and save both reports to `docs/sims/<phase>-kid.md`.
Done when no high-frequency moment is BORED/CONFUSED and the core verb is FUN without rewards.
