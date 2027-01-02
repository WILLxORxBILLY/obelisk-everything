# Handoff for the twelve-call boundary

[Proof](README.md) · [Policy](policy.txt) · [Transcript](replay.txt) · [Discovery ledger](LEDGER.md)

Keep the unrestricted interval at 12–38 for this increment. The same strict-majority verifier succeeds at eleven and fails at twelve. Extending the test to equality using the common projection is mathematically sound and kills this certificate. A global decision at twelve is outside this result.

Branch research/native-signed-sections-0de3535d in WILLxORxBILLY/obelisk-everything. Parent f6004f727dfddef683d3b43c7938ba984123e350 supplies [the projection proof](../haar-gap/README.md). The exact verifier definition is 1ab71c0b69ab7cf0110ecb231954634294e1a22c, new/phase-lift. The earlier [source record](../phase-lift/HANDOFF.md) pins the stationary model and Rust interpreter build. Main checked at acde69717cbfd9a07463863d7b0ab8e35e03551e. No integration on main.

## Reproduction

Use g++ 14.2, Python 3.12 with NumPy and Matplotlib, Lean 4.24.0 on PATH, and B pointing to obelisk-lang from the linked instructions. From this directory with new/oriented-contact present run the following.

~~~bash
set -eu
sha256sum -c SHA256SUMS
out=$(mktemp)
bash replay.sh > "$out"
diff -u replay.txt "$out"
~~~

The full replay rebuilds the 26 direct kernels and compares every label. It then checks all 307 nodes, the shared-equation mutation, node 290 and the native mutation. The quick option skips the table rebuild. Both modes ran. The generator uses two workers. Raster bytes can vary with fonts. The peak row computation and proof search are much more expensive than checking a supplied proof. The policy was discovered by adapting phase-lift to length twelve and extracting the failed choices recursively. Only the replay of those choices matters for the negative theorem.

Lean checks an affine transport step, the XOR displacement, and the residue lift bound. Native other and force test the twelve-bit translation using the earlier E header with the documented Space substitute. The tableau argument and correctness of the coefficient computation are outside Lean. No hardware observation is asserted.
