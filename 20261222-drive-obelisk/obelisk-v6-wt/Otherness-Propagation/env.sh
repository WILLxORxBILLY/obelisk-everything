set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
cd "${V6:-$HOME/Developer/obelisk-v6}"
export LEAN_PATH="$obj:$PWD/.lake/build/lib/lean"
for d in .lake/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$PWD/$d"; done
