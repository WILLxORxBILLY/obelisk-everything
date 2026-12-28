# The exact threshold for mandatory progress

[Signed law and notation](../Signed.md) · [Backward test](Backward.md) · [Implementation](blocks.py)

Take any nonempty labeled bank. Let K be the charges forced with the same sign by everyone, d its dimension. For any finite block w of questions let L be the result of the [reverse scan](Backward.md) starting at zero and r its dimension. We call r the rank of w here. For a signed block use the rank of its questions. A signed block is called feasible if its replies are legal from at least one full state. No stochastic assumptions.

**Dichotomy.**

* If r > d, every occurrence of the block forces the common dimension up to at least r, whatever replies are observed on a possible branch. This increase cannot be undone.
* If r ≤ d, one can prepare by reversible steps, realize **any feasible signing of the block**, then return exactly to the original labeled bank. Every label survives. Every report stays obtainable. The setup can be chosen without knowing the requested signing. The return can depend on actual replies. Reversible here means some legal undo exists.

The second clause permits a setup, which matters. From a fixed bank with no setup an exact test for growth is given below. Whether an individual step is possible, chosen or guaranteed remains distinct. In particular the detours are existence claims for reply paths.

## The two scans

Write F_c(P) = (P ∩ c-perp) + span(c) and F_w for the forward iteration. On any legal branch the new common space contains F_c(K). Indeed the common silent charges are retained and c is forced with the observed sign. This bound can be strict if labels drop out. If c belongs to K nothing changes. If c is other to some k in K there is equality by the [transport lemma](../Families.md). Otherwise dimension grows strictly. The map on subspaces is monotone under inclusion.

For totally singular P,Q put

    R(P,Q) = dim P + dim(Q ∩ P-perp) − dim(P ∩ Q).

This is the largest dimension of a totally B-isotropic subspace of P+Q. Indeed the displayed dimension is attained by P + (Q ∩ P-perp), which is totally singular. It equals dim(P+Q) minus the rank of the pairing between P and Q. The alternating form on P+Q has twice that rank, by taking bases modulo their common intersection and using the two off-diagonal blocks. Quotienting by its radical gives the asserted upper bound by nondegeneracy.

The essential identity is

    R(F_c(P),Q) = R(P,F_c(Q)).

To see this, compare the two sums after intersecting with c-perp. In any subspace containing c, intersecting with c-perp leaves that dimension unchanged. A largest isotropic space already silent to c suffices. Otherwise intersect it with c-perp and add c, restoring the lost dimension. Now F_c(P)+Q and P+F_c(Q) contain c and have the same intersection with c-perp, namely

    (P ∩ c-perp) + (Q ∩ c-perp) + span(c).


Iterate the identity, moving letters from one argument to the other. With L = F_reverse(w)({0}) we obtain

    dim F_w(K) = R(K,L) = d + dim(L ∩ K-perp) − dim(L ∩ K).

In particular forward and backward scans from zero have equal dimension r. The result of the forward scan gives a lower bound on the final common dimension by inclusion. Equality of the formula with d is the **exact test for no increase** on the specified list from K. The unsigned scan never shrinks in dimension. So if it ends with d, each prefix used only identity or transport, when the actual common space agrees with the scan on every reply branch. If it ends above d, every possible branch increases. The condition only involves the ordered questions and the starting common space.

## Constructing the detour

For r ≤ d find a totally singular d-space H pairing onto the dual of L. Starting with zero, if a nonzero v of L is still silent to H, choose c silent to H with B(c,v)=1. This is possible because the pairing with H so far has independent columns, so H ∩ L is zero and v is outside H. If c is nonsingular replace it by c+v, preserving the constraints and toggling its quadratic value. Add c to H. The pairing gains one rank. After r steps extend to dimension d inside a maximal totally singular space. For this last standard fact in the split model, project H to its X coordinates U. Adjoin all pure Z vectors annihilating U. The resulting space is totally singular and has dimension dim U + n − dim U = n.

Move K to H with transports only. Pick v in H outside the present K. If v is other to K, ask it. Otherwise choose k in K outside H and a c pairing to 1 with both k,v and to zero with the common intersection. Those linear constraints are consistent by independence modulo the intersection. Adding k if needed makes c singular. Ask c, then v. Both are transports. Either construction keeps the intersection and adds v. At most 2d setup questions suffice.

Now L ∩ H-perp = {0}. Every current source forces no nonzero charge of L, since it contains H in its support. The reverse test therefore accepts every feasible signing from every source. The dimension formula gives no increase. Reverse the path by restoring each previous common charge with its old sign as in [the tour](README.md). This proves the dichotomy, including signed feasibility. Setup, block and return can be concatenated for any finite list of requests. One may enumerate countably many finite blocks with repetitions if bounded gaps are unnecessary.

## The seven-source threshold is exactly five

Require at each step that the [original finest report](../Unique.md) remain attainable on all possible replies, relative to the surviving labels. Call a prefix settled if these labels all give the same report value.

The prefix 24,40,4,8 with four zero replies is on the successful tree. It leaves A,C,G with the two possible report values A and C. Here d=4. Apply the detour to every feasible signed block of lengths one through four and concatenate. This finite, possibly huge list of round trips may be repeated forever. Hence one legal unsettled run contains **every such block with bounded gaps**, while retaining the distinction. Some blocks include repeats, so this example permits unchanged steps. The separate [527-question tour](README.md) has no unchanged step.

Conversely any rank-five block, even once, brings the common dimension to five. All surviving signed states then coincide. If the report was preserved it must already be settled. Five independent mutually silent questions such as 1,2,4,8,16 suffice for this implication. At length five these are exactly the kind of questions needed for rank five, since every step of the scan must increase dimension. Length alone never suffices. Alternation of 24 and 256 has rank one at every positive length.

**Thus for any finite menu of feasible signed blocks, requiring recurrent occurrences on a preserving run forces eventual settlement exactly when that menu includes a rank-five block.** For necessity, the same construction covers arbitrary lengths with rank at most four. For sufficiency only one occurrence is needed. The condition is nonvacuous. A successful strategy can settle first, then use the detour with d=5 after completing the common space with further questions if necessary. This result supplies no obligation to follow any schedule. Asking a full-rank block prematurely may simply destroy the report.

## Verification

Written proofs above. [dual.py](dual.py) checks the formula on all totally singular starting spaces and short lists as detailed in [Backward](Backward.md). From here `PYTHONPATH=.. python3 -B blocks.py` (Python 3.12.14, exit 0) checks the seven-source prefix and safety at each choice, then explicit detours for two rank-four lists, a length-30 rank-one list and a length-five rank-four list. It checks every feasible block of rank ≤ n−1 through length four on two wires and two on three wires from a bank of common dimension n−1. Exact returns on 14,760 and 4,900 signed detours respectively. The seven-source universal construction is by proof, without enumerating its very large period.
