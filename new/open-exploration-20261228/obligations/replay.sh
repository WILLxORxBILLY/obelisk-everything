set -eu
: "${L:?set L to the absolute path of Lean 4.15.0}"
tmp=$(mktemp -d)
git show d92abba426b55635cc47e15e88d22c280556e9bf:framework-20261223/checks/pending/F22Enacted.lean > "$tmp/F22Enacted.lean"
test "$(git hash-object "$tmp/F22Enacted.lean")" = bff91d31f9fd40ac27dfc7fda1596f596dc08e08
"$L" --version
(cd "$tmp" && "$L" -o F22Enacted.olean F22Enacted.lean)
export LEAN_PATH="$tmp"
(cd ../occurrence && "$L" -o "$tmp/Majority.olean" Majority.lean)
(cd ../preserve && "$L" -o "$tmp/Antichain.olean" Antichain.lean)
"$L" Survival.lean
"$L" Recurrence.lean
git show d92abba426b55635cc47e15e88d22c280556e9bf:3-studies/otherness/gamma-necessity-01a2913b/Obligation.lean > "$tmp/Obligation.lean"
unset LEAN_PATH
lean --version
(cd "$tmp" && lean -o Obligation.olean Obligation.lean)
lean Components.lean
python3 -B Records.py
python3 -B Independent.py
python3 -B Survival.py
python3 -B Recurrence.py
python3 -B ../occurrence/cases.py "$tmp"
