---
name: roblox-audio
description: Create, license-check, upload and wire up music and sound effects for a Roblox game — theme music, adaptive layers, stingers, UI sounds, SFX variants — using AI generation tools with commercial rights, plus Roblox audio import and SoundGroup mixing. Use whenever the user wants music, sound effects, jingles, audio for videos, or asks to "make the music" for a game.
---

# Roblox audio

## 1. Brief first
For each cue write: purpose, length, loop/one-shot, BPM, key, mood, instruments, reference *feelings*
(never "sounds like <copyrighted song/artist>" — that's how you get IP-flagged on upload).
Keep the whole game in a shared key/BPM family so stingers resolve into the music.

## 2. Generate (commercial rights required)
| Need | Tool options | Rights note |
|---|---|---|
| Music | Suno Pro/Premier; Higgsfield `generate_audio` (if connected) | Suno paid plans grant commercial use incl. video games; free tier is non-commercial. Check each tool's current terms. |
| SFX | ElevenLabs Sound Effects (paid), or synthesize procedurally (sfxr-style / Python) | Paid = royalty-free commercial; procedural = you own it |
| Voice (videos) | ElevenLabs TTS (paid), Higgsfield speech | Label as AI on social platforms |
Generate 3–5 candidates per cue; pick by ear, then trim.

## 3. Prepare
- Trim silence, loop-point music on a bar line (crossfade 10–50 ms), normalize: music −16 LUFS,
  SFX peaks ≤ −1 dBFS. Export OGG or MP3.
- Create 2–3 variants per frequent SFX (grab, coin) so pitch jitter + variant = no fatigue.
- Log every file in `docs/audio-provenance.csv`: file, tool, plan, date, prompt, license URL.

## 4. Upload (ask the user first)
Uploads require the user's ID-verified Roblox account and acceptance of the Audio Upload License
Agreement. Sound effects uploads must not contain music or speech. Moderation can reject audio;
rejected uploads still count toward limits — upload the final cut, not drafts.

## 5. Wire up in Roblox
- SoundGroups: Music, SFX, UI, Ambience; one volume slider each in Settings.
- Adaptive music: lobby + chase layers playing in sync; crossfade the chase layer's Volume
  (0.4 s) when the player carries a stolen item; duck Music −6 dB under big stingers.
- SFX playback via FeelKit.play / FeelKit.ladder (game-feel-polish) for pitch jitter & ladders.
- 3D SFX parented to parts (grab, traps) with RollOffMaxDistance ~60; UI sounds 2D in SoundService.

## Done when
Every core action has a sound, music loops seamlessly, provenance log is complete, nothing clips.
