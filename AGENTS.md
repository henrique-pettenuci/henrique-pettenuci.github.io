# Agent instructions

This repository's canonical build/deploy guide is [`CLAUDE.md`](CLAUDE.md). Read it before making changes. When you discover a non-obvious build/deploy trap, add a dated line under **Gotchas** in `CLAUDE.md`.

This file is the practical onboarding map for Cursor agents: stack, layout, content rules, booking config, and where deeper skills live. Prefer docs/scripts over changing `Gemfile`, `_config.yml`, or `.github/workflows/` — ask first per `CLAUDE.md`.

## Stack

- **Site:** Jekyll 4 static site (Minima theme with local `_sass` / `_layouts` / `_includes` overrides).
- **Deploy:** Custom GitHub Actions workflow `.github/workflows/jekyll-gh-pages.yml` (Ruby 3.3, `JEKYLL_ENV=production`) → GitHub Pages.
- **Domain:** `www.pettenuci.com` behind Cloudflare. Do not add a repository `CNAME`.
- **Docs area:** Separate Jekyll build under `docs/` using `just-the-docs`, published at `/docs/`.
- **Ruby:** Builds must use Ruby 3.3. Local system Ruby 2.6 is unreliable for this site.

## Run and preview locally

Preferred path (Docker Ruby 3.3). Build to in-repo `.build-check` — a second host-mounted temp dir can fail with `EACCES`:

```sh
./scripts/check-site.sh
# or manually:
rm -rf .build-check
docker run --rm --user "$(id -u):$(id -g)" \
  -e HOME=/tmp -e BUNDLE_USER_HOME=/tmp/.bundle -e BUNDLE_PATH=/tmp/bundle \
  -v "$PWD":/site -w /site ruby:3.3 \
  sh -c 'bundle install && \
         bundle exec jekyll build --destination .build-check && \
         bundle exec jekyll build --source docs --destination .build-check/docs'
```

Static preview (rebuild after edits):

```sh
python3 -m http.server 8000 --directory .build-check
```

Open `http://localhost:8000/` and `http://localhost:8000/docs/`. Remove `.build-check/` before committing.

**Container gotchas** (also in `CLAUDE.md`):

- Pass `--user "$(id -u):$(id -g)"` and set `HOME` / `BUNDLE_*` under `/tmp` so Bundler can write.
- Keep the CSS cache-buster in `_includes/head.html` (`?v={{ site.time | date: "%Y%m%d%H%M" }}`).
- Docs build may print Dart Sass deprecation warnings from `just-the-docs`; expected, not a failure.
- Never commit `_site/`, `.jekyll-cache/`, `.sass-cache/`, `vendor/`, or `.build-check/`.

Front-matter / YAML sanity without a full build:

```sh
./scripts/check-front-matter.sh
```

## Folder structure

| Path | Purpose |
| --- | --- |
| `*.markdown` (root) | Top-level pages (`index`, `about`, `services`, `contact`, legal, redirects) |
| `_services/` | Practice pages → `/services/:name/` |
| `_projects/` | Case studies → `/case-studies/:name/` (collection name is still `projects`) |
| `_posts/` | Insights → `/insights/` listing + post permalinks |
| `_layouts/`, `_includes/` | Main-site Liquid overrides |
| `_sass/minima.scss`, `_sass/minima/` | Design tokens and component styles |
| `_data/` | Nav, process, resources, organizations, experience |
| `docs/` | Free-resources Jekyll site (`just-the-docs`) |
| `projects/` | Legacy `/projects/...` redirect stubs |
| `_drafts/` | Legacy CV/experience prose — reuse, do not delete |
| `.cursor/rules/` | Always-on / path-scoped Cursor rules |
| `.cursor/skills/` | Deeper workflows (design system, case-study writing) |
| `scripts/` | Local check helpers (no CI change) |

Generated / do not edit by hand: `_site/`, `.jekyll-cache/`, `.sass-cache/`, theme gem files. `Gemfile.lock` is committed and regenerated deliberately in Ruby 3.3.

## Content conventions

### Services (`_services/<slug>.md`)

Front matter: `name`, `slug`, `nav_order`, `short_description`, `symptom`, `capabilities`, `formats`, `deliverables`, `related`, `description`, `featured`. Quote values that contain `: `. Layout defaults to `service`. Homepage and `/services/` read `site.services` sorted by `nav_order`. Keep the three engagement formats: advisory retainer, scoped delivery project, embedded leadership. `related` holds other service slugs.

### Case studies (`_projects/<slug>.md`)

Front matter: `name`, `description`, `client_context`, `challenge`, `approach`, `outcome`, `metrics`, `services`, `role`, `technologies`, `featured`. Layout: prefer `case-study` when available. Filename drives `/case-studies/<slug>/`. Cross-link practices via `services` slugs. **Always anonymize** — see Guardrails and skill `writing-anonymized-case-study`.

### Posts (`_posts/YYYY-MM-DD-slug.md`)

Front matter: `layout: post`, `title`, `date`, `categories`, `tags`. Filename date must match `date`. Voice: first person, technically precise, conversational — DevOps/SRE peers.

### Voice and claims

- Do not introduce employer names into career narrative pages (`about.markdown`, `experience.markdown`, founder copy) unless Henrique explicitly asks.
- Do not silently rewrite or delete existing writing; ask first when a change alters stated experience or claims.
- Internal links: `{{ '/path/' | relative_url }}` — never hardcode the domain or assume `baseurl`.

## Booking settings (`_config.yml`)

Primary conversion is a book-a-call CTA driven from site config (intended keys; may land via a sibling PR if not yet on `main`):

```yaml
booking_url: "https://cal.com/YOUR-HANDLE/intro"   # replace placeholder before publish
booking_cta_label: "Book a 30-min intro call"
booking_offer: "Cloud Cost & Reliability Assessment"  # name the offer; never put a price
```

Wire CTAs through `site.booking_url` / `site.booking_cta_label` / `site.booking_offer` (header, hero, `_includes/cta.html`, contact). Email and LinkedIn stay secondary. Until these keys exist on the active base branch, keep documenting them as intended and avoid inventing a second CTA pattern.

## Guardrails (non-negotiable)

1. **Case studies stay anonymized** — no employer or client names, product fingerprints, or unique public URLs that identify the org. Prefer sector + constraint language ("regulated payments platform", "multi-account AWS estate").
2. **No prices on the site** — no retainers, day rates, package fees, or "from $X". Name the offer; scope price on the call.
3. **Book-a-call CTA stays primary** — do not demote booking in favor of email-only or generic "contact us" as the main action on marketing surfaces.
4. Ask before changing dependencies, `_config.yml`, or the workflow; before deleting files; or before touching unrelated dirty work.
5. Conventional Commits; no force-push / history rewrite on `main`.

## Skills to load

| Skill | When |
| --- | --- |
| `.cursor/skills/web-design/SKILL.md` | Visual / layout / SCSS / page-composition work; review checklist before design PRs |
| `.cursor/skills/writing-anonymized-case-study/SKILL.md` | Adding or editing case studies under `_projects/` |

## Commits and verify

- Conventional Commits: `<type>(optional scope): <imperative summary>` — subject lowercase, ~72 chars.
- Before claiming done: no Liquid/Sass errors; no generated artifacts staged; permalinks and nav still resolve. Full details in `CLAUDE.md` and `README.md`.
