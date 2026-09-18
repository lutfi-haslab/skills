# IDDS Without Framework: Pure CSS, Vanilla JS & Design Tokens

You can use the INA Digital Design System completely **framework-agnostic** in vanilla HTML/JS, server-rendered templates (PHP, Laravel, Django, Rails, Go templates), or lightweight static websites.

---

## 1. Options for Consuming IDDS

| Use Case | Recommended Approach | What to Import |
|---|---|---|
| **Full UI Components + Styling** | `@idds/styles` + `@idds/js` | `@idds/styles/index.css` + `@idds/js` (`initAll()`) |
| **CSS Only (Styling with Custom JS)** | `@idds/styles` | `@idds/styles/index.css` |
| **Design Tokens & Reset Only (No Components)** | `@idds/styles/base` | `@idds/styles/base.css` |
| **Typography & Colors Only** | CSS Custom Properties | Extract `--ina-font-*` & `--ina-*` color variables |
| **No-Build / CDN Prototyping** | CDN `<link>` & `<script>` | `unpkg` or `jsdelivr` bundle |

---

## 2. Using CDN (Zero Build Tools Required)

Add stylesheets and scripts directly into your HTML `<head>` and `<body>`:

```html
<!DOCTYPE html>
<html lang="id" data-theme="light">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Portal Layanan ASN</title>

  <!-- Optional: Tabler Icons for iconography -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@tabler/icons-webfont@latest/tabler-icons.min.css" />

  <!-- Required: IDDS Complete CSS (Colors, Reset & Components) -->
  <link rel="stylesheet" href="https://unpkg.com/@idds/styles@latest/dist/index.min.css" />
</head>
<body>
  <!-- Semantic IDDS HTML Markup -->
  <main style="padding: var(--ina-spacing-6);">
    <h1 style="font-size: var(--ina-font-3xl); font-weight: var(--ina-font-bold); color: var(--ina-content-primary);">
      Dashboard ASN
    </h1>
    
    <button class="ina-button ina-button--primary">
      Masuk dengan INAPass
    </button>
  </main>

  <!-- Required: IDDS Vanilla JS (Auto-binds interactive components on DOMContentLoaded) -->
  <script src="https://unpkg.com/@idds/js@latest/dist/index.iife.js"></script>
</body>
</html>
```

---

## 3. Vanilla JS Integration with Bundler (Vite / Webpack / ESBuild)

### Step 1: Install packages
```bash
npm install @idds/styles @idds/js
```

### Step 2: Initialize in your main script (`main.js` or `index.js`)
```javascript
import '@idds/styles/index.css';
import { initAll, showToast, setBrandTheme, toggleThemeMode } from '@idds/js';

document.addEventListener('DOMContentLoaded', () => {
  // Automatically discovers and binds all IDDS widgets on the page
  initAll();
});

// Toast notification helper
function notifyUser() {
  showToast({
    title: 'Sukses',
    message: 'Data berhasil disimpan.',
    variant: 'success',
  });
}
```

---

## 4. Semantic HTML Component Patterns (`ina-*` Classes)

### Buttons
```html
<!-- Primary Button -->
<button class="ina-button ina-button--primary">Tombol Utama</button>

<!-- Secondary Outline Button -->
<button class="ina-button ina-button--secondary">Tombol Sekunder</button>

<!-- Destructive Button -->
<button class="ina-button ina-button--danger">Hapus</button>
```

### Accordion Container
```html
<div class="ina-accordion" data-accordion>
  <button class="ina-accordion__header">
    <span>Apa itu INAgov?</span>
    <i class="ti ti-chevron-down ina-accordion__icon"></i>
  </button>
  <div class="ina-accordion__content">
    <div class="ina-accordion__body">
      INAgov adalah ekosistem digital terpadu untuk aparatur sipil negara.
    </div>
  </div>
</div>
```

### Card Surface
```html
<div class="ina-card" style="padding: var(--ina-spacing-4); border: 1px solid var(--ina-stroke-primary); border-radius: var(--ina-radius-lg);">
  <h3 style="font-size: var(--ina-font-xl); color: var(--ina-content-primary); margin-bottom: var(--ina-spacing-2);">
    Status Kepegawaian
  </h3>
  <p style="color: var(--ina-content-secondary); font-size: var(--ina-font-sm);">
    PNS Aktif - Golongan III/b
  </p>
</div>
```

### Modal Overlay
```html
<div class="ina-modal" id="confirmModal" style="display: none;">
  <div class="ina-modal__backdrop"></div>
  <div class="ina-modal__dialog">
    <div class="ina-modal__header">
      <h4>Konfirmasi Aksi</h4>
      <button class="ina-modal__close">&times;</button>
    </div>
    <div class="ina-modal__body">
      <p>Apakah Anda yakin ingin memproses dokumen ini?</p>
    </div>
    <div class="ina-modal__footer">
      <button class="ina-button ina-button--secondary" onclick="closeModal()">Batal</button>
      <button class="ina-button ina-button--primary" onclick="proceed()">Lanjutkan</button>
    </div>
  </div>
</div>
```

---

## 5. Using Base Styles Only (Colors & Reset Without Component CSS)

If your project uses its own custom component classes or a different CSS framework and only wants IDDS brand colors, CSS reset, and dark mode support:

```css
/* In CSS entry */
@import '@idds/styles/base.css';
```

Or CDN:
```html
<link rel="stylesheet" href="https://unpkg.com/@idds/styles@latest/dist/base.min.css" />
```

Now all `--ina-*` variables are available globally without importing component stylesheets.

---

## 6. Tailwind CSS Integration

### Tailwind CSS v4
```css
/* src/index.css */
@import 'tailwindcss';
@import '@idds/styles/tailwind/css/idds.css';
```

### Tailwind CSS v3
```javascript
// tailwind.config.js
import iddsTokens from '@idds/styles/tailwind/ts/idds';

export default {
  theme: {
    extend: {
      colors: {
        ...iddsTokens,
      },
    },
  },
};
```
