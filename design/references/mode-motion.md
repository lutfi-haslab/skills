# Mode: Motion (OpenDesign Deterministic GSAP)

Use for product launches, kinetic typography, UI choreography, and exportable motion pieces (`motion.html`).

## OpenDesign Composition Contract
- Composition root `#root` **must** declare all required attributes:
  ```html
  <div id="root"
       data-composition-id="main"
       data-start="0"
       data-duration="8"
       data-width="1920"
       data-height="1080"
       data-fps="60">
  ```
  (Use `1080×1920` for 9:16 vertical motion.)
- Build **one real GSAP master timeline** (`gsap.timeline({ paused: false })`) and register it globally for deterministic scrubbing/capture:
  ```js
  window.__timelines = window.__timelines || {};
  window.__timelines.main = tl;
  ```
- **No CSS-only `@keyframes`** for primary motion—every visual change must be driven by the GSAP timeline (or a canvas render function invoked from the timeline's `onUpdate` using `tl.time()`).
- Provide a minimal, non-intrusive preview HUD (play/pause + scrub bar + timecode `00:00.00`) that hides automatically when `?capture=1` or in headless export mode.

## Choreography & Timing
- Plan explicit **beats** (e.g., `0.0s` Establish -> `1.2s` Reveal -> `3.5s` Transform -> `6.0s` Resolve) with intentional holds so the viewer can read every frame.
- Use crisp, futuristic curves: `power3.out`, `expo.out`, `expo.inOut`, or stepped mechanical transitions. Avoid cartoonish `bounce` or `elastic` easings.
- Animate only GPU-composited properties (`transform`, `opacity`, `clip-path`) for locked 60fps playback.
