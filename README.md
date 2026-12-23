# Pettenuci Consulting website

Jekyll site for [www.pettenuci.com](https://www.pettenuci.com/). The main site uses Minima with local overrides; the free-resources area at `/docs/` is a separate Jekyll build using `just-the-docs`, mounted under the same domain.

For Cursor agent instructions, rules, and gotchas, see [`AGENTS.md`](AGENTS.md) and `.cursor/`.

## Local builds

Use Ruby 3.3. The system Ruby (2.6) does not build this site. `Gemfile.lock` is committed and was generated with Ruby 3.3.14 / Bundler 2.5.22 to match the workflow's `ruby-version: "3.3"`; regenerate it in the Ruby 3.3 container after any dependency change and commit the result.

From the repository root, run both builds together:

```sh
rm -rf .build-check
docker run --rm --user "$(id -u):$(id -g)" \
  -e HOME=/tmp -e BUNDLE_USER_HOME=/tmp/.bundle -e BUNDLE_PATH=/tmp/bundle \
  -v "$PWD":/site -w /site ruby:3.3 \
  sh -c 'bundle install && \
         bundle exec jekyll build --destination .build-check && \
         bundle exec jekyll build --source docs --destination .build-check/docs'
```

The main build ignores `docs/` (via `exclude` in `_config.yml`); the second build writes to `.build-check/docs`, mirroring the published layout. Build to the in-repo `.build-check` directory rather than a second host-mounted temp directory, which can fail with `EACCES`. The docs build prints Dart Sass deprecation warnings from `just-the-docs`; those are expected and do not fail the build.

To preview the combined output:

```sh
python3 -m http.server 8000 --directory .build-check
```

Open `http://localhost:8000/` for the main site and `http://localhost:8000/docs/` for resources. This is a static preview — rebuild after edits. Remove `.build-check/` when finished; it is not tracked.

## Publishing

Production still publishes only through `.github/workflows/jekyll-gh-pages.yml`:

- A push to `main`, or a manual `workflow_dispatch` run, triggers the workflow on `ubuntu-latest`.
- With `JEKYLL_ENV=production`, it runs `bundle exec jekyll build --destination ./_site`, then `bundle exec jekyll build --source docs --destination ./_site/docs`.
- The combined `./_site` artifact is uploaded with `actions/upload-pages-artifact@v3` and deployed by `actions/deploy-pages@v4`.

Do not deploy by copying files manually or by adding a repository `CNAME`. The custom domain `www.pettenuci.com` is configured in GitHub Pages: the default `henrique-pettenuci.github.io` domain 301-redirects to it, and the apex redirects to `www`. DNS is Cloudflare-proxied in front of Pages, so HTTPS works at the edge; direct GitHub origin currently serves the `*.github.io` certificate, so enable **Enforce HTTPS** in Pages settings if the Cloudflare proxy is ever removed. With a custom Actions deployment, a repository `CNAME` file is ignored and not required. Re-verify the domain at the final deployment smoke test.

### Cloudflare Pages (disabled)

`.github/workflows/cloudflare-pages.yml` builds the same combined `./_site` (Ruby 3.3, main site then `docs/` into `./_site/docs`) and uploads it with Wrangler direct upload. It is **disabled for automatic deploys**: the only trigger is `workflow_dispatch`, so a push to `main` cannot run it. GitHub Pages stays the live deploy. Leave DNS, the GitHub Pages workflow, and repository visibility unchanged until an explicit cutover.

Required before a manual run can succeed (do not commit real values):

| Name | Where | Purpose |
| --- | --- | --- |
| `CLOUDFLARE_API_TOKEN` | repository secret | API token with **Account → Cloudflare Pages → Edit** |
| `CLOUDFLARE_ACCOUNT_ID` | repository secret | Cloudflare account ID |
| `YOUR_PAGES_PROJECT` | placeholder in the workflow `env` | Replace with the Pages project name |

Create the Pages project as **Direct Upload** (not Git integration) with production branch `main`. `--branch=main` must match that production branch, or Wrangler records a preview and the production alias stays unchanged.

To enable later, after secrets, the real project name, and a successful `*.pages.dev` smoke test:

1. Replace `YOUR_PAGES_PROJECT` in `.github/workflows/cloudflare-pages.yml`.
2. Add a `push` trigger for `main` next to `workflow_dispatch` (same shape as the Pages workflow).
3. Keep `.github/workflows/jekyll-gh-pages.yml` as the live deploy until DNS is switched in a separate change. Do not merge a DNS or Pages-disable step into the enablement of this workflow.

## Where to add content

### Practices / services

Add `_services/<slug>.md` (for example `_services/platform-cloud.md`). The filename drives the URL `/services/<slug>/` through the collection permalink in `_config.yml`. Copy an existing file and keep its front matter fields: `name`, `slug`, `nav_order`, `short_description`, `symptom`, `capabilities`, `formats`, `deliverables`, `related`, `description`, `featured`. The layout defaults to `service`.

The homepage practice cards and `/services/` index read `site.services` and sort by `nav_order`, so a new file appears automatically. `related` holds other service slugs for cross-links. Keep the three approved engagement formats (advisory retainer, scoped delivery project, embedded leadership) and the exact boundary statement used on existing service pages. If a slug changes, update `related` values and any links pointing to the old URL, and add a redirect stub if the old URL was public.

### Case studies

Add `_projects/<slug>.md` — the filename drives `/case-studies/<slug>/`. Follow the existing front matter: `name`, `description`, `client_context`, `challenge`, `approach`, `outcome`, `metrics`, `services`, `role`, `technologies`, `featured`. The `/case-studies/` index lists every entry sorted by name; `featured: true` surfaces an entry in the homepage's selected case studies. Use `services` slugs to cross-link practices.

If a page moves from an old `/projects/<slug>/` URL, leave a redirect stub under `projects/`, for example:

```yaml
---
layout: redirect
permalink: /projects/<slug>/
redirect_to: /case-studies/<slug>/
sitemap: false
---
```

Keep the no-endorsement disclaimer from `_data/organizations.yml` visible: named organizations describe past professional experience, not current clients or affiliations.

### Docs / free resources

`docs/` is its own Jekyll site: `docs/_config.yml` sets `baseurl: /docs` and the `just-the-docs` theme. The main build ignores it.

- Landing page: `docs/index.md` with `permalink: /`.
- New section: `docs/<section>/index.md` with `title`, `description`, `nav_order`, and `permalink: /<section>/`. Current sections are `guides`, `templates`, `checklists`, and `glossary`.
- New page inside a section: `docs/<section>/<page>.md` with `title`, `description`, `parent: <exact section title>`, `nav_order`, and `permalink`. See `docs/guides/sample-guide.md`.
- In docs content, use `{{ '/guides/' | relative_url }}`-style links so `/docs/` is preserved. `aux_links` in `docs/_config.yml` are emitted verbatim, so links back to the main site must be absolute.
- Branding belongs in `docs/_sass/color_schemes/pettenuci.scss` and `docs/_sass/custom/custom.scss`; `just-the-docs` 0.12 ignores a root-level `docs/_sass/custom.scss`. Header/footer overrides live in `docs/_includes/`.

### Other content

- Insights: add `_posts/YYYY-MM-DD-slug.md`; keep the filename date in sync with the `date` front matter. Existing post URLs are unchanged, and `/insights/` lists posts automatically.
- Top-level pages: add a lowercase hyphenated `*.markdown` file at the root. Add it to `_data/navigation.yml` only if it belongs in the main nav.
- Shared copy and strips: `_data/organizations.yml`, `_data/process.yml`, `_data/resources.yml`, and `_data/experience.yml`.

## Before you finish

1. Run both local builds; confirm there are no Liquid or Sass errors.
2. Review `git diff` and remove `.build-check/` — no generated output belongs in a commit.
3. Check new permalinks, redirect targets, nav links, and the sitemap; spot-check mobile widths and light/dark mode.
