---
name: what-if-3d-video
description: Making short-form "what if" 3D explainer videos (TikTok/Reels/Shorts) by writing Blender Python that builds and renders the scene, not by AI video generation. Use when the user asks for a viral 3D video, a "what if X disappeared/happened" video, a 3D explainer or simulation clip, a Blender-rendered short, or wants to make faceless science/hypothetical content.
---

# What-if 3D video

Seven-prompt pipeline from a channel with ~35M views: **one-line premise -> sourced facts -> code that builds the world -> self-review of frames -> local render.** Everything is generated as Blender `bpy` code, so it is free beyond the Claude plan and fully editable.

## Steps

1. **Premise (one line).** the user gives a "what if" line, e.g. "What if all rubber disappeared for 5 seconds?". Check it is fresh: search TikTok/YouTube for the premise and report whether someone already posted it and how it performed.
2. **Sources.** Research the real-world consequences and find a source for every fact used on screen (numbers, mechanisms). Write `facts.md`: claim -> source URL. Drop any claim without a source. Facts must be physically plausible; mark speculation as speculation in the script.
3. **Script and shot list.** 45-75 seconds, 9:16. Hook in the first 2 seconds (the premise as on-screen text). Beat sheet: setup (normal world) -> trigger -> 3-5 escalating consequences -> payoff/reset. Each shot: duration, camera move, what moves, on-screen caption, voice-over line.
4. **Build the world in code.** One Python script per scene run with `blender -b -P scene.py`:
   - procedural geometry (city blocks, roads, cars, people as simple low-poly primitives with instancing; e.g. a Times Square with hundreds of cars via geometry nodes or loops),
   - materials and lighting (HDRI or sun + area lights), Eevee for speed,
   - animation via keyframes, drivers, or rigid-body physics for the "event",
   - camera rig with keyframed moves per shot,
   - seeded randomness so re-runs match.
   the user never has to touch the code; keep it in a project folder so edits are prompt-driven.
5. **Self-review frames.** Render a low-res preview (25-50% resolution, every 5th frame), extract a contact sheet with ffmpeg, look at it, and fix what is weak: empty compositions, clipping, unreadable captions, physics glitches, scale errors, boring camera. Repeat until a pass finds nothing.
6. **Final render on the laptop.** 1080x1920, 30 fps, Eevee; expect thousands of frames (e.g. ~3,300 frames in ~18 min on a 16 GB laptop). Render to PNG sequence so a crash can resume.
7. **Assemble.** ffmpeg: frames -> H.264 MP4, add voice-over (local TTS or the user's voice), music, burned-in captions (large, center-safe, 2-4 words at a time). Export and hand the user the file; posting is his step.

Done when: an MP4 exists at 1080x1920, every on-screen fact appears in `facts.md` with a source, and the final contact sheet was reviewed.

## Best practices

- Low-poly stylized looks render fast and read well on phones; realism is not the goal.
- Big, simple motion: viewers watch on small screens with sound off.
- Keep a reusable asset library script (cars, buildings, people) across videos.
- Version scripts per video so a viral format can be remixed quickly.

## Common mistakes

- Using AI video generators: physically wrong, uneditable, and generic.
- Unsourced or exaggerated "facts" that comment sections tear apart.
- Rendering full-res before reviewing a preview.
- Captions in the bottom 20% where TikTok UI covers them.

## Quality checks

- [ ] Premise checked for prior posts.
- [ ] Every fact sourced in `facts.md`.
- [ ] Preview frames reviewed and fixed at least once.
- [ ] Final MP4 is 9:16, under 90 s, captions readable on a phone.
- [ ] Nothing posted on the user's accounts by Claude.
