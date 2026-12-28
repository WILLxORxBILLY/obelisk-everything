set -eu
tmp=$(mktemp -d)
pin=b8e969c9557e1bc8e88e1162436ba6d407d86ddd
git show "$pin:obl-20261223/checks/Futures.lean" > "$tmp/Futures.lean"
lean --version
(cd "$tmp" && lean -o Futures.olean Futures.lean)
LEAN_PATH="$tmp" lean Backward.lean
export PYTHONPATH=..
python3 -B fixed.py
python3 -B dual.py
