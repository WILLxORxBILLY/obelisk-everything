#!/usr/bin/env sh
# Self-contained verification of the Obelisk v4 Tier 3 (research) Lean material.
# Kept strictly separate from the Tier 1 invariants floor (context/01-invariants/).
# Pinned toolchain: leanprover/lean4:v4.36.0, read from ./lean-toolchain (the script runs
# every `lean` call with this folder as the working directory so elan picks that pin).
#
#   Part 1  the two capsule suites in lean/        (core Init only, no Nat/Int, propext at most)
#   Part 2  v6-link/: the four-state cell against four obelisk-v6 core files (pinned copies)
#   Part 3  ../sources/: checksums of every captured source, and the captured Lean files
#
# "theorem declarations" below counts `theorem`/`lemma` keywords in the source. The audit line's
# "theorems" counts kernel theorem constants, which also includes compiler-generated lemmas
# (`injEq`, `sizeOf_spec`, equation lemmas, ...). The two numbers are different on purpose.
set -eu

DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
cd "$DIR"

LEAN="${LEAN:-lean}"
TMP="$(mktemp -d "${TMPDIR:-/tmp}/obelisk-v4-tier3.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT

fail=0

run_check() {
  name="$1"; file="$2"; ns="$3"
  log="$TMP/$name.log"
  if $LEAN "$file" > "$log" 2>&1; then ec=0; else ec=$?; fi
  errs=$(grep -c ': error:' "$log" || true)
  warns=$(grep -c ': warning:' "$log" || true)
  sorries=$(grep -c 'sorryAx' "$log" || true)
  choices=$(grep -c 'Classical\.choice' "$log" || true)
  quots=$(grep -c 'Quot\.sound' "$log" || true)
  printf '%s: exit=%s errors=%s warnings=%s sorryAx=%s Classical.choice=%s Quot.sound=%s\n' \
    "$name" "$ec" "$errs" "$warns" "$sorries" "$choices" "$quots"
  if [ "$ec" -ne 0 ] || [ "$errs" -ne 0 ] || [ "$warns" -ne 0 ] || \
     [ "$sorries" -ne 0 ] || [ "$choices" -ne 0 ] || [ "$quots" -ne 0 ]; then
    cat "$log"
    fail=1
  fi

  # Zero Nat/Int token fence in active code (strip comments first)
  num_hits=$(python3 -c '
import re, sys
src = open(sys.argv[1]).read()
src = re.sub(r"/-.*?-/", "", src, flags=re.S)
src = re.sub(r"--.*", "", src)
hits = re.findall(r"\b(?:Nat|Int)\b", src)
print(len(hits))
' "$file")
  decl=$(grep -cE '^[[:space:]]*(private |protected )?(theorem|lemma) ' "$file" || true)
  printf '%s: theorem declarations in source=%s\n' "$name" "$decl"
  printf '%s: numeric_tokens(Nat/Int)=%s\n' "$name" "$num_hits"
  if [ "$num_hits" -ne 0 ]; then
    fail=1
  fi

  {
    printf 'import Lean\n'
    cat "$file"
    cat scripts/audit_tail.lean
  } > "$TMP/_audit_${name}.lean"
  $LEAN "$TMP/_audit_${name}.lean" > "$TMP/audit_${name}.log" 2>&1
  audit_line=$(grep '^constants ' "$TMP/audit_${name}.log" || true)
  printf '%s audit: %s\n' "$ns" "$audit_line"
  case "$audit_line" in
    *'bad 0; axioms used anywhere: [propext]'*) ;;
    *'bad 0; axioms used anywhere: []'*) ;;
    *) cat "$TMP/audit_${name}.log"; fail=1 ;;
  esac
}

run_check OperadicSymTFT_Tests lean/OperadicSymTFT_Tests.lean OperadicSymTFT
run_check CapsuleRuntime_Consolidation lean/CapsuleRuntime_Consolidation.lean CapsuleRuntime


# ---------------------------------------------------------------------------------------------
# Part 2. v6 link. `Substrate_FourState_Tests.lean` imports four obelisk-v6 core files. Unchanged
# copies are pinned in v6-link/deps/ (hashes in SHA256SUMS; `Primitives.lean` is the v6 hash lock
# 8a2bfb28...). Theorems that go through the v6 primitives use obelisk-v6's own axiom standard
# (propext, Classical.choice, Quot.sound). Anything else fails the check.
# ---------------------------------------------------------------------------------------------
mkdir -p "$TMP/v6/Obelisk"
for m in Primitives Geometry ThreeOrders Apex; do
  if ! LEAN_PATH="$TMP/v6" $LEAN -o "$TMP/v6/Obelisk/$m.olean" \
       "v6-link/deps/obelisk-v6/Obelisk/$m.lean" > "$TMP/v6_$m.log" 2>&1; then
    printf 'v6 dependency %s failed to compile\n' "$m"; cat "$TMP/v6_$m.log"; fail=1
  fi
done
log="$TMP/Substrate_FourState_Tests.log"
if LEAN_PATH="$TMP/v6" $LEAN v6-link/lean/Substrate_FourState_Tests.lean > "$log" 2>&1; then ec=0; else ec=$?; fi
errs=$(grep -c ': error:' "$log" || true)
sorries=$(grep -c 'sorryAx' "$log" || true)
choices=$(grep -c 'Classical\.choice' "$log" || true)
decl=$(grep -cE '^[[:space:]]*(private |protected )?(theorem|lemma) ' v6-link/lean/Substrate_FourState_Tests.lean || true)
other=$(grep 'depends on axioms' "$log" | sed -e 's/.*depends on axioms: *//' | tr -d '[]' | tr ',' '\n' \
        | sed -e 's/^ *//' -e 's/ *$//' | grep -v -e '^propext$' -e '^Classical\.choice$' -e '^Quot\.sound$' -e '^$' | sort -u | tr '\n' ' ' || true)
printf 'Substrate_FourState_Tests (v6 link): exit=%s errors=%s sorryAx=%s theorem declarations in source=%s printed-with-Classical.choice=%s other-axioms=[%s]\n' \
  "$ec" "$errs" "$sorries" "$decl" "$choices" "$other"
if [ "$ec" -ne 0 ] || [ "$errs" -ne 0 ] || [ "$sorries" -ne 0 ] || [ -n "$other" ]; then
  cat "$log"; fail=1
fi

# ---------------------------------------------------------------------------------------------
# Part 3. Captured sources (../sources/). First the checksums of every captured file, then the
# captured Lean files. A capture marked `pass` must compile with no error, no sorry and at most
# `propext`. A capture marked `as-received-fail` is kept exactly as the chat produced it and is
# EXPECTED to fail; if it ever compiles, the record in ../sources/README.md is out of date.
# ---------------------------------------------------------------------------------------------
if (cd ../sources && shasum -a 256 -c SHA256SUMS > "$TMP/sources_sha.log" 2>&1); then
  printf 'sources checksums: %s files OK\n' "$(grep -c ': OK$' "$TMP/sources_sha.log" || true)"
else
  printf 'sources checksums: MISMATCH\n'; grep -v ': OK$' "$TMP/sources_sha.log" || true; fail=1
fi

run_capture() {
  name="$1"; file="$2"; expect="$3"
  log="$TMP/capture_$name.log"
  {
    printf 'import Lean\n'
    cat "$file"
    cat scripts/audit_tail_module.lean
  } > "$TMP/_capture_$name.lean"
  if $LEAN "$file" > "$log" 2>&1; then ec=0; else ec=$?; fi
  errs=$(grep -c ': error:' "$log" || true)
  decl=$(grep -cE '^[[:space:]]*(private |protected )?(theorem|lemma) ' "$file" || true)
  if [ "$expect" = "pass" ]; then
    $LEAN "$TMP/_capture_$name.lean" > "$TMP/audit_capture_$name.log" 2>&1 || true
    audit_line=$(grep '^constants ' "$TMP/audit_capture_$name.log" || true)
    printf 'capture %s: exit=%s errors=%s theorem declarations in source=%s | audit: %s\n' \
      "$name" "$ec" "$errs" "$decl" "$audit_line"
    case "$audit_line" in
      *'bad 0; axioms used anywhere: [propext]'*) ;;
      *'bad 0; axioms used anywhere: []'*) ;;
      *) fail=1 ;;
    esac
    if [ "$ec" -ne 0 ] || [ "$errs" -ne 0 ]; then cat "$log"; fail=1; fi
  else
    printf 'capture %s: exit=%s errors=%s (kept as received; expected to fail)\n' "$name" "$ec" "$errs"
    if [ "$ec" -eq 0 ]; then
      printf 'capture %s now compiles: update ../sources/README.md\n' "$name"; fail=1
    fi
  fi
}

C=../sources/lean-captures
run_capture operadic_symtft        "$C/antigravity-a69e3452/operadic_symtft.lean"        pass
run_capture operadic_rig           "$C/antigravity-a69e3452/operadic_rig.lean"           pass
run_capture atomic_leaf            "$C/antigravity-a69e3452/atomic_leaf.lean"            pass
run_capture combinator_synthesis   "$C/antigravity-a69e3452/combinator_synthesis.lean"   pass
run_capture capsule_consolidation  "$C/antigravity-a69e3452/capsule_consolidation.lean"  pass
run_capture GeminiTurn7Check_fixed "$C/antigravity-f091271c/GeminiTurn7Check_fixed.lean" pass
run_capture gemini_turn6           "$C/antigravity-a69e3452/gemini_turn6.lean"           as-received-fail
run_capture GeminiTurn7Check       "$C/antigravity-f091271c/GeminiTurn7Check.lean"       as-received-fail

if [ "$fail" -ne 0 ]; then
  echo "SOME CHECK FAILED"
  exit 1
fi
echo "ALL CHECKS PASSED"
