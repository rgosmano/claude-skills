---
name: claude-animation-studio
description: Making animations, motion graphics and animated explainers with code. Use when the user asks for an animated video, explainer, intro, motion graphic, animated card or background, a "cool animation style", or wants to pick a tool (Remotion, Motion Canvas, Manim, Blender, Matter.js, Lottie, Rive, GSAP, canvas/WebGL) or a visual style (Web 1.0, topographic, psychedelic, watercolour, teletext, origami, thermal, Memphis, flow field, neumorphism, word art, collage, datamosh, spirograph, aurora, op art, light painting, 1-bit dither, skeuomorphic, retro desktop). For UI micro-interactions and transition timing use better-motion instead; for Blender 3D story videos use what-if-3d-video.
---

# Claude animation studio

Two decisions, then a build-and-review loop: **pick the tool for the job, pick the style, build, then watch your own output frame by frame.**

## 1. Pick the tool

| Job | Tool | Why |
|---|---|---|
| Video built from React components, data-driven clips, captions, social videos | **Remotion** (install its agent skills first: `npx skills add remotion-dev/skills`) | Renders MP4 from React; frame-exact; Claude knows how to structure a video before starting |
| Animated explainers, code walkthroughs, diagrams that build up | **Motion Canvas** | Timeline in TypeScript generators; great for "explain X with animation" |
| Math in motion: equations, graphs, geometric proofs | **Manim** (Community edition, Python) | LaTeX + transforms between equations |
| Characters, rigs, 3D scenes, physics sims, cinematic renders | **Blender** via `bpy` scripts, run headless | Rigging, keyframes, Cycles/Eevee renders |
| 2D physics: falling, colliding, stacking objects | **Matter.js** (web) | Real-time rigid bodies in a canvas |
| Lightweight web/UI animation | CSS keyframes, **GSAP**, Motion (Framer Motion), anime.js | Ships in a page, no render step |
| Designer-made vector animation in apps | **Lottie** (lottie-web) or **Rive** runtime | Small files, state machines (Rive) |
| Shape morphing | **Flubber** + any renderer | Interpolates between SVG paths |
| Generative art: flow fields, particles, spirographs | Canvas 2D / p5.js / WebGL (three.js, shaders) | Per-pixel or per-particle control |

Before writing code against any of these, fetch current docs with Context7 (versions change).

## 2. Pick the style

Twenty proven looks, each with the technique that makes it read correctly. Combine one style with one tool.

1. **Web 1.0** - starfield tile background, Times/Comic Sans, under-construction stripes, blinking `NEW!`, hit counter, marquee.
2. **Topographic** - contour lines from a noise field (marching squares), dashed trail line, map pin.
3. **Psychedelic** - concentric wavy bands in saturated rainbow, groovy 70s type, slow hue-rotate + warp.
4. **Watercolour** - soft blotches with SVG `feTurbulence` + `feDisplacementMap`, paper texture, bleeding edges.
5. **Teletext** - black screen, 8 teletext colours, blocky mosaic graphics, monospace header row with page number and clock.
6. **Origami** - flat polygons folding along creases (CSS 3D or SVG), soft shadow, "fold n/12" counter.
7. **Thermal camera** - iron/inferno colour ramp mapped from a heat field, blur, temperature scale bar and spot reading.
8. **Memphis** - 80s squiggles, dots, zigzags, primary + pastel shapes, thick black outlines.
9. **Flow field** - thousands of particles following a Perlin noise vector field, additive blending, neon on black.
10. **Neumorphism** - same-colour background, paired light/dark soft shadows, pressed/raised states.
11. **Word art** - 1997 rainbow-gradient extruded 3D text, arched or wavy, sparkles.
12. **Collage** - torn paper, newspaper scraps, ransom-note letters, tape strips, slight rotations.
13. **Datamosh / synthwave** - glitch slices, RGB split, pixel smear over a retro grid sunset.
14. **Spirograph** - hypotrochoid curves drawn progressively, thin coloured lines on paper.
15. **Aurora** - layered translucent gradient ribbons drifting over a dark sky and mountain silhouette.
16. **Op art** - high-contrast black/white stripes warped by a sine bulge; motion creates illusion.
17. **Light painting** - neon strokes with glow (shadowBlur / bloom), long-exposure trails fading slowly.
18. **1-bit dither** - Bayer or Floyd-Steinberg dithering of a shaded 3D scene, classic Mac window chrome.
19. **Skeuomorphic** - real-object controls: brushed metal, VU meter needle, knobs, leather stitching.
20. **Retro desktop** - Windows 95/Mac OS 9 windows, teal desktop, error dialogs, a paint window drawing itself.

## 3. Build and review loop

1. Write a one-paragraph brief: what it explains or shows, length, aspect ratio (9:16 for TikTok/Shorts, 16:9 for YouTube, 1:1 cards), style, tool.
2. Build the smallest version that renders end to end (tracer bullet), then add detail.
3. **Review your own output as frames**: render, extract frames with ffmpeg (`-vf fps=4`), make a contact sheet, and look at it. For a page, screenshot it in the browser pane. Fix timing, easing, legibility, and clipping you see.
4. Repeat 3 until a pass finds nothing.
5. Export: MP4 (H.264, yuv420p) for video; a self-contained HTML for web pieces.

Done when: you have looked at the rendered frames of the final version and they match the brief.

## Best practices

- Ease everything (ease-in-out, springs); linear motion reads as robotic.
- One focal motion at a time; stagger secondary elements 40-80 ms.
- Respect `prefers-reduced-motion` on the web.
- Keep text on screen long enough to read twice.
- Seed random generators so renders are reproducible.

## Common mistakes

- Choosing a heavy tool (Blender) for something CSS can do, or CSS for physics.
- Never watching the actual render, only reading the code.
- Mixing several styles in one piece.
- Frame-rate dependent animation (use time deltas, not per-frame increments).

## Quality checks

- [ ] Tool matches the job per the table.
- [ ] Style is consistent with its defining techniques.
- [ ] Final frames reviewed visually.
- [ ] Exported in the requested aspect ratio and format.
