set -euo pipefail
base=$OUT
for k in 0 14 71;do
    d="$base/native/$k"
    mkdir -p "$d"
    OUT="$d" python3 -B compile.py "$1" "$k" "$base" >"$d/build.log"
    tail -1 "$d/build.log"
    OUT="$d" python3 -B verify_clock.py "$1" "$k" "$base" |tee "$d/verify.log"
done
