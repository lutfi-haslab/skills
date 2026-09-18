# IDDS Typography System Reference

The INA Digital Design System typography standard uses **Inter** as its primary typeface, paired with system fallbacks, strict line-height scales, and proportional weights.

---

## 1. Font Family & Base

```css
font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto',
  'Oxygen', 'Ubuntu', 'Cantarell', 'Fira Sans', 'Droid Sans', 'Helvetica Neue',
  sans-serif;
```

Google Font import (included in `@idds/styles` reset):
```css
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');
```

---

## 2. Font Sizes & CSS Variables

| Token | CSS Variable | Rem | Pixel Equivalent | Recommended Use |
|---|---|---|---|---|
| `3xs` | `--ina-font-3xs` | `0.5rem` | `8px` | Tiny badges, legal disclaimers |
| `2xs` | `--ina-font-2xs` | `0.625rem` | `10px` | Small metadata, helper counters |
| `xs` | `--ina-font-xs` | `0.75rem` | `12px` | Caption, tag, form helper text |
| `sm` | `--ina-font-sm` | `0.875rem` | `14px` | Small body, table cells, secondary UI |
| `base` | `--ina-font-base` | `1rem` | `16px` | Standard body text, inputs, buttons |
| `lg` | `--ina-font-lg` | `1.125rem` | `18px` | Lead body, card titles, subheadings |
| `xl` | `--ina-font-xl` | `1.25rem` | `20px` | Heading 5, prominent cards |
| `2xl` | `--ina-font-2xl` | `1.5rem` | `24px` | Heading 4, section headers |
| `3xl` | `--ina-font-3xl` | `1.875rem` | `30px` | Heading 3, modal titles |
| `4xl` | `--ina-font-4xl` | `2.25rem` | `36px` | Heading 2, major banner headers |
| `5xl` | `--ina-font-5xl` | `3rem` | `48px` | Heading 1, hero title |

---

## 3. Line Heights

| Token | CSS Variable | Value | Use Case |
|---|---|---|---|
| `xs` | `--ina-line-height-xs` | `1rem` (16px) | Tight badges, single-line tags |
| `sm` | `--ina-line-height-sm` | `1.25rem` (20px) | Captions, button labels |
| `base` | `--ina-line-height-base` | `1.5rem` (24px) | Default paragraph body |
| `lg` | `--ina-line-height-lg` | `1.75rem` (28px) | Subheadings, card titles |
| `xl` | `--ina-line-height-xl` | `2rem` (32px) | Section headings, display text |

---

## 4. Font Weights

| Token | CSS Variable | Numeric Value | Use Case |
|---|---|---|---|
| `light` | `--ina-font-light` | `300` | Light captions |
| `normal` / `regular` | `--ina-font-normal` | `400` | Standard body copy |
| `medium` | `--ina-font-medium` | `500` | Navigation links, emphasis |
| `semibold` | `--ina-font-semibold` | `600` | Buttons, card headers, table headers |
| `bold` | `--ina-font-bold` | `700` | Page headings, primary titles |
| `extrabold` | `--ina-font-extrabold` | `800` | Hero headlines |

---

## 5. Typography Utility Classes (Stylesheets)

When using `@idds/stylesheets` or SCSS utilities:

### Font Size Classes
```html
<p class="ina-ss-fs-xs">Teks ekstra kecil (12px)</p>
<p class="ina-ss-fs-sm">Teks kecil (14px)</p>
<p class="ina-ss-fs-base">Teks dasar (16px)</p>
<p class="ina-ss-fs-lg">Teks besar (18px)</p>
<p class="ina-ss-fs-xl">Teks XL (20px)</p>
<p class="ina-ss-fs-2xl">Teks 2XL (24px)</p>
<p class="ina-ss-fs-3xl">Teks 3XL (30px)</p>
```

### Font Weight Classes
```html
<span class="ina-ss-fw-regular">Regular (400)</span>
<span class="ina-ss-fw-medium">Medium (500)</span>
<span class="ina-ss-fw-semibold">Semibold (600)</span>
<span class="ina-ss-fw-bold">Bold (700)</span>
```

---

## 6. Using Typography Standalone (Without Full Framework/Components)

If you only want IDDS typography in your HTML/CSS without importing full UI components:

```css
/* Custom CSS using IDDS tokens */
.my-custom-heading {
  font-family: 'Inter', sans-serif;
  font-size: var(--ina-font-3xl);
  line-height: var(--ina-line-height-xl);
  font-weight: var(--ina-font-bold);
  color: var(--ina-content-primary);
}

.my-custom-body {
  font-family: 'Inter', sans-serif;
  font-size: var(--ina-font-base);
  line-height: var(--ina-line-height-base);
  font-weight: var(--ina-font-normal);
  color: var(--ina-content-secondary);
}

.my-custom-caption {
  font-family: 'Inter', sans-serif;
  font-size: var(--ina-font-xs);
  line-height: var(--ina-line-height-sm);
  color: var(--ina-content-tertiary);
}
```
