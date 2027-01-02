#!/usr/bin/env bash
# Set up a Lake project with the atlas's Lean files exactly as tracked at 4d1935e22, Mathlib v4.15.0 from the prebuilt cache.
set -u
source ../lean/env.sh
P=$X6/lean/proj
R=$(git rev-parse --show-toplevel)
C=4d1935e22
cd $P || exit 1
for f in lakefile.toml lean-toolchain Obelisk.lean; do git -C $R show $C:deep-pass-20261222/visual-atlas/lean/$f > $P/$f; done
mkdir -p Obelisk
for f in $(git -C $R ls-tree --name-only $C deep-pass-20261222/visual-atlas/lean/Obelisk/); do b=$(basename $f); git -C $R show $C:$f > Obelisk/$b; done
sha256sum Obelisk/*.lean Obelisk.lean lakefile.toml lean-toolchain
echo "df before clone:"; df -h / | tail -1
mkdir -p .lake/packages
clone() { # name url rev
  local d=.lake/packages/$1
  if [ -d $d/.git ] && [ "$(git -C $d rev-parse HEAD 2>/dev/null)" = "$3" ]; then echo "have $1"; return; fi
  rm -rf $d; mkdir -p $d
  git -C $d init -q && git -C $d remote add origin $2 && git -C $d fetch -q --depth 1 origin $3 && git -C $d checkout -q FETCH_HEAD && echo "cloned $1 at $(git -C $d rev-parse HEAD)"
}
MREV=$(git ls-remote https://github.com/leanprover-community/mathlib4 'refs/tags/v4.15.0^{}' | cut -f1)
[ -z "$MREV" ] && MREV=9837ca9d65d9de6fad1ef4381750ca688774e608
echo "mathlib v4.15.0 commit: $MREV"
clone mathlib https://github.com/leanprover-community/mathlib4 $MREV
python3 - "$P" "$MREV" <<'PY'
import json, sys, os
P, rev = sys.argv[1], sys.argv[2]
m = json.load(open(os.path.join(P, '.lake/packages/mathlib/lake-manifest.json')))
pk = [{"url": "https://github.com/leanprover-community/mathlib4", "type": "git", "subDir": None, "scope": "", "rev": rev, "name": "mathlib", "manifestFile": "lake-manifest.json", "inputRev": "v4.15.0", "inherited": False, "configFile": "lakefile.lean"}]
for p in m["packages"]:
    q = dict(p); q["inherited"] = True; pk.append(q)
out = {"version": m["version"], "packagesDir": ".lake/packages", "packages": pk, "name": "obelisk-results", "lakeDir": ".lake"}
json.dump(out, open(os.path.join(P, 'lake-manifest.json'), 'w'), indent=1)
for p in m["packages"]:
    print(p["name"], p["url"], p["rev"])
PY
ls .lake/packages/mathlib/lakefile.* 
python3 -c "
import json;m=json.load(open('$P/lake-manifest.json'))
for p in m['packages'][1:]: print(p['name'],p['url'],p['rev'])" | while read n u r; do clone $n $u $r; done
echo "df after clone:"; df -h / | tail -1
echo "== lake exe cache get"; time lake exe cache get 2>&1 | tr '\r' '\n' | grep -v 'Downloaded:' | tail -30
echo "exit ${PIPESTATUS[0]}"
echo "df after cache:"; df -h / | tail -1
ls .lake/packages/mathlib/.lake/build/lib/Mathlib.olean && echo "Mathlib.olean present"
