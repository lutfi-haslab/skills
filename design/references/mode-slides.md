# Mode: Slides / Deck (OpenDesign Compatible)

Use for pitch decks, technical briefings, architecture reviews, and keynote presentations (`slides.html` / `deck.html`).

## OpenDesign Stage Contract
- Wrap all slides inside `<div id="deck-stage" class="deck-stage">` sized strictly at **`1920px × 1080px`** with `transform-origin: 0 0` (or centered uniform scaling).
- Scale the entire stage uniformly on `load` and `resize`:
  `factor = Math.min(window.innerWidth / 1920, window.innerHeight / 1080)`
  applying `transform: translate(x, y) scale(factor)` with clean letterbox/pillarbox margins.
- **Never reflow slide content per device**: zero responsive media queries or breakpoints inside slides. Every measurement is fixed `px` at `1920×1080`.
- Each slide is `<section class="slide" data-screen-label="...">` with keyboard navigation (`ArrowRight`, `ArrowLeft`, `Space`, `Home`, `End`) driving `showSlide(index)`.
- Include a `@media print` stylesheet (`@page { size: 1920px 1080px; margin: 0; }`, `break-after: page` per `.slide`) for clean multi-page PDF export.

## Swiss 16-Column Composition
- Use a `16-column` CSS grid with consistent outer margins (`72px` or `80px`) and `24px` gutters.
- Maintain **strict right angles (`border-radius: 0`)** and `1px` hairline structural rules.
- **Density budget**: Target `<= 45` words per slide; keep at least `35%` open negative space.
- **Layout rhythm**: Never repeat the same layout on two consecutive slides—alternate between Hero Statement, Asymmetric Split, Data/Table Focus, Architecture Diagram, and Full-Bleed Visual.
- Include a minimal monospace footer bar (slide index `01 / 12` + deck/section label).
