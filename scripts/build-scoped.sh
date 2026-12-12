#!/bin/sh
# Regenerates skills/neubrutalism/base.scoped.css from base.css. Run it after every edit to base.css.
# Optional arg: an absolute output path (scripts/check-css.sh uses it to compare without writing).
set -e
cd "$(dirname "$0")/../skills/neubrutalism"
{
  echo '/* GENERATED from base.css by scripts/build-scoped.sh. Do not edit by hand.'
  echo '   base.css scoped to .nb, for a new UI inside an existing app: nothing outside .nb changes. */'
  grep '^@keyframes' base.css # keyframes stay global: they are not valid inside @scope
  echo '@scope (.nb) {'
  grep -v '^@keyframes' base.css | sed \
    -e 's/:root {/:scope {/' \
    -e 's/^\( *\)body {/\1:scope {/' \
    -e 's/\[data-theme="dark"\]/:is(:scope[data-theme="dark"], [data-theme="dark"] :scope)/g'
  echo '}'
} > "${1:-base.scoped.css}"
