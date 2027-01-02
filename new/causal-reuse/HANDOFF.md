# Integration handoff

[34-contact theorem](README.md) · [1948 schedule](REPORT.md) · [Transcript](replay.txt) · [Ledger](LEDGER.md)

Replace the unrestricted stationary qubit interval with 12–34. The worst mean of the new controller is 23. Preserve the old 38 optimum for fresh purchases. Report 1948 is causally realized as a branch. Its probability can vanish. The uniform controller is a separate construction.

Repository WILLxORxBILLY/obelisk-everything, isolated branch research/native-signed-sections-0de3535d. Parent 43b082f52fae33cacccc3e087dab3e273e6c017d contains the [assignment](../phase-orbits/README.md) and identity. The triangle operations and 38 result are at d1930225a601541aefa782d640c949dc060c47f2. The exclusion at eleven is 1ab71c0b69ab7cf0110ecb231954634294e1a22c. The acquisition model, 14-contact issue and return are from 3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b. See [earlier sources](../oriented-contact/HANDOFF.md) for the chart headers, recovered interpreter and external pins. Main checked at ef60b66d514eba04c08c6b8902911afcb4fb4911. Papers cross checked at fed26629468d768d01e230c9f7a36de9e7e37f08 through Correspondences 32. Its productive-path acquisition model is separate from stationary qubit access. No changes to main.

## Replay

Use Python 3.12 with NumPy and Matplotlib, Lean 4.24.0 and Rust 1.88.0. Begin at the isolated branch root with new/causal-reuse, new/phase-orbits, new/triangle-decoder and new/oriented-contact present.

~~~bash
set -eu
work=$(mktemp -d)
p=3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b
r=d92abba426b55635cc47e15e88d22c280556e9bf
git fetch --filter=blob:none --depth=1 origin "$p" "$r"
git show "$p:new/correspondences/27/native-build.sh" > "$work/build.sh"
export RUSTUP_TOOLCHAIN=1.88.0
bash "$work/build.sh" "$work/build" "$PWD"
export B="$work/build/w/fundamental/rust/target/debug/obelisk-lang"
export SRC="$work/source"
mkdir "$SRC"
for f in Deadline.lean physical.py inject.py; do
  git show "$p:new/correspondences/27/$f" > "$SRC/$f"
done
cd new/causal-reuse
sha256sum -c SHA256SUMS
bash replay.sh > "$work/output"
diff -u replay.txt "$work/output"
~~~

The signed operations use the original interpreter and the previously documented substitute for the absent Space dependency. Native execution covers the controller logic. Exact Python checks cover the physical endpoint columns, arithmetic, cost and topology. Lean checks the scalar control, sector and cost lemmas plus the upstream matrix identities. Neither the complete physical theorem nor the full search is formalized. There was no quantum hardware run. Plot raster bytes may depend on fonts.
