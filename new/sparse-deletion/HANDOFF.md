# Reproduction and integration

WILLxORxBILLY/obelisk-everything, branch research/native-signed-sections-0de3535d. Parent 8744020d3e6bf8c7823b5a5563538263a96fa864 gives the [deletion theorem](../recovery-eight/CUTS.md). Source and toolchain pins are inherited from [phase-lift](../phase-lift/HANDOFF.md) and [recovery-eight](../recovery-eight/HANDOFF.md). The relevant model and matched read are in 3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b, Correspondences 27. The determinant calculation adapts its Deadline.lean. Main inspected at 390877aee18db88f865e5cf9708b22274bcc2b41 and papers-cross at 817964f7ea3fc18e60a736d5b45fe9be74995342 through Correspondences 34. No write to main.

For integration record the necessary **sixteen fine histories and eight parallel alternatives**, the mass inequality and the explicit obstruction to a deletion-only proof. Keep the unrestricted interval 12–34. Neither a history count nor the number of phase labels is a raw contact count.

Use g++ 14.2, libstdc++ on x86-64, Python 3.12 with NumPy and Matplotlib, and Lean 4.24.0. Set B to the absolute path of the pinned obelisk-lang executable built with Rust 1.88.0 and the Space substitute documented in the earlier handoff. Keep oriented-contact alongside for the native headers. Allow several GB of memory. Keep assertions enabled.

~~~bash
cd new/sparse-deletion
sha256sum -c SHA256SUMS
tmp=$(mktemp)
bash replay.sh > "$tmp"
diff -u replay.txt "$tmp"
python plot.py
~~~

The quick option skips compute.sh and prints the stored census and game counts. Full replay rebuilds both filters, separates sectors, regenerates the affine systems and runs all three sweeps. The first two search tables give equation rank, nonempty node calls and new nonterminal memo entries, cumulative across openings. Direct lines give initial mask, escape, rank-zero and rank-one expansions and second-split comparisons. Intermediate text order and hashes can depend on the sorting implementation. Figure pixels can depend on fonts.

For a general n the fine alphabet is exponential. Enumerating all four-point subsets of a layer and comparing pairs gives a crude exponential bound even before the affine restriction. The implemented grouping uses parallel directions and 64-bit ring rejection. Each surviving support uses at most sixteen inherited equation spaces in the eight-history case. Each can meet up to $2^n$ open masks per report prefix. No asymptotic speedup for arbitrary support is asserted. The witness expansions use integer monomials with four-bit exponents at this deadline. Native checks cover visit and parity logic. Lean verifies component lemmas, not the search or physical model.
