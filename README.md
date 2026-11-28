# hpettenuci.github.io
Personal Website

## Deployment notes (Phase 0 pre-flight, 2026-11-28)

- The custom domain `www.pettenuci.com` is configured in GitHub Pages: the default `henrique-pettenuci.github.io` domain 301-redirects to it, the apex redirects to `www`, and the latest Actions deployment succeeded. DNS is Cloudflare-proxied in front of GitHub Pages; HTTPS works at the edge. Direct GitHub origin currently serves the `*.github.io` certificate, so enable "Enforce HTTPS" in Pages settings if the Cloudflare proxy is ever removed.
- Publishing uses a custom GitHub Actions workflow, so a repository `CNAME` file is ignored and not required by GitHub Pages. No `CNAME` file is added; re-verify the domain at the final deployment smoke test (Phase 4).
- `Gemfile.lock` is committed and was generated with Ruby 3.3.14 / Bundler 2.5.22 to match the workflow's `ruby-version: "3.3"`. Regenerate it after dependency changes, notably when `just-the-docs` is added in Phase 3.
- The local system Ruby is 2.6.10, so use a Ruby 3.3 container for builds, e.g. `docker run --rm --user "$(id -u):$(id -g)" -e HOME=/tmp -e BUNDLE_USER_HOME=/tmp/.bundle -e BUNDLE_PATH=/tmp/bundle -v "$PWD":/site -w /site ruby:3.3 sh -c 'bundle install && bundle exec jekyll build --destination /tmp/_site'`.
