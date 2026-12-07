---
name: design
description: "Anti-slop, modern, futuristic, and minimalist visual design studio skill for UI/Product screens, OpenDesign-compatible 16-column Swiss Slides, deterministic GSAP Motion, and Three.js/R3F 3D scenes, with IDDS override for Indonesian gov/enterprise UI."
---

# Design Studio (Anti-Slop)

Design and build modern, futuristic, minimalist interfaces, decks, motion graphics, and 3D scenes with strict Swiss structural discipline and zero AI slop.

## 1. Select Mode & Load Its Reference
Pick one mode and read its reference file before writing code:

| Mode | Target File | Canvas / Grid | Reference |
|---|---|---|---|
| **UI / Product** | App component / `index.html` | 8pt grid, responsive | `references/mode-ui.md` |
| **Slides / Deck** | `slides.html` / `deck.html` | `1920×1080` fixed `px`, 16-col Swiss grid | `references/mode-slides.md` |
| **Motion** | `motion.html` | `1920×1080` (16:9) or `1080×1920` (9:16), `60fps` | `references/mode-motion.md` |
| **3D / Three.js** | `scene3d.html` / `scene.js` | Full-viewport responsive WebGL | `references/mode-3d.md` |

## 2. Core Aesthetic System (Modern, Futuristic, Simple)
- **Color Restraint (Monochrome + 1 Surgical Accent)**:
  - **Carbon Dark (Default)**: Canvas `#0A0B0D`, Surface `#121418`, Hairline `#232730`, Primary Text `#ECEEF2`, Muted Text `#7C8494`.
  - **Technical Light (Optional)**: Canvas `#F4F4F0`, Surface `#FFFFFF`, Hairline `#D8DAE0`, Primary Text `#0E0F12`, Muted Text `#5C6370`.
  - **Single Accent Rule**: Pick **exactly one** surgical accent per artifact (e.g., Signal Orange `#FF4D00`, Acid Lime `#D9FF00`, or Pure White `#FFFFFF`). Never mix multiple competing neon or gold accents.
  - **IDDS Override**: When building Indonesian government/enterprise UI (`inagov`, `inapas`, `inaku`, `bgn`, `bkn`, `lan`, `panrb`), defer to `idds` semantic/brand tokens instead of Studio colors.
- **Typography**:
  - **Display & UI Sans**: `Space Grotesk` or `Plus Jakarta Sans` (or `Inter` with tight display tracking `-0.03em`, line-height `0.95–1.08`).
  - **Technical Monospace**: `JetBrains Mono` or `IBM Plex Mono` for indices, labels, timestamps, coordinates, and `font-variant-numeric: tabular-nums`.
  - Max **3 font weights** across the entire artifact. Reserve serif (`Playfair Display` / `Instrument Serif`) only when the user explicitly requests editorial/luxury style.
- **Geometry & Surfaces**:
  - Crisp `0px` (Swiss/industrial) or `2px–4px` max micro-radius; `1px solid var(--border)` hairlines; generous negative space.

## 3. Explicit Anti-Slop Ban List
Never generate any of the following:
- **Color/FX slop**: Purple-blue radial blobs, Tailwind default `#3b82f6` + cyan `#00ffcc` cyberpunk clichés, gratuitous drop shadows, heavy glassmorphism blurs, or rainbow gradients.
- **UI slop**: Uniform bento-card grids with glowing borders, decorative sparkle (`✨`) icons, floating pill badges above every heading, or fake vanity KPI cards.
- **Slide slop**: Bullet-point walls (> 50 words per slide), repeated 3-column icon-title-paragraph layouts, or responsive reflow breakpoints inside `1920×1080` slides.
- **Motion slop**: CSS-only `@keyframes` detached from a seekable timeline, bouncy/elastic easings everywhere, or simultaneous unchoreographed fades.
- **3D slop**: Glowing neon wireframe torus knots, purple blobs, random floating particle clouds, or flat unlit `MeshBasicMaterial` neon spam.

## 4. Verification Gate
Before finishing, inspect or verify in a browser/headless check:
1. Zero console errors and zero broken local/CDN asset loads.
2. Zero text clipping or overflow at the target aspect ratio/viewport.
3. Mode contract verified (UI interactive states, Slide keyboard/scale + print layout, Motion `window.__timelines.main` scrubbing, or 3D resize/controls/disposal).
