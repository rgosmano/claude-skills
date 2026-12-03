# Discovery & retention reference (verify against create.roblox.com/docs/discovery — it changes)

## Recommended-For-You signals (create.roblox.com/docs/discovery, checked 2026-11-23)
Most important: play-through rate (plays after seeing the tile), first-play bounce rate
(leaving after a short first session; watch <60 s and 61–180 s), play days per user
(D1, D2–D7, D8–D28 windows), playtime per user (**capped at 60 min per user, per game, per day**,
so AFK farming past an hour adds nothing).
Important: intentional co-play days per user (join, invite, private server), qualified play
sessions per user (accidental clicks and instant bounces filtered out), spend days per user,
Robux spent per user (non-spenders count in the average).

Rules that change strategy:
- **Only players who joined organically from Recommended For You on Home count.** Ads, search,
  curation, friends, TikTok and other sources do not count in ranking; they only speed up testing.
- **Averages per user, not totals**: a small game players love can outrank a big one.
- **A custom thumbnail is required**; a game with only the default thumbnail gets no Home
  recommendation impressions.
- Money is not in the most-important group: build for retention and the spend follows.

## Benchmarks (GameAnalytics 2026 Roblox report)
Median D1 10.3%, D7 1.6%, D30 0.5%. p99 D1 ≈ 22%, D7 ≈ 9%. Longer session tiers retain better.

## Levers per signal
| Signal | Levers |
|---|---|
| Play-through rate | Icon/thumbnail with one character + one action; name that is searchable; A/B test thumbnails |
| First-play bounce | Core verb in < 20 s; no loading walls; audio + motion in first frame |
| Play days | Overnight changes, daily-but-not-guilt rewards, rumors, friends' progress |
| Co-play days | Private servers, join-friend button, duo-only content, shared goals |
| Spend days | Small, fair, repeatable cosmetic purchases; not one huge P2W pass |

## Analytics events to log
first_core_action_seconds, session_end_reason, core_loop_completions, social_interactions,
purchases_viewed vs purchased, tutorial step drop-off.
