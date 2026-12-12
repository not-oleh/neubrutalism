#!/bin/sh
# Fails if any copy of base.css has drifted: base.scoped.css, base.layered.css, or an example page that inlines base.css.
cd "$(dirname "$0")/.."
status=0
tmp=$(mktemp)
scripts/build-scoped.sh "$tmp"
cmp -s "$tmp" skills/neubrutalism/base.scoped.css || { echo "stale: skills/neubrutalism/base.scoped.css (run scripts/build-scoped.sh)"; status=1; }
scripts/build-layered.sh "$tmp"
cmp -s "$tmp" skills/neubrutalism/base.layered.css || { echo "stale: skills/neubrutalism/base.layered.css (run scripts/build-layered.sh)"; status=1; }
rm -f "$tmp"
python3 - <<'PY' || status=1
import glob, sys
base = open('skills/neubrutalism/base.css').read()
header = base.splitlines()[0]
stale = [f for f in sorted(glob.glob('examples/**/*.html', recursive=True))
         if header in (t := open(f).read()) and base not in t]  # pages that inline base.css must hold it verbatim
for f in stale: print(f'stale: {f} (re-inline skills/neubrutalism/base.css)')
sys.exit(1 if stale else 0)
PY
[ $status = 0 ] && echo "ok: all base.css copies match"
exit $status
