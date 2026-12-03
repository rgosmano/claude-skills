---
name: roblox-game-design
description: Design and critique Roblox game systems — core loops, progression, retention, UI, economy and monetization — against Roblox's 2026 discovery signals and policies. Use this whenever the user is designing, revising, or asking "is this a good idea" about any Roblox game feature, loop, shop, game pass, rebirth, onboarding, HUD, or retention mechanic, even if they don't say "design".
---

# Roblox game design

## Workflow
1. State the feature's job in one line: which loop (30 s / 5 min / session / multi-day) does it serve?
2. Check it against the **discovery signals** (references/discovery-and-retention.md). Which signal
   does it move? If none, ask why it exists.
3. Check **policy** (references/policy-checklist.md) before writing code.
4. Specify it as: trigger → player action → feedback → reward → what makes them do it again.
5. After building, hand off to `kid-playtest-sim` (fun without rewards) and `game-feel-polish`.
   UI implementation goes through `roblox-ui-builder`; creating passes/products through `roblox-monetization-setup`.

## Principles that held up across sources
- **Fun first, rewards second.** If the action isn't fun with numbers removed, rewards only delay
  the bounce. (Test with kid-playtest-sim.)
- **First 20 seconds.** New player must do the core verb within 20 s of spawning. No tutorial walls;
  teach by placing the first opportunity in front of them with an arrow.
- **Other people are the content.** Stealing, chasing, co-op, showing off. Design moments that need
  two players. Private servers + friend joins feed "intentional co-play days".
- **Low punishment, fast recovery.** Losing should take seconds to recover from, never progress
  wipes the player didn't choose. Young players quit on frustration, not difficulty.
- **Readable at a glance.** Rarity by color + glow + size. Icons over text. 8-year-olds skim.
- **Give them something to say at school.** Deterministic secrets (recipes), surprising reversals,
  named moments. See playground-recall-sim.
- **One more reason to come back tomorrow** that isn't a guilt mechanic: something changed overnight,
  a recipe rumor, a friend's Lab to raid.
- **Depth beats breadth.** The genre leader's criticized weakness was shallow long-term depth.
  Add one deep system (e.g. combination/folding) before five shallow ones.

## UI rules
- Mobile first: thumb zones (bottom-right primary action), touch targets ≥ 44 px, safe areas.
- ≤ 3 always-visible HUD elements. Everything else opens from them.
- Every button: hover/press/release states + click sound + 1 frame scale squash.
- Numbers roll, never jump. Big gains get a pop.
- Never put purchasable offers between the player and the core verb.

## Monetization rules (also see policy-checklist)
- Sell expression (cosmetics), convenience, and private servers. Avoid selling dominance in PvP.
- Paid random items → odds disclosed for every outcome + honor ArePaidRandomItemsRestricted;
  prefer not to ship them at all for a young audience.
- No countdown pressure, no "last chance" on kids, no confirm-shaming copy.
- Roblox's August 2026 update rewards retention AND monetization together — ethical spend from
  retained players beats aggressive spend from churning ones.

## Output format
For a design review, return: verdict (ship / revise / cut), the signal it moves, risks (policy,
exploit, frustration), and the one change that would most improve it.
