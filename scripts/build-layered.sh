#!/bin/sh
# Regenerates skills/neubrutalism/base.layered.css from base.css. Run it after every edit to base.css.
# Tokens and element resets go in @layer base (where Tailwind's preflight lives), the rest in @layer components,
# so Tailwind utilities still win. Optional arg: an absolute output path (scripts/check-css.sh uses it).
set -e
cd "$(dirname "$0")/../skills/neubrutalism"
marker='^\/\* ---------- COMPONENTS ---------- \*\/$'
[ "$(grep -c "$marker" base.css)" = 1 ] || { echo "base.css needs exactly one COMPONENTS marker" >&2; exit 1; }
{
  echo '/* GENERATED from base.css by scripts/build-layered.sh. Do not edit by hand.'
  echo '   base.css split into cascade layers, for restyling a whole existing app (Tailwind utilities still win). */'
  echo '@layer base {'
  sed "/$marker/,\$d" base.css
  echo '}'
  echo '@layer components {'
  sed -n "/$marker/,\$p" base.css
  echo '}'
} > "${1:-base.layered.css}"
