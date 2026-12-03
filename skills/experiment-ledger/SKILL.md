---
name: experiment-ledger
description: Use when iterating on anything scored by a noisy metric, such as contest or leaderboard submissions, bot tuning, backtests, model or prompt evals, or a hackathon score, especially with limited submission slots; triggers include "keep submitting", "maximize the score", "get it higher", "it got 3.88, improve it", "which version is best".
---

# Experiment ledger

## Overview

One score from one run is a sample, not the truth. Measure the noise first, change one thing per run, and judge configs by their **mean over replicates**, never by their single best score. Every run goes in `EXPERIMENTS.md` in the project root before the next run starts.

## The ledger: exact layout

```markdown
# Experiments: <project>
Metric: <name>, higher|lower is better. Budget: <e.g. 6 submits / rolling hour; failed runs use a slot>. Deadline: <date time TZ>.
Approval: <the user's standing OK, quoted, e.g. "keep submitting" (2026-11-22)>, or "ask before each submit".

## Noise   <!-- REQUIRED before trusting any difference -->
Baseline <commit> runs: <s1>, <s2>, <s3> → mean <m>, spread (max-min) <r>.
Noise threshold = spread of identical runs = <r>. Differences smaller than this are noise.

## Configs (one row per distinct config)
| Config | Parent | Change vs parent (one variable) | Runs | Mean | n | Verdict |
|---|---|---|---|---|---|---|
| base | — | — | 5.67, 5.66 | 5.665 | 2 | baseline |
| L150 | base | laser range 150 | 5.83, 5.66 | 5.745 | 2 | noise (Δ 0.08 < 0.17) |
| L150+strafe | L150 | strafe every 3-5 s | 5.64 | 5.64 | 1 | needs replicate |

## Run log (newest first)
| Time | Commit | Config | Hypothesis | Score | Slots used this hour |
|---|---|---|---|---|---|

## Queue
1. <next config> — hypothesis: <why it should help> — tests: <one variable>

## Current pick
<config> — mean <m> over n=<n>. Why: <beats baseline by more than noise, replicated>.
```

## Rules

- **Noise first.** Before judging any change, run the baseline at least twice (three if slots allow). No Noise section → the next run is a baseline replicate. Measure noise with free local runs (local matches, backtest seeds) when they exist, and save paid slots for candidates.
- **Deterministic check.** If two identical runs give exactly the same score, the metric is deterministic: noise = 0, skip replicates, and compare single runs directly. Write that in the Noise section.
- **Joining mid-way** with only single runs logged: mark every verdict "unreplicated", call the top one "provisional", and make the next runs replicates of the baseline and of the provisional best.
- **Failed submits** go in the Run log with score `FAILED (<reason>)`; they count against the slot budget.
- **One variable per run.** Combine changes only after each one alone beat the baseline.
- **Adopt** a change only when its mean beats the baseline mean by more than the noise threshold **and** n ≥ 2. A single high score earns a replicate, not adoption.
- **Pick the final entry by mean**, not by max. When two configs are within noise, prefer the simpler one or the one with better logic for the real (final) evaluation, and say so.
- **Smoke-test locally** (build, lint, a local match or sample run) before spending a slot. A crash wastes a slot.
- **When knob tweaks are all within noise** and the target is further than the noise, stop tuning: read logs or replays to find where it loses, and queue one structural change.
- **Budget:** log slots used per rolling hour; keep one slot in reserve before the deadline for a known-good final.

## Approval

Each submit spends a limited slot and is visible on a leaderboard. Submit only under an approval line in the ledger: the user's standing OK quoted from this session, or a yes per submit. Choosing the **final entry** is always the user's call; propose it with the numbers.

If the project uses `HANDOFF.md` (handoff-loop), link `EXPERIMENTS.md` from its Rules and put the current pick in "Resume here".

## Common mistakes

| Mistake | Fix |
|---|---|
| Crowning the single highest score (5.85, n=1) | Replicate it; judge by mean |
| Changing two things in one submit | One variable per run, or the result can't be attributed |
| Resubmitting the same tweak hoping for luck | Only replicate on purpose, and log it as a replicate |
| Ledger kept in chat or memory | `EXPERIMENTS.md`, updated before the next run |
| Burning all slots at once | Keep a reserve; smoke-test before each submit |
