#!/bin/bash
# run 88: report folder, note in run 87, sums, replay in the published folder
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
grep -q "Three kinds of news, by the same" time/atlas.src.html || perl -0pi w88/fix_page.pl time/atlas.src.html || exit 1
grep -q "Run 88" forced/README.md || perl -0pi w88/fix_forced.pl forced/README.md || exit 1
bash w88/build.sh || exit 1
for f in "$W/related/ELLIS-short.md" "$S/list/SHORT.md"; do
  grep -q "closure/time/README.md" "$f" || { perl w88/fix_short_77.pl < "$f" > w88/sh.txt && cp w88/sh.txt "$f" && echo "short ok"; }
done
grep -q "Ellis session, run 88" "$W/SHARED.md" || cat w88/shared.txt >> "$W/SHARED.md"
for n in time forced; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "../w88/sums_$n"; cp "../w88/sums_$n" SHA256SUMS
  mkdir -p "$W/closure/$n"; cp -r . "$W/closure/$n/"
  (cd "$W/closure/$n" && sha256sum -c SHA256SUMS --quiet && echo "sums ok $n")
done
cd "$W/closure/time" || exit 1
time OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 100 bash replay.sh < /dev/null
echo "exit $?"
cd "$S/joint/wt" && git status --short
