# The cost of forcing the full width penalty

[Offline calculator](grid.html) · [Plate](grid.svg) · [Exact synthesis](minimum.py) · [Controller](grid.py) · [Adversary](grid_game.py) · [Evidence and sources](GRID-SOURCES.md)

For odd rank r = 2k+1 let N(k) be the minimum number of scheduled observations forcing the full r−1 extra F18 turns from width r to saturation. Under the unrestricted [public menu rules](DIMENSION.md),

    N(1) = 5,
    ⌈(5k+2)/2⌉ ≤ N(k) ≤ 20k + (12+6√2)√k + O(log(k+1)).

When the small controller must pay only the compulsory price, the lower bound improves to 3k for k≥2. Section 2 gives an exact finite minimization recurrence and witness extraction for any k. It becomes expensive very quickly. **The optimal unrestricted leading coefficient is open.** In units of r the bounds on the lower and upper limits are 5/4 and 10. Existence of a limiting coefficient is also open.

The grid count is exactly minimal within the modular schedules defined below, even with variable block sizes. Section 5 proves a sharp universal interpolation bound of 2t−1 edges on a fixed t-dimensional support for t≥2. A grid of delayed two-column tests needs just ⌈2√(m−1)⌉+4 working rows at active size m. A separate signal round is unnecessary. This changes the previous [60k construction](INTERLEAVE.md) to 20k at leading order.

![Two upper bounds and the necessary observation count through rank 201](grid.svg)

## 1. Two ways to end a simulation

Everything is binary. The finite public menu supplies linear relation templates, nonzero masks, common release times by deadlines and all injective placements preserving the initial sensor b. Adjacent labels differ, including both implicit endpoints b. A deterministic controller sees only releases. It must present every scheduled label on every input s at a clean frame (0,Fs) and restore pointwise. The rank r includes b and is the maximum over words. The same menu is used at both widths.

An F18 actor (u,v) adds itself on comparison uᵀy+vᵀx=1. If bF differs from a requested label, some s separates the two. If public histories coincide before a fork, both continuations require the same preceding action. By [ORDER §1](ORDER.md) the clean distance is twice rank difference. On edge d, the XOR of consecutive labels, the unit repair F → F+v d uses bv=1 and dF⁻¹v=0. The actors (u,0),(u,v) with uᵀ=dF⁻¹ agree in activation and clear the first half.

By [DIMENSION §§1–3](DIMENSION.md) any policy normalizes to one repair per observation plus terminal displacement rank. This includes early extra work. One peels a sensor-changing column from each proposed movement and transports its remaining discrepancy through later movements by left multiplication. Write the narrow optimum as 2(M+h), h≥1. The wide optimum at width 4k+1 must be 2(M+h+k) for a full penalty. Since the terminal displacement factors through the public rows, h≤k+1 in that case.

Use the [PENALTY §2](PENALTY.md) simulation of the optimal narrow policy. With p disclosed independent rows X, write F=I+CX and P=XC. The wide implementation maintains the same P with rank of its displacement equal to rank P. An independent announcement appends a new evaluation of C. Failure to lift a wide evaluation into the narrow placement requires im C to contain ker X in the narrow space. Indeed the difference between the fibre dimension and the dimension of its intersection with the old row span is r−p−rank C+rank P. It vanishes exactly in that case. An unsensed rank-one repair then suffices. Only p=k+1,…,2k can cost a unit.

For a full gap some path of this simulation must incur all k failures, hence reach full public rank. Just before the first one let t observations be complete. Put δ=rank P. At p=k+1 the narrow displacement has rank k+δ, so δ≤1. The t movement columns span its image, hence the k-dimensional kernel, and also a column hit by b. Therefore t≥k+1.

* **Abandon simulation.** Follow the simulation only up to the possible failure at p=k+1. If it occurs, take arbitrary legal unit moves to the end. Wide terminal rank is at most δ+M−t by subadditivity. If that failure never occurs, at most k−1 paid repairs are needed. Thus some first failure must have δ+M−t≥h+k. This argument alone does not guarantee a full-rank continuation at that failure.
* **Check which failures matter.** Use the direct finish only at first failures with δ+M−t < h+k. Otherwise keep simulating. On any worst path attaining h+k this hybrid must continue and incur all k failures. This gives both inequalities on the **same path**, even if other words have smaller rank.
* **Close the narrow frame.** Peel the first unit of restoration on the unobserved home edge, leaving rank h−1 or less. The remaining M−t+1 edge rows, including home, span a space S projecting to dimension k modulo the p old rows. This follows by summing successive differences to recover all future labels modulo the old rows. The rank k+δ displacement at the cut has row space in the old span. At most h−1 dimensions of it survive modulo S. Thus S contains at least k+δ−h+1 independent old rows, and M−t+1 ≥ k+(k+δ−h+1).

Together these give

    M ≥ max(2k+1+h−δ, 3k+1+δ−h).

Add the two bounds and round up. At h=1 the second gives 3k. No assumption about an independently announced final basis or about the order of disclosures enters this proof.

## 2. An exact finite recurrence for the unrestricted minimum

[minimum.py](minimum.py) synthesizes a menu across all continuations at once. Fix M, an admissible calendar and h. The two terminal budgets are h and h+k−1. Work on canonical histories in release order. An announced mask is a nonzero combination of disclosed generators or the next generator up to rank r. Disallow equal neighbors as soon as both are known. Separate announcements in a batch without inserting actions. Histories include released future slots.

For each width carry the reachable [residual states](residual.py) (P,L), with L the row space of C. At saturation use the visible game. At a node compute a family of pairs (S,W) of subsets of these two state sets. Each pair records **exactly** the narrow and wide states winning on one nonempty continuation menu. Keep its witnessing words.

1. At a leaf use the one pair of states within the respective terminal rank budgets.
2. At a movement pull each set back by existential legal successor. Each width can choose its own direction.
3. At a new generator pull back by universal legal evaluation of C. At an already dependent release use identity. For each distinct released label take either no branch or one of its resulting pairs. Intersect both components over the included labels, requiring at least one. Concatenate the corresponding word lists.
4. Drop empty narrow sets and pairs dominated by a larger narrow set and a smaller wide set. Keep one witness on ties.

Every continuation has precisely this decomposition by observed label. The universal evaluation comes **after** fixing the child menu, since a template cannot depend on a hidden evaluation. All pullbacks and intersections preserve dominance. Induction gives the exact root separation test, even with pruning. Accept iff the initial state wins narrowly and loses widely. The universal simulation bound forces both prices to be tight and the maximum rank to equal r. A rank below r would allow at most k−1 charges at starting width r.

Consequently N(k) is the first M with an accepting root over the M! calendars and 1≤h≤k+1. Search from the lower bound to the explicit bill below. The recurrence yields a matching menu at termination. The number of states at a history is at most 2^O(r²), so even with pruning allow doubly exponential time and space in r for linear M. Recursive code targets small instances. The explicit grid construction avoids this synthesis cost.

**Rank three.** All 66 calendar and budget combinations through four observations fail, including cases excluded analytically. Five suffice with sensor 1, labels (2,1,3,4,5) and zero-based releases (0,0,0,2,2). Independent minimax replay gives 12 and 14 turns. [DIMENSION §5](DIMENSION.md) gives another five-read witness. The new information here is minimality against arbitrary finite menus.

## 3. Grid schedule and its sharp price

At block start i errors have been retained and m=k−i. For m≥10 choose

    J = ⌈√(m−1)⌉,    L = ⌈(m−1)/J⌉,    w = L+J+4,
    l = 1+⌊(m−w)/2⌋.

Load m rows in m+1 observations, run l rounds of 14 observations, then clear in 2m−1 observations. Continue at m−l. For m<10 use the [PENALTY](PENALTY.md) tail as in [INTERLEAVE §5](INTERLEAVE.md), with j remaining directions at each successive size j=m,…,1. A final observed label precedes the unobserved home edge. Thus

    M = 1 + Σblocks (3m+14l) + Σtail (3j+4),
    T(r) = 2(M+1),    T(n) = 2(M+1+k) for n≥4k+1.

|Rank|Earlier interleaved reads|Grid reads|Grid small turns|Grid wide turns|
|---:|---:|---:|---:|---:|
|27|389|330|662|688|
|49|1,375|655|1,312|1,360|
|65|1,982|860|1,722|1,786|
|201|6,337|2,346|4,694|4,894|
|1,001|30,547|10,667|21,336|22,336|
|2,000,001|60,002,004|20,020,968|40,041,938|42,041,938|

**Exactly which schedules are optimized.** Consider the following modular contract. Require separate load from identity with hidden image dimension m, two commitments per round, a universal two-column test transfer, then an exit and reentry on an independent auxiliary row enclosing a universal four-row transfer on the longest branch. Require a universal clear on the m active rows. Universal means a fixed in-support edge sequence serving all invertible endpoints with the stated sensor rows and common restriction off the support, as in §5. The grid must span all m−1 non-a coordinates with LJ entries and reserve the four other rows. The next working list has two fewer rows. Use the specified tail starting at nine for k≥9, and the specified final label. Allow arbitrary positive feasible block sizes and grid dimensions.

The load needs at least m+1 columns since the hidden image lies in ker b but every direction hits b. The universal transfers take respectively at least 3, 7 and 2m−1 edges by §5. The intervening two auxiliary edges therefore give a minimum of 2+3+2+7=14 per round. These are matching lower bounds for this contract. Actual reachable endpoints can be less general, which is why this argument does not give a global lower bound.

Necessarily LJ≥m−1. Thus L+J≥⌈2√(m−1)⌉. The chosen dimensions attain equality. Indeed L is J−1 or J according as m−1≤J(J−1) or not. At the last round m−2(l−1)≥w is necessary. The largest possible l is exactly the displayed value. Both this maximum and m minus this maximum are nondecreasing, since the minimum w rises by at most one at each increment of m. The latter quantity starts at nine when m=10.

Subtract 14m from the remaining optimal bill at size m and call the result H(m). For m>9 it satisfies

    H(m) = 3m + min {H(m−j) : 1≤j≤l}.

H(10)>H(9). Induction gives strict increase, since the smallest permitted next size never decreases. Thus taking the largest feasible block is optimal at every step. The load, transfers and encoding below attain this recurrence.

**Asymptotics.** Write m′=m−l=m/2+√m+O(1). The excess over 20l is 3m−6l=6√m+O(1). The schedule has O(log(k+1)) blocks and √m′=√m/√2+O(1). Telescoping yields excess (12+6√2)√k+O(log(k+1)), including the bounded tail. This identifies both coefficients under the modular contract.

## 4. Constructing the test

Use the block invariants of [INTERLEAVE §§3–5](INTERLEAVE.md). Here are their roles and the modifications needed for this construction. Edges mean XOR into the current label. Each indicated batch discloses all its actual labels at its first slot. The entire menu is public. No transcript contains an unpriced hint.

At b let the old public rows have common kernel K, and K₀ be the kernel at block start. Load U, any m old rows independent together with b, by taking them as edges followed by their sum. On the first block U introduces the k original independent rows. All load labels are one batch. Set A=W=U. The active basis A always has size m and begins with W, the working list. The span of W stays inside the load space. Both lists are independent together with b. In the small carrier the frame F=I+Z satisfies

    rowspace Z ⊆ span A,     K ⊆ im Z ⊆ K₀.

Load with directions t+zᵢ then t, where bt=1, Ut=0 and the zᵢ are a basis of K₀. Each partial displacement squares to zero. In the wide carrier preserve witnesses fᵢ killed by b, with independent displacements spanning E. The rows of W must kill the witnesses and F⁻¹E. At block start the k+1+i public dimensions leave at least k+1−i=m+1 such rows including b. The load edges preserve both conditions.

**First batch, two reads.** Announce y independent of all old rows, then either y+a or b. The first route tests pairs, the second checks old rows. The working list starts with

    a, r₁,…,r_L, g₁,…,g_J, g*, h₁,h₂.

The first row a can also disclose the choice of W as described in §6. Let dᵢ=rᵢ and d₀=b+a+Σrᵢ. A column [x,p] has evaluations 0 on b, x on A, p on y and 0 on a fixed ordered complement of (b,A) among old rows. Only public evaluations matter. Use the same complement by scanning old rows in order. Denote coordinate units by e with subscripts.

Construct an L by J table tᵢⱼ of m-bit columns. Each has a-coordinate and rᵢ-coordinate zero and gⱼ-coordinate one. Its entries span the full non-a subspace. Use e_{gⱼ} in every row initially. Leave the first row alone. In distinct cells of the others add one remaining coordinate unit per axis outside a and the g list. Assign r₂,…,r_L first, avoiding their own rows, then all others. There are enough places by LJ≥m−1. At each restricted choice at least (L−2)J positions were initially allowed and at most L−2 have been used. Here L,J≥3.

**Second batch, three reads.** Write xᵢ=e_a+e_{rᵢ} for i>0 and x₀=e_a. Select one test from the following menu. Its rows are D=(d,g), its columns X=(X₁,X₂).

|Test|d|g|X₁|X₂|
|---|---|---|---|---|
|Base, 0≤i≤L|dᵢ|g*|[xᵢ,0]|[e_{g*},0]|
|Cell, i,j positive|dᵢ|gⱼ|[xᵢ,0]|[tᵢⱼ,1]|
|Checksum, i positive|dᵢ|Σgⱼ|[xᵢ,1]|[e_{g₁},1]|
|Index zero alternative|d₀|g*|[x₀+e_{g₁},1]|[e_{g*},0]|
|Anchor test|a|g*|[e_a,1]|[e_{g*},0]|

In all cases DX=I₂, aX=(1,0), bX=0. For c=y+a and z=cXD, take the following three edges.

|z|0|d|g|d+g|
|---|---|---|---|---|
|Edges|d,g,d+g|g,d,g|d,g,d|d,d+g,d|

The edges identify the test. The d rows, g rows and sums d+g are distinguishable in the displayed basis. The resulting label c′=c+z kills both columns. All intermediate labels retain y.

### Why the narrow policy can commit before the test

On disclosure Q=y(F⁻¹−I)=qA is nonzero since y cannot kill K. Use right factors I+w(b+y) and I+v a. The conditions are bw=yw=yv=1 and av=0. At the resulting frame G, put u=w+v(aw). Then G⁻¹=(I+u(b+y)+v a)F⁻¹. Since b and the working rows kill K₀,

    DG⁻¹X = I₂ + (Du)(ξ,η) + (Dv)(1,0),     (ξ,η)=(y+Q)X.

The unique target fixing X by a change supported on D is H=G+(I−G)XD. It is invertible iff the displayed matrix is, by reducing the two columns modulo G(ker D).

Make the g rows and g* kill w, and g* kill v. Both directions vanish on both h rows. Write U=du, V=dv and S=gv. With gu=0 the determinant reduces to 1+V+U(ξ+Sη).

* If q has only its a bit, set all dᵢw=dᵢv=0 and all gⱼv=0. Then aw=1. Every ordinary test passes, and the anchor has ξ=0.
* If q hits e_{g₁}, select index zero and set all gⱼv=0.
* Otherwise select a positive cell (i,j) with q tᵢⱼ=1, possible by spanning. Give only gⱼ value one on v among the g list.

In the last two cases give exactly the selected dᵢ value one on w and value q xᵢ on v. All other d rows kill both directions. Summing the d rows gives aw=0, so u=w. The prescribed bits are consistent because a,d₀,r₁,…,r_L form a basis of the same space as b,a,r₁,…,r_L. The independent y can hit both directions.

Only the selected row needs checking. The base cancels q xᵢ. At index zero the alternative adds 1+q e_{g₁}=0. At a positive row, cells with S=0 repeat the base determinant and the selected cell adds 1+q tᵢⱼ=0. The checksum adds 1+(1+q e_{g₁})=0. No choice used the second batch.

### Why the wide policy must fail somewhere

Before disclosure choose y outside the old span killing F−I. This is possible since at public dimension p≤2k the left kernel has dimension at least 4k+1−p>p. Relift older witnesses to have y evaluation zero by adding old kernel elements. This preserves all displacements. Then y also kills E and F⁻¹E.

First check each working basis row d. Use m columns f=[x,0] spanning the lifted active coordinates with df=1. For example take a pivot unit hit by d, and add it where necessary to the other units to make every evaluation one. If dF⁻¹f=0, use the old-row route in §6. Otherwise dF⁻¹ agrees with d on all lifted active coordinates. It agrees on the pure y coordinate as well since that lift is in the old kernel. Thus the pair formula above holds for arbitrary legal commitments with Q=0, including g rows that need not kill u.

Suppose every test passes. At each base ξ=η=0 forces dᵢv=0. At a cell the determinant equation then gives

    gⱼu = (dᵢu)(gⱼv).

Sum over j. The checksum imposes this same equation on Σgⱼ with one extra term dᵢu, so dᵢu=0. The index zero alternative gives d₀u=0. The anchor test gives au=0 since av=0. Thus aw=0 and u=w. Summing d₀ through d_L gives (b+a)u=0, contradicting bw=1.

Pick a singular test after the two common reads. All three test edges are supported on D. If both resulting displacements on X belonged to E, the two images modulo G(ker D) would have the singular test matrix, since DG⁻¹E=0. This contradicts invertibility. Choose a column f with displacement outside E. That choice is revealed only in the next batch. Omitting the anchor permits aw=1 with all dᵢ and g rows killing both directions, so the ordinary tests alone are insufficient.

### Three edges suffice and two cannot be universal

In the quotient by G(ker D), represent G on X by I₂ and H by an arbitrary invertible binary two-by-two matrix. At each edge e in D coordinates one may add any column times e that keeps the quotient invertible. Starting at I₂, for each listed triple the numbers of reachable matrices after zero, one, two and three edges are 1,2,4,6. One direct verification is to replace each row R independently by R or R+e and retain pairs of different nonzero rows. There are only four possible direction columns. Any fixed two edges reach at most four matrices because each step from an invertible frame has just two legal quotient directions.

Lift the first direction to any column hit by b with the required quotient value. This is possible since c is independent of D. The last two edges are a basis of D, so the remaining two directions are uniquely determined by the exact target difference. Both hit b by the prescribed edge sum, and their quotient images coincide with the successful path by uniqueness. This proves the universal three-edge interpolation claim. Its two-edge lower bound concerns a fixed schedule serving every quotient target.

## 5. The nine remaining reads

On the pair route the third batch names one of the columns f by the edge list below. Put T₀=span(a,d stripped of its b bit,g), T=span(T₀,y). On the old-row route use T₀=span(d). Let D′ consist of b and a basis of T∩ann(f). Its size t is 1+dim T₀≤4. The candidate f columns give distinct spaces D′ since their evaluations on (d,g) are different. In particular choosing f alone reveals no extra free bit. All these subspaces are constructed in public coordinates.

**Refreshing storage.** Use [INTERLEAVE §4](INTERLEAVE.md)'s refresh directly from the frame F at the start of the round. Complete T₀ to a basis of A by rows R adjusted to kill f, using a pivot of T₀ that hits f. Expand Z on that basis. Keep only the R terms Z_R. Put K′=K∩ker y. Supplement im Z_R with columns of K′ until the combined image contains K′. At most dim T₀ additions are needed. Pair them with distinct basis rows of T∩ann(f), obtaining B. The target N=I+Z_R+B fixes f. Its displacement image contains K′ by row independence, and lies in K₀. On K₀ the dropped terms vanish. N induces F on K₀/K′ and fixes K′ since the new rows kill K′. On the ambient quotient by K₀ it induces identity. This proves invertibility.

Let P denote the frame after the test on the pair route or after the two marker excursions on the old route. It fixes f on the right. Both P−F and N−F are supported on span(b,T), hence N−P is supported on D′. Choose h in the span of the two h rows killing f and nonzero, using a fixed kernel basis order. On the old route choose two working rows independent together with d for these anchors. Then h is independent of b,T and hP=hN=h. On the pair route this follows from the commitments and the exact target H.

### Sharp universal transfer theorem

Let D consist of t≥2 independent rows. The initial sensor c is outside span D. Fix a sensor change z in span D, possibly zero. The edge list must be fixed given D,c,z, use only span D and work at one rank unit per edge for **all** invertible endpoints P,N with bP=c, bN=c+z and P=N on K=ker D. Directions may depend on both endpoints. The exact minimum is **2t−1**.

**Necessity.** The common image PK=NK is fixed throughout any such path. Identify the input quotient by K and output quotient by PK with t-bit spaces, choosing P to induce identity. Every invertible quotient target is possible. Lift its columns to images of a complement of K and adjust each sensor bit independently by an element of PK hit by b, available because c is outside span D.

A universal list must span D, since a common nonzero quotient vector killed by all edges would be fixed for every target. Suppose the list had at most 2t−2 edges. Cut it so both parts have at most t−1. Choose a nonzero quotient vector x killed by the prefix and a nonzero vector y killed by the suffix. They are distinct since the full list spans. Pick an invertible quotient target sending y to x. At the cut the quotient map sends x to x from the prefix condition, and y to x from the suffix condition. This collision violates invertibility. This also proves the lower bound against arbitrary dirty work at compulsory cost by the clean rank metric.

**Meeting two sweeps.** Suppose two invertible endpoints differ on an independent list B of support rows and optionally one further row e. Their sensor rows differ by exactly e when present, otherwise agree. The common sensor modulo the support is nonzero. For each d in B, working from both ends, take an input x dual to d on the support and killed by the current sensor on the first side. It is killed on both. Replace its image on both sides by the same column t satisfying

    bt = dP⁻¹t = dN⁻¹t = 1

for the current endpoints P,N. The last two functionals are each independent of b since the sensor is outside the support. If their sum is b this system would be inconsistent. In fact this relation cannot hold. The frames agree on the common kernel of the support, and both functionals kill its common image, on which b is nonzero. Thus the replacement exists. It uses one legal edge d on each side. Previously removed differences stay removed. At the middle either the frames coincide or one compulsory edge e connects them. Traverse the other side backwards.

**Sufficiency.** For z nonzero take z as e and use a complementary basis B in D. The meeting procedure uses 2(t−1)+1 edges. For z zero use the procedure on the first t−2 basis rows, leaving differences on the final two rows d,g. The same argument works during the common replacements with the entire support in the duality conditions. At the middle apply §4 on d,g,d+g with sensor outside their span and unchanged. This gives 2(t−2)+3 edges. All labels retain a nonzero component outside the support. The hypothesis t≥2 matters for a zero change. On one row a nontrivial unsensed change requires an excursion of two edges.

**Pair batch.** Set e=c′+b, a nonzero member of span D′. Complete it by a list B to a basis there. Take

    h, B, e, reverse(B), h, then 4−t pairs h,h.

This is nine edges. The h edges at the ends use a common column hit by b and killed by h. The intermediate endpoints now have sensor rows outside D′, so the meeting argument applies. Padding telescopes. The full edge list identifies span D′ by removing h, hence f. On the wide carrier every edge kills f and preserves older errors and their preimages. These edges all lie in span(b,W,y). At b form the next active space span(A,y)∩ann(f), of dimension m. The next working space will be a hyperplane in V=span W∩ann(f). Choose it to kill the current inverse image of the new displacement, or arbitrarily if V already does. This loses exactly two working rows.

At block end announce the ordered active basis, the sum of its last two rows and the reversed first m−2 rows, using the basis before reordering for any new working list. The zero-change transfer clears storage in 2m−1 steps since b is independent of the active space. The clear preserves the witnesses. The next load chooses working rows afresh. No final hyperplane signal is necessary.

## 6. Paying for all public information

At the start of a block W=A=U. Otherwise let V and the active basis be ordered as at the end of §5. The working hyperplane W in V has a unique nonzero normal mask α in those coordinates. Use the [INTERLEAVE §3](INTERLEAVE.md) bijection σ from nonzero masks to nonzero masks with α·σ(α)=0. It swaps adjacent bits in pairs, using (0,2,1,4,3,5,7,6) on the first three bits in odd dimension. On the pair route take a with coordinate mask σ(α) in V, so y,y+a disclose W. Extend a to the ordered W basis, then extend to the active basis A. This is exactly the ordering used by the grid.

**Old-row route.** The first batch y,b allows a telescoping excursion. The next three edges are d,d,z with d a working basis row. Choose the spanning list of m test inputs in §4 in the active ordering **before** learning W. The complementary old rows are unchanged by reordering inside the active space. The selected input f will be identified by z. The last nine edges are

    z, z′, z′, h, D′, reverse(D′), h.

Here t=2. Use the meeting argument after the marker pairs from b to b. Every edge after the two d edges kills f.

For each candidate f assign a distinct disjoint triple of nonzero rows x,x′,x+x′ inside V∩ann(f). Greedily avoid previously assigned rows. At j prior triples the first choice avoids 3j rows, the second avoids those rows, their translates by x and x itself. Even at minimum working size there is room since 2^(w−1)>6m for m≥10. For example with s=⌈2√(m−1)⌉≥6, m≤s²/4+1 and 2^(s+3)>6(s²/4+1) by induction. In the first round use W itself in place of V. Some triple member lies in W by linearity. Take the first such z. This discloses f. When W is still unknown, restrict α to V∩ann(f). It is nonzero since df=1 and d belongs to W. Send z′ by the same σ code in this restricted space. Together with α(d)=0 this recovers α. In the first round simply take the first basis row of W∩ann(f) for z′. Both markers belong to W. These rules also work when two consecutive marker excursions use the same row.

At small width the d pair adds (Zf)d using directions t,t+Zf with bt=1, dt=0. This restores f and stays invertible because d kills K₀. Only d and f are needed for this pair. The first marker excursion can be chosen from z alone. Thus the policy does not use W before it is disclosed.

At large width suppose the old-row test found dF⁻¹f=0. The first two edges b+y preserve F⁻¹f because bF=b, yF=y and bf=yf=0. At their endpoint G, dG⁻¹ kills f and E. During d,d the frame agrees with G on ker d. Mapping f into f+E would place its image inside G(ker d), impossible since df=1. Hence an independent displacement has been produced. All later edges preserve it as required.

**Finish.** For the bounded tail use the three separately released batches of [PENALTY §§3–5](PENALTY.md) at each size j, choosing the j old rows to kill all retained inputs. No early finish choice is needed. The wide adversary can always take y(F−I)=0 and the two continuations force a displacement on ker b detected by y, which kills the previous displacements. The small policy closes each such round at compulsory cost. After k independent displacements give one last observation b+e with e independent of b in the public span. If the displacement row rank is exactly k, choose e outside its row space as well. The union of the two proper subspaces cannot exhaust the public span. The last movement preserves at least k dimensions modulo e and introduces e into the row space by the sensor equation. Terminal rank is at least k+1. The small controller closes with one excursion. The simulation upper bound proves equality. As usual the deterministic controller can be simulated before fixing the adversarial word. There is no dependence on the unknown input.

## 7. A broader obstruction for two commitments

There is a reason a grid achieves square-root working size. Consider any family of tests with the two right factors above, D in span(b,W), DX=I₂, aX=(1,0), bX=0, the same old-row identities and arbitrary prescribed public lifts. Suppose the low controller passes all tests for every nonzero m-bit q. Assume that at q=0 there is a **linear inconsistency certificate for each fixed value of aw** after replacing pairwise minors by independent variables. The base, cell, checksum and special equations above have exactly this property. Indeed after fixing aw, keep u and v as variables, use au=aw and bu=1+(bv)aw, and write the cell term as gu plus the minor on d,g. The minors on d,Σgⱼ are sums of the corresponding minors by linearity. At aw=1 the anchor alone contradicts au=1. At aw=0 the checksum argument gives (b+a)u=0, contradicting bu=1.

Let s=1+dim W. The determinant expands exactly as

    1 + dv + ξ du + η gu + η ((du)(gv)+(dv)(gu)).

For each fixed aw take a binary linear combination of the relaxed equations yielding 0=1 at q=0. The only q-dependent coefficients in this same combination at general q multiply the s entries of u and the s(s−1)/2 independent minors. Each coefficient change is linear in q. If m>2(s+s(s−1)/2), a nonzero q kills all coefficient changes for both certificates simultaneously. This contradicts low feasibility. Hence

    m ≤ s(s+1).

Thus even allowing arbitrary numbers of these tests, square-root working size is necessary under the stated linear certificate hypothesis. A contradiction using nonlinear relations among minors is outside this result. It gives no unrestricted lower bound on observations beyond §1.

All path construction uses binary elimination and bounded lists. At the two widths O(r⁷) bit operations and O(r³) stored bits suffice conservatively per path plus the challenged controller's own computation. A word contains O(r²) mask bits. Actor comparison and conditional addition take O(r) Boolean gates and O(log r) bounded fan-in depth per turn. The menu itself can be exponentially large. The observations are compulsory clean presentations. A cached parity circuit solves a different task. This is an exact mathematical implementation with no added primitive metric, probability law, physical realization or new prime-search assertion.
