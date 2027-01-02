#!/bin/bash
# puts the additions to runs 82 and 83 in place, makes the sums again, runs the replay of run 82
S=/tmp/claude-0/s/918595366302/scratchpad
W="$S/joint/wt/framework-20261223"
cd "$S/joint/w83" || exit 1
cp Rings2.lean ../rings/Rings.lean; cp Rings2.log ../rings/Rings.log
cp netrings2.lean ../rings/netrings.lean; cp netrings2.log ../rings/netrings.log
perl -0pi fixr82.pl ../rings/README.md || exit 1
perl -0pi fixr83.pl ../twins/README.md || exit 1
perl -0pi fixsh.pl "$W/SHARED.md" || exit 1
for n in rings twins; do
  cd "$S/joint/$n" || exit 1
  find . -type f ! -name SHA256SUMS | sed 's#^\./##' | sort | xargs sha256sum > "$S/joint/w83/sums_$n"
  cp "$S/joint/w83/sums_$n" SHA256SUMS
  cp -r . "$W/closure/$n/"
  (cd "$W/closure/$n" && sha256sum -c SHA256SUMS --quiet && echo "sums ok $n")
done
cd "$W/closure/rings" || exit 1
OBL="$S/oblbuild/rust/target/release/obelisk-lang" LEAN_BIN="$S/lean/lean-4.15.0-linux/bin" MATHPROJ="$S/lean/mathlib" timeout 105 bash replay.sh < /dev/null
echo "exit $?"
cd "$S/joint/wt" && git status --short
