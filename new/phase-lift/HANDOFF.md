# Integration handoff for the phase lift

[Theorem](README.md) · [Arithmetic and game](PROOF.md) · [Counters](counts.txt) · [Run](replay.txt)

Update the unrestricted stationary, closed hidden-qubit interval to 12–38. Keep the optimality of 38 for the fresh exclusion contract distinct. The latest general exclusion has a uniform $2^{-68}$ worst-case infidelity floor at eleven calls. This complements the stronger ten-call floor. Do not infer a protocol at twelve.

## Provenance

WILLxORxBILLY/obelisk-everything branch research/native-signed-sections-0de3535d. Parent d1930225a601541aefa782d640c949dc060c47f2 contains the [38 construction](../triangle-decoder/README.md). Main inspected at acde69717cbfd9a07463863d7b0ab8e35e03551e. No write to main. The lower bound extends 458500888f4a48bee258c117362e6234bbca50a7, new/phase-deadline. For the paired model see 3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b, new/correspondences/27. The earlier kernel method is from 813ebe5b179ab4e027eb8b3bf1a471dea8849e90, new/correspondences/26/nine.py. The prior [source record](../oriented-contact/HANDOFF.md) preserves the broader pins, chart fixtures and arithmetic transfer.

## Reproduce

Use Python 3.12 with NumPy and Matplotlib, g++ 14.2, Lean 4.24.0 and Rust 1.88.0. Allow several GB RAM. From the repository root with new/phase-lift and new/oriented-contact present, use the following.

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
cd new/phase-lift
sha256sum -c SHA256SUMS
bash replay.sh > "$work/output"
diff -u replay.txt "$work/output"
~~~

Using quick skips regeneration of the 1024-row table. The table was computed with the modular kernel program, then regenerated from its row bases with the consolidated Python pass and compared byte for byte. The quick replay ran on that table with the final verifier and a control omitting the functional restriction. The negative result in the **last** line of game counters in replay.txt belongs only to that control. The first two blocks in counts.txt are the actual successes. Columns after each heading count depth, visits and expansions cumulatively. Distinct traversal heuristics need not give the same counts. The C++ code uses GNU extensions. The PNG and native program are regenerated. Fonts can change raster bytes.

The language binary used the pinned original interpreter with the historical stand-in from the linked prior record. The v8 Space dependency remains absent. The native proof computes the within-class parity equalities on the 128 enumerated masks, with the enumeration and grouping in Python. Lean checks the small-residue, split and zero transfer lemmas and a supplementary affine translation fact. The latter is unused by the released checker. Neither the modular elimination nor the whole physical proof is formalized. All hardware assumptions remain explicit.

The dense table scales as $2^{2N-1}$ entries, the affine game admits $2^{O(N^2)}$ states including a first discarded half, and the controller may have unbounded finite classical size. No polynomial-time inference follows. Contact cost and proof search cost are different quantities.
