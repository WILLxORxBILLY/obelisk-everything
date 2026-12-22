# A boundary from one anonymous comparison graph

**A complete uniform table has no privileged split. A single local encounter can leave a graph that has exactly one.** The sectors are recovered without naming an observer, a register or a preferred axis. Calling one sector visible still requires a criterion for access.

## Why the starting point matters

Bare symmetric irreflexive otherness permits uniform and asymmetric structures. Even the completed six-dimensional nondegenerate binary alternating comparison space admits [336 equivalent decompositions](Coupling.md) into a plane and a four-dimensional perpendicular. A change of paired bases carries any one to any other. No selector respecting every symmetry of this unmarked table can pick one. A single common turn applied to the whole population would also leave its graph unchanged.

Use a specific population and the [one-target encounter rule](../emergent-observer/README.md). Initially there is one participant at each nonzero label. On one positive pair let a act on b, changing only b to c=a+b. Equivalently, just toggle the target's links to every other neighbor of the actor. This is a rule on the graph itself. We condition on one such event without prescribing its location. We keep the distinct participants even when two have equal readings. Only the final uncolored comparison graph is given. No previous graph, log, or persistent names enter the reconstruction.

## One encounter, one split

For each participant let its row list its comparisons with everyone in the graph. The following instructions survive any permutation of the rows and matching columns.

1. Find the single repeated row. It belongs to c. Its two carriers cannot be told apart.
2. XOR all rows including both copies. Equivalently mark the vertices with odd degree. The resulting row belongs to the actor a.
3. XOR the two recovered rows to reconstruct the missing profile b.
4. The participants silent to both a and c are the 15 active labels in the complementary four-dimensional sector. The three profiles a,b,c are the active labels in the encounter plane. The remaining 45 labels have nonzero components in both. In particular the sectors do not partition the participants into two disconnected groups.

**Proof.** Each initial row has 32 positive entries. The initial sum of the labels is zero because each coordinate occurs 32 times. Replacing b by a+b adds a to this sum. Bilinearity makes the sum of the final rows the row of a. This uses the [parity observation](../Otherness-Actuality/Orientation.md) with multiplicities. Distinct charge profiles remain distinct on the surviving labels because the missing b equals a+c. Agreement on every present probe implies agreement on b and therefore equality by nondegeneracy. The duplicate row is thus unique. The plane P spanned by a,c is nondegenerate since they are positive to one another. Its perpendicular Q has dimension four. Every label splits uniquely into its components in P and Q. In particular its P component is B(x,c)a+B(x,a)c.

This plane is the **only** two-dimensional subspace invariant under all comparison symmetries of the population. Every comparison symmetry of Q acting trivially on P preserves the population. A competing invariant plane would project to an invariant subspace of Q of dimension at most two. The symmetries of Q act transitively on its 15 active labels, so that projection must be zero. The plane must be P. The same proof works in every even dimension at least six. In dimension four the complementary plane also has dimension two, although the encounter plane is still identified by the rows.

For a=1, b=2 in adjacent paired binary coordinates the repeated row is 3. The odd-degree row is 1. The missing row is 2. The complementary sector consists of multiples of four. The graph alone identifies the roles up to renaming. It does not tell which of the two participants with row 3 was the target.

## What survives erasure?

* Repeating the encounter on the same participant restores the original graph and erases this privilege.
* Collapse equal rows to a single occurrence. Now the active table has just one missing label b. No split is invariant. For any proposed split choose a mixed vector d silent to b. Such vectors exist because the five-dimensional hyperplane contains 31 active vectors, exceeding the 18 pure ones. The turn about d fixes b and moves some member of the proposed plane outside it. It is a symmetry of the remaining table.
* If two positively paired labels alone are missing, the 15 vertices still having degree 32 are exactly the common perpendicular. The split is again recovered. For example, 2 acting on 1 and then 5 acting on 2 removes 1 and 2 after duplicates are collapsed. Thus two such events suffice if multiplicity is lost. One event never suffices in that experiment.

This is an inference from a specified class of preparations, not a proof that an event occurred. A static graph with the very same rows has the very same intrinsic boundary.

## A different boundary emerges from the actual reusable operations

The [encoded program](Extension.md) gives a second test. Here use all 63 probes and a collection of observed states S. No time order is needed. Define

    H = {p | the reading B(p,x) is constant over x in S}
    M = span of all x+y for x,y in S.

Then H is exactly the perpendicular of M. When M is nondegenerate the space splits as M plus H. The H component of every observed state is the same. If M is degenerate the two spaces overlap and this criterion alone does not give a direct split. For five observations with four independent differences spanning a nondegenerate space, their XOR is the common H component whenever the five are an affine basis with sum in H. In the five-cycles below this last property follows from the even degree of every vertex inside the orbit.

In the [implemented six-bit lift](Extension.lean), apply command 2 then 8 repeatedly. From label 1 the five states are

    1 → 58 → 4 → 44 → 19 → 1.

Their induced comparison graph is a pentagon. The five rows have just one dependence, their sum. Indeed any relation forces the two coefficients neighboring each vertex to agree. Around an odd cycle all coefficients then agree. Therefore the four independent even combinations give a nondegenerate four-dimensional space. The count of possible constant planes along the displayed prefix falls from 336 with one state to 80, 16, 4, then 1. Fewer than five observations cannot isolate a constant plane by this test alone. At most three differences leave an orthogonal complement of dimension at least three. If it contains a positive plane it also contains another, by adding a nonzero vector perpendicular to that plane within the complement to one of its basis vectors.

All 60 nonfixed starting states give the same constant plane. Its active labels are **20,33,53**. This is also the space fixed by every lifted command. The changing sector is the encoded graph of the tag, spanned by 1,18,4,40. Every lifted turn uses an axis there. The original hidden coordinate plane had active labels **16,32,48**. These differ. A sector hidden from changes in this program and a register designated hidden by the original encoding are separate operational concepts. A constant reading can itself be detectable.

## Reproduction

Run `bash verify-boundary.sh` with the sibling Lean project. [Lean lemmas](Boundary.lean) cover the sum after replacement, parity, row separation and silent-probe test. [Kernel log](boundary-lean.log). [Enumeration](boundary.py) checks reconstruction for all 2,016 ordered positive encounters, all 336 splits, the loss of multiplicity, all 1,008 positive two-hole configurations, and the concrete program. [Results](boundary.log). The uniqueness and dimension arguments are written proofs.
