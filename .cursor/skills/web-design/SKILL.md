---
name: web-design
description: Use when changing layouts, SCSS, homepage/hero composition, marketing page visuals, component styling, accessibility/contrast, responsive behavior, or performance of the Pettenuci Consulting Jekyll site; also use before opening a design PR to run the page-change review checklist.
---

# Pettenuci Consulting — web design system

## Overview

Design for a senior Brazilian platform / SRE / FinOps engineer selling to fintech and regulated companies. Credible, technical, human. Not generic AI-SaaS purple, not cream-and-terracotta brochureware, not broadsheet newspaper chrome.

**Source of truth in code:** `_sass/minima.scss` (CSS variables), `_sass/minima/_variables.scss` (fonts, spacing, breakpoints), `_sass/minima/_components.scss` + `_layout.scss` + `_base.scss` (components). Extend those files; never edit the Minima gem.

## Brand position

| Signal | Guidance |
| --- | --- |
| Audience | Platform, SRE, FinOps, and engineering leaders in fintech / payments / regulated orgs |
| Promise | Reliable platforms, clearer cloud spend, safer delivery — grounded in real operating experience |
| Tone on screen | Calm confidence: precise typography, teal/ink palette, generous whitespace, one job per section |
| Avoid | Purple/indigo SaaS gradients, warm cream + terracotta clichés, neon glow stacks, emoji decoration, pill-cluster marketing, dense “dashboard” first viewports |

**Brand test:** After removing the nav, the first viewport must still read as Pettenuci (wordmark weight, teal accent, technical calm) — not an interchangeable consulting template.

## Typography

| Role | Family | Notes |
| --- | --- | --- |
| Display / titles | Space Grotesk (700) | Hero and section titles; tight tracking (`letter-spacing` ≈ `-0.025em` to `-0.045em`) |
| Body / UI | Instrument Sans (400–700) | Default `$base-font-family`; 18px base, line-height ~1.7 |
| Labels / mono | JetBrains Mono (400) | Eyebrows, section labels, technical chips; uppercase + wide tracking for labels |

Loaded via Google Fonts in `_includes/head.html` with `preconnect`. Prefer `font-display: swap` (already in the fonts URL). Do not introduce Inter, Roboto, Arial, or system-ui as primary faces.

**Scale cues:** Hero titles use `clamp(2.4rem, 5.6vw, 4.1rem)`. Section titles ~`clamp(1.5rem, 3vw, 2rem)`. Body max measure ≈ `70ch` on paragraphs/lists.

## Color

Light and dark are both first-class (`color-scheme: light dark` + `prefers-color-scheme`).

### Light (default)

| Token | Value | Use |
| --- | --- | --- |
| `--bg` | `#ffffff` | Page background |
| `--surface` / `--surface-alt` | `#f5f7f7` / `#eef3f3` | Panels, section blocks, hero wash |
| `--border` / `--line` | `#d3dbdc` | Hairlines, cards, grid |
| `--text` | `#12171a` | Primary copy |
| `--text-muted` | `#455156` | Secondary copy |
| `--brand` / `--accent` | `#0f766e` | Brand teal, links, primary buttons |
| `--brand-strong` / `--accent-hover` | `#0a524d` | Hover / emphasis |
| `--on-brand` / `--on-accent` | `#ffffff` | Text on teal |
| `--focus` | `#0f766e` | Focus ring |
| `--chip-bg` | `#e6f2f1` | Quiet chips |
| `--shadow` | soft teal-tinted | Elevation sparingly |

### Dark

Ink surfaces (`#0f1214` / `#171b1e`), light text (`#eaeeef`), teal lifts to `#5eead4` / `#99f6e4` with dark `--on-accent` (`#06201d`). Keep the same semantic token names — components must use variables, not hard-coded light hex.

### Code blocks only

Catppuccin Mocha palette in `_variables.scss` — do not bleed those mauve/sky tones into marketing chrome.

### Contrast rules

- Body text on `--bg` / `--surface` must stay clearly readable (aim WCAG AA+ for body).
- Primary buttons: teal fill + `--on-accent` text; verify both themes.
- Muted text is for secondary info only — never the sole carrier of a critical CTA label.
- Focus: `:focus-visible { outline: 3px solid var(--focus); outline-offset: 2px; }` — do not remove.

## Spacing and layout

| Token | Value |
| --- | --- |
| `$spacing-unit` | `32px` |
| `$content-width` | `1160px` |
| `$radius-sm` / `$radius-md` / `$radius-lg` | `4px` / `6px` / `8px` |
| Breakpoints | `$on-palm: 680px`, `$on-laptop: 960px` (max-width media queries via `media-query`) |

Use multiples of `$spacing-unit` (0.5, 0.65, 0.75, 1, 1.2). Prefer the existing `.wrapper` content width. Section blocks (`.section-block`) use surface + border + `$radius-lg` — reserved for intentional panels (e.g. CTA), not every chunk of copy.

## Composition rules

1. **One composition in the first viewport** — brand, one headline, one short supporting line, one CTA group, optional atmospheric background. No stats strips, schedule chips, or secondary promos in the hero.
2. **Brand first** — Pettenuci wordmark / name is a hero-level signal, not only nav chrome.
3. **Full-bleed atmosphere** — hero uses edge-to-edge gradient + subtle grid (see `.hero`); do not invent inset hero cards or floating media collages.
4. **No hero overlays** — no floating badges, promo stickers, or info chips on the hero plane.
5. **Cards are rare** — allowed for interactive or navigational collections (practice cards, case-study cards). If removing border/shadow/radius does not hurt understanding, it should not be a card. Never put cards in the hero.
6. **One job per section** — one headline, usually one supporting sentence, then content.
7. **Motion** — if adding motion, ship 2–3 intentional cues (e.g. focus, hover, modest hero entrance). No decorative animation noise; respect `prefers-reduced-motion` when adding CSS animation.

## Components (existing vocabulary)

Reuse before inventing:

| Class / pattern | Role |
| --- | --- |
| `.brand`, `.brand-mark`, `.brand-name`, `.brand-sub` | Header identity |
| `.button`, `.button-primary`, `.button-ghost`, `.button-view` | Actions — primary = email (`mailto`) on marketing surfaces |
| `.hero`, `.hero-title`, `.hero-actions` | Homepage lead |
| `.section-label` / `.eyebrow` | Mono uppercase labels |
| `.section-block`, `.cta-block` | Panel + end-of-page CTA |
| `.chip`, `.chip-list`, `.chip-brand` | Tech / metric tags |
| `.project-grid` + cards | Case study / practice grids |
| `.skip-link`, `.visually-hidden` | A11y primitives |
| `_includes/cta.html` | Shared conversion block |

Primary CTA is email: `mailto:{{ site.author.email }}` with `site.contact_cta_label` (default “Email me”). LinkedIn stays secondary. Never invent a competing “Buy now”, book-a-call, or priced package button.

## Accessibility

- Keep skip link targeting `main#main-content` (local `_layouts/default.html`).
- Icon-only controls need visually hidden text (see nav trigger).
- Decorative images: empty `alt=""`; informative images need real alt text.
- Do not rely on color alone for status (pair with text).
- Touch targets: keep primary buttons comfortably tappable on palm widths.
- Test keyboard tab order on header CTA + mobile nav.

## Responsive

- Design mobile and desktop; collapse grids under `$on-laptop` / `$on-palm` as existing layout does.
- Header: brand + CTA + hamburger must remain usable at ~360px width.
- Avoid horizontal scroll; watch long chip rows and tables.

## Performance budget

Static marketing site — stay lean:

| Budget | Target |
| --- | --- |
| Fonts | Existing three families only; no extra weights without cause |
| JS | Avoid new runtime JS unless essential; prefer CSS |
| Images | Compress; prefer SVG for marks; set width/height to limit CLS |
| CSS | Single compiled `main.css`; keep cache-buster query on the stylesheet link |
| Third parties | GA only in production; no extra tag managers / chat widgets without asking |
| LCP | Hero text + CSS first; do not block with heavy hero imagery |

## Anti-patterns (stop)

- Purple-on-white or purple→indigo gradients
- Cream `#F4F1EA`-style grounds with terracotta accents
- Broadsheet dense columns + hairline-rule newspaper look as a new direction
- Rounded-full pill clusters, multi-layer neon glow, emoji as UI
- Hard-coding light-theme hex in components (breaks dark mode)
- Removing the CSS cache-buster
- Putting prices or “starting at” copy in any visual treatment

## Page-change review checklist

Run before claiming a visual/content-layout PR ready:

### Brand and composition

- [ ] First viewport still passes the brand test without nav
- [ ] One job per touched section; hero not overloaded
- [ ] Primary CTA remains email (`mailto` / `contact_cta_label`); LinkedIn secondary; no priced or book-a-call primary CTAs

### Design tokens

- [ ] New colors/spacing use CSS variables / `$spacing-unit` — not one-off hex/px islands
- [ ] Light and dark both checked for contrast on text, buttons, chips, borders
- [ ] Display/body/mono fonts unchanged unless intentionally revising the system

### Components and CSS

- [ ] Styles land in `_sass/minima/*` (or `docs/_sass/...` for docs), not the gem
- [ ] Cache-buster on `main.css` still present
- [ ] No unused duplicate button/card variants introduced

### A11y and responsive

- [ ] Skip link and `:focus-visible` intact
- [ ] Images have correct alt; buttons have accessible names
- [ ] Spot-check ~360px and ~1280px; no overflow
- [ ] `prefers-reduced-motion` considered if motion was added

### Performance and build

- [ ] No new heavy fonts, scripts, or unoptimized images
- [ ] `./scripts/check-site.sh` (or equivalent Docker build) clean for SCSS/Liquid
- [ ] `.build-check/` and caches unstaged

### Content guardrails (design-adjacent)

- [ ] No client/employer names slipped into sample/mock UI copy
- [ ] No prices in badges, tables, or CTA labels
