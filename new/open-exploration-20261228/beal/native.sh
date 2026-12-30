set -eu
cd "$(dirname "$0")"
: "${B:?Build the evaluator per ../REPLAY.md}"
dir=$(mktemp -d)
lean -DwarningAsError=true Count.lean
pin=d92abba426b55635cc47e15e88d22c280556e9bf
for f in QuarterTurn B16SevenAll; do
    echo "$f" "$(git rev-parse "$pin:beal-pickup-20261223/lean/$f.lean")"
    git show "$pin:beal-pickup-20261223/lean/$f.lean" > "$dir/$f.lean"
    lean -DwarningAsError=true "$dir/$f.lean"
done
python3 -B Native.py "$dir" > "$dir/out"
sed "s|$dir/||g" "$dir/out"
