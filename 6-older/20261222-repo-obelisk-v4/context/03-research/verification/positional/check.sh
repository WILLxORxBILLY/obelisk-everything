#!/usr/bin/env sh
# Builds the positional working files against the locked number-free floor, unchanged.
#   Positional_Layers0to2.lean   imports the floor
#   BoundaryProbe.lean           imports the floor and Positional_Layers0to2
#   Invariants_Composed.lean     imports every number-free file of obelisk-v4, all unchanged:
#                                the floor, its two test files, the two capsule suites, and
#                                the two files above
# Pinned toolchain: leanprover/lean4:v4.36.0, read from ../lean-toolchain.
# The floor and the layers file are compiled to a temporary folder and imported from there.
# Nothing is written under context/01-invariants/.
set -eu

DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
cd "$DIR"

LEAN="${LEAN:-lean}"
FLOOR_DIR="../../../01-invariants/verification/number-free/lean"
TMP="$(mktemp -d "${TMPDIR:-/tmp}/obelisk-v4-positional.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT

fail=0

$LEAN --version

# Lean wants the input file under the folder it runs in, so the floor is compiled from its
# own folder (same pinned toolchain there) with the output sent to the temporary folder.
if ! (cd "$FLOOR_DIR" && $LEAN -o "$TMP/ObeliskCore_NumberFree.olean" ObeliskCore_NumberFree.lean) \
     > "$TMP/floor.log" 2>&1; then
  echo "the floor failed to compile"; cat "$TMP/floor.log"; exit 1
fi

# Compile an unchanged file from its own folder and keep the compiled module for import.
build_dep() {
  dir="$1"; name="$2"
  if ! (cd "$dir" && LEAN_PATH="$TMP" $LEAN -o "$TMP/$name.olean" "$name.lean") \
       > "$TMP/dep_$name.log" 2>&1; then
    printf 'dependency %s failed to compile\n' "$name"; cat "$TMP/dep_$name.log"; fail=1
  else
    printf 'dependency %s: compiled unchanged\n' "$name"
  fi
}

build_dep "$FLOOR_DIR" FourState_Tests
build_dep "$FLOOR_DIR" NumberFree_BreakTests
build_dep "../lean" OperadicSymTFT_Tests
build_dep "../lean" CapsuleRuntime_Consolidation

check_file() {
  name="$1"
  file="$name.lean"
  log="$TMP/$name.log"
  # Compile, and keep the compiled module so that later files can import it.
  if LEAN_PATH="$TMP" $LEAN -o "$TMP/$name.olean" "$file" > "$log" 2>&1; then ec=0; else ec=$?; fi
  errs=$(grep -c ': error:' "$log" || true)
  warns=$(grep -c ': warning:' "$log" || true)
  sorries=$(grep -c 'sorryAx' "$log" || true)
  choices=$(grep -c 'Classical\.choice' "$log" || true)
  quots=$(grep -c 'Quot\.sound' "$log" || true)
  decl=$(grep -cE '^[[:space:]]*(private |protected )?(theorem|lemma) ' "$file" || true)
  printf '%s: exit=%s errors=%s warnings=%s sorryAx=%s Classical.choice=%s Quot.sound=%s theorem-declarations-in-source=%s\n' \
    "$name" "$ec" "$errs" "$warns" "$sorries" "$choices" "$quots" "$decl"
  if [ "$ec" -ne 0 ] || [ "$errs" -ne 0 ] || [ "$warns" -ne 0 ] || [ "$sorries" -ne 0 ] || \
     [ "$choices" -ne 0 ] || [ "$quots" -ne 0 ]; then
    cat "$log"; fail=1
  fi

  # Zero Nat/Int tokens in active code (comments stripped first).
  num_hits=$(python3 -c '
import re, sys
src = open(sys.argv[1]).read()
src = re.sub(r"/-.*?-/", "", src, flags=re.S)
src = re.sub(r"--.*", "", src)
print(len(re.findall(r"\b(?:Nat|Int)\b", src)))
' "$file")
  printf '%s: numeric_tokens(Nat/Int)=%s\n' "$name" "$num_hits"
  if [ "$num_hits" -ne 0 ]; then fail=1; fi

  # Axiom audit of every constant declared in this file (not what it imports).
  {
    printf 'import Lean\n'
    cat "$file"
    cat <<'EOF'
open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let mut total := 0
  let mut thms := 0
  let mut free := 0
  let mut bad := 0
  let mut used : Array Name := #[]
  for (n, ci) in env.constants.map₂.toList do
    if !n.isInternal then
      total := total + 1
      let ax ← Lean.collectAxioms n
      if ci matches .thmInfo _ then
        thms := thms + 1
        if ax.isEmpty then free := free + 1
      for a in ax do
        if !used.contains a then used := used.push a
      if ax.any fun a => a != ``propext then
        bad := bad + 1
        logInfo m!"BAD {n} {ax}"
  logInfo m!"constants {total}; theorems {thms}; axiom-free theorems {free}; bad {bad}; axioms used anywhere: {used}"
EOF
  } > "$TMP/_audit_$name.lean"
  LEAN_PATH="$TMP" $LEAN "$TMP/_audit_$name.lean" > "$TMP/audit_$name.log" 2>&1 || true
  audit_line=$(grep 'constants ' "$TMP/audit_$name.log" | sed -e 's/^.*: info: //' || true)
  printf '%s audit: %s\n' "$name" "$audit_line"
  case "$audit_line" in
    *'bad 0; axioms used anywhere: [propext]'*) ;;
    *'bad 0; axioms used anywhere: []'*) ;;
    *) cat "$TMP/audit_$name.log"; fail=1 ;;
  esac
}

check_file Positional_Layers0to2
check_file BoundaryProbe
check_file Invariants_Composed

if [ "$fail" -ne 0 ]; then
  echo "SOME CHECK FAILED"
  exit 1
fi
echo "ALL CHECKS PASSED"
