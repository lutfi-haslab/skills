---
name: idds
description: >-
  Comprehensive guide and reference for the INA Digital Design System (IDDS).
  Use when creating, styling, or auditing UI components, typography, color palettes,
  and design tokens across frameworks (React, Vue) or without framework (Vanilla JS, pure CSS, Tailwind, CDN).
---

# INA Digital Design System (IDDS) Skill Guide

The **INA Digital Design System (IDDS)** is the unified design system and component library powering digital public services in Indonesia, including the **INAgov Mobile ASN** and national government web portals.

**Repository source:** `/Users/hy4-mac-002/hasdev/works/idds`

---

## Package Architecture Overview

The IDDS monorepo contains specialized packages tailored for multiple environments:

| Package | Purpose | Primary Use Case |
|---|---|---|
| **`@idds/styles`** | Core CSS design tokens, reset, and styles | Shared stylesheet bundle, Tailwind themes, base tokens |
| **`@idds/react`** | React component library | Next.js, Vite React, SPA applications |
| **`@idds/vue`** | Vue 3 component library (`<script setup>`) | Nuxt 3, Vite Vue applications |
| **`@idds/js`** | Vanilla JavaScript component behaviors | Static sites, PHP/Laravel, Django, CDN prototyping |
| **`@idds/icons`** | Tabler-derived SVG icon assets | Iconography across web and native |
| **`@idds/react-chart`** / **`vue-chart`** | ApexCharts wrappers | Data visualization and analytics dashboards |

---

## 1. Design Tokens Quick Reference

IDDS defines tokens via CSS Custom Properties (`--ina-*`) that dynamically respond to Light and Dark modes.

### Color Tokens
* **Semantic Backgrounds:** `--ina-background-primary`, `--ina-background-secondary`, `--ina-background-tertiary`, `--ina-background-overlay`
* **Semantic Content/Text:** `--ina-content-primary`, `--ina-content-secondary`, `--ina-content-tertiary`, `--ina-content-guide`, `--ina-content-positive`, `--ina-content-negative`
* **Semantic Strokes:** `--ina-stroke-primary`, `--ina-stroke-secondary`, `--ina-stroke-tertiary`
* **Sentiment Scales:** `--ina-sentiment-positive-500` (green), `--ina-sentiment-negative-500` (red), `--ina-sentiment-warning-500` (yellow), `--ina-guide-500` (blue)
* **Brand Themes:** `inagov` (ASN), `inapas` (Identity), `inaku` (Portal), `bgn`, `bkn`, `lan`, `panrb`
* *Detailed Reference:* [references/tokens-color.md](references/tokens-color.md)

### Typography Tokens
* **Font Family:** `'Inter', -apple-system, BlinkMacSystemFont, sans-serif`
* **Font Sizes:** `--ina-font-3xs` (8px) up to `--ina-font-4xl` (36px), with `--ina-font-base` (16px) as body default
* **Line Heights:** `--ina-line-height-xs` (16px), `--ina-line-height-sm` (20px), `--ina-line-height-base` (24px), `--ina-line-height-lg` (28px), `--ina-line-height-xl` (32px)
* **Weights:** `--ina-font-normal` (400), `--ina-font-medium` (500), `--ina-font-semibold` (600), `--ina-font-bold` (700)
* **Utility Classes:** `.ina-ss-fs-*`, `.ina-ss-fw-*`
* *Detailed Reference:* [references/tokens-typography.md](references/tokens-typography.md)

### Spacing, Radius & Elevation
* **Spacing (4px grid):** `--ina-spacing-0` (0px) to `--ina-spacing-24` (96px). Standard card padding is `--ina-spacing-4` (16px).
* **Border Radius:** `--ina-radius-sm` (2px), `--ina-radius-md` (6px), `--ina-radius-lg` (8px), `--ina-radius-xl` (12px), `--ina-radius-full` (9999px).
* **Shadows:** `--ina-shadow-sm`, `--ina-shadow-base`, `--ina-shadow-md`, `--ina-shadow-lg`, `--ina-shadow-xl`.
* *Detailed Reference:* [references/tokens-spacing-radius-shadow.md](references/tokens-spacing-radius-shadow.md)

---

## 2. Framework Implementations

### React (`@idds/react`)
1. Import CSS once at root:
   ```tsx
   import '@idds/react/index.css';
   ```
2. Import and use named components:
   ```tsx
   import { Button, TextField, SelectDropdown, Modal, Card, Badge, useToast } from '@idds/react';

   export function MyForm() {
     return (
       <Card className="p-4 space-y-3">
         <TextField label="Nama Pegawai" placeholder="Masukkan nama" value={name} onChange={setName} />
         <Button hierarchy="primary" onClick={handleSubmit}>Simpan</Button>
       </Card>
     );
   }
   ```
* *Comprehensive React Reference:* [references/framework-react.md](references/framework-react.md)

### Vue 3 (`@idds/vue`)
1. Import CSS once at root (`main.ts`):
   ```typescript
   import '@idds/vue/index.css';
   ```
2. Use with `v-model` in `<script setup>`:
   ```vue
   <script setup lang="ts">
   import { ref } from 'vue';
   import { Button, TextField, SelectDropdown } from '@idds/vue';
   const name = ref('');
   </script>

   <template>
     <TextField v-model="name" label="Nama Pegawai" />
     <Button variant="primary" @click="submit">Simpan</Button>
   </template>
   ```
* *Comprehensive Vue Reference:* [references/framework-vue.md](references/framework-vue.md)

---

## 3. Without Framework (Pure CSS, Vanilla JS & CDN)

### Option A: Complete Bundle via CDN (Fastest, No Build Tools)
```html
<!DOCTYPE html>
<html lang="id" data-theme="light">
<head>
  <meta charset="UTF-8" />
  <link rel="stylesheet" href="https://unpkg.com/@idds/styles@latest/dist/index.min.css" />
</head>
<body>
  <button class="ina-button ina-button--primary">Klik Saya</button>

  <script src="https://unpkg.com/@idds/js@latest/dist/index.iife.js"></script>
</body>
</html>
```

### Option B: Bundled Vanilla JS (`@idds/js`)
```javascript
import '@idds/styles/index.css';
import { initAll, showToast, setBrandTheme } from '@idds/js';

document.addEventListener('DOMContentLoaded', () => {
  initAll(); // Auto-binds dropdowns, modals, pickers, accordions
});
```

### Option C: Tokens & Typography Only (No Component CSS)
If you only need design tokens (colors, font variables, reset) to style your own custom elements:
```css
@import '@idds/styles/base.css';

.my-element {
  background: var(--ina-background-primary);
  color: var(--ina-content-primary);
  font-size: var(--ina-font-base);
  border-radius: var(--ina-radius-md);
  padding: var(--ina-spacing-4);
}
```

### Option D: Tailwind CSS Integration
* **Tailwind v4:** `@import '@idds/styles/tailwind/css/idds.css';`
* **Tailwind v3:** `import iddsTokens from '@idds/styles/tailwind/ts/idds';`
* *Detailed Vanilla & Styles Reference:* [references/vanilla-and-styles.md](references/vanilla-and-styles.md)

---

## 4. Best Practices & Rules of Engagement

1. **Tokens Over Magic Values:** Never hardcode colors (`#0968f6`), margins (`13px`), or border radii (`7px`). Always resolve to `--ina-*` tokens.
2. **Accessible Form Helpers:** Always provide `errorMessage` or `helperText` on input components so ARIA attributes map automatically.
3. **Theme Adaptability:** Use semantic tokens (`--ina-content-primary`, `--ina-background-secondary`) instead of primitive colors (`--ina-neutral-900`, `--ina-white`) so that Light and Dark mode switch seamlessly.
4. **Icon Provenance:** Use Tabler icons or official `@idds/icons` assets. Do not substitute missing icons with emojis or unverified glyphs.
