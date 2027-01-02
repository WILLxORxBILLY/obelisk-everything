#!/bin/bash
# run 87: report folder, notes in older runs, sums, replay in the published folder
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
perl -0pi w87/fix6.pl rings/README.md reader/README.md grain/README.md || exit 1
cp w87/Forced.lean w87/Forced.log forced/
(cd forced && node page.mjs) || exit 1
for f in "$W/related/ELLIS-short.md" "$S/list/SHORT.md"; do
  perl w87/fix_short_77.pl < "$f" > w87/sh.txt && cp w87/sh.txt "$f" && echo "short ok"
done
grep -q "Ellis session, run 87" "$W/SHARED.md" || cat w87/shared.txt >> "$W/SHARED.md"
for n in forced rings reader grain; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "../w87/sums_$n"; cp "../w87/sums_$n" SHA256SUMS
  mkdir -p "$W/closure/$n"; cp -r . "$W/closure/$n/"
  (cd "$W/closure/$n" && sha256sum -c SHA256SUMS --quiet && echo "sums ok $n")
done
cd "$W/closure/forced" || exit 1
time OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 112 bash replay.sh < /dev/null
echo "exit $?"
cd "$S/joint/wt" && git status --short
