# Replay and scope

WILLxORxBILLY/obelisk-everything on research/native-signed-sections-0de3535d. Parent 8e8e7a7bf58f7979bdb676b8265f065e837579f1 provides the graph and census. Use its [pins and environment](../sparse-deletion/HANDOFF.md) including Correspondences 27 at 3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b, main inspected at 390877aee18db88f865e5cf9708b22274bcc2b41 and papers-cross at 817964f7ea3fc18e60a736d5b45fe9be74995342. No main writes.

Keep sparse-deletion and oriented-contact alongside. Use g++ 14.2 with libstdc++ on x86-64, Python 3.12 with Matplotlib, Lean 4.24.0, and B set to the absolute pinned obelisk-lang executable path. The [toolchain notes](../phase-lift/HANDOFF.md) and [native build details](../recovery-eight/HANDOFF.md) apply. Keep assertions enabled and allow several GB of memory.

~~~bash
cd new/prefix-diversity
sha256sum -c SHA256SUMS
tmp=$(mktemp)
bash replay.sh > "$tmp"
diff -u replay.txt "$tmp"
python plot.py
~~~

Quick mode uses stored counts via bash replay.sh quick. Full mode regenerates the sparse supports and low-weight kernel masks. The temporary base.hpp is the parent graph source through the end of go. The logged hashes bind list and low. Base lines give the opening index and sparse survivor count, late lines the depth and number of surviving singleton-zero states. Survivor lines give cut depth, opening and normalized prefix. Row lines total them. Run REBUILD_OBL=1 python check.py to regenerate native fixtures. Figure rendering depends on fonts.

The classical search tests 5,120 ten-bit and 2,304 nine-bit cases with graph memoization shared across them. At length n the weight-three groups have at most O(n cubed) columns per report. Coefficient expansion can require exponentially many index paths per column. There are exponentially many reports, and the affine posterior enumeration has a crude upper bound of 2 to the O(n squared) states per report. None of these classical tables is available as advice to a physical controller. The numerical results are one-sided exclusions. Lean checks the finite sibling deduction and counting lemmas. C++ supplies the tables. The native programs check the common-prefix logic. No end-to-end proof assistant or hardware validation.

For integration record three nine-bit prefixes, first opening by seven, and the mass bound outside any two. The first opening is defined in the paired simulation. Retain the unrestricted contact interval 12–34. No claim of external priority.
