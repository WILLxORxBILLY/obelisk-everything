# Source from a script in this directory.
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
repo=$(cd "${OBELISK_REPO:-$here/../../obelisk-v6}" && pwd)
cd "$repo"
export LEAN_PATH="$repo/.lake/build/lib/lean"
for path in "$repo"/.lake/packages/*/.lake/build/lib/lean; do
  export LEAN_PATH="$LEAN_PATH:$path"
done
