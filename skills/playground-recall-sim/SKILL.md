---
name: playground-recall-sim
description: Simulate two best friends playing a Roblox game together, then talking about it at school the next day, to find which moments are memorable and which are forgotten; then upgrade the forgettable moments until they're worth retelling. Use after any playable multiplayer build, when planning content updates, or when the user asks what makes a game spread by word of mouth.
---

# Playground recall simulation

Word of mouth among kids is the original viral loop, and Roblox's discovery algorithm rewards
friends coming back together (intentional co-play days). This sim finds what's retellable.

## Step 1 — Play session
Two personas, e.g. Sam (8, competitive, loves showing off) and Leo (9, explorer, loves secrets),
on a private server for 40 minutes. If the Roblox Studio MCP is connected, run a 2-player local
server test and drive both with scripted/simulated input; capture screenshots and events
(steals, chases, folds, rare spawns, traps triggered). Otherwise simulate from the design doc and
say so. Log every moment with a timestamp.

## Step 2 — Next day at school
Write the lunch-table conversation (~300 words, kid voice). They bring up only what stuck.
Rules that make the sim honest:
- Kids retell **stories**, not systems: "I did X and then Y happened."
- They mention moments involving **each other** far more than solo ones.
- Surprises and reversals are remembered; routine actions are not.
- They name things — creatures, places, tricks. Unnamed things vanish.

## Step 3 — Sort
- **Remembered:** moments they retold. Note why (person, reversal, nameable result).
- **Forgotten:** every logged moment that never came up. Note how often it happens in play.

## Step 4 — Upgrade forgettable moments
For each forgotten moment, apply the **talkability rule** — make all three true:
(a) another person is in it or sees it, (b) there's a surprise or reversal, (c) the result is
visible and nameable. Prefer high-frequency moments first (a forgettable thing done 100× a session
is the biggest opportunity). Write the upgrade as a concrete mechanic and implement it.

## Step 5 — Re-run
Re-run steps 1–3 with fresh personas. Done when every high-frequency moment shows up in at least
one retelling. Save to `docs/sims/<phase>-recall.md`.

Also output 3 "clip candidates": the most retold moments, which feed roblox-shorts-factory.
