# Which distinction survives every choice?

[Interactive ring and edge tests](View.html) · [Lean](Odd.lean) · [Core and .obl checks](proof.log) · [Coherent comparison](compare.log)

## The three meanings of cancellation

An odd collection of writes with XOR zero rules out a **linear** bit reversing on every write. A bit of arbitrary complexity exists exactly when the undirected graph of legal transitions is bipartite. Necessity follows by alternating around every undirected closed walk. Conversely, in each connected component take path length modulo two from one base point. Two paths giving different answers would yield an odd closed walk. The choice of base point fixes the names of the colors.

An executable odd return also rules out a bit, but an odd undirected walk need not be executable in its recorded order. For example, the three arrows 0→1, 1→2 and 0→2 already obstruct a reversal. The local contact law itself admits a directed three-cycle in [the seventh participant](../participation-trace/selector/Probe.lean#L155). The earlier [traveling contact](../participation-trace/selector/traveler/README.md) uses a different enabling predicate. The [parity descent result](../parity-from-otherness/README.md) distinguishes expression identities from permitted flips. The result below uses the original lower-degree predicate throughout.

## A complete test by degree

For a legal edge e=(s,t), let D_d(e) have one entry for every nonempty subset M of at most d contact positions. The entry is the product of the M bits at s XOR the corresponding product at t.

**A Boolean polynomial of degree at most d reverses on every edge iff no odd collection of legal edges has D_d sum zero.** Its coefficient vector must have dot product one with every D_d. Therefore every dependency must have even length. Conversely if this condition holds, assigning one to each D_d extends linearly to their span, since any two representations differ by an even dependency. Extend to a basis. The resulting functional gives the coefficients. This is the earlier [linear write test](../interference-29078/Read.md) applied to changes of products. It also explains the use of Obelisk's cancellation dual in [Obstruction.obl](Obstruction.obl).

At degree one, D is the actual XOR write. At full degree, the products and the constant span every Boolean reading, since multiplying the appropriate literals gives the indicator of any state. The constant drops out of differences. Cancellation of all columns means every state occurs an even number of times among endpoints. An odd such set is exactly the obstruction witnessed by an odd undirected cycle. This is a complete hierarchy within binary readings. Polynomial degree and circuit size are distinct resources.

## A sharp separation under the original law

Use seven residual positions numbered 0 through 6, low bit first, plus receiver D and its leaf. Fixed graph rows are 100,56,113,50,46,95,37. The [degree cancellation](../origin-29078/Read.md) gives these exact rules, checked against the full nine-position contact graph for all 128 inputs.

|Actor|Active guard|Write|
|---|---|---|
|2|x₂ and p, where p=x₀ XOR x₆|113|
|4|x₄ and q, where q=x₁ XOR x₃|46|
|5|x₅ and exactly one set bit in s AND 95|95|

All three masks occur on continuing paths and 113 XOR 46 = 95. The guard flags p,q are unchanged by all three writes. There are 70 legal ordered edges. Of these 68 admit indefinite continuation from the target, on 60 viable states. This is an existence-of-continuation test allowing ties.

On continuing edges a reversing reading is parity(s) XOR x₂x₄. A move by 2 or 4 has even weight and toggles the other active factor. A move by 5 has even weight and toggles both factors. The product changes unless exactly one factor was active. That exception occurs exactly at 36→123 and 48→111. Their targets have no successor. The continuing minimum degree is two because the three writes already obstruct linear reversal.

On all edges use

    g = x₅ XOR x₀ XOR p·(x₀ XOR (1 XOR q)·x₁).

When p=0 this reads x₅ XOR x₀. Actor 2 is excluded. When p=1,q=0 it reads x₅ XOR x₁ and actor 4 is excluded. When both flags are 1 it reads x₅ and actor 5 is excluded because the two pairs already contribute at least two active bits. Direct substitution proves reversal. In each sector the rule is linear. The two unchanged distinctions determine which linear reading works.

The nine edges below cancel the endpoint differences of every single bit and every pair product.

    5→116     13→124    19→61
    21→100    22→56     24→54
    33→126    34→125    48→111

Their number is odd, which proves the degree-three minimum. One change gate plus arbitrary XOR cannot exceed degree two. [Grade.obl](Grade.obl) uses exactly two changes for the cubic and one for the continuing quadratic. [Lean](lean.log) checks the edge list, cubic reversal, cancellation and additivity of the witness. Frozen Core computed the signed anticommutator on the full and continuing operators. The cubic succeeds on all edges and the quadratic fails on the unfiltered graph. The [smaller-size scan](gap.py) exhausts labelled simple residual graphs of minimum degree at least two on 3–6 positions. None had a linear obstruction while retaining a nonlinear reversal. The seven-position example was found by a seeded search.

## Arbitrary periods from the same permission rule

For n≥3 take an n-cycle of actors c₀,…,cₙ₋₁. For each j from 1 to n−1 add a marker linked to c₀ and cⱼ. Attach a leaf only to D. At phase i, D touches the leaf, cᵢ₋₁ and cᵢ (cyclic indices), and the markers numbered i through n−1 if i>0. At i=0 no marker is active. The total is 2n+1 vertices.

Only D touches a leaf. In the fixed part, markers have degree 2, ordinary actors 3, and c₀ has degree n+1. When comparing two active neighbors of D both degrees increase by one. No marker can act. At zero c₀ sees just the previous ordinary actor below it, and that actor has no active marker. At one c₀ sees all markers plus c₁ below it. At every positive i only the current ordinary actor has its marker active among the active ordinary actors. Sending at i toggles the two cycle neighbors, and either all markers at zero or just marker i elsewhere. This gives phase i+1 exactly. The distinct marker counts 0,n−1,…,1 prove exact period even without actor names. The n=3 instance reproduces the previously proved starting graph by relabeling.

## Two simultaneous permissions, no ordering choice

Place two such modules of lengths n and m around the same D and leaf. They have no other links between them. Each module supplies one sender at every state. The possible updates are (i+1,j) and (i,j+1). Every pair of phases is reachable.

Require a reading f whose next value is the same function of its current value whichever send occurs. In particular f(i+1,j)=f(i,j+1). The reading is constant on translates of (1,−1). This vector has order L=lcm(n,m), so the nm states split into g=gcd(n,m) orbits. The sum i+j modulo g distinguishes them and advances by one under either move. Thus **every** such deterministic reading factors through this clock, even if it was allowed to be irreversible. When g=1 no changing deterministic reading survives. If g is odd and greater than one, the finest clock is odd. A reversing bit exists exactly for even g.

In any finite strongly connected directed graph the analogous maximal clock is length modulo the gcd of closed-walk lengths. Appending a common return path shows path length from a base state is well defined modulo that gcd. Every deterministic factor has a periodic orbit through its base value since the base lies on a closed walk. Its period divides every closed length, by transporting to each state on that orbit. Thus it factors through the length clock. The product above gives an explicit realization using the recovered law.

[Graph tests](rings.py) check 38 single sizes and 36 coupled pairs. The four Cycle programs compute every guard and write and derive the clock on the attained configurations. Core separately minimizes per-module contact probes. The minima add for fixed individual probes on the Cartesian product because either module can vary with the other held fixed.

## The complementary coherent test

After t moves with a from the first ring the endpoint is (i+a,j+t−a). Two distinct first-ring counts first agree at t=L because their difference must be divisible by both n and m. Different orders of the same counts already meet earlier. This distinction matters.

Let U,V be the commuting shifts of the two modules. Each may acquire a unit phase depending on its own current ring phase. Write hₙ,hₘ for the products around one lap. The relative operator W=V†U has

    Wᴸ = hₙ^(L/n) · conjugate(hₘ)^(L/m) I.

The clock labels its g orbits and the relative phase accumulated within each orbit is an independent observable. On a localized start the two extreme histories have orthogonal endpoints before L positive sends. Their overlap at L is the scalar above. The signed test charges −1 for odd active marker count in the moving module. This is a chosen comparison law. It has hₙ=(−1)^(n(n−1)/2). For 3 and 5 one gets opposite signs. Frozen Core verifies W¹⁵=−I on the fifteen physical coordinates and +I in the unsigned control, with the unused sixteenth coordinate zero. A balanced coherent comparison of the two extreme histories thus sends the localized input to opposite detectors. This is an exact model calculation, not a hardware run.

A second test retains both choices at every send. K±=(U±V)/2 satisfy Σ K†K=I on the physical subspace. [compare.py](compare.py) computes each outcome-word probability by its minus count, checks total probability one through depth 15 and compares the two sign laws. They agree through 14. At 15 the all-plus probabilities are 155117522/4¹⁵ and 155117518/4¹⁵, a small difference. The perfect contrast belongs to the two-arm test only.

## Replay

Run `bash replay.sh` in this directory. The adjacent inputs and executables are read only. The arbitrary-size arguments are written proofs. Lean checks the finite obstruction and reversal. The Core and language runs are exact executable checks of the displayed instances.
