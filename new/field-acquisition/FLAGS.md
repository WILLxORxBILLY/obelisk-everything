# Exact price of an announced basis return

[Interactive lab](flags.html) · [Compiler](flags.py) · [Evidence](FLAGS-SOURCES.md) · [Previous schedule](TEMPORAL.md)

**The previous linear schedule cannot reach the full odd-rank maximum.** Its exact increase is 2t turns at rank 4t+3. The general maximum there is 4t+2. The result doubles the previous guarantee at even t. The [interleaved schedule](INTERLEAVE.md) now attains the general maximum with linear length by changing the release pattern and edge list.

![Overlapping and separate defects in matched six-axis returns](flags.svg)

There are two distinct results. One prices the rest of a word at a given frame. The second takes the minimax over the entire [temporal menu](TEMPORAL.md), including all policies before that frame.

## 1. Peak defect theorem

Use the binary public game of [DIMENSION](DIMENSION.md). At a clean boundary the prepared state is Fs on every input s. The fixed sensor is b. For the remainder let k independent edge rows D=(d₁,…,dₖ) be known, independent also of b. The initial sensor satisfies bF=b+Σdᵢ. Visit the successive labels by adding the edges in order and restore pointwise. The last edge is the final return, with no additional observed b. Count from F, including restoration. The following formula requires no assumptions about how F was reached.

Write J=ker D, choose input columns xᵢ with Dxᵢ=eᵢ, bxᵢ=0, and put

    E = (F−I)J,       d = dim E,
    Cᵢ = J + E + span{xⱼ : j≤i} + span{Fxⱼ : j>i},
    hᵢ = codim Cᵢ.                                     (0≤i≤k)

The exact minimum in F18 turns is

    2(k + d + maxᵢ hᵢ).                                  (1)

The first term is compulsory movement. The second counts errors no remaining edge can touch. The third counts the largest deficiency after allowing those errors. In particular hᵢ≤min(i,k−i), by comparing with the full initial and final bases. Summing defects over time can arbitrarily overcharge. The maximum bound ⌊k/2⌋ is attained by paired swaps across a middle cut. See §3.

### Necessity from the algorithm

The primitive F18 actor adds (u,v) on comparison uᵀy+vᵀx=1. A label mismatch at a clean frame separates some input. A common announced history forces identical actions before a fork. [ORDER §1](ORDER.md) proves that the exact clean movement price is twice the rank difference. In particular F→F+v dᵢ uses (u,0),(u,v) with uᵀ=dᵢF⁻¹, provided uᵀv=0. The comparison outcomes then agree. Require bv=1 to change the sensor.

By [sensor-first peeling](DIMENSION.md#1-delay-all-surplus-work-until-restoration) including the last home edge, it suffices to take one rank-one move per edge and a terminal correction. Briefly the image of a desired movement G−F contains v with bv=1 and b(G−F)F⁻¹v=0. Otherwise the two functionals agree on that image, forcing bGF⁻¹(G−F)=0 and bG=bF. Peeling drops the remaining rank by one. Transporting the next move by left multiplication with the discrepancy of the two frames preserves the outstanding rank. Triangle inequalities telescope. This covers arbitrary extra moves and dirty intermediate work.

Let W be the terminal displacement image just before correction. On J the movement never changes F, so E⊆W. At cut i, columns already visited equal their terminal values and unvisited columns still equal Fxⱼ. The image therefore lies in Cᵢ+W. Invertibility requires all hᵢ missing dimensions, and E is already included in Cᵢ. Hence dim W≥d+max hᵢ.

### Sufficiency by simultaneous repair

Quotient outputs by J+E. The increasing prefix spans Pᵢ of x₁,…,xᵢ and decreasing suffix spans Sᵢ of Fxᵢ₊₁,…,Fxₖ are two flags, possibly with repetitions. Both run between zero and the whole quotient since J+E=FJ+E. There is one basis adapted to both.

Here is a constructive proof. At each strict prefix jump i, take the largest j such that Pᵢ∩Sⱼ contains a vector outside Pᵢ₋₁. Append one such vector. For every l the dimension of Pᵢ∩Sₗ increases exactly when l≤j. Thus the appended basis spans each prefix and its members belonging to Sₗ span that suffix. The vector is missing from P_c+S_c precisely on the integer interval j<c<i. Exactly h_c intervals are live at c.

Assign nonempty intervals to slots in starting order, reusing a slot when its previous interval ends strictly before the new start. A new slot is necessary only at a simultaneous peak. For each slot sum the basis vectors assigned to it. Modulo P_c+S_c this sum recovers its sole missing vector if active. Lift each sum to ker b by adding, if necessary, a column in J hit by b. Let W be the span of E and these lifts. We have Cᵢ+W equal to the entire output space for every i, W⊆ker b and dim W=d+max hᵢ.

At edge i replace Fxᵢ by xᵢ+w for w∈W. The other current columns span a hyperplane, including FJ. If the proposed xᵢ misses the hyperplane, take w=0. Otherwise some generator w escapes it, since the other columns together with xᵢ and W span everything by Cᵢ+W and E⊆W. The change hits b because bFxᵢ=1 while b(xᵢ+w)=0. All intermediate frames are invertible. The final discrepancy has image in W and the rank metric restores it. This proves (1).

**Obstruction for a class of menus.** Suppose a first stage can end at identity at compulsory cost. Subsequent labels lie in span(b,Y) for independent b and k rows Y, ending at b+zY with z≠0. Optional intervening known round trips can just be undone. Finish by any fully announced basis of span Y summing to zY. The large controller can move one rank per edge until return, using a direction hitting b and killed by the current transformed difference. Thus F−I factors through (b,Y), except for round trips which telescope. Consequently d≤1. Equation (1) gives a premium of at most 2(1+⌊k/2⌋) turns above compulsory, however long or adaptive this middle stage. At total rank 2k+1 with k≥3 this is strictly below 2k. A proof of unrestricted impossibility would also have to cover other schedules, including late disclosure during the return.

## 2. Exact extremum of the temporal menu

Keep every slot and release of [TEMPORAL §3](TEMPORAL.md#3-the-public-schedule). Let t≥2, k=2t+1, r=2k+1, m=15t+13 and s=n−r≥0. Set e=(T(n)−2(m+1))/2. Then

    min(t,⌈s/2⌉) ≤ e ≤ min(t,s).                           (2)

In particular e=0 at minimum width, e=1 one axis later and **e=t from s=2t−1 onward**. This is a sufficient threshold. The intermediate bounds do not determine the first saturation width in general. Taking t=g forces 2g turns in 15g+13 observations for g≥2. The leading constant in the unrestricted observation problem remains unknown.

### Matching upper policy

Skip storage by using one common direction on each initial loop. From b serve each of the t individual qᵢY labels with a separate trip out and back. Proceed to b+zY using a direction hit by b and killed by Y, undo each clearing excursion, then use the same direction throughout the return. This adds exactly t rank units. It works for every placement and uses only released information.

For the other bound use [TEMPORAL §4](TEMPORAL.md#4-small-width-achieves-the-compulsory-price). Load S=I+ZU with Z any k independent columns of ker[b;U], now of dimension k+s. When Y is released, its restriction to that kernel is onto and rank(YZ)≥k−s. Retain independent columns of YZ and replace only the remaining columns of Z by lifts of a complement in the kernel. Each change is one unsensed shear on a U row. Every such frame has square-zero displacement. This costs at most s rank units. Now YZ is invertible and the previous proof applies verbatim on the disclosed coordinates, with additional coordinates fixed in the coefficient description. The loops, challenges, two-pass clearing and arbitrary basis return attain compulsory price thereafter.

### Force enough projected rank

Normalize the wide controller as in §1. Write g=min(t,⌈s/2⌉), ignoring g=0. After loading, the displacement factors through U. Its left annihilator has dimension at least n−k. Choose the first min(s,k) rows of Y there independently modulo (b,U), then complete Y. Write B for the coordinate subspace on these first rows. It has dimension at least 2g−1.

The public Y walk adds a change factoring through Y. Immediately afterwards write the Y-projected displacement as a term on U plus A₀Y. All q in B kill the U term. Put a=rank A₀. After challenge and clearing write F=I+E₀+HY, where E₀ factors through (b,U), and A=YH. Clearing never alters H. We force rank A≥g.

* If a>t, choose the t+1 challenge coordinates to span a complement of rowspace A₀ and then fill. Modulo their span at least k−(t+1)=t projected dimensions survive.
* If g≤a≤t, choose all t+1 independent modulo rowspace A₀. The original image of A₀ survives by testing columns killed by the new rows.
* If a<g, keep the latter independence and force growth. Let C span the columns of A₀ and all Yv from challenge moves to date. While dim C<g select q in B killing C. The available dimension is at least (2g−1)−(g−1)=g. On entry qYF=qY. If qYv=0 the new qY and b give the same output row on an invertible frame, impossible. Earlier selected q rows thus pair triangularly with their Yv columns with diagonal ones. The available space intersects the span of previous q rows and rowspace A₀ in dimension at most a. This permits an independent choice. After g is reached fill remaining choices independently modulo rowspace A₀. There is room since a+t+1≤k.

In the latter two cases the successive coordinate differences q₁,q₁+q₂,…,qₜ+z are independent modulo rowspace A₀. Dual inputs isolate all their projected direction columns as well as im A₀. This proves the rank claim.

### Extract all g units, including pre-existing errors

For the return let J=ker Y, E=E₀J=im E₀, d=dim E. If d≥g we are done. Otherwise let

    N = {q : qYE=0},    h=dim N ≥ k−d,    M=I+A,    l=g−d.

Here qYE=0 means annihilation of the subspace YE. On N the row map q↦qM is injective because qYF=qMY. Further rank(A restricted to N)≥g−d=l and h≥2l+1.

We need l-dimensional L⊆N with L∩LM=0 and z in neither space. The next lemma gives precisely this. Choose the consumed rows to span a subspace containing LM and the unconsumed rows a complementary subspace containing L. Both components of z must be nonzero. If z belongs to L+LM this is automatic. Otherwise put z+x on the consumed side for some nonzero x∈L, and complete. Choose a basis on each side summing to its component by starting with that component and adding all other members into it. This gives a legal return.

At the split each qY with q∈L annihilates Cᵢ of §1. It kills J and E, and it kills the visited input columns since q lies on the remaining side. It kills the unvisited Fxⱼ since qM lies on the consumed side. Thus hᵢ≥l. Formula (1) charges d+l=g. The adversary can simulate each deterministic controller in advance and fix a single valid transcript. This proves (2).

### Binary splitting lemma and deterministic construction

Take N,M,l,z as above. Decompose N=B⊕C with dim B=l and C containing the kernel of A on N. This is possible by extending a basis of the kernel. Consider graphs L of all linear maps B→C. Set D=2^(h−l). No graph contains a nonzero vector fixed by M.

Count bad incidences averaged over the finite set of graphs. For a nonzero x∈N with xM∈N, both x and xM can belong to the graph only if their B projections are independent. A zero projection would require a zero vector, excluded by injectivity. Equal projections would require x=xM. Independent projections prescribe two graph values and contribute exactly 1/D². Thus all pair events contribute at most (2^h−1)/D² < 1/2. The events z∈L and z∈LM each contribute at most 1/D, using injectivity on N. Since D≥4 the total is strictly below one. Some graph avoids everything. This is finite counting with no probabilistic primitive.

[flags.py](flags.py) fixes graph entries deterministically by choosing the smaller conditional count. Each completed output functional imposes linear equations on x and xM. For the next partially fixed functional the two remaining input tails have rank 0, 1 or 2. Count each case by testing which of the two tails and their sum vanish. Enforce the corresponding linear relations on the residual output bits. A consistent rank-j system contributes 2^(−j). Exclude dependent original projections by inclusion and exclusion on the two projections and their sum. A singleton has just one such test. All counts are powers of two or short sums thereof with O(k) bits. There are O(k²) bit choices with a constant number of O(k³) eliminations per choice, giving conservative O(k⁵) bit work. No enumeration of the graph family is required.

## 3. Matched controls and limits

On the six-prime bank take b=2 or 63 and the five complementary coordinate rows y₁,…,y₅ in [flags_native.py](flags_native.py). In these coordinates the starting frame replaces b by b+Σyᵢ and swaps y₁,y₂ and y₃,y₄. The two orders below use identical preparation, masks at entry, edge set, sensor and restoration rule.

|Edge indices|Defects after 0 through 5 edges|Return turns|Including six setup turns|
|---|---|---:|---:|
|1 2 3 4 5|0 1 0 1 0 0|12|18|
|1 3 2 4 5|0 1 2 1 0 0|14|20|

For p paired swaps the adjacent order has peak one, while taking the first member of every pair before its mate has peak p. This proves sharpness of the peak term for even k and appending a fixed coordinate handles odd k≥3. These are exact prices from a specified frame. Reoptimizing preparation from scratch could change the task.

The return algorithm uses polynomial binary elimination, conservatively O(n⁵) bit operations and O(n³) stored bits with the full trace. The rank and word parameters in (2) are linear in t. Public masks and placements require O(mn) bits. The explicit proof algorithms use polynomial work in n and m plus the challenged controller's own costs. An F18 turn has O(n) Boolean gates and O(log n) depth with bounded fan-in. A direct cached Boolean parity service omits the compulsory clean presentations. There is no circuit separation, physical realization claim or conclusion about uniform prime synthesis.
