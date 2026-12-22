# One occupancy reading, two operators, and a missing state

[Interactive model](index.html) · [Exact enumeration](build.py) · [Core and operator checks](verify.py) · [Lean](Probe.lean) · [Replay](replay.sh)

## What predates this construction

The Dec 11 [source trail](../axiom-backend/EVIDENCE.md) records “1. positivity exists”, “two alternatives”, “there exist fields”, “the dualities emerge”, “it is just charge and otherness” and “or does positivity imply that?” on diverging branches. [Alternatives](../axiom-backend/Alternatives.lean) distinguishes an inhabited carrier from the two answers available if arbitrary occupancy tests are admitted. The original [port transport](../../obelisk-v7/core/ObeliskV6/Bridges/PortTransport.lean) already gives the triangle square. [Previous work](../angular-29199/Result.md) proves how a cyclic transport contrast exposes every hidden direction, and how to normalize that crossing to a quarter turn. [Clock work](../clocks-29078/Read.md) separates a reversal on supplied edges from the production of edges. [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) supplies state relative to continuations. Those results did not by themselves select the cylinder.

## Starting operation and what is supplied

Take n≥2 possible lengths 0 through n−1 of nested initial segments. Permit independent occurrences. A block reports whether any of its occurrences occupies level k, for each k from 0 through n−2. Union of nested segments is maximum. Even without this realization, any symmetric, monotone, idempotent operation on a chain with bottom as identity is maximum, by bounding f(x,y) between f(x,0) and f(x,x) for y≤x.

For two blocks count the positive replies without naming the blocks. At the first unequal nonempty block sizes the histories are triples. Up to relabeling this gives

    fₖ(a,b,c) = [a>k or b>k] + [c>k].

The ambient graph connects triples differing by one cover in one coordinate, the covers of the product order. Use unit mass per history and unit conductance per edit. The chain, product, anonymous two-block test and counting are supplied. No probabilities, radial weights, grid operators or rotations are input to the resulting enumeration. The elementary test is compiled on all 64 triples in [Contact.obl](Contact.obl).

## Two quotients of one read

Globally, equality of f determines precisely the unordered multiset of i=max(a,b) and j=c. Locally, connect equal readings by silent edges. No silent edge can swap distinct i and j since a single edit alters at most one. The shell max(a,b)=i is connected along its two arms meeting at (i,i). Thus connected components are exactly the ordered pairs (i,j). The program constructs these by flood fill before assigning these names.

Let C sum history masses by component, V=CCᵀ and E=CᵀV⁻¹ lift uniformly. Let U sum components with equal readings. The conditional projection onto the reading is

    R = V Uᵀ (U V Uᵀ)⁻¹ U.

Each component has vᵢ=(i+1)²−i²=2i+1 histories. Hence R splits an off-diagonal pair in ratio (2i+1):(2j+1), exactly the previous equilibrium split. It is the unique orthogonal conditional projection for counting measure. Equivalently the lift of a given reading maximizes Shannon entropy on its compatible microscopic histories.

Count edges crossing between components. Across i→i+1 there are i+1 choices of the other coordinate on each arm, hence 2(i+1) edges. Across j→j+1 there are vᵢ edges. Divide each by the mass of its source. This gives rates 2(i+1)/(2i+1), 2i/(2i+1) along the first axis and 1 along the second wherever moves exist. With zero column sums this is exactly the [frozen generator](../../obelisk-v7/engine/arena/hosts.py#L127). The common factor 1/(2n) in archived masses and conductances cancels.

At a non-tie of a,b only the larger can change the answer by a unit step, giving two candidate directions. At a tie both upward edits can change it and neither downward edit can. Together with two c directions this gives four slots, with missing outward moves held at the boundary. On histories let T put 1/4 on each changing edge and the rest on staying. Thus W=CTE=I+L/4. Four is the smallest uniform denominator for this equal-edge rule for n≥3. At n=2 the largest degree is three, so the four-slot prescription uses the same untruncated convention. Slower clocks are possible.

This is a single read on a cover graph. Equal answers give R, while the incidence of differing answers gives W. Changing the weighting to one per component and one per distinct link, while keeping the same read partition and component adjacency, gives a flat product with zero commutator. The counting choice matters.

## Why three and the general criterion

For p and q independent lengths in the two blocks the same reasoning gives masses vₚ(i)=(i+1)^p−i^p and crossing counts p(i+1)^(p−1), with the other block's mass multiplying both. A shell is connected by first raising all coordinates to the maximum. Equal arities give identical coordinate dynamics and the entire hidden subspace remains invisible in the unordered observations. For unequal arities the inward rate at i≥1 is

    p i^(p−1) / ((i+1)^p − i^p) = 1 / ∫₀¹(1+t/i)^(p−1) dt.

It strictly decreases with p. Thus every superdiagonal of the difference of the coordinate generators is nonzero. The [previous triangular inverse](../angular-29199/Result.md) applies. Consequently unequal arities are necessary and sufficient here for full two-snapshot recovery and exactly n(n−1)/2 active quarter-turn planes. Use any common positive step small enough for stochasticity. The case 2+1 is the first possible unequal size. The ratio vₚ(1)/vₚ(0)=2^p−1 also identifies the block size from the multiplicities. This minimum is inside this family only.

## The same event makes the crossing and the memory defect

Put m=min(a,b). At component (i,j) a tie occurs in exactly one history out of vᵢ. Compared with an ordinary flat tick the tied history contributes the following change to the column of component probabilities

    δᵢ/4 = (e_{min(i+1,n−1)} − e_{max(i−1,0)})/4

in the first axis, with j fixed. At i=0 this uses the flat reflected convention. If D is the radial minus flat generator, Dᵢ=δᵢ/vᵢ. This is exactly the column that made the previous angular decoder work.

The constant m is unchanged on every allowed microscopic transition. It was forgotten by E. Put P=EC. Since T is symmetric,

    (CT²E − W²)V = C T (I−P) T Cᵀ = BᵀB,     B=(I−P)TCᵀ.

There is one tie and 2i non-ties in each component. Centering these columns and summing their outer products gives, in (i,j) order,

    (CT²E − W²)V = [D diag(2i(2i+1)) Dᵀ ⊗ Iₙ] / 16.

Thus the first moment of one tie generates the orientation contrast. Its conditional variance gives the exact two-step cost of forgetting the history. The columns δ₁ through δ_{n−1} are independent by the first nonzero row in each column. The defect has rank n(n−1). In particular repeated averaging cannot represent this persistent process, already at step two. At the four-bin origin return is 1/4 versus 5/24.

This particular lift keeps changing edits only. Adding equal-read microscopic moves to a continuous-time generator leaves the first compression unchanged and can change the future. The cylinder by itself does not determine a unique underlying history process.

## Two quarter turns

The coarse commutator [R,W] in the equilibrium metric is the compression of the microscopic [ERC,T], since CE=I. Its rank is n(n−1). The projection P onto component-constant vectors has [P,T] of rank 2n(n−1) by the defect identity. For either projection and self-adjoint transition, a singular pair h,v of the hidden-to-visible block gives the commutator matrix σ times [[0,−1],[1,0]]. Strip off σ on the active subspace and the square is −I. [Lean](lean.log) verifies the original bracket triangle with sum port gives that same oriented map. The plane counts are at two resolutions, not a sum of disjoint degrees of freedom. The Markov clock is not the normalized turn.

## Persistence and the exact future quotient

With fixed histories the unordered reading through future times distinguishes exactly (m,i,j). Interchanging a,b preserves every law. To prove the converse let uₜ be the expected endpoint count vector, obtained by differencing the threshold counts and supplying total two. Let F be a single flat reflected walk with rate 1/4 per side. Then

    uₜ₊₁ − F uₜ = Pr(iₜ=m) δₘ / 4.

The first nonzero correction occurs at tick i−m+1 with size δₘ / 4^(i−m+1) because the shortest path to the tie is all downward first-axis moves. For n≥3 these directions identify m. Its delay gives i, then the initial read gives j. If no correction occurs by tick n−1 the only possibility is m=0,i=n−1. This horizon is sharp because m=0 and m=1 with i=n−1 and identical j have identical observation paths in law through n−2. For n=2 the two δ directions coincide. The two initially ambiguous tied states with endpoints 0 and 1 have different probabilities of remaining tied after one step (1/2 versus 1), so tick two is necessary and sufficient for mean profiles. For the full reading law one tick suffices at n=2, as the exact three-outcome counts distinguish the two cases.

The exact F22 count is n²(n+1)/2. For n=4 it is 40. A four-valued supplement m is minimal with the component fixed, because i=3 allows all four values. [Native Core](binary.json) verifies two binary probes. The [timing receipt](times.json) also verifies that one exact delayed mean profile at tick three, together with the present profile, suffices in this case. Neither claim means one random sample suffices.

## Verification

The general arguments above are written proofs. [Lean](Probe.lean) checks occupancy, join uniqueness, the shell identity, variance algebra, compression subtraction, commutator expansion, the prior triangle and the singleton control. The native Core and .obl certificates, exact rational comparison of both frozen operators for n=2…8 and the finite microscopic checks are separate. [Rank tests](exact.log) give n, p, q, histories, components, global readings, largest exit rate, commutator rank. [Interactive checks](view.log) use a mock DOM.
