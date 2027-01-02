export ELAN_TOOLCHAIN=leanprover/lean4:v4.36.0
export PYTHONDONTWRITEBYTECODE=1
export TMPDIR="$PWD/controls"
v7=/Users/will/Developer/obelisk-v7
export LEAN_PATH="$PWD:$v7/.lake/build/lib/lean"
for lib in "$v7"/.lake/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$lib";done
