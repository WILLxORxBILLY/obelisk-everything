#!/usr/bin/env sh
# Self-contained verification of the Obelisk v4 number-free core and referee suite.
# Pinned toolchain: leanprover/lean4:v4.36.0 (core Init only, zero Mathlib, zero v6 imports).
#
# Two different counts are printed. "theorem-declarations-in-source" counts `theorem`/`lemma`
# keywords in the file. The audit line's "theorems" counts kernel theorem constants in the
# namespace, which also includes compiler-generated lemmas (`injEq`, `sizeOf_spec`, equation
# lemmas, ...). For ObeliskCore_NumberFree.lean these are 144 and 258.
set -eu

DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
cd "$DIR"

LEAN="${LEAN:-lean}"
TMP="$(mktemp -d "${TMPDIR:-/tmp}/obelisk-v4-nf.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT

fail=0

run_check() {
  name="$1"; file="$2"
  log="$TMP/$name.log"
  if $LEAN "$file" > "$log" 2>&1; then ec=0; else ec=$?; fi
  errs=$(grep -c ': error:' "$log" || true)
  sorries=$(grep -c 'sorryAx' "$log" || true)
  choices=$(grep -c 'Classical\.choice' "$log" || true)
  decl=$(grep -cE '^[[:space:]]*(private |protected )?(theorem|lemma) ' "$file" || true)
  printf '%s: exit=%s errors=%s sorryAx=%s lines-with-Classical.choice=%s theorem-declarations-in-source=%s\n' \
    "$name" "$ec" "$errs" "$sorries" "$choices" "$decl"
  if [ "$ec" -ne 0 ] || [ "$errs" -ne 0 ] || [ "$sorries" -ne 0 ] || [ "$choices" -ne 0 ]; then
    fail=1
  fi
}

run_check ObeliskCore_NumberFree lean/ObeliskCore_NumberFree.lean
run_check FourState_Tests lean/FourState_Tests.lean
run_check NumberFree_BreakTests lean/NumberFree_BreakTests.lean
run_check CoreInvariants_RefereeWitnesses lean/CoreInvariants_RefereeWitnesses.lean
run_check CoreInvariants_v2_candidate lean/CoreInvariants_v2_candidate.lean

# ---------------------------------------------------------------------------------------------
# v1 floor (the Dec 8 checkpoint): ../CoreInvariants.lean and ../core_invariants_verify.py.
# They are run from THIS folder, so elan uses the pinned ./lean-toolchain (4.36.0). Running
# `lean CoreInvariants.lean` from a folder with no lean-toolchain would silently use the default
# toolchain instead.
# ---------------------------------------------------------------------------------------------
if (cd .. && shasum -a 256 -c SHA256SUMS > "$TMP/v1_sha.log" 2>&1); then v1sha=OK; else v1sha=MISMATCH; fail=1; fi
log="$TMP/CoreInvariants_v1.log"
if $LEAN ../CoreInvariants.lean > "$log" 2>&1; then ec=0; else ec=$?; fi
errs=$(grep -c ': error:' "$log" || true)
sorries=$(grep -c 'sorryAx' "$log" || true)
choices=$(grep -c 'Classical\.choice' "$log" || true)
printed=$(grep -c -e 'depends on axioms' -e 'does not depend on any axioms' "$log" || true)
decl=$(grep -cE '^[[:space:]]*(private |protected )?(theorem|lemma) ' ../CoreInvariants.lean || true)
printf 'CoreInvariants (v1): exit=%s errors=%s sorryAx=%s lines-with-Classical.choice=%s theorem-declarations-in-source=%s printed-axiom-results=%s checksums=%s\n' \
  "$ec" "$errs" "$sorries" "$choices" "$decl" "$printed" "$v1sha"
if [ "$ec" -ne 0 ] || [ "$errs" -ne 0 ] || [ "$sorries" -ne 0 ] || [ "$choices" -ne 0 ] || [ "$printed" -ne 35 ]; then
  cat "$log"; fail=1
fi
if python3 ../core_invariants_verify.py > "$TMP/v1_py.log" 2>&1 && grep -q 'ALL CORE INVARIANTS' "$TMP/v1_py.log"; then
  printf 'core_invariants_verify.py (v1): %s pillar lines PASS\n' "$(grep -c '^\[PASS\]' "$TMP/v1_py.log" || true)"
else
  printf 'core_invariants_verify.py (v1): FAILED\n'; cat "$TMP/v1_py.log"; fail=1
fi

{
  printf 'import Lean\n'
  cat lean/ObeliskCore_NumberFree.lean
  cat scripts/audit_tail.lean
} > "$TMP/_audit.lean"

$LEAN "$TMP/_audit.lean" > "$TMP/audit.log" 2>&1
audit_line=$(grep '^constants ' "$TMP/audit.log" || true)
printf 'ObeliskCore audit: %s\n' "$audit_line"
case "$audit_line" in
  *'bad 0; axioms used anywhere: [propext]'*) ;;
  *'bad 0; axioms used anywhere: []'*) ;;
  *) fail=1 ;;
esac

if [ "$fail" -ne 0 ]; then
  echo "SOME CHECK FAILED"
  exit 1
fi
echo "ALL CHECKS PASSED"
