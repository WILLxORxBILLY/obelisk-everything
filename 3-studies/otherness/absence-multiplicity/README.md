# What survives arbitrary multiplicity?

[Rotate the split diagram](index.html) · [8100 px](alternation.png) · [Vector](alternation.svg) · [Checks](check.log)

## The Unordered Pattern Theorem

Fix an original pair in a binary table and consider every actual position lacking a partner for that same difference. At probe t its required answer is its actual answer if the original pair agrees at t, and the opposite otherwise. No missing object has to be added. Each column of required answers is obtained by keeping or reversing a whole column of actual answers. Therefore every pairwise disagreement is unchanged.

For any index set, two answer columns have identical pairwise disagreements exactly when they agree everywhere or one is the complement of the other. To see this, agreement at a single position fixes the rest through comparisons with it. If no such position exists the columns are complementary. [Pattern.original, complete and whole](Pattern.lean) need no cardinality bound.

Keep probes identifiable. If failure names have no significance, the complete invariant is the family of unordered splits of the failures, up to ONE common renaming across every probe. [Whole.anonymous](Whole.lean) instantiates [Obelisk.recovery_iff_constant_on_fibres](Recovery.lean) with the reading given by the equivalence class of that family. A target is recoverable precisely when constant under that common renaming and independent flips of the two answer labels per probe. This defines what information is kept. It does not require erasing the labels when they matter physically.

**Cross-probe collision.** Under the same fibre theorem, reading only the two split sizes cannot recover whether the splits coincide. The columns 0011 and 0011 give the same size record as 0011 and 0101. The first pair agrees as partitions, the second crosses. One extra bit is necessary and sufficient for this binary target. On those two examples the disagreement of the first two slots in the second column works ([Whole.collision and one_bit](Whole.lean)). In general comparing the two partitions for equality gives the invariant bit. The cost is in retained labels, not the number of physical probes.

## The Split Size Theorem

At one probe with m finite failures and no names or answer polarity, only the unordered sizes matter. The smaller size k runs from 0 through floor(m/2). This count is a classification, not an assumed operation on charges. [Pattern.orbit and universal](Pattern.lean) use the fibre theorem to show that every invariant target factors through (m,k). Conversely distinct sizes give distinct partitions up to renaming. Recovering the entire anonymous split at fixed m thus needs exactly floor(m/2)+1 reading values.

For m=0 or 1 there is no nonconstant local invariant bit. For m=2 or 3 there is one up to inverting its output. For m≥4 there are multiple. For example, detecting any disagreement and detecting at least two positions on each side differ for k=1, and both vanish at k=0. In general with d=floor(m/2) there are 2^d−1 nonconstant bits up to inversion, by fixing the answer at k=0. This count concerns all possible columns. A particular table may realize fewer.

## The Alternating Split Theorem

Introduce a separate target. An answer is lost at one probe. Keep only the anonymous split of the survivors and one bit computed on the full anonymous split before the loss, independent of which answer will be lost. Recover the original anonymous split. This is a recovery experiment, not an axiom of otherness.

[Repair.exact](Repair.lean) applies the fibre theorem with reading (surviving smaller size, extra label) and target original smaller size. A single loss can reduce the smaller size by at most one. Conversely any neighboring k and k+1 have the common survivor split k | m−1−k. Therefore the extra label must differ on every adjacent pair, which also suffices. At m≥2 some collision exists without it. Two labels suffice. Once the first is chosen, all subsequent labels are forced. The normalized answer is k modulo two. The proof derives the adjacency condition before introducing the alternating bit. This is the parity of the smaller side, not generally the parity of the number of ones.

## The Odd Obstruction Theorem

Keep the surviving positions linked, allowing simultaneous reversal of all their answers. The richer target now asks which positions agreed with the erased answer. The extra bit is still anonymous and cannot rely on a choice of erased position. For even m the alternating bit works. Reversing all answers leaves the parity of the number of ones unchanged. Choose either orientation of the surviving split and restore the one answer giving the recorded parity. Reversing that orientation reverses the restoration too, so the target split is unambiguous.

For odd m≥3 take balanced survivors. Either answer for the erased slot gives the same full anonymous size, so **every** label of that size collides while the two indexed partitions differ. The fibre theorem gives impossibility for this reading regardless of the size of the anonymous label alphabet. [Repair.indexed_odd, indexed_even and forget](Repair.lean) compare these targets. Lists enumerate slots. Putting the erased slot first is just a coordinate choice.

## The Realization Theorem

[Native.lean](Native.lean) builds a symmetric zero-diagonal table for any index set I. Give two anchors a positive comparison. Add one actual item per index. For each nonempty subset of indices use two tests, each linked exactly to those items and one also linked to both anchors. All unspecified comparisons are negative. The anchors are partners, as are the two tests for each subset. Each item needs a profile positive at both anchors and negative on every item. No existing position has that profile. Thus the items are exactly the failures. The tests realize every nonzero answer pattern on them. Testing with an item realizes the zero pattern when I is nonempty. No missing participant was installed. This construction shows the full range is possible, not that every table contains every pattern.

## Replay

Run ./run.sh with Lean 4.36.0 and Python 3. Recovery.lean is the unchanged v7 core source. Absence.lean comes from ../absence-witness. The remaining four Lean files are new. Results include axiom reports. The finite checker tests all answer words for m=1 through 16, every anonymous bit on that range, and the explicit comparison tables through eight failures. Optional viewer.cjs uses Playwright and Chromium with PW_PATH and CHROMIUM as needed. The visual separates answer layers in depth, with no physical coordinate assigned to a failure.
