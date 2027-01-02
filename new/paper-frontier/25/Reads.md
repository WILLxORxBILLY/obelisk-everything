# What can be read from one optimal transport template?

## Adaptivity strictly saves normalized reads

Use the [existing length-169 tree witness](../20/trees.txt) on Sparse A. "Optimal" here includes its established seven-leaf tree optimum. Demand identification of an unknown nonzero live guard among all 1,023. One trial returns the sign at a chosen cyclic offset of this one template. Trials start in the same guard and only their specified bit is available. This is a different oracle from the twelve-call quantum bank. No physical permission for the sign read is inferred.

**Result for the normalized algebra.** Eleven trials are necessary and sufficient adaptively. No eleven fixed trials suffice. The displayed adaptive protocol also minimizes total leaf depth, equal to 10,356. The latter is an unweighted sum over labels. Interpreting it as an average requires specifying the uniform distribution separately.

Every first question has split 384 against 639. The normalized signed updates are involutions since a second hit on the same letter sees the same strict upper triangle. On live grades the full displacement vanishes. A rotation reindexes the sign by the induced guard permutation. More explicitly, when a suffix starts with a nonzero mask, the extra sign is linear in its displacement and the starting mask. On a full loop this term vanishes, so the two cyclic starts agree when evaluated at the corresponding shifted guards. We also check every weight directly.

Thus the larger child alone needs ten further bits. [rotate.py](rotate.py) searches for a balanced separating question at each node, respecting the remaining capacity. Its [tree](tree.json) uses 79 distinct offsets, with [128, 641 and 254 leaves](rotate.txt) at depths nine, ten and eleven. At an internal node the first field is the zero-based offset, then the zero subtree and the one subtree. A leaf indexes the sorted guard list from zero. Exhaustive traversal tests all leaves. Worst-case simple calls in this contract are $11\cdot169=1859$, plus preparation, acquisition of the signs and resetting as required.

For any binary tree each first branch has Kraft mass at most $1/2$. In the smaller branch use $2d+2^{11-d}\ge22$ on each leaf. In the larger use $d+2^{11-d}\ge12$. These inequalities hold for every integer depth, by checking the two equal minima for each and monotonicity outwards. Sum to get the lower bound
$$
 (22\cdot384-1024)/2+12\cdot639-1024=10356 .
$$
[Read.lean](Read.lean) checks the arithmetic and list bound at height eleven, conditional on the Kraft bounds.

For a fixed panel the rows must be distinct eleven-bit strings if eleven trials suffice. Among the $2^{11}$ possible strings the total deficit below weight five is at most
$$5+4\cdot11+3\cdot55+2\cdot165+330=874.$$
Hence 1,023 distinct strings have at least 4,241 ones. The actual columns total only $11\cdot384=4224$. This proves strict adaptive advantage. [A constructive heuristic](fixed.cpp) gives [16 fixed offsets](fixed.txt). The fixed optimum between 12 and 16 remains open.

## Phase and execution boundaries

For a live grade loop with hit counts $h_i$, the real-turn correction of [Checkpoint 22](../22/Access.md#the-phase-correction-consumes-the-entire-polar-signal) is
$$
 f_C=f_N+\sum_i \binom{h_i}2\pmod 2.
$$
The corrected functions are linear. The [ten offsets](rotate.txt) selected by elimination separate all guards, so ten fixed trials are both necessary and sufficient for these bit queries. The 1,690 calls price the restricted cyclic template. With free template choice the individual two-call squares of Checkpoint 22 supply any chosen coordinate, so this is not a general lower bound on coherent acquisition.

[Live.obl](live/Live.obl) executes the 169 steps at offset zero on the eleven original [trace probes](../21/rotations.json). The host [chooses preimages](emit.py) under the table. Native comparison against each profile supplies the initial guard bit. The program also checks a legal positive production of a bond. Each step forms the hit by otherness, pays a Boolean crossing with the already active higher neighbours, adds a separate repeat crossing with the current actor bit and updates the row. It proves all eleven closing rows and the three sign records by force, derives the corrected read from the two terms and refutes each direction of one-bit recovery between normalized and corrected. This checks the actual difference between these questions. The adaptive search and the full population verification are independent host computations.

This follows [the recovered case, strip and repair procedure](../22/Access.md#apply-the-recovered-algorithm). The contact profile, comparison table, canonical order, stable preparation and read rights are explicit inputs. Conditional laws about these reads do not produce a source, a scheduler, a reference or a physical event.
