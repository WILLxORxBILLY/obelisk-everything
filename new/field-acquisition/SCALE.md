# How much can one late bit cost?

**Update.** [Dimension theorem](DIMENSION.md) closes the descending checkpoint gap at every width and gives a sharp rank-dependent stabilization theorem for the general public menu. The earlier sufficient conditions below remain valid.

[Interactive experiment](scale.html) · [Compiler](return_paths.py) · [Verification and sources](SCALE-SOURCES.md) · [Literal replays](scale-native)

**One bit can cost linearly many turns.** With 3t+1 ordered questions, knowing which of two return lists will be required costs 6t+4 turns. Learning the choice after the outward trip costs exactly **6t+4+2⌈t/2⌉** in the worst case. This holds for every t≥1 with as few as 2t+2 prepared coordinates. An arbitrary number of extra coordinates does not improve it.

There is a structural qualification. The bit selects t independent changes. If the same rank-one change of coordinates accounts for every future substitution, the premium is at most four turns, however long the list. For menus of many possible lists we obtain an exact reduction to choosing checkpoints. Even deciding if **four** extra turns suffice can be NP-complete. Deciding if **two** suffice on that paired calendar takes polynomial time for n≥2p.

![A two-way return schedule and the size of the information penalty](scale.svg)

## 1. What the actor must actually do

Use the [ordered interface](ORDER.md) and [public information game](PATTERN-GAME.md). All linear arithmetic is over the binary field. A state starts at (0,s) for arbitrary n-bit s. Actor (u,v) adds itself to (x,y) iff uᵀy+vᵀx=1. At each scheduled boundary require x=0 and read exactly bᵀy with one fixed nonzero sensor. Return to (0,s) for every s. The deterministic actor word uses public announcements only. Unbounded computation, extra turns and arbitrary clean frames are allowed in the lower bounds. There is no feedback from s or earlier answers.

This is an added service requirement. If a stored answer can be repeated in place of another observation, all the revisits can be discharged from memory and the phenomenon disappears. Under the original comparison and collision test, omitting an independent outward question leaves a pair of inputs equal on every other outward row and unequal on that row, by solving the independent equations. Repeated rows add no distinctions. Here a second collision matters. Controllers must use the same outward word on indistinguishable public histories. We compute the smallest repair that makes closure possible on every continuation.

Let a₀=b and let a₁,…,aₚ, together with b, be independent, p≥1. Question i is announced before slot rᵢ, with 1≤rᵢ≤i. The calendar is known. After answering aₚ, learn a set R from a public nonempty menu of equal-size ℓ-subsets of {1,…,p−1}. Read the indicated earlier questions in **decreasing** order and restore. All return labels can equivalently be disclosed together at that time. There are m=p+ℓ observations and m+1 compulsory changes. Maximize over all independent assignments fixing b and over R. We measure turns, with other costs in §7.

Call H a legal set of cuts if it hits every interval [rᵢ−1,i−1] for rᵢ>1. Equivalently each block (l,h] between consecutive points of {0,p}∪H is fully announced by slot l+1. Define

    L = min over legal H of max over R of |H ∪ R|.

**Checkpoint theorem.** The controller price is at most 2(p+1+L). Equality holds whenever n≥p+L+1, in particular for n≥2p. The special families in §4 have equality already at n=p+1. For arbitrary smaller dimensions use the bounds below. The proof makes no restriction to checkpoint controllers.

## 2. Compile a legal solution

At a clean boundary y=Ms with M invertible. In a block (l,h] solve aᵢᵀw=1 for l≤i≤h. Independence guarantees a solution. To move from i to j inside the block set

    d = aᵢ+aⱼ,    u = M⁻ᵀd,    v = Mw.
    Apply (u,0) then (u,v).     M ← M(I+w dᵀ).

Indeed uᵀv=0, so the two activations coincide and x clears. The sensor changes from aᵢ to aⱼ. Right factors with the same w telescope, since dᵀw=0. Store one w per block. Walk outward through every request. Retrace the blocks, subdividing each reverse move only at required interior positions. Each block's accumulated factor cancels exactly. Stop at every cut even when no read is due there. This gives p+1+|H∪R| pairs with a common prefix independent of R.

## 3. Why advance preparation cannot beat the bound

A block from F to G costs exactly 2 rank(G−F) turns by [ORDER §1](ORDER.md). Briefly, for h actors put dual components in U. The activation map is lower unitriangular times Uᵀ on prepared inputs, hence has rank rank U. Cleanliness puts its image in ker U. The prepared displacement therefore has rank ≤h/2. Conversely, a binary transvection can extend the fixed space of GF⁻¹ by one at each step and costs two turns.

Factor each outward difference into a minimum number of rank-one terms. Its sensor row is dᵢᵀ=(aᵢ₋₁+aᵢ)ᵀ. Choose an image basis with one column vᵢ hit by b and all other columns w killed by b. The coefficient of vᵢ is necessarily dᵢᵀ. Write a for the number of extra columns w over the whole ascent. Write Uᵢ for the cumulative image span through i. Mark

    G = { j in 1,…,p−1 such that Uⱼ₊₁ strictly contains Uⱼ }.

**Simultaneous bound.** For this one prefix, every continuation R needs at least 2(p+1+|G∪R|) total turns. This holds even if G is illegal.

To see it, put cᵢ=aᵢ+b. The c₁,…,cₚ are independent. At the summit

    M−I = Σ_{j<p, j≥1} (vⱼ+vⱼ₊₁)cⱼᵀ + vₚ cₚᵀ + Σ w eᵀ.

Restrict inputs to the common kernel of W_R=span{cₚ, cⱼ for j∈R} and project outputs modulo the span E of the extra w. What survives has rank equal to the dimension spanned by the classes of vⱼ+vⱼ₊₁ for j outside R, since their row functionals remain independent. For each j in G outside R, at least one of vⱼ+vⱼ₊₁ and the extra columns at j+1 lies outside Uⱼ. Such witnesses are independent in chronological order. Together the indicated differences and E therefore span at least |G∖R| dimensions. Quotienting loses at most a. Every compulsory suffix term has row in W_R. Exact return forces at least |G∖R|−a extra suffix terms. Adding the a already paid proves the bound.

**Adversary in sufficient dimension.** At each announcement choose the new row outside the disclosed span including b, annihilating U at the last completed read, while dim U≤L. This works even for simultaneous announcements since the old disclosed span has dimension ≤p and the annihilator has dimension ≥p+1. If growth stays within L, every late row must see growth between its release and read. Otherwise aᵢᵀMᵢ=aᵢᵀ=bᵀMᵢ, contradicting invertibility. So G is legal. Choose the worst R in the simultaneous bound.

If dim U ever exceeds L, fill the remaining independent labels arbitrarily. Concatenate all rank factorizations through return into column and row matrices V,D with inner dimension C. Closure gives VD=0, so C≥rank V+rank D. The rows of D span the p independent cᵢ. Thus C≥L+1+p already. Both cases allow an offline worst instance for each deterministic policy.

## 4. Sharp bounds without dimension slack

Let B be the maximum number of disjoint closed intervals [rᵢ,i]. The [independent disclosure adversary](CAUSAL.md) forces dim Uₚ≥B for every n≥p+1. At each selected release kill accumulated columns until dimension B is reached. The j earlier selected rows pair triangularly with newly forced columns. With f requests disclosed, the disclosed span meets the annihilator in dimension ≤1+f−j≤1+p−B≤n−B, so the next independent choice exists. This forces total growth. It need not locate each growth at a prescribed cut.

Let Z be the row space of M−I, dimension z. The outward factorization has inner dimension p+a and ranks ≥B and ≥p, giving z≥B−a. Restriction to the common kernel of W_R forces at least z−dim(Z∩W_R) extra suffix terms. Always C≥max(p+B,p+1+ℓ).

**An unrestricted set of pivots.** In fact every controller incurs at least

    2(p+1+ min over |K|=B−1 of max over R of |K ∪ R|).

Extend the independent rows c₁,…,cₚ to a coordinate basis of the dual space. Choose z coordinate indices J making projection injective on Z by row reduction. Then dim(Z∩W_R)≤|J∩({p}∪R)| simultaneously for every R. Discard p if present. Keep each remaining interior index, mapping any indices outside the interior to distinct unused interior positions, truncating to B−1 first if necessary. There is room since B≤p. Neither moving an outside index nor truncation increases the number outside R. At least B−1−a positions remain unless already at B−1. Pad up to B−1 arbitrarily, adding at most a positions. This gives a **single** K with |K∖R| at most a plus the required suffix extras on every branch. No legality is assumed for K. This distinction lets us prove hardness even at full span.

For two returns A,B' sharing c positions the two intersection dimensions sum to ≤z+1+c by the dimension formula. Consequently the total premium above 2(p+1+ℓ) is at least

    2 max(0, ⌈(B−1−c)/2⌉).

When both returns themselves hit all intervals there is also a universal upper premium 2⌈D/2⌉, D=|A∖B'|. For D>0 compare the ⌈D/2⌉-th exclusive position on each side. Take the prefix through the later of these positions from its own set and the strict suffix from the other set. Any crossing interval contains the splice, and all other intervals are hit on their own side. At most ⌈D/2⌉ chosen points are absent from either set. For D=0 use the common set.

**Binary cells.** Partition the 2t interior positions into t consecutive pairs, p=2t+1. For a cell [l,h] release request h+1 at l+1. Other requests start with release 1, then take running maxima to make releases monotone. The minimal cut intervals are the cells, B=t+1. Each word chooses the first or second position in each pair. For two words D is Hamming distance and c=t−D. The bounds coincide. A midpoint obtained by changing ⌊D/2⌋ differing letters of the first word suffices. For opposite words the premium is 2⌈t/2⌉. This is order-sharp in m since separate round trips cost ≤4m while the baseline here is ≥2(m+1).

**More letters and advice.** Use t cells of width d and the d constant words. For any s of them the return sets are disjoint. The s intersections with Z have summed dimensions ≤z+s−1, by passing to the quotient by the common line of cₚ and using disjoint coordinate supports. Some branch needs ≥⌈(s−1)(z−1)/s⌉ extra suffix terms. Adding a and using z≥t+1−a gives ≥t−⌊t/s⌋ extra pairs. Assign cuts as evenly as possible among the s symbols for equality. With h bits of advice depending only on the return choice, partition the d symbols into ≤2ʰ groups. The largest has size at least s=⌈d/2ʰ⌉, and balanced groups attain this. The exact price is

    2(td+2+t+t−⌊t/s⌋).

## 5. The computational threshold

Assume n≥2p and an explicit menu. For binary cells delete surplus cuts until one per pair remains. A return word w charges t plus the Hamming distance from the cut word to w. Thus the exact premium in pairs is the minimum enclosing Hamming radius, the classical **Closest String** objective. With h bits of initial advice the analogous objective uses ≤2ʰ centers. This establishes both directions via explicit calendar construction and extraction of the optimal value. The lower bound concerns the value even for controllers whose internal actions do not resemble centers.

Allow more general equal-length subsets R on the same paired calendar. The extra pairs are exactly the smallest possible maximum number of chosen positions missing from R. Zero requires a common allowed position in every cell. For at most one, prohibit simultaneous selection of every pair of positions missing from the same R. These are binary clauses on the cell choices. [one_extra](return_paths.py) uses the implication graph. A consistent implication-closed assignment extends greedily by adding a literal with all its consequences. If both choices contradict, contraposition gives an already forced conflict or mutual implication of a literal and its negation. This is polynomial even with many omissions.

**At most two extra pairs is NP-complete**, even if each list omits exactly three interior positions and individually hits every cell. Membership follows from the cut certificate. From a nonempty 3-CNF on v variables with three distinct variables per clause take t=v. First position means false, second true. For each clause omit exactly the three positions making its respective literals false. Chosen omissions count false literals, so at most two per list is equivalent to satisfying every clause. The restriction on 3-CNF follows by splitting long clauses with fresh links, deleting tautologies and repeats and padding short clauses by all sign choices of fresh variables. An empty clause can be mapped to all eight clauses on three variables. The known price is 8v−2, and the hidden price is ≤8v+2 if satisfiable and exactly 8v+4 otherwise. With at most two omitted positions the two-pair budget is automatic. No assumption about P versus NP enters the reduction.

### Hardness at minimum dimension

We can remove the sufficient dimension requirement for a restricted NP-complete language. Take **three cells per variable**, t=3v, and n=p+1 or any larger dimension. Form ordinary clause lists on the first copies only. Add agreement lists as follows. For every pair of copies of one variable, omit one position in each encoding opposite values, together with one arbitrary position of any third cell. Include both orientations and every possible third position outside those two cells. There are 12v(t−2) such lists, each still omitting exactly three positions in distinct cells. All lists are individually legal.

A satisfying assignment repeated on its three copies is a legal cut set missing at most two positions on each list. Conversely, by the unrestricted pivot bound, a controller within four extra turns yields a size-t set K missing at most two positions on every list. If K selects opposite values in two copies of one variable, it also selects a position of some third cell since t>4. An agreement list omitting all three would contradict the budget. If K doubles up on a cell, the other two copies must therefore be empty. Such a triple contributes only two positions. Every triple contributes at most three, so reaching t requires **exactly one selection in every cell**, with agreement. The first copies now satisfy the input formula.

Thus in the syntactically restricted family containing all these guards and first-copy clause lists, an assignment certifies membership even at minimum ambient dimension. General menus are at least as hard there. No NP membership claim for arbitrary low-dimensional menus is needed. The compulsory cost is 8t−2, and unsatisfiability forces exactly six extra turns because three omissions always suffice as an upper bound in pairs. [guarded](return_paths.py) constructs the menu, and [pivot_bound](return_paths.py) evaluates the unrestricted lower bound by enumeration.

## 6. A limit on what one bit can change

Suppose after a shared history the alternate suffix is obtained by right multiplying every nominal row by the **same** invertible T, known at the split. Require that the nominal future announcements can be recovered online and the histories are paired for each embedding. Simulate a nominal policy. At the split change F to FT, follow the nominal future frames right multiplied by T, then change T back to I. The two splices cost at most 4 rank(T−I) turns in total and all internal distances are unchanged. No intermediate observation is required at a splice. Thus one common rank-one substitution has bounded price. In the opposite-word example exchange each pair of rows, fixing the rest of an extended basis. The rank of T−I is t, and at least t is necessary since the t requested differences are independent. This gives linear scaling in the required rank too.

## 7. Costs and the arithmetic boundary

For q explicit lists store qp membership bits and O(p log(p+1)) calendar bits. Exhaustive planning takes O(2^(p−1)(p²+qp)) elementary bit tests and additions on O(log(p+1))-bit counters, streaming the cuts. A paired menu needs only 2ᵗ choices. Two words need one scan. The one-extra solver uses O(qt²+t³) Boolean operations and O(t²) working bits with a Boolean adjacency matrix. Python sets add ordinary storage and indexing overhead. Once cuts are given, at most p binary systems and O(p) frame updates suffice. Conservative O(pn³) bit operations, O(n²+pn) bits and O(pn) actor output bits suffice on indexed storage. Each turn on a Boolean circuit uses O(n) gates and O(log(n+1)) fan-in-two depth. Ordinary Turing machines can implement these arrays with polynomial overhead. A direct parity circuit with memory can answer all m logical questions with O(mn) gates. The theorem measures a constrained reversible interface.

Routing assumes the supplied calibrated sensor of [SYNTHESIS](SYNTHESIS.md). No new prime search occurs here. On (3,5,11,13,19,29) the seven requests are 1,4,8,16,32 followed by 8,1 or 16,4. For either sensor 2 (partner 313) or 63 (dyadic), t=2 gives 16 versus 18 turns. The calendar is (1,1,2,2,4). Hidden cuts 2,3 add a stop without a read on each return. The [schedules](scale.json) are examples of the guarantee over embeddings. If the labels themselves were promised in advance the guarantee would change. These seven reads are a separate workload from the historical protected ten.

At the arithmetic boundary D is the product of the currently selected primes, at most 1,181,895 (21 bits, check by multiplication). A product tree has five multiplications when unused leaves are 1. Each of seven observations needs an exact residue modulo 313 and a square membership test, or the dyadic class modulo 8. A direct table of 313 bits can be filled with 313 squarings and reductions. The check reconstructs each boundary from scratch including unsensed positions. A general supplied bank costs at most the sum of prime bit lengths for the integer register, with n−1 schoolbook products at that width per fresh fold, plus sensor costs from the synthesis ledger. No continuous precision, geometry or probability is assumed. This establishes neither physical realization nor a polynomial solution for finding partners on an unchanged sealed carrier.
