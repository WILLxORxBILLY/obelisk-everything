#!/bin/bash
# run 88, second part: report, sums, replay in the published folder
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint" || exit 1
grep -q "few_meanings" time/README.md || perl -0pi w88/fix_time.pl time/README.md || exit 1
grep -q "Carried" time/replay.sh || perl -0pi w88/fix_replay.pl time/replay.sh || exit 1
grep -q "2612.04409" forced/README.md || perl -0pi w88/fix_novel.pl forced/README.md || exit 1
grep -q "few_meanings" "$W/SHARED.md" || perl -0pi w88/fix_shared.pl "$W/SHARED.md" || exit 1
for f in "$W/related/ELLIS-short.md" "$S/list/SHORT.md"; do
  grep -q "though things are made without end" "$f" || perl -0pi -e 's/so no row of acts on a finite register makes a reading grow\. If so news stays small/so no row of acts on a finite register makes a reading grow. From a finite start this holds though things are made without end, once nothing new is meant. If so news stays small/ or die 1' "$f" || exit 1
done
cp w88/Carried.lean w88/Carried.log w88/full.mjs w88/full.log w88/five.log w88/beat.mjs time/
for n in time forced; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "../w88/sums_$n"; cp "../w88/sums_$n" SHA256SUMS
  cp -r . "$W/closure/$n/"
  (cd "$W/closure/$n" && sha256sum -c SHA256SUMS --quiet && echo "sums ok $n")
done
cd "$W/closure/time" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 100 bash replay.sh < /dev/null > "$S/joint/w88/replay.out"; r=$?
cat "$S/joint/w88/replay.out"
echo "exit $r, ok lines: $(grep -c '^ok' "$S/joint/w88/replay.out")"
[ "$r" = 0 ] || exit 1
cd "$S/joint/wt" && git status --short
sed 's#-F ../w88/msg.txt#-F ../w88/msg2.txt#' ../w88/push.sh > ../w88/push2.sh
bash ../w88/push2.sh
