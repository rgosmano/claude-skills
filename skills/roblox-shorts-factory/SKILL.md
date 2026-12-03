---
name: roblox-shorts-factory
description: Produce vertical short-form marketing videos (TikTok, YouTube Shorts, Reels) for a Roblox game end to end — viral hook writing, staging scenes in Roblox Studio via MCP, recording footage with OBS, cutting to 9:16, AI voiceover, burned-in captions, music beds, and a compliant posting plan across accounts. Use whenever the user wants game clips, trailers, devlogs, TikToks, Shorts, or marketing videos for a Roblox game.
---

# Roblox shorts factory

## 0. Policy guardrails (non-negotiable)
- Multiple accounts are OK only as distinct channels with distinct content. Never cross-like,
  cross-comment, repost the same clip across accounts, or automate engagement.
- Label AI voice / AI visuals with the platform's AI-content setting.
- Only true claims (player counts, "real kid reaction", etc.). No fake screenshots of stats.
- Claude prepares files + captions; **the user posts** (or approves each post). Don't automate logins.
- No links or handles inside the game footage; end card says the game name to search.

## 1. Script
Pick from `docs/MARKETING.md` or from playground-recall-sim "clip candidates". Write:
hook (≤1.5 s, on-screen text + first line) → escalation → payoff/reversal → loop-back final frame.
15–30 s. One idea per video. Write 3 hook variants; pick the one with the clearest stakes.

## 2. Stage the scene in Studio (via Roblox Studio MCP)
- Add a dev-only `CinematicService` (ServerScriptService, disabled in production) that:
  spawns NPC rigs as actors (Humanoid:MoveTo for chases), seeds deterministic spawns (force a
  Mythic on cue), triggers events (Golden Ribosome, fold), and logs timestamps to output.
- Client camera: `CameraType = Scriptable`, tween CFrame along authored paths (low chase cam,
  over-the-shoulder, top-down reveal). Hide HUD except the elements the video needs.
- Use `execute_luau` to trigger beats, `start_stop_play` to run, `console_output` for timestamps,
  `screen_capture` to check framing before recording.

## 3. Record
OBS Studio with obs-websocket; Claude drives it with `obsws-python`
(`start_record` → run the MCP scene → `stop_record`). Capture the Studio play viewport at 1080p+
60 fps (window capture + crop filter to hide Studio chrome), or record from a private test server
in the Roblox Player for cleaner frames. Ask the user before installing OBS or changing its settings.

## 4. Voice, captions, music
- Voice: write lines ≤ 12 words each; generate TTS (roblox-audio skill tools); keep energy high.
- Captions: transcribe the voice (faster-whisper) → SRT, big bold words, max 3 words per line,
  safe zone above the bottom 20% (platform UI covers it).
- Music: bed from roblox-audio, ducked under voice.

## 5. Assemble
`python scripts/make_short.py --clip raw.mp4 --voice vo.mp3 --music bed.mp3 --out short.mp4`
(crops to 1080×1920, burns captions, sidechain-ducks music under voice). Check: hook readable on
frame 1 at phone size, no dead air > 0.5 s, loud-but-not-clipping, last frame loops into first.

## 6. Deliver
Write `marketing/out/<n>_<slug>/` with the mp4, caption text, 3–5 hashtags, AI-label reminder,
target account. Track results (views, avg watch %, profile taps) in `marketing/results.csv`;
double down on formats with the best average watch % — not raw views.
