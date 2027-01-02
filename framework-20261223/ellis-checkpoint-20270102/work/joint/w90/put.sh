#!/bin/bash
# run 90: page, report folder, notes in run 89, shared ledger, short list, replay in the published folder
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint/start" || exit 1
grep -q 'class="legend"' atlas.src.html || perl -0pi ../w90/fix_page.pl atlas.src.html page.mjs || exit 1
bash ../w90/build.sh || exit 1
cd "$S/joint" || exit 1
grep -q "Run 90" four/README.md || perl -0pi w90/fix_four.pl four/README.md || exit 1
for f in "$W/related/ELLIS-short.md" "$S/list/SHORT.md"; do
  grep -q "closure/start/README.md" "$f" || { perl w90/fix_short_77.pl < "$f" > w90/sh.txt && cp w90/sh.txt "$f" && echo "short ok"; }
done
grep -q "Ellis session, run 90" "$W/SHARED.md" || cat w90/shared.txt >> "$W/SHARED.md"
for n in start four; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "../w90/sums_$n"; cp "../w90/sums_$n" SHA256SUMS
  mkdir -p "$W/closure/$n"; cp -r . "$W/closure/$n/"
  (cd "$W/closure/$n" && sha256sum -c SHA256SUMS --quiet && echo "sums ok $n")
done
cd "$W/closure/start" || exit 1
time OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 85 bash replay.sh < /dev/null > "$S/joint/w90/replay.out"; r=$?
cat "$S/joint/w90/replay.out"
echo "exit $r, ok lines: $(grep -c '^ok' "$S/joint/w90/replay.out")"
cd "$S/joint/wt" && git status --short
