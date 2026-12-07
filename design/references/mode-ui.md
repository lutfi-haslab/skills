# Mode: UI / Product Screen

Use for web apps, dashboards, landing pages, design-system prototypes, and desktop/Wails frontends.

## Layout & Spacing
- Enforce a strict **8pt spacing scale** (`4, 8, 16, 24, 32, 48, 64, 96px`).
- Establish a clear **asymmetric visual hierarchy**: one focal canvas or primary action per viewport, supported by quiet secondary chrome.
- Use `1px solid var(--border)` hairlines and surface elevation steps (`#0A0B0D` -> `#121418` -> `#181B21`) to separate regions—never heavy drop shadows.

## Components & Copy
- Use monospace uppercase micro-labels (`11px`, `letter-spacing: 0.08em`) sparingly for metadata, status codes, and column headers.
- Align all numbers, metrics, prices, and timestamps with `font-variant-numeric: tabular-nums`.
- Keep interactive controls crisp: instant or `120–180ms` ease-out transitions on hover/focus, visible `:focus-visible` outlines using the single surgical accent, and `>= 4.5:1` text contrast.

## Anti-Slop Guardrails
- Do not wrap every section in identical rounded cards. Let typography, grid alignment, and hairline dividers carry the structure.
- Do not invent fake testimonials, placeholder metric noise, or decorative AI sparkle icons.
- If the target product is an Indonesian government/enterprise app, switch color and spacing tokens to `idds`.
