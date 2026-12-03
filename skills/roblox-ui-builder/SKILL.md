---
name: roblox-ui-builder
description: Building good-looking, device-proof UI for a Roblox game (ScreenGui, Frames, buttons, shops, HUD, menus, popups, inventory, icons). Use whenever Claude creates or edits any Roblox UI, when the user says the UI looks bad, generic or "AI-made", or asks to make a shop, menu, HUD or popup. Pair with roblox-game-design for what the UI should contain and game-feel-polish for how buttons feel.
---

# Roblox UI builder

Claude makes mediocre Roblox UI from a blank prompt. It makes good UI when it **copies the visual language of a proven game** and follows Roblox's layout rules. The leading word is **reference**: no UI is built without one.

## Steps

1. **Collect references.** Pick 1-3 currently popular Roblox games in the same genre (Charts page, or Workflow A in `roblox-game-studio`). Get screenshots of their shop, HUD, popups and buttons: the user takes them in the Roblox player, or use screenshots he already has. Best of all is a UI the user built himself in Studio, which Claude can read as real instances. Save the references in the project (`docs/ui-refs/`).
2. **Write a UI style sheet** from the references before building: palette (hex), corner radius, stroke thickness and colour (`UIStroke`), textures (e.g. the stud texture popular games use), font family and weights, icon style, button shape and states, shadow or gradient use. Save it as `docs/ui-style.md`; every later UI follows it.
3. **Build with Scale, never Offset.** Every `Position` and `Size` uses the Scale component (`UDim2.fromScale`); Offset stays 0. Add `UIAspectRatioConstraint` to anything that must keep its shape (icons, square buttons, cards), and use `UIListLayout` / `UIGridLayout` / `UIPadding` for groups. Set `AnchorPoint` deliberately (0.5, 0.5 for centred elements). Use `TextScaled` with a `UITextSizeConstraint` (max size) so text fits on phones.
4. **Respect device safe areas.** `ScreenGui.ScreenInsets = DeviceSafeInsets`; primary actions in the bottom-right thumb zone on mobile; touch targets large enough for a thumb.
5. **Wire states and feel.** Hover, press and disabled states, a click sound, and a short squash tween (`game-feel-polish`). Popups open with a quick scale/fade tween, never a pop-in.
6. **Test on devices.** In Studio, open Device Emulation and check at least: a phone (small, e.g. iPhone SE/7), a large phone, a tablet (iPad), and a 1080p desktop, in both orientations if the game allows. Nothing may overlap, clip, or leave the screen. With the Roblox Studio MCP, use `screen_capture` per device to check.
7. **Correct and record.** Fix what the screenshots show. When the user corrects a UI choice, add it to `docs/ui-style.md` so the next UI starts from it.

Done when: every element uses Scale (no non-zero Offset in Position or Size), the UI matches `docs/ui-style.md`, and screenshots on phone, tablet and desktop show no overlap or clipping.

## Common mistakes

- Building UI with no reference, which gives flat, generic boxes.
- Offset sizes and positions, which look right on the user's monitor and break on phones.
- Text that is unreadable at phone size, or overflows its button.
- More than 3 always-visible HUD elements (see `roblox-game-design` UI rules).
- Copying another game's art assets 1:1: copy the style language, make original assets.

## Quality checks

- [ ] References saved and `docs/ui-style.md` written before building.
- [ ] Zero non-zero Offset values in UI Position/Size (search the place or scripts).
- [ ] Checked in Device Emulation on phone, tablet and desktop.
- [ ] Buttons have states, sound and squash.
