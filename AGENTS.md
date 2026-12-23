# AGENTS.md — Pettenuci Consulting

Cursor project instructions for this Jekyll site. Keep this file short and current. Put deep workflows in `.cursor/skills/`; put always-on or path-scoped constraints in `.cursor/rules/*.mdc`. When you hit a non-obvious trap, add one dated line under **Gotchas**.

Human build/deploy narrative: `README.md`.

## Stack

- Jekyll 4 + local Minima overrides; **live** deploy via `.github/workflows/jekyll-gh-pages.yml` (Ruby 3.3, `JEKYLL_ENV=production`) → GitHub Pages
- `.github/workflows/cloudflare-pages.yml` is the same Jekyll build plus Wrangler Pages direct upload; **disabled** (`workflow_dispatch` only). Do not add a `push` trigger or change DNS unless asked. Enablement steps: `README.md`
- Domain `www.pettenuci.com` (Cloudflare-proxied). Do **not** add a repository `CNAME`
- `docs/` is a separate `just-the-docs` build published at `/docs/`
- Ruby **3.3** required (local 2.6 is unreliable). Prefer docs/scripts over changing `Gemfile`, `_config.yml`, or the workflow — ask first

## Commands

```sh
./scripts/check-front-matter.sh   # YAML/Liquid sanity (no Docker)
./scripts/check-site.sh           # Docker Ruby 3.3 → .build-check (main + docs)
python3 -m http.server 8000 --directory .build-check   # static preview
```

Build to in-repo `.build-check` only (second host-mounted temp dirs can `EACCES`). Never commit `_site/`, `.build-check/`, `.jekyll-cache/`, `.sass-cache/`, `vendor/`, or `.DS_Store`.

Before claiming done: no Liquid/Sass errors; no generated artifacts staged; permalinks/nav resolve.

## Layout

| Path | Purpose |
| --- | --- |
| `*.markdown` (root) | Top-level pages |
| `_services/` | Practices → `/services/:name/` |
| `_projects/` | Case studies → `/case-studies/:name/` (collection still named `projects`) |
| `_posts/` | Insights |
| `_layouts/`, `_includes/`, `_sass/minima*` | Theme overrides (never edit the gem) |
| `_data/` | Nav, process, resources, orgs, experience |
| `docs/` | Free-resources Jekyll site |
| `projects/` | Legacy `/projects/...` redirects |
| `_drafts/` | Legacy CV/experience — reuse, do not delete |
| `.cursor/rules/`, `.cursor/skills/`, `scripts/` | Cursor rules, skills, check helpers |

## Editing patterns

- Links: `{{ '/path/' | relative_url }}` — never hardcode the domain
- Styles: `_sass/minima.scss` + `_sass/minima/*`; keep CSS cache-buster on `main.css` in `_includes/head.html`
- Liquid: preserve `{%- ... -%}` whitespace control
- Quote YAML front-matter values that contain `: `; no Liquid `{{ }}` in front matter
- New top-level pages: lowercase hyphenated filenames; add to `_data/navigation.yml` only if they belong in main nav
- `Gemfile.lock` is committed (Ruby 3.3 / Bundler 2.5.22); regenerate in the Ruby 3.3 container after dependency changes

### Services — `_services/<slug>.md`

`name`, `slug`, `nav_order`, `short_description`, `symptom`, `capabilities`, `formats`, `deliverables`, `related`, `description`, `featured`. Formats stay: advisory retainer, scoped delivery project, embedded leadership. Read via `site.services`.

### Case studies — `_projects/<slug>.md`

`name`, `description`, `client_context`, `challenge`, `approach`, `outcome`, `metrics`, `services`, `role`, `technologies`, `featured`. Prefer `layout: case-study`. Load skill `writing-anonymized-case-study`.

### Posts — `_posts/YYYY-MM-DD-slug.md`

`layout: post`, `title`, `date`, `categories`, `tags`. Filename date must match `date`.

## Contact CTA (`_config.yml`)

```yaml
contact_cta_label: "Email me"   # primary button label; href is mailto:site.author.email
```

Wire primary CTAs through `mailto:{{ site.author.email }}` (header, hero, `_includes/cta.html`, contact). LinkedIn stays secondary. Do not use Cal.com / book-a-call as the primary path.

## Guardrails

1. Case studies stay **anonymized** (no employer/client names or unique fingerprints)
2. **No prices** on the site
3. **Email** remains the primary CTA on marketing surfaces (`mailto` + `contact_cta_label`)
4. Do not invent employer names in about/founder/experience narratives; ask before altering stated experience or quantified claims
5. Ask before changing deps / `_config.yml` / workflow; before deleting files; before touching unrelated dirty work
6. Conventional Commits; no force-push or history rewrite on `main`

## Skills

| Skill | When |
| --- | --- |
| `.cursor/skills/web-design` | Layout, SCSS, composition, a11y/responsive; design PR checklist |
| `.cursor/skills/writing-anonymized-case-study` | Add/edit/review `_projects/` case studies |

## Commits

`<type>(optional scope): <imperative summary>` — lowercase subject, ~72 chars (`feat`, `fix`, `docs`, `chore`, `build`, `ci`, `refactor`, `test`).

## Gotchas

Add one line when you discover something non-obvious (date + reason).

- 2026-11-28 — Build in Ruby 3.3 container; local Ruby 2.6 breaks Jekyll 4 / Sass `@use`
- 2026-11-28 — Keep time-based CSS cache-buster; edge caching served stale CSS before `915a9e5`
- 2026-11-28 — Custom Pages workflow ignores repo `CNAME`; Cloudflare proxy means origin HTTPS needs **Enforce HTTPS** if proxy is removed
- 2026-11-28 — `Gemfile.lock` must stay in sync with Ruby 3.3 workflow after dependency changes
- 2026-11-28 — Quote front-matter values containing `: ` or YAML fails
- 2026-11-28 — Container builds to a second host-mounted temp dir can `EACCES`; use `.build-check`
- 2026-11-28 — just-the-docs 0.12: overrides in `docs/_sass/custom/custom.scss`; `aux_links` are absolute; docs home permalink is `/` (not `/docs/`)
- 2026-11-28 — Local `_includes/google-analytics.html` uses `gtag.js` (Minima’s gem include is legacy analytics.js)
- 2026-11-28 — jekyll-seo-tag needs page/defaults `image` (absolute URL) for OG cards on docs
- 2026-11-28 — Local `_layouts/default.html` adds skip link + `main#main-content`
- 2026-11-30 — No Liquid in front matter; service copy lives in `_services/*.md` and is read via `site.services`
- 2026-12-01 — Agent setup is Cursor-native (`AGENTS.md` + `.cursor/`); `CLAUDE.md` removed
- 2026-12-02 — Primary CTA is email (`mailto:site.author.email`, label `contact_cta_label`); LinkedIn is secondary. Do not reintroduce Cal.com / book-a-call as primary.
- 2026-12-02 — Case studies must stay anonymized (no employer/client names, internal systems, exact account counts, or identifying links). Cleared outcome claims may publish; do not leave `PENDING CLEARANCE` comments in shipped pages.
- 2026-12-02 — Homepage visual system is documented in `.cursor/skills/web-design/SKILL.md` (teal/ink tokens, Space Grotesk / Instrument Sans / JetBrains Mono). Redesigns should extend composition inside those tokens; do not invent a parallel palette or font stack.
- 2026-12-02 — Full-bleed homepage hero uses `100vw` + `margin-left: calc(50% - 50vw)` inside `.wrapper`; keep `.page-content:has(.home) { padding-top: 0 }` so the hero meets the header.
- 2026-12-22 — Cloudflare Pages `wrangler pages deploy --branch` is production only when it matches the project's production branch; a mismatch still succeeds as a preview.
