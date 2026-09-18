# IDDS Spacing, Radius & Elevation Reference

INA Digital Design System standardizes spatial layouts, corner curvature, depth shadows, and transition timings across all supported platforms.

---

## 1. Spacing Scale

Based on a **4px grid** (`0.25rem = 4px` step):

| Token | CSS Variable | Rem Value | Pixel Value | Typical Application |
|---|---|---|---|---|
| `0` | `--ina-spacing-0` | `0rem` | `0px` | Reset padding / margin |
| `0.5` | `--ina-spacing-0-5` | `0.125rem` | `2px` | Micro gaps, outline borders |
| `1` | `--ina-spacing-1` | `0.25rem` | `4px` | Badge internal padding, tight gaps |
| `1.5` | `--ina-spacing-1-5` | `0.375rem` | `6px` | Compact button padding |
| `2` | `--ina-spacing-2` | `0.5rem` | `8px` | Icon-to-text gap, input vertical padding |
| `2.5` | `--ina-spacing-2-5` | `0.625rem` | `10px` | Chip internal padding |
| `3` | `--ina-spacing-3` | `0.75rem` | `12px` | Input horizontal padding, card internal gap |
| `3.5` | `--ina-spacing-3-5` | `0.875rem` | `14px` | Standard button padding |
| `4` | `--ina-spacing-4` | `1rem` | `16px` | Standard container padding, form field gap |
| `5` | `--ina-spacing-5` | `1.25rem` | `20px` | Medium card padding |
| `6` | `--ina-spacing-6` | `1.5rem` | `24px` | Section gutter, card padding |
| `8` | `--ina-spacing-8` | `2rem` | `32px` | Modal padding, major layout gaps |
| `10` | `--ina-spacing-10` | `2.5rem` | `40px` | Page section margins |
| `12` | `--ina-spacing-12` | `3rem` | `48px` | Hero section padding |
| `16` | `--ina-spacing-16` | `4rem` | `64px` | Screen margins on desktop |
| `24` | `--ina-spacing-24` | `6rem` | `96px` | Large banner offsets |

---

## 2. Border Radius

| Token | CSS Variable | Value | Recommended Use |
|---|---|---|---|
| `sm` | `--ina-radius-sm` | `0.125rem` (2px) | Tiny indicators, checkboxes |
| `base` | `--ina-radius-base` | `0.25rem` (4px) | Badges, tags, small inputs |
| `md` | `--ina-radius-md` | `0.375rem` (6px) | Standard buttons, text fields |
| `lg` | `--ina-radius-lg` | `0.5rem` (8px) | Cards, dropdown menus, alert boxes |
| `xl` | `--ina-radius-xl` | `0.75rem` (12px) | Prominent cards, modals, sheets |
| `2xl` | `--ina-radius-2xl` | `1rem` (16px) | Large floating dialogs |
| `full` | `--ina-radius-full` | `9999px` | Pill buttons, circular avatars, status chips |

---

## 3. Elevation & Shadows

Shadows adjust automatically to Dark Mode by modifying the internal `--ina-shadow-color` channel:

| Level | CSS Variable | Visual Intensity | Best For |
|---|---|---|---|
| **SM** | `--ina-shadow-sm` | Subtle 1px elevation | Buttons on hover, table sticky headers |
| **Base** | `--ina-shadow-base` | Light 2px–3px depth | Default cards, list item tiles |
| **MD** | `--ina-shadow-md` | Medium 4px–6px elevation | Dropdown menus, tooltips, popovers |
| **LG** | `--ina-shadow-lg` | Deep 10px–15px elevation | Modals, bottom sheets, drawers |
| **XL** | `--ina-shadow-xl` | Heavy 20px–25px elevation | Floating action bars, critical notifications |

### Usage Example
```css
.ina-card-elevated {
  background: var(--ina-background-primary);
  border-radius: var(--ina-radius-lg);
  box-shadow: var(--ina-shadow-base);
  border: 1px solid var(--ina-stroke-primary);
  padding: var(--ina-spacing-4);
}
```

---

## 4. Animation Timing & Breakpoints

### Transitions
* `--ina-transition-fast`: `150ms ease-in-out` (hover states, focus rings)
* `--ina-transition-base`: `200ms ease-in-out` (dropdown toggles, button clicks)
* `--ina-transition-slow`: `300ms ease-in-out` (modals, drawer slides, accordion expanding)

### Responsive Breakpoints
* `--ina-breakpoint-sm`: `640px` (Small tablets / landscape mobile)
* `--ina-breakpoint-md`: `768px` (Tablets / medium screens)
* `--ina-breakpoint-lg`: `1024px` (Desktop)
* `--ina-breakpoint-xl`: `1280px` (Wide desktop monitors)
