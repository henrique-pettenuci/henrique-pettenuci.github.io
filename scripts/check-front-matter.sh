#!/usr/bin/env bash
# Lightweight YAML front-matter sanity checks (no Ruby/Jekyll required).
# Does not replace a full Docker build — catches common agent mistakes early.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

errors=0
warnings=0

fail() {
  echo "FAIL: $*" >&2
  errors=$((errors + 1))
}

warn() {
  echo "WARN: $*" >&2
  warnings=$((warnings + 1))
}

front_matter() {
  awk 'NR==1 && /^---$/ {next} /^---$/ {exit} {print}' "$1"
}

check_file() {
  local file="$1"
  local required_layout="${2:-}"

  if [[ ! -f "$file" ]]; then
    fail "missing file $file"
    return
  fi

  if ! head -n 1 "$file" | grep -qx -- '---'; then
    fail "$file: missing opening --- front matter"
    return
  fi

  local fm
  fm="$(front_matter "$file")"

  # Liquid in front matter breaks Jekyll (YAML is parsed first).
  if printf '%s\n' "$fm" | grep -q '{{'; then
    fail "$file: Liquid {{ }} found in front matter (Jekyll parses YAML before Liquid)"
  fi

  # Unquoted scalar containing ": " often raises "mapping values are not allowed".
  while IFS= read -r line; do
    [[ "$line" =~ ^[[:space:]]*# ]] && continue
    [[ "$line" =~ ^[[:space:]]*$ ]] && continue
    # Skip keys whose value already starts with a quoting/flow indicator.
    if printf '%s\n' "$line" | grep -Eq '^[[:space:]]*[A-Za-z0-9_]+:[[:space:]]+["'\''\[\{>]'; then
      continue
    fi
    # Flag bare scalars that embed ": " (common agent footgun for descriptions).
    if printf '%s\n' "$line" | grep -Eq '^[[:space:]]*[A-Za-z0-9_]+:[[:space:]]+.*:[[:space:]]'; then
      fail "$file: possible unquoted ': ' in front matter line: $line"
    fi
  done <<< "$fm"

  if [[ -n "$required_layout" ]]; then
    if [[ "$required_layout" == "case-study|project" ]]; then
      if ! printf '%s\n' "$fm" | grep -Eq '^layout:[[:space:]]*(case-study|project)[[:space:]]*$'; then
        fail "$file: expected layout case-study or project"
      fi
    elif ! printf '%s\n' "$fm" | grep -Eq "^layout:[[:space:]]*${required_layout}[[:space:]]*$"; then
      fail "$file: expected layout: $required_layout"
    fi
  fi
}

echo "Checking services…"
for f in _services/*.md; do
  check_file "$f"
  fm="$(front_matter "$f")"
  for key in name slug nav_order short_description description; do
    if ! printf '%s\n' "$fm" | grep -Eq "^${key}:"; then
      fail "$f: missing key '$key'"
    fi
  done
done

echo "Checking case studies (_projects)…"
for f in _projects/*.md; do
  check_file "$f" "case-study|project"
  fm="$(front_matter "$f")"
  for key in name description; do
    if ! printf '%s\n' "$fm" | grep -Eq "^${key}:"; then
      fail "$f: missing key '$key'"
    fi
  done
  # Soft anonymity smells — warn so main can pass while a sibling anonymization PR lands.
  if grep -Eiq 'incident\.io|idlc-framework|backstage\.io' "$f"; then
    warn "$f: possible client/product fingerprint — see writing-anonymized-case-study skill / open anonymity PR"
  fi
done

echo "Checking posts…"
for f in _posts/*; do
  [[ -f "$f" ]] || continue
  check_file "$f" "post"
  base="$(basename "$f")"
  if [[ ! "$base" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}- ]]; then
    fail "$f: filename must start with YYYY-MM-DD-"
  fi
done

if [[ "$errors" -gt 0 ]]; then
  echo "Front-matter check failed with $errors issue(s), $warnings warning(s)." >&2
  exit 1
fi

echo "OK: front-matter sanity checks passed ($warnings warning(s))."
