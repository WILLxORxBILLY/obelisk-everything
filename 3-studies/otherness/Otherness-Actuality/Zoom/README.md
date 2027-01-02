# What a remainder forgets

17 December 2026, Chicago. [Five-family argument](Classification.md) · [Lean](Lift.lean) · [Replay](proof.log) · [Finite audit](audit.log) · [Core receipts](core.json)

## What changed across sessions

The [scan](coverage.log) read 673 local rollout files including 30 archives and 331 compressed segments, covering every indexed filename. It screened 17,247 user and assistant messages, with 23 embedded items treated separately. Continuations and inherited messages overlap. An additional projected-history check at 08:14 found 3,413 final messages across 641 file IDs. This was a local screen with targeted source inspection, not a replay of all sessions. The scripts read local files only.

* [Witness convergence](../../witness-encounter/convergence/Bound.md) used a basis-orbit theorem to bound extra positive-additive labels. It supplies a route to our finite classification. Its extra label is defined on dependencies already zero in the original space.
* [Reachability](../../continuation-readout/synthesis/Review.md) distinguishes what can be reached under supplied moves from what a restored table records. [Imprint](../../continuation-readout/imprint/README.md) obtains persistent registration under a more restrictive permission law. [Order](../../encounter-bridge/OrderTrace.md) distinguishes intermediate from final observations.
* [Self-bearing](../../invariant-crosscheck/self-bearing/README.md) separates a determined profile from a position carrying it. [Anonymous phase](../../exchange-visibility/Compass.md) shows why alignment across readings matters. [Monitoring](../../opposite-pooling/Monitoring.md) makes intervention schedules explicit. These suggest which access assumptions to test. They do not transfer a physical law to the recursion.
* The [v7 ledger](../../../obelisk-v7/ledgers/dec17.md) separates certificates from broader interpretations. No identification of the bit below with a quantum phase or biological mechanism is established.

## One restriction

Assume the separated symmetric Boolean table with silent diagonal and positive disagreement closure from [Recursion](../Recursion/README.md). Fix an active a. Take a finite list of positions in its remainder G. XOR their rows on the original table to form F. Suppose F vanishes on every position of G. Then

    F(q) = F(p) AND B(a,q) for every q and any p with B(a,p)=1.

Thus the only possible original aggregates are zero and the masking row. The latter need not be attained. The statement holds even for infinite tables. It concerns finite lists of charges, not executed encounters.

Proof. A probe silent to a outside G sees none of G by Recur.internal. Hence F vanishes on all silent probes. Two positive neighbors of a that see each other have a silent third, so F agrees on them. If they do not see each other, the third of a and the first sees both. Thus F is constant on the entire positive neighborhood. Lean proves these steps.

Directly by Obelisk.recovery_iff_constant_on_fibres, one reading F(p) at any positive neighbor of a recovers the full aggregate. If the nonzero possibility occurs, a silent probe cannot separate it from the empty list. One bit is then necessary and sufficient for this aggregate target (probe, exactProbe). Access to such a column is extra. The statement does not grant access to the full input list, the original comparison table, or an external name.

## An example and the next experiment

On eight marks take the 28 edges plus zero. Mask edge 12. The remainder is the 15 edges on 3 through 8. The matching 34,56,78 compares evenly with every remaining edge, but its original aggregate equals row 12 because complementary subsets give identical comparisons on edges. Probe 13 sees it. Python checked all 32,768 subsets and native Core checked the 28 individual probe choices on the two possible aggregates.

For k successive disjoint edge masks on 6+2k marks starting with zero, six marks remain. The surviving active edges span all even subsets of those six. The last masking edge remains as an isolated position exactly for even k. Internal silence requires either the empty subset or all six marks on the active part. Hence two possible original aggregates for odd k and four for positive even k. The optional isolated edge is independent of the six-set modulo global complementation since at least one earlier pair is then outside both. audit.py checks k=1 through 7. These are different initial populations. This is not oscillation in time.

**Next target.** Fix the original population, a chain of restrictions and its final position set H. Let W span the original rows of H. The space of original aggregates that vanish internally is the radical of the form restricted to W. Determine its dimension, which original comparisons read it, and how both depend on the chosen route. Compare first with the one-extra-label theorem: our target can be nonzero in the original space while their test concerns formal dependencies already zero there. Then remove preassigned names and ask which probes are internally available. Neither the aggregate nor a decoder asserts that an encounter takes place.

Run bash verify.sh and python3 -B audit.py here. The Lean file imports the local Recursion module. The classification argument and the several-mask family calculation are written arguments, outside the Lean replay.
