#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
export OBELISK_REPO="$repo"
front=${OBELISK_FRONT:-"$here/../one-law"}
export AUDIT_WORK="$(mktemp -d "${TMPDIR:-/tmp}/obelisk-axioms.XXXXXXXX")"
trap 'rm -rf -- "$AUDIT_WORK"' EXIT
export LEAN_PATH="$AUDIT_WORK:$LEAN_PATH"
export PYTHONDONTWRITEBYTECODE=1

lean --version
git rev-parse HEAD
shasum -a 256 -c scripts/primitives.sha256
python3 scripts/wall.py --check
compile_file() {
  local base="$1" name="$2"
  (cd "$base" && shasum -a 256 "$name.lean")
  lean -j2 --root="$base" -DwarningAsError=true -o "$AUDIT_WORK/$name.olean" "$base/$name.lean" |
    tee "$AUDIT_WORK/$name.log"
  if grep -Eq 'sorryAx|admit|native_decide|Lean.ofReduceBool' "$AUDIT_WORK/$name.log"; then exit 1; fi
}
compile_file "$front" Other
compile_file "$here" Alternatives
for name in Choice Incidence; do compile_file "$front/combinatorial" "$name"; done
for name in Setpoints Graded Join; do compile_file "$front/exact" "$name"; done
for name in Matching Lifts Selector Flags Paired Recover Common Boundary Chart External Words Interface; do
  compile_file "$here" "$name"
done
echo "Proof checks passed."
if [[ ${1:-} == --proofs-only ]]; then exit 0; fi
python3 "$here/audit.py" prepare
echo "Reading $(wc -l < "$AUDIT_WORK/all") compiled declarations."
lean -j2 -DwarningAsError=true --run "$here/Extract.lean" "$AUDIT_WORK/all" > "$AUDIT_WORK/compiled"
python3 "$here/audit.py" replay
export DROP_INPUT="$AUDIT_WORK/dropids" DROP_OUTPUT="$AUDIT_WORK/drops"
echo "Replaying $(wc -l < "$DROP_INPUT") candidates."
lean -j2 --root="$here" -DwarningAsError=true "$here/Drop.lean"
python3 "$here/audit.py" finish
echo "Full inventory and premise checks passed."
