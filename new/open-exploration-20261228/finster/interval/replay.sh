set -eu
k=${1:?absolute path to eleven/kernel_all.json}
tmp=$(mktemp -d)
for e in -1 1; do
    echo "kappa = 1/8 + $e/1000000"
    python3 -B perturb.py "$k" "$e/1000000" "$tmp/new.json"
    (cd ../cells && sh replay.sh "$tmp/new.json")
done
