O=/tmp/claude-0/s/503938981348/scratchpad/oblwork/oblbuild/rust/target/release/obelisk-lang; T=/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92
for p in "$@"; do f=$(basename $p .obl); n=0; false_=0; other=0
 for i in $(grep -n '^prove\|^refute' $p | cut -d: -f1); do sed "${i}s/^prove /XX /;${i}s/^refute /prove /;${i}s/^XX /refute /" $p > $T/flip_$f.obl; m=$($O run $T/flip_$f.obl 2>&1 >/dev/null); c=$?; n=$((n+1)); if [ $c = 0 ]; then echo "ACCEPTED $f line $i"; elif echo "$m" | grep -qi "parse error\|undefined\|unknown\|duplicate\|retired"; then other=$((other+1)); echo "$f line $i: $m" | head -1; else false_=$((false_+1)); last=$m; fi; done
 echo "$f: $n flipped, $false_ refused as false, $other not read | $(echo "$last" | head -1 | cut -c1-150)"; rm -f $T/flip_$f.obl; done
