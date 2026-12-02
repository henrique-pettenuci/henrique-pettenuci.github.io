#!/usr/bin/env bash
# Build main site + docs into .build-check using Docker Ruby 3.3.
# Does not modify Gemfile, _config.yml, or the deploy workflow.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

if ! command -v docker >/dev/null 2>&1; then
  echo "error: docker is required for the Ruby 3.3 build (see CLAUDE.md / AGENTS.md)" >&2
  exit 1
fi

rm -rf .build-check

docker run --rm --user "$(id -u):$(id -g)" \
  -e HOME=/tmp \
  -e BUNDLE_USER_HOME=/tmp/.bundle \
  -e BUNDLE_PATH=/tmp/bundle \
  -v "$ROOT":/site \
  -w /site \
  ruby:3.3 \
  sh -c 'bundle install && \
         bundle exec jekyll build --destination .build-check && \
         bundle exec jekyll build --source docs --destination .build-check/docs'

echo "OK: built into .build-check/ (not tracked). Preview:"
echo "  python3 -m http.server 8000 --directory .build-check"
