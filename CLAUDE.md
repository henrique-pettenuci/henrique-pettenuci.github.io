# Agent Guide — hpettenuci.github.io

Canonical guide for AI agents working in this repo. Keep it short, keep it current, and add a note under **Gotchas** whenever you hit a non-obvious trap.

## Project snapshot

- Jekyll 4 static personal site, deployed to GitHub Pages by the custom workflow in `.github/workflows/jekyll-gh-pages.yml`; domain `www.pettenuci.com` sits behind Cloudflare.
- Hand-maintained: page `*.markdown` files, `_posts/`, `_projects/`, `_layouts/`, `_includes/`, `_sass/minima.scss`, `_data/navigation.yml`, `_config.yml`, `Gemfile`.
- Generated / do not edit by hand: `_site/`, `.jekyll-cache/`, `.sass-cache/`, theme gem files. `Gemfile.lock` is committed and regenerated deliberately (see below).
- Cursor onboarding map: `AGENTS.md`. Always-on rules: `.cursor/rules/`. Deeper workflows: `.cursor/skills/` (web design, anonymized case studies). Local helpers: `scripts/check-site.sh`, `scripts/check-front-matter.sh`.

## Build and verify

Builds must run in Ruby 3.3; the local system Ruby (2.6) does not build this site reliably.

```
docker run --rm --user "$(id -u):$(id -g)" -e HOME=/tmp -e BUNDLE_USER_HOME=/tmp/.bundle -e BUNDLE_PATH=/tmp/bundle -v "$PWD":/site -w /site ruby:3.3 sh -c 'bundle install && bundle exec jekyll build --destination /tmp/_site'
```

Before reporting a task done:

1. Confirm the build has no Liquid or Sass errors.
2. Review `git diff` and confirm no generated artifacts are staged.
3. For content changes, check the resulting permalink/front matter and that nav links still resolve.

## Making changes

- Internal links use `{{ '/path/' | relative_url }}`; never hardcode the domain or assume a `baseurl`.
- Style overrides belong in `_sass/minima.scss` with `@use "minima";`. Never edit files inside the installed theme gem.
- Keep the CSS cache-buster in `_includes/head.html`: `?v={{ site.time | date: "%Y%m%d%H%M" }}`. Removing it brings back stale CSS served from the CDN edge (commit `915a9e5`).
- Preserve the existing Liquid whitespace-control style (`{%- ... -%}`) in layouts and includes.
- Validate YAML front matter; defaults in `_config.yml` affect many pages at once.

## Commits

- Use [Conventional Commits](https://www.conventionalcommits.org/) as the default pattern: `<type>(optional scope): <imperative summary>`, with a blank line and a short body when extra context is needed.
- Use `feat`, `fix`, `docs`, `chore`, `build`, `ci`, `refactor`, `test` as appropriate; keep the subject lowercase and under ~72 characters.

## Content and voice

- `_posts/YYYY-MM-DD-slug.md` front matter: `layout: post`, `title`, `date`, `categories`, `tags`. The filename date should match the `date` field.
- `_projects/name.md` front matter: `name`, `description`, `role`, `technologies`. `name` drives the `/projects/:name/` permalink.
- New top-level pages use lowercase hyphenated filenames; add them to `_data/navigation.yml` only if they belong in the main nav.
- Voice: first person, technically precise but conversational, written for DevOps/SRE peers. Do not introduce employer names into the career narrative (`about.markdown`, `experience.markdown`).
- Do not silently rewrite or delete existing writing. Ask first when a change would alter stated experience or claims.

## Deploy and configuration

- Deployment happens only through the custom Actions workflow (Ruby 3.3, `JEKYLL_ENV=production`). Do not add a `CNAME` file; the workflow handles the domain.
- `www.pettenuci.com` is Cloudflare-proxied in front of Pages. If the proxy is ever removed, enable **Enforce HTTPS** in Pages settings.
- `Gemfile.lock` is committed, generated with Ruby 3.3 / Bundler 2.5.22. After any dependency change, regenerate it in the Ruby 3.3 container and commit it with that change.
- `just-the-docs` is planned for a later phase; check compatibility before adding it.

## Safety rules

- No force-push, no rewriting published history, no rebasing commits already on `main`.
- Ask before changing dependencies, `_config.yml`, or the workflow; before deleting files; or before touching changes you did not make.
- Never commit `_site/`, `.jekyll-cache/`, `.sass-cache/`, `vendor/`, or `.DS_Store`.
- Keep changes scoped, show a diff for non-trivial edits, and do not claim success without a build.

## Gotchas and decisions

Add one line here when you discover something non-obvious, with the date and the reason. This is the feedback loop that keeps the guide useful.

- 2026-11-28 — Build in the Ruby 3.3 container; local Ruby 2.6 breaks Jekyll 4 / Sass `@use` and gem resolution.
- 2026-11-28 — Keep the time-based CSS cache-buster; edge caching served stale CSS before commit `915a9e5`.
- 2026-11-28 — Pages uses a custom workflow; a repository `CNAME` is ignored there, so none is needed.
- 2026-11-28 — Custom domain is Cloudflare-proxied; HTTPS at the Pages origin is not guaranteed unless **Enforce HTTPS** is on.
- 2026-11-28 — `Gemfile.lock` is committed; keep it in sync with the Ruby 3.3 workflow after dependency changes.
- 2026-11-28 — `sips` renders SVG to PNG locally but cannot write ICO; assemble `favicon.ico` as PNG-in-ICO from 16/32/48 px renders.
- 2026-11-28 — Phase 1 moved the legacy experience/CV prose into `_drafts/` before redirecting its old URLs; Phase 2 should reuse it, not delete it.
- 2026-11-28 — Phase 1 nav/homepage pointed at future URLs; Phase 2 now provides `/services/`, `/case-studies/`, `/insights/`, `/contact/` and the legal pages, while `/docs/` still awaits Phase 3.
- 2026-11-28 — Quote front-matter values that contain `: ` (for example service descriptions); unquoted values raise YAML "mapping values are not allowed" errors.
- 2026-11-28 — Container builds to a second host-mounted temp dir can fail with `EACCES`; build to an in-repo destination such as `.build-check` and remove it after verification.
- 2026-11-28 — just-the-docs 0.12 reads overrides from `docs/_sass/custom/custom.scss` and color schemes from `docs/_sass/color_schemes/*.scss`; a root `docs/_sass/custom.scss` is ignored.
- 2026-11-28 — just-the-docs emits `aux_links` URLs verbatim (no `relative_url`), so links back to the main site must be absolute; docs permalinks must be source-relative (`/` for the docs home), or the output becomes `/docs/docs/`.
- 2026-11-28 — Minima's bundled Google Analytics include uses legacy `analytics.js` even with a GA4 `G-...` ID; the local `_includes/google-analytics.html` override uses `gtag.js` for page views only.
- 2026-11-28 — jekyll-seo-tag reads `image` from page data, not site config alone; the docs build needs a `defaults` image value (absolute URL) for OG/Twitter cards.
- 2026-11-28 — Minima's default layout has no skip link; a local `_layouts/default.html` override adds one and gives `<main>` the `main-content` id.
- 2026-11-30 — Jekyll parses YAML front matter before Liquid, so `{{ ... }}` in front matter breaks the build; keep service copy in `_services/*.md` front matter and read it anywhere via `site.services` (`site.data` cannot read page front matter).
- 2026-12-02 — Booking CTA URL lives in `_config.yml` as `booking_url` (with `booking_cta_label` and `booking_offer`); swap the Cal.com / Google Calendar placeholder without touching templates.
- 2026-12-02 — Case studies must stay anonymized (no employer/client names, internal systems, exact account counts, or identifying links); mark quantified outcomes with `<!-- PENDING CLEARANCE: ... -->` until Henrique confirms.
