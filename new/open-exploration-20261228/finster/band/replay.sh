set -eu
k=${1:?absolute path to eleven/kernel_all.json}
tmp=$(mktemp -d)
for e in 0 -1 1; do
    echo "shift numerator $e over 1000000"
    python3 -B ../interval/perturb.py "$k" "$e/1000000" "$tmp/band.json"
    python3 -B radii.py "$tmp/band.json"
done
