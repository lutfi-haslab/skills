# IDDS Color System Reference

The INA Digital Design System (IDDS) color architecture is structured into **3 core layers**:
1. **Primitive Scales**: Raw color definitions across 16 hues + neutrals.
2. **Product / Semantic Tokens**: Contextual design tokens for backgrounds, content, strokes, and sentiment states that adapt dynamically between Light and Dark modes.
3. **Brand Themes**: Specific agency and product overrides (`inagov`, `inapas`, `inaku`, `bgn`, `bkn`, `lan`, `panrb`).

---

## 1. Product Semantic Tokens (Preferred for Application Code)

Always use semantic variables in UI styling so the theme adapts automatically to Light and Dark modes:

### Backgrounds
| CSS Variable | Light Mode | Dark Mode | Usage |
|---|---|---|---|
| `--ina-background-primary` | `#ffffff` | `#141414` | Main page background, card surfaces |
| `--ina-background-secondary` | `#f8f8f7` | `#1f1f1f` | Secondary canvas, section fills |
| `--ina-background-tertiary` | `#f2f2f2` | `#404040` | Subtle contrast containers, skeleton base |
| `--ina-background-overlay` | `#1f1f1f7a` | `#1f1f1f7a` | Modal backdrops, drawer overlays |

### Text & Content
| CSS Variable | Light Mode | Dark Mode | Usage |
|---|---|---|---|
| `--ina-content-primary` | `#1f1f1f` | `#ffffff` | Headings, primary body text |
| `--ina-content-secondary` | `#525252` | `#a3a3a3` | Subtitles, labels, secondary information |
| `--ina-content-tertiary` | `#a3a3a3` | `#737373` | Placeholder text, disabled text, caption |
| `--ina-content-guide` | `#0968f6` | `#4d93fc` | Informational links, focus rings, guide states |
| `--ina-content-positive` | `#288034` | `#3cc14e` | Success messages, confirmed indicators |
| `--ina-content-negative` | `#f02d2d` | `#ff5c5c` | Error messages, destructive alerts |

### Borders & Strokes
| CSS Variable | Light Mode | Dark Mode | Usage |
|---|---|---|---|
| `--ina-stroke-primary` | `#e5e5e5` | `#404040` | Default card borders, input borders, dividers |
| `--ina-stroke-secondary` | `#a3a3a3` | `#a3a3a3` | Hovered or focused input borders |
| `--ina-stroke-tertiary` | `#1f1f1f` | `#e5e5e5` | High-contrast boundaries |

### Sentiment / Status Tokens
Each sentiment is available in full 50–900 scales:
* **Positive (Green)**: `--ina-sentiment-positive-50` through `--ina-sentiment-positive-900`
  * Primary highlight: `--ina-sentiment-positive-500` (`#3cc14e`)
* **Negative / Destructive (Red)**: `--ina-sentiment-negative-50` through `--ina-sentiment-negative-900`
  * Primary highlight: `--ina-sentiment-negative-500` (`#f02d2d`)
* **Warning (Yellow)**: `--ina-sentiment-warning-50` through `--ina-sentiment-warning-900`
  * Primary highlight: `--ina-sentiment-warning-500` (`#eebb04`)
* **Guide / Info (Blue)**: `--ina-guide-50` through `--ina-guide-900`
  * Primary highlight: `--ina-guide-500` (`#0968f6`)

---

## 2. Primitive Color Scales

Direct primitive colors are exposed under the `--ina-*` prefix:

| Palette | Range | Representative Values |
|---|---|---|
| **Neutral** | `25`, `50`, `100`–`1000` | `--ina-neutral-25` (#fff), `--ina-neutral-500` (#737373), `--ina-neutral-900` (#141414) |
| **Primary** | `25`, `50`, `100`–`900` | Base brand foundation |
| **Secondary** | `25`, `50`, `100`–`900` | Accent blues (`--ina-secondary-500`: #177ab2) |
| **Blue** | `50`–`900` | `--ina-blue-500`: `#0968f6` |
| **Cyan** | `50`–`900` | `--ina-cyan-500`: `#09bbf6` |
| **Teal** | `50`–`900` | `--ina-teal-500`: `#1bbfca` |
| **Green** | `50`–`900` | `--ina-green-500`: `#3cc14e` |
| **Lime** | `50`–`900` | `--ina-lime-500`: `#90c821` |
| **Yellow** | `50`–`900` | `--ina-yellow-500`: `#eebb04` |
| **Orange** | `50`–`900` | `--ina-orange-500`: `#ec7303` |
| **Coral** | `50`–`900` | `--ina-coral-500`: `#f3511b` |
| **Red** | `50`–`900` | `--ina-red-500`: `#f02d2d` |
| **Pink** | `50`–`900` | `--ina-pink-500`: `#e9358b` |
| **Magenta** | `50`–`900` | `--ina-magenta-500`: `#c709f6` |
| **Violet** | `50`–`900` | `--ina-violet-500`: `#583aee` |
| **Purple** | `50`–`900` | `--ina-purple-500`: `#9709f6` |
| **Lilac** | `50`–`900` | `--ina-lilac-500`: `#8935cb` |
| **Indigo** | `50`–`900` | `--ina-indigo-500`: `#0099f0` |

---

## 3. Brand Themes

IDDS supports 7 official governmental and institutional brands out of the box. Switching the brand dynamically remaps the primary, secondary, interactive, and accent variables under the `[data-brand='<name>']` selector:

| Brand Key | Entity / Service | Primary Theme | Secondary / Accent Theme |
|---|---|---|---|
| **`inagov`** | Government Services (ASN Mobile App Default) | Government Blue (`--ina-primary-500`: `#0956c3`, `--ina-primary-primary`: `#196bcd`) | Peach / Warm Orange (`#ffd2a6`, `#edb98a`, `#d39663`) |
| **`inapas`** | Passport & Citizen Digital ID Services | Coral Red (`--ina-primary-primary`: `#cc1515`, `--ina-primary-400`: `#e8422d`) | Fresh Emerald Green (`--ina-accent-500`: `#12b76a`) |
| **`inaku`** | Portal Pelayanan Publik Nasional | Citizen Deep Dark Blue (`--ina-primary-primary`: `#06264d`, `#194472`) | Slate Gray-Blue (`#6a7d94`, `#051c3a`) |
| **`bgn`** | Badan Gizi Nasional | Vivid Royal Blue (`--ina-primary-primary`: `#0058ff`, `--ina-bgn-brand-primary`: `#005494`) | Warm Gold / Bronze (`#b8833e`, `#c5974a`), Coral Orange (`#ff7b5a`) |
| **`bkn`** | Badan Kepegawaian Negara | Deep Magenta / Crimson Pink (`--ina-primary-primary`: `#de1d5e`, `#c41249`) | Sky Blue (`--ina-secondary-500`: `#177ab2`, `#269dd8`) |
| **`lan`** | Lembaga Administrasi Negara | Institutional Classic Blue (`--ina-primary-primary`: `#2663a3`, `#3781c7`) | Golden Amber / Warm Yellow (`#d69009`, `#f2bd1d`, `#f7d628`) |
| **`panrb`** | Kementerian PANRB | Formal Bureaucratic Maroon (`--ina-primary-primary`: `#b42b2d`, `#cd3537`) | Warm Taupe / Muted Brown-Purple (`#6c5d62`, `#847379`) |

### Enabling a Brand Theme

**1. Declaratively via HTML Attribute:**
```html
<!-- Set on <html> or any container element -->
<html lang="id" data-theme="light" data-brand="inagov">
```

**2. Programmatically in JavaScript / TypeScript:**
```typescript
import { setBrandTheme } from '@idds/js'; // Also available in @idds/react and @idds/vue

// Switches theme variables globally across the document
setBrandTheme('inagov');
```

**3. In Tailwind CSS Configuration:**
* **Tailwind v4:**
  ```css
  @import 'tailwindcss';
  @import '@idds/styles/tailwind/css/inagov.css'; /* or bgn.css, panrb.css, etc. */
  ```
* **Tailwind v3:**
  ```javascript
  import inagovTokens from '@idds/styles/tailwind/ts/inagov';
  // Use in tailwind.config.js
  ```

---

## 4. Theme Switching (Light & Dark Mode)

IDDS monitors the root `[data-theme]` attribute:

```html
<!-- Light Mode -->
<html lang="id" data-theme="light">

<!-- Dark Mode -->
<html lang="id" data-theme="dark">
```

### Programmatic Toggles
```typescript
// React / Vue / Vanilla
import { toggleThemeMode, setThemeMode, getThemeMode } from '@idds/react'; // or @idds/vue, @idds/js

toggleThemeMode();          // Toggles between light and dark
setThemeMode('dark');       // Explicit dark
setThemeMode('light');      // Explicit light
const current = getThemeMode();
```
