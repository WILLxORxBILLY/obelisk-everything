set -eu
a=${1:?absolute path to archive}
tmp=$(mktemp -d)
sh port.sh "$a" "$tmp"
for f in "$tmp"/*.lean; do
    name=$(basename "$f")
    if cmp -s "$f" "$(find "$a" -name "$name")"; then tag=original; else tag=ported; fi
    lean "$f" >"$tmp/check.log" || { cat "$tmp/check.log"; exit 1; }
    if grep -E 'sorryAx|^.*error[:(]|uses .sorry.' "$tmp/check.log"; then exit 1; fi
    echo "$name $tag passed"
    grep 'depends on axioms' "$tmp/check.log" || :
done
