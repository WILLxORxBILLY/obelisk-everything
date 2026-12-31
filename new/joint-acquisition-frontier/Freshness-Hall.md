# Logarithmic signal width for long runs across an entire reusable switch family

This is a mathematical extension of [Origin 50–53](https://github.com/WILLxORxBILLY/obelisk-everything/blob/44d3d8c34a6010e1aad1ade37afe5aed27e25116/new/relational-origin/PULSE.md) and the [four-block composition-affine family](Force-Grassmann.md). It is about a declared finite alphabet, actual once-only full-change observations and replay horizon in a mathematical experiment, not a claim of physical identity independent of its anchor. The relevant matching principle is Hall's theorem, applied as in Origin 50.

## 1. Generalized exact matching lemma

Let n sites have distinct nonzero signatures s_i∈F2^d which span F2^d. Each site's permitted word c must satisfy s_i^T c=1. With L disjoint full batches, every one of the nL words must be different. Set L=floor((2^d−1)/n). Then **every such signature set admits exactly L full batches**, attaining the raw counting bound.

Proof: make L copies of each site and a bipartite neighbourhood graph to the nonzero words satisfying its condition. For a subset T of t sites whose signatures span rank h, the union of neighbourhoods has size 2^d−2^(d−h). Since the signatures are distinct nonzero, t≤2^h−1. For proper nonempty T, t+1≤n, so

    2^d−2^(d−h) ≥ 2^d t/(t+1) ≥ 2^d t/n > L t.

For T equal to the entire roster, h=d, so the neighbourhood has size 2^d−1≥Ln. For subsets of copies it suffices to include every copy of each site occurring in that subset. Hall's theorem gives a matching covering all Ln requests. Group each site's assigned words into L batches. Necessity is the total alphabet bound; the empty subset is vacuous. The construction charges the matching/table itself. This improves the previous case-specific need to check all Hall subsets when distinct spanning signatures are supplied.

## 2. A single public signature map works for all 2^a complementary frames

Let n=4a and use the independent complement-four switches in orthonormal coordinate blocks from Force-Grassmann; each block can be E or U=I+J4. Choose d with

    ceil(log₂(n+1)) ≤ d ≤ 3a.

A public surjection S:F2^n→F2^d can be chosen whose n nonzero column signatures are all distinct, span the codomain, and XOR to zero inside every four-block.

Construction: first take d0=ceil(log₂(n+1)). Since 4a+1≤2^(a+2) for every a≥1, d0≤a+2. Choose a two-dimensional subspace H of F2^d0. There are 2^(d−2)−1 nonzero cosets of H, at least a because n≤2^d−4 (both n and 2^d are divisible by four). Select a such cosets with representatives spanning the (d−2)-dimensional quotient, possible because a≥d−2. List each coset's four elements as the block signatures, all nonzero, disjoint and with zero XOR. Their differences span H and their images span the quotient, so their union spans F2^d0. Let those columns define S0. Each row has even parity inside every 4-block, so its row space lies in E={row: each block parity is zero}, dimension 3a. Extend the independent rows of S0 to any d≤3a within E, for instance by adjoining independent even pair rows within blocks. Existing coordinates preserve all signature inequalities, new rows preserve block XOR zero, and row rank is d. This proves attainability on the entire stated interval. Conversely a signature map invariant under both complement rosters must annihilate the all-ones vector of each block, so rank at most 3a; distinct nonzero signatures require n≤2^d−1. The dimension interval is exact for this restricted signature invariance contract.

For a switched atom v=e_j+sum_{i in block}e_i, S v=S e_j, exactly the same signature as the unswitched reference atom at that coordinate. Thus every one of the 2^a rosters has the same set of signatures under a single public map, not a supplied frame index. Let W=im S^T. For each allocated short word c, the routed covector is w=S^T c in W, with v^T w=(S v)^T c=1 at its prescribed root. Any root of any frame computes its own signature and selects its current assigned short word from the public site-local schedule. The function depends only on that signature and batch position. No comparison against a hidden frame label is required to choose it. The Hall construction gives a common table for all rosters, with all nL short words distinct and thus all covectors distinct because S has full row rank.

These are exactly the sufficient conditions of Origin 50's full-change model for current routing and replay stock of preceding L−1 complete batches. Full-change equality at the held actual root is relative to a continuing root bank, with at most n attempts and no indistinguishable current substitute word. A whole-roster change to an alternative frame would preserve these signatures and so is **not** detected by this word assignment alone. Numerical frame identity must be verified separately under a commitment contract, and physical identity requires actual root continuity. This is not a theorem of absolute commissioning or untrusted local measurement.

## 3. Polynomial-run signal width with explicit costs

For requested run length T (count every exposed batch, including failed/retracted acquisition), choose

    d=ceil(log₂(nT+1))

when this fits d≤3a. Then floor((2^d−1)/n)≥T. For T polynomial in n, the upper constraint holds from sufficiently large n=4a, and the signal dimension is logarithmic rather than the entire linear rank of the data bank. For T=Θ(n²), d=3log₂ n+O(1), attained for this whole family. This is a sharp alphabet/dimension lower and upper in the given class. For n=64, a=16, T=2016 gives d=17≤18. The short subspace has rank 17 and the roots themselves still span rank 64. Within this signature-invariant class the maximum total disjoint batch count is floor((2^(3a)−1)/(4a)); larger counts require changing the map contract or actual bounded expiry. Full-rank small examples of Origin may use other tables that do not require identical signature across the two alternate forms.

This does not reduce the exact contact or live-reading requirements for free. Each batch needs n live full-difference checks of up to d bits each (or a specified equivalent local circuit), one actual visit per root, observed before/during versions, the real selector and signal allocation, complete restoration and an authoritative output cut. A schedule index distinguishing at least T successive batches costs at least log₂ T bits when old words remain available; a supplied bounded replay stock and actual expiry are part of the contract. Unlimited retention and unbounded runs with finite alphabet eventually repeat and cannot be solved by this schedule. Rewinding the controller while earlier words remain usable also fails. No private random source, absolute anchor, hardware truth flag or spontaneous interaction is inferred.

The joined acquisition price is now precise enough to optimize: if a run requires Q scalar data calls and each must have the actual rooted service, full local observations may cost nQd additional scalar bits even if a trusted local AND exports one verdict. A mathematically optimal data-call complexity is not automatically a mathematically optimal total system. The next target is an explicit joint certificate sharing the same live arithmetic path while compressing the needed observations and pricing what is lost. This is an abstract mathematical resource question.

## Replay

[freshness-hall-check.mjs](freshness-hall-check.mjs) constructs coset signatures, extends their row rank with exact integer linear algebra, and verifies 338 admissible dimensions across n=4 through n=64, including n=64,d=48. It constructs explicit matchings at n=4,8,12,16,24,32,64, including rank 8 at d=6 and all 131,008 unique words of the 2,047-batch n=64,d=17 schedule, exceeding the target T=2016, without materializing every graph edge. See proof and controls in [freshness-hall-checks.json](freshness-hall-checks.json). Written theorem; no claim of Lean or external source verification.
