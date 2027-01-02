# Prescribed-order acquisition on the F18 plane

[Exact compiler](ordered.py) · [Disclosure theorem](CAUSAL.md) · [Interactive experiment](order.html) · [Source and claim ledger](ORDER-SOURCES.md)

A fixed nonzero sensor b asks bᵀy. The input (0,s) ranges over the full n-bit cube. Observations are nondestructive and require x=0 at the read boundary. Every requested mask must be presented in order, and the carrier must return exactly to (0,s). Actors are fixed given the public list, with no feedback from s, extra axes or free permutations. Consecutive identical readings can be taken without moving. This article allows all requests to be known at compile time. [CAUSAL](CAUSAL.md) removes that assumption.

Append b at both ends and coalesce equal neighbors to obtain a₀=b,…,aₖ=b. If k=0 the price is zero. Otherwise let S be the list a₀,…,aₖ₋₁, with nonadjacent repetitions retained, dᵢ=aᵢ+aᵢ₊₁, r=rank S and h=k−r. All masks are nonzero. The compiler reports movement boundaries. Observe every original occurrence at its boundary, including requested b's. Implicit endpoints and any intermediate restoration do not require an observation.

**Fixed-order theorem.** Over the binary field the exact minimum in turns is

    T = 2 min Σᵢ rank(Mᵢ₊₁−Mᵢ)
    M₀=Mₖ=I,   Mᵢ invertible,   bᵀMᵢ=aᵢᵀ.

It satisfies 2k ≤ T ≤ 2k+2 ceil(log₂(h+1)). The upper schedule is deterministic polynomial time. Exact optimization takes 2^O(min(n,h)²) poly(n+k) bit work, plus input normalization, by §§1–3. This is polynomial for bounded nullity and also for h=O(√log(n+k)). We make no polynomial-time claim for unbounded parameters. §4 gives an exact combinatorial rule at nullity two.

|Requested order, with endpoints|Minimum turns|Reason|
|---|---:|---|
|1, 2, 3, 4, 6, 1|12|An odd relation cannot change direction inside its run|
|1, 2, 4, 3, 6, 1|10|Five rank-one changes suffice|
|2, then the ten historical rows, then 2|22|The first required row is 1, so sensor 2 must be revisited|
|63, then the same ten rows, then 63|22|Eleven changes attain the lower bound|

The ten rows are 1,2,4,8,16,32,27,45,14,48. Free ordering previously gave 20 and 22. Here both historical words use ten observations. The first few prepare and restore moves can be inspected in [order.json](order.json).

## 1. Exact distance between clean frames

Every clean boundary acts by an invertible matrix on y. In any l-turn block put actor dual components in columns U and prepared components in V. For input (0,y), activations are c=L Uᵀy with L lower unitriangular, since an activation equals its initial comparison plus contributions of earlier activations. Cleanliness gives Uc=0 identically, so rank U ≤ l−rank U. The rank of Vc as a function of y is at most floor(l/2). Composing with an invertible initial frame F preserves rank. Therefore moving F to G costs at least 2 rank(G−F).

For equality let H=GF⁻¹. Pick y with Hy≠y and put z=Hy. Neither is in Fix H. A linear functional u killing Fix H and hitting both y,z exists since their quotient classes are nonzero and either equal or independent. The transvection I+(y+z)uᵀ fixes Fix H and sends y to z. Replacing F by this transvection times F gains at least one independent matched input and changes rank by at most one. Iterate. Each transvection I+vuᵀ with u·v=0 is exactly two F18 turns, (u,0) followed by (u,v). This proves equality, including for arbitrary actor words. It is a direct application of classical reflection length, with the factor two derived for this interface.

A finite exact baseline optimizes successive frames by Bellman's recurrence, retaining the least cost to each legal frame and a predecessor. There are at most 2^(n²) frames. In the code this branch handles positive search gaps when h>n. More economical implementations are possible.

## 2. A uniform short schedule

Choose a direction hitting a basis extracted from S by solving the all-one equations. At most h positions remain unhit. Until none remain, choose another direction hitting at least half the remaining rows. Group by highest set bit and set direction bits in increasing order to achieve the majority in each group. This needs at most ceil(log₂(h+1)) additional directions. Let their joint span be P including the initial direction.

For each edge choose pᵢ∈P hitting both endpoints. If no single generator hits both, sum one hitting each. Use M₀=I, Mᵢ₊₁=Mᵢ(I+pᵢdᵢᵀ). Each factor is invertible, since pᵢ·dᵢ=0. Its physical directions are vᵢ=Mᵢpᵢ and uᵢ=Mᵢ⁻ᵀdᵢ. This gives the required observation in two turns per change. Every prefix preserves P, hence the residual Mₖ−I has image in P. Its image is also killed by b since the last row is b. The residual rank is at most dim P−1. Repair it by §1. In practice replace the last target by I and factor directly, which can only save turns. Computing all targets and repeatedly solving linear equations takes O(kn⁴) schoolbook bit operations as a conservative bound for this implementation.

With a common hitting direction closure telescopes. If a unique nonempty relation is odd the [earlier lower bound](ZERO.md) forces two additional turns. A useful additional case is rank two with repeated positions. In an optimum of 2k each right factor must hit both endpoints (see §4). On the two-dimensional question span each factor transposes the two distinct incident rows and fixes the third nonzero row. An odd number cannot compose to identity. Conversely use two directions projecting to a dual basis. Their span pairs perfectly with the question span. For even k the product there is an even permutation fixing b and therefore identity. All updates vanish on the annihilator of the question span, which complements those two directions. For odd k the residual costs two. This rule is independent of ambient n.

## 3. Compress the exact search into the dependencies

Consider a candidate budget 2(k+e). For each frame difference Δᵢ, bᵀΔᵢ=dᵢᵀ. In its image choose one column hitting b and a basis of the rest killed by b. Thus Δᵢ is a main outer product on dᵢ plus extra outer products whose image columns are invisible to b. By §1 at most e extras occur in total. Conversely such a decomposition between invertible frames suffices, since even a nonminimal decomposition upper bounds rank.

Let P now denote an n-by-t full-column-rank matrix spanning **all** image columns. Let W be the subspace spanned by the extra columns in those coordinates, of dimension g≤e. Choose coordinates so W is the last g axes and bᵀP is the first unit row. Write q=t−g. With columns vᵢ,w and rows l in compressed coordinates,

    Δᵢ = P (vᵢ dᵢᵀ + Σ w fᵀ),    w∈W,    lᵀ=fᵀP.

The sum is over that edge's extra terms. Closure implies the first q coordinate sequences of vᵢ lie in ker D, where D has columns dᵢ. They are independent since the image columns span. The first sequence is all ones. Since the dᵢ span the even sums of S, dim ker D ≤ h+1. Thus **t≤h+1+e**. Enumerate these q rows with the first fixed. The code uses a complement to the all-one sequence for the remaining rows. Adding multiples of the first coordinate to the others is a legal basis change preserving W and the sensor.

For each trial, guess projections zᵢᵀ=aᵢᵀP incrementally, starting and ending at the first unit row. Track the restricted prefix Fᵢ defined by MᵢP=PFᵢ. Initialize F₀=I and update

    Fᵢ₊₁ = Fᵢ + vᵢ(zᵢ+zᵢ₊₁)ᵀ + Σ w lᵀ.

The first row of Fᵢ is zᵢᵀ. Enumerate the last g bits of vᵢ and all extra pairs (w,l) within the remaining budget. Reject singular prefixes. The full map differs from identity only into im P, so it is invertible exactly when Fᵢ is. Require Fₖ=I. In addition to F, the dynamic program stores

* the running XOR of zᵢ on each of h independent relations of S, required to vanish at the end,
* the span of zᵢ, required to have dimension at least t−(n−r),
* the span of extra w, required to equal W, and the number of extras spent.

These data suffice. The relations make the assignment aᵢ↦zᵢ linear on its span. The dimension condition is exactly when the map extends to a surjection onto the t-bit space. This constructs P by elimination. To lift the extra rows fᵀ, their values on im P are fixed by l. On this subspace the final update is zero by Fₖ=I. On each complementary basis vector x, the needed cancellation Σᵢvᵢ(dᵢ·x) lies in W by the q relation checks on D. Solve for the values fᵀx using the spanning extra w. This proves full closure. No hidden consistency issue remains when merging dynamic states with different past witnesses.

There are 2^O((h+e+1)²) compressed systems, states per layer and choices per state, including all spans in canonical reduced form. The layer index is external. Reconstruction and frame factoring are polynomial in n+k. Test e in increasing order strictly below the constructive gap from §2. Since e≤ceil(log₂(h+1)), this proves the stated parameter bound. A large exponent is still a practical limit. The alternative Bellman branch can also be expensive.

## 4. Exact local rule at nullity two

Assume the common hitting system fails. The three nonzero relations on S are one even E and two odd O, O△E. Mark the positions in E around the cyclic list. A run includes two consecutive marks and every intervening position. For two marks there are two such arcs.

**Rule.** The cost is 2k+2 if a run contains the entire support of an odd relation. Otherwise the cost is 2k. The surplus cannot exceed two because after hitting a basis at most two unhit rows remain and a second direction can hit both.

**Necessity.** At 2k each change is rank one, Δᵢ=vᵢdᵢᵀ with b·vᵢ=1. The right label pᵢ=Mᵢ⁻¹vᵢ hits its starting row and hence its ending row by invertibility of I+pᵢdᵢᵀ. Closure gives Σ(vᵢ₋₁+vᵢ)aᵢᵀ=0. In every coordinate the changes of v are an even relation, since they sum to zero. They therefore vanish outside E. Consecutive equal physical directions also have equal right labels because the preceding right factor fixes its own label. One label must hit all vertices in a run. An odd relation there is impossible. The same necessary test works at any nullity by marking the union of all even relations.

**Sufficiency.** Use three colors, the nonzero vectors of a two-bit space with alternating form [x,y]=x₁y₂+x₂y₁. Color each run by a nonzero label p. Adjacent runs must have different colors. At a mark i define zᵢ as the sum of its incident colors. At an unmarked i choose any nonzero zᵢ different from its run color. Thus [zᵢ,p]=1 on every incident edge. The sum over E vanishes by telescoping. We need only ensure the sum over O vanishes too.

Let X=O∩E. Let C be the set of runs whose endpoints have different membership in X. The sum over X is the sum of the colors on C. Write c=|O∖E|. The number of marked vertices is even, so alternating two colors is always a valid starting coloring.

* If O has unmarked positions in two different runs, arrange for those run colors to differ. If needed recolor one run with the third color. The two available z choices at one such position differ by its run color. At the other they differ by a different run color. These independent differences permit any required sum after all other choices are fixed.
* Suppose c>0 and all those positions are in one run R of color A. Their possible sums are precisely the two vectors z with [z,A]=c mod 2. The requirement on the marked sum becomes that the number of A-colored runs in C have parity c, since |C| is even. If C contains a run neither equal nor adjacent to R, realize either parity. Use A on R alone or also on that nonneighbor, and color the remaining paths alternately with the other two colors. Otherwise C is empty or a pair among R and its neighbors. A mismatch would put an odd support inside R. Indeed an empty C makes X empty or all marks. A pair including R makes X one endpoint or its complement. A pair of distinct neighbors makes X both endpoints or their complement. In each case choose O or O△E accordingly. For two marks any X can already be taken within R. This contradicts the hypothesis.
* If c=0 then |X| is odd. In the alternating coloring, each color occurs an odd number of times on C, since the runs of each parity partition the marks into endpoint pairs. Select two nonadjacent runs of opposite parity in C and recolor both with the third color. Their two old contributions cancel the previous nonzero sum. Such a pair exists. Otherwise every run of one parity in C touches every run of the other. Each count is odd and at most two, so C is just two neighbors. Then X or its complement consists of one mark, an impossible singleton relation on a nonzero row.

The two vanishing sums extend the prescribed evaluations aᵢ↦[zᵢ,·] linearly. Their rank is two because a single nonzero evaluation throughout would contradict an odd relation. Extend to the ambient space. Transposing embeds the two label directions into the prepared space. The physical directions of the resulting right factors stay constant off E and toggle by a fixed vector at E. To see this, each prefix preserves the embedded plane and maps the unique nonzero vector of that plane killed by the current row to the one killed by b. At a mark the label difference is exactly the former vector. As in [ZERO §3](ZERO.md), start the recurrence with the incoming label at vertex zero. The even number of toggles brings that label back, and summation by parts gives total update equal to the fixed toggle vector times the sum over E, hence zero. This completes the proof.

For 1,2,3,4,6 the marks are 1,3,4,6. The run 1,2,3 contains an odd relation. Exchanging 2 and 3 breaks that obstruction. [two_relations.py](two_relations.py) checks the rule against §3 on all 8,394 non-affine two-dependency spaces of cyclic lengths four through eight with nonzero rows and no identical neighbors. Positions may repeat nonconsecutively.

## 5. Implementation and cost boundaries

Run `python3 ordered.py 3 1 2 3 4 6`. Every block lists pairs [u,v], each expanded to (u,0) then (u,v). Only block boundaries carry obligations. The CLI coalesces adjacent duplicates for movement. Preserve the original list to emit every repeated read. [order_native.py](order_native.py) expands the example words in the original interpreter. A separate integer loop computes every historical and calendar answer from its actual prepared product.

With fixed historical labels, M=1,181,895 fits in 21 bits and every prepared product divides M. Rational b=2 uses Q=313 and fold parameter 1/157. Dyadic b=63 uses Q=2 with parameter 2/3 over ℚ(√1181897). See [SYNTHESIS §7](SYNTHESIS.md) for local-to-global obligations and [CARRY](CARRY.md) for precision. Over supplied inert banks, with label bit sum L, setup and full exact product reconstruction each cost O(L²) schoolbook operations. Dyadic residue evaluation after setup costs O(n) per observation. There is no new search for a prime label or partner. This access contract does not solve the separate sealed rational synthesis problem.

Once the word exists, each arbitrary fixed actor costs O(n) bits to describe, O(n) Boolean gates and O(log(n+1)) fan-in-two depth per turn. Add the actual number of sensor evaluations. An ordinary circuit can answer a supplied list of m explicit parities with O(mn) work and O(log(n+1)) parallel depth. The minimization is internal to reversible acquisition. It establishes neither a general computational speedup nor physical realization.
