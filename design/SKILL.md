---
name: design
description: "Generic visual and interactive design studio skill for UI/Product screens, Swiss 16-column Slides/PPTX, deterministic HTML/GSAP motion, and 3D scenes, with optional IDDS token alignment."
---

# Design Studio

Unified visual, presentation, and motion design skill for clean, high-contrast, zero-slop output.

## 1. Pick the Output Mode
| Mode | Target File | Canvas / Grid | Core Stack |
|---|---|---|---|
| **UI / Product Screen** | App component / HTML | 8pt spacing grid | CSS / Tailwind / IDDS tokens (if applicable) |
| **Slides / Deck** | `slides.html` / `deck.html` | `1920×1080` (16:9), 16-col grid | Single-file HTML/CSS, `PptxGenJS` / `Slidev` |
| **Motion** | `motion.html` | `1920×1080` (16:9) or `1080×1920` (9:16) | Deterministic HTML5 + GSAP (`60fps` seekable) |
| **3D / Interactive** | `scene3d.html` / `scene.js` | Full-viewport responsive | Three.js / R3F + `OrbitControls` |

## 2. Design Rules (Non-Negotiable)
- **Typography**: `Inter` / `Helvetica` / `Playfair Display`, strict 8pt grid, max 3 font weights, tight display leading (`0.95–1.05`).
- **Swiss Discipline (Slides & Editorial)**:
  - Right angles (`border-radius: 0`) and hairline borders (`1px solid var(--border)`).
  - No gratuitous drop shadows, glassmorphism blurs, or generic AI gradients.
- **Color**:
  - Default Studio: Dark obsidian (`#0f1115` / `#090a0f`) with crisp high-contrast accent (`#3b82f6` / `#00ffcc` / `#d4af37`).
  - **IDDS Override**: When building Indonesian government/enterprise UI (`inagov`, `inapas`, `inaku`, `bgn`, `bkn`, `lan`, `panrb`), defer to `idds` semantic/brand tokens instead of studio colors.

## 3. Mode-Specific Execution
- **Slides**: Render inside `<div class="deck-stage">` (`1920px × 1080px`) with `transform: translate(-50%, -50%) scale(var(--deck-scale))`, `<section class="slide">` with `data-screen-label`, and keyboard `showSlide(index)` navigation.
- **Motion**: Render inside `#root` with `data-composition-id="main"`, `data-start="0"`, `data-duration`, `data-width="1920"`, `data-height="1080"`. Author deterministic timeline-driven GSAP/Canvas animations.
- **3D Sandbox**: Include resize listener, `OrbitControls`, and clean disposal on unmount.

## 4. Verification
- Open/preview the generated HTML in browser or headless check to verify zero console errors, no text clipping at target aspect ratio, and working keyboard/seek controls.
