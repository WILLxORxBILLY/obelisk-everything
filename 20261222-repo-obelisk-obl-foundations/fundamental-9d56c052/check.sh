#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
source env.sh

echo "1. Verifying Lean 4.36.0 fundamental, unified-bridge & computable Force-Logic dictionary kernels..."
lean -j1 -DwarningAsError=true -o lean/.build/Fundamental.olean lean/Fundamental.lean > lean/Fundamental.log
grep -q "ObeliskFundamental.four_case_charge_bridge" lean/Fundamental.log
lean -j1 -DwarningAsError=true -o lean/.build/UnifiedDots.olean lean/UnifiedDots.lean > lean/UnifiedDots.log
grep -q "ObeliskUnified.commring_witness_shared_port_discriminant" lean/UnifiedDots.log
lean -j1 -DwarningAsError=true -o lean/.build/ForceDictionary.olean lean/ForceDictionary.lean > lean/ForceDictionary.log
grep -q "ObeliskDictionary.deriveFormula_sound_complete" lean/ForceDictionary.log
if grep -q "Classical.choice" lean/ForceDictionary.log; then
  echo "ERROR: ForceDictionary.lean used Classical.choice!" >&2
  exit 1
fi
lean -j1 -DwarningAsError=true -o lean/.build/StandardComplexity.olean lean/StandardComplexity.lean > lean/StandardComplexity.log
grep -q "ObeliskStandardComplexity.ClassP_eq_ClassNP_iff_panel_entropy_zero" lean/StandardComplexity.log
grep -q "ObeliskStandardComplexity.evenOnes_orth_padEvenPairs" lean/StandardComplexity.log
if grep -q "sorryAx" lean/StandardComplexity.log; then
  echo "ERROR: StandardComplexity.lean used sorryAx!" >&2
  exit 1
fi

echo "2. Formatting, building, and testing Rust language compiler..."
cd rust
cargo fmt --all -- --check
cargo test --offline --locked -j1
cargo build --offline --locked -j1
cd ..

echo "3. Certifying all 5 .obl programs in Lean 4.36.0 and emitting Quantum (QASM3/Stim) + Lattice (Bristol/QDI .prs) hardware artifacts..."
mkdir -p certs
for f in examples/*.obl; do
  base="$(basename "$f" .obl)"
  "$CARGO_TARGET_DIR/debug/obelisk-lang" certify "$f" "certs/$base.cert.lean" > "certs/$base.receipt.json"
  "$CARGO_TARGET_DIR/debug/obelisk-lang" emit quantum "$f" "certs/$base" > "certs/$base.quantum.json"
  "$CARGO_TARGET_DIR/debug/obelisk-lang" emit lattice "$f" "certs/$base" > "certs/$base.lattice.json"
done
"$CARGO_TARGET_DIR/debug/obelisk-lang" dict > "certs/dictionary.receipt.json"

echo "4. Verifying obelisk-v8 bootstrap SHA256SUMS remained untouched..."
(cd "$V8_ROOT" && shasum -a 256 -c SHA256SUMS > /dev/null)
echo "ALL CHECKS PASSED."
