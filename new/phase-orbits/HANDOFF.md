# Handoff for the phase orbit theorem

[Theorem and proof](README.md) · [Tree](tree.txt) · [Run](replay.txt) · [Ledger](LEDGER.md)

The 82-node relaxation needs no separate controller moves for different equations at the same state. It survives the half-threshold test. The stronger necessary condition rejects fourteen of fifteen leaves, invalidating that escape. Report 1948 has a nontrivial algebraic terminal assignment. Keep the physical interval at 12–38.

Repository WILLxORxBILLY/obelisk-everything, isolated branch research/native-signed-sections-0de3535d. The exact parent a94720b830b6493e9e4ed626664ae4c7ff420f37 supplies the [binary kernel and phase classes](../twelve-boundary/HANDOFF.md). The common-scale and translation argument is from f6004f727dfddef683d3b43c7938ba984123e350, the phase lift from 1ab71c0b69ab7cf0110ecb231954634294e1a22c and the simulation from 458500888f4a48bee258c117362e6234bbca50a7. The 38 controller is at d1930225a601541aefa782d640c949dc060c47f2. The originating device model is 3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b, new/correspondences/27. No merge into main.

## Replay

Use the pinned original Rust interpreter build in [the phase lift instructions](../phase-lift/HANDOFF.md). With B set to the resulting binary, Lean 4.24.0 on PATH, Python 3.12, NumPy, Matplotlib and g++ 14.2, run in this directory alongside new/twelve-boundary and new/oriented-contact.

~~~bash
set -eu
sha256sum -c SHA256SUMS
out=$(mktemp)
bash replay.sh > "$out"
diff -u replay.txt "$out"
~~~

Full replay regenerates fifteen direct kernels using three workers. The output records report, A, H, split masks, forced translation group size, number of searched groups and a passing group if one exists. Python set traversal can change search counts across versions. Plot fonts may vary. The native check uses the original interpreter with the earlier Space substitute, testing the three-bit character and an altered claim. Lean proves the matrix identity, with the index-to-word link checked separately by code. The subspace enumeration and quantum reduction are outside Lean. No physical run.
