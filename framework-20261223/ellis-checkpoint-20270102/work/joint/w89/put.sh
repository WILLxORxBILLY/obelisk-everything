#!/bin/bash
# run 89: page, report folder, note in run 88, shared ledger, short list, replay in the published folder
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint/four" || exit 1
grep -q "of\[2,5,4,3\]" atlas.src.html || perl -0pi ../w89/fix_page.pl atlas.src.html check_page.mjs || exit 1
node page.mjs || exit 1
cp ../w89/Four.lean ../w89/Four.log .
cd "$S/joint" || exit 1
grep -q "Run 89" time/README.md || perl -0pi -e 's/(Something in the core must ask for one of these\. That is the question to force now\.)/$1\n\n**Run 89 (`..\/four\/README.md`): four is squeezed from two sides, with one hole.** Below four, lengths have nothing of their own to tell. Above, pasts miss each other, if the start is made of links. If it is made of places, they do not./ or die 1' time/README.md || exit 1
for f in "$W/related/ELLIS-short.md" "$S/list/SHORT.md"; do
  grep -q "closure/four/README.md" "$f" || { perl w89/fix_short_77.pl < "$f" > w89/sh.txt && cp w89/sh.txt "$f" && echo "short ok"; }
done
grep -q "Ellis session, run 89" "$W/SHARED.md" || cat w89/shared.txt >> "$W/SHARED.md"
for n in four time; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "../w89/sums_$n"; cp "../w89/sums_$n" SHA256SUMS
  mkdir -p "$W/closure/$n"; cp -r . "$W/closure/$n/"
  (cd "$W/closure/$n" && sha256sum -c SHA256SUMS --quiet && echo "sums ok $n")
done
cd "$W/closure/four" || exit 1
time OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 105 bash replay.sh < /dev/null > "$S/joint/w89/replay.out"; r=$?
cat "$S/joint/w89/replay.out"
echo "exit $r, ok lines: $(grep -c '^ok' "$S/joint/w89/replay.out")"
cd "$S/joint/wt" && git status --short
