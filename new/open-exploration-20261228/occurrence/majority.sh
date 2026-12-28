set -eu
: "${L:?point L at Lean 4.15.0}"
work=$(mktemp -d)
git show d92abba426b55635cc47e15e88d22c280556e9bf:framework-20261223/checks/pending/F22Enacted.lean > "$work/F22Enacted.lean"
test "$(git hash-object "$work/F22Enacted.lean")" = bff91d31f9fd40ac27dfc7fda1596f596dc08e08
"$L" --version
(cd "$work" && "$L" -o F22Enacted.olean F22Enacted.lean)
LEAN_PATH="$work" "$L" Majority.lean
