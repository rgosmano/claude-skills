---
name: game-feel-polish
description: Make player actions in a Roblox game feel satisfying using Nintendo-style animation timing, sound design, and visual feedback (anticipation, squash and stretch, hitstop, follow-through, pitch-laddered SFX, particles, camera pulses). Use whenever an action feels flat, floaty, or unsatisfying, when polishing the most frequent player actions, or when the user mentions juice, game feel, impact, or "make it feel good".
---

# Game feel polish (Nintendo-style)

## What Nintendo does that we copy
- **Timing is the craft.** Sakurai tunes hitstop per move and audits dozens of visual/SFX details per
  character. Small numbers (40–100 ms) matter more than big effects.
- **Sound you can feel** (Miyamoto via Kondo). SFX are mostly *attack* — instantly readable. Rising
  pitch for upward motion. SFX are composed to sit with the music (same key), not fight it.
- **Everything on one frame.** Sound, flash, particles and camera move together. Desync of even a few
  frames reads as "wrong".
- **Reward repetition.** The 10,000th coin must still feel good → variation (pitch ±1 semitone,
  2–3 sample variants) and ladders (each coin in a burst a step higher).
- **Never take control away.** Freeze the *object* for hitstop, not the player's movement.

## Procedure for one action
1. Measure frequency: how many times per session? Top 3 actions get the full treatment.
2. Fill in the **feel sheet**:
   | Stage | Duration | Visual | Sound | Camera |
   |---|---|---|---|---|
   | Anticipation | 50–100 ms | squash 0.8, eyes widen, glow | inhale/charge (optional) | — |
   | Action | 120–250 ms | stretch 1.15–1.25 along motion, arc path, ease-out-back | main SFX, attack-heavy | FOV +1–3° |
   | Impact | 30–100 ms hitstop on object | white flash 1–3 frames, particles burst | impact layer | micro-shake ≤ 0.2 studs (skip on mobile if noisy) |
   | Follow-through | 150–300 ms | spring settle, 1–2 overshoots | tail/sparkle | FOV return |
   | Result | — | number pop 140%→100%, roll-up | confirm chord in music key | — |
3. Implement with `references/FeelKit.luau` (client-side only; server decides outcomes).
4. Record before/after (OBS or screen_capture sequence) and compare side-by-side.
5. **Reduce.** Remove any effect you can't notice missing. Too much juice is noise, and screen shake
   on phones causes motion discomfort — keep it tiny or off.

## Tuning numbers
- Input → first visible response ≤ 100 ms (target one frame).
- Hitstop: light 30–50 ms, medium 60–80 ms, big/rare 100–150 ms.
- Pitch variation: ±1 semitone random; ladders step +1–2 semitones per item, reset after 400 ms gap.
- Particle bursts: 4–12 particles, lifetime 0.3–0.6 s. More rarity = more color, not more count.
- Rarity scaling: same structure for all tiers, bigger numbers for rarer (longer hitstop, brighter
  timbre, extra layer). Players learn rarity by *feel*.

## Accessibility & kids
Gentle failure sounds (an "aww", never a buzzer). Flashes ≤ 3 per second. Respect a Reduce Motion
setting that disables shake and FOV pulses.
