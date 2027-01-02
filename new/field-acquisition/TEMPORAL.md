# Linear dimension cost in linear observation time

[Experiment](temporal.html) · [Compiler and adversary](temporal.py) · [Evidence ledger](TEMPORAL-SOURCES.md) · [Handoff](HANDOFF.md)

**Update.** [Exact return and width theorem](FLAGS.md) raises the large-width guarantee to 2t and proves it optimal for this menu. The earlier bound below remains valid.

**Yes.** One block of stored directions suffices. The controller loads it before the second space is known, uses it throughout a sequence of late questions, then removes it in two passes. A single adversarial basis choice can charge the larger controller for many independent errors simultaneously.

![Comparison of guarantees for a fixed number of additional turns, and the phases of one schedule](temporal.svg)

## 1. The theorem

Use the exact [public game](DIMENSION.md) and [width penalty](PENALTY.md). Work over the two-element field. A word supplies nonzero sensor labels in slots with a fixed public release calendar. Each realization is any injective linear placement of its relation template taking the designated sensor to b. All decisions use only announcements. Each read is clean and correct on every input. Closure must restore every input. T is least worst-case F18 turns over deterministic controllers. Initial and final sensor b are implicit. Neighboring labels always differ.

For every integer t≥2 a finite, uniformly described menu has

    k = 2t+1,     r = 2k+1 = 4t+3,     m = 15t+13 observations,
    T(r) = 2(m+1),
    T(n) ≥ 2(m+1+⌊t/2⌋)     for every n ≥ 3k+1.

For example t=8 gives rank 35, 133 observations, 268 turns at width 35 and at least 276 from width 52. The exact wide optimum is open here. The universal [simulation](PENALTY.md#2-from-comparison-and-collision-to-the-universal-price) gives T(n) ≤ 2(m+1+k).

**Sharp order.** With rank budget R and observation budget M, the maximum increase from minimum width to saturation is Θ(min(R,M)) as the smaller budget grows. Indeed the increase is at most the rank, itself at most m+1. Choose t = min(⌊(R−3)/4⌋,⌊(M−13)/15⌋) for the lower bound. Equivalently, forcing at least 2g additional turns takes at least 2g−1 observations and at most **30g+13** by t=2g. This settles linear versus superlinear. It leaves the leading constant and linear-length attainment of the old exact odd-rank maximum unresolved.

## 2. What is being measured

An F18 actor (u,v) adds itself to (x,y) on comparison uᵀy+vᵀx=1. At a clean read the state is (0,Fs) for invertible F. The equality bF=a is necessary because a mismatched row separates some input s. The same public history requires a common frame even when two return orders later demand different repairs.

[ORDER §1](ORDER.md) gives distance 2 rank(F−G), including dirty intermediate turns. A legal step F → F+v d needs d F⁻¹ v=0. With uᵀ=d F⁻¹ the pair (u,0),(u,v) implements it and clears the first half. The sensor changes by d if bv=1. In particular a right multiplication by I+w(a+a′) with aw=a′w=1 implements a step from label a to a′, with v=Fw.

Use [sensor-first normalization](DIMENSION.md#1-delay-all-surplus-work-until-restoration) also on the last unobserved edge home. For each policy there is a causal one spending one rank unit per edge and then restoring a residual of rank e, for total 2(m+1+e) no larger on any path. Briefly, transport an old move E→J through F by targeting G=FE⁻¹J. This preserves both the move rank and the prior discrepancy rank. Peel v d with d=b(G−F), v in im(G−F), bv=1 and dF⁻¹v=0. Such v exists since equality of the functionals on that image would give bGF⁻¹(G−F)=0 and hence bG=bF. Peeling drops the remaining rank by one. The discrepancies telescope by the triangle inequality. Thus early surplus work is covered below.

## 3. The public schedule

Write U and Y as k-row matrices independent together with b. A coordinate row c in the second space denotes cY. An edge d means XOR d into the current label. For a basis list use the closed walk with those edges followed by their sum. Release the actual labels of each closed walk at its start.

|Stage|Obligation|Edges|
|---|---|---:|
|Load|Closed walk on U from b|k+1|
|Disclose|Closed walk on Y from b|k+1|
|Challenge|Visit q₁Y,…,qₜY, then b+zY. Release each at its own slot. The t+1 coordinate rows q₁,…,qₜ,z are independent.|t+1|
|Clear|At b+zY take excursions d,d for each d in (b,U), then for the reversed list. Release each pair at its start.|4(k+1)|
|Return|Take as edges any ordered basis R of the Y coordinates summing to z, expressed as physical rows RY. Disclose all remaining labels together only here.|k|

The last edge home is unobserved and inferred. The return basis exists by changing coordinates on a nonzero vector. Independence ensures nonzero labels and edges, including the b-excursion whose interior label is zY. The first two walks disclose exactly the promised bases by adjacent differences. The whole menu is the set of choices described, with no controller-dependent release times or extra side channel. For each deterministic controller the adversary can simulate its choices to select a single word and placement offline.

## 4. Small width achieves the compulsory price

Let n=r. Take columns Z forming a basis of ker[b;U]. Write w for any column with bw=1 and Uw=0. On the first walk use directions w+Zᵢ and finally w. The frames are identity plus a partial storage sum and w times the running edge sum. All these displacements square to zero since U kills all their columns. The endpoint is S=I+ZU.

On the second walk use one direction hit by b and killed by YS⁻¹. These right-hand constraints are consistent since bS=b. The walk telescopes, returning to S. Write L=YS=Y+(YZ)U. **YZ is invertible** since Y separates the entire hidden kernel. Consequently b and all rows of Y are independent modulo the rows of L.

At the challenge maintain YF=L. For consecutive labels a,a′ choose w with Lw=0 and aw=a′w=1. Both labels are independent modulo L by the preceding observation. Right multiplication as in §2 preserves YF=L. This uses only the two labels already available. At the end write uniquely

    F = I + C [b;U] + H Y,     YH = 0,     bH = z.

The first equality follows from the edge supports. The other two follow from YF=L and bF=b+zY. Thus G=I+HY is invertible, agrees with F at the sensor, and differs from F only on the first k+1 coordinate rows.

**Two-pass clearing lemma.** Suppose invertible F,G have a common sensor row a=bF=bG. Suppose F−G factors through an ordered list D of independent rows independent also of a. Excursions on D then reversed D suffice to move from F to G at compulsory cost.

From both ends simultaneously replace the column for each d in D. In input coordinates starting with D,a, choose its dual column x, so ax=0. The current output columns Fx,Gx lie in ker b. Choose a common replacement in ker b hit by both dF⁻¹ and dG⁻¹. Each functional is nonzero there by testing its own column. If neither column already works, their sum does. Replace on each side by adding the change times d. The new frames are invertible by the hitting conditions. After one pass they coincide, since all other columns already agreed. Reverse the second path. For an individual change v d with bv=0, take directions w,w+v where bw=1 and dF⁻¹w=0, possible since d≠a. This makes the intermediate read and both endpoints legal even for v=0. A single pass need not suffice. Swapping two nonsensor columns causes a duplicate at the first direct replacement.

Apply the lemma with D=(b,U). At return write HY=(H R⁻¹)(RY). Every column of H R⁻¹ hits b because z is the sum of the rows of R. Subtract one term per edge. Every partial sum squares to zero by YH=0, so every frame is invertible and the last is identity. This proves the upper bound for **every** continuation.

## 5. Large width forces a large projected change

Work with a normalized controller. After loading, F−I factors through U and has rank at most k. If n≥3k+1 its left annihilator has dimension at least 2k+1. Choose k rows Y there independent modulo (b,U). Hence Y(F−I)=0. After the disclosure walk the projected change is A₀Y for some k by k matrix A₀. Put a=rank A₀. After challenge and clearing write

    F = I + E + H Y,     E factors through (b,U),     A = YH.

Clearing cannot change H. We force rank A ≥ t.

* If a>t choose the t+1 challenge coordinates spanning a space meeting rowspace A₀ in dimension a−t. Take a complement first and then fill. Modulo this challenge space the projected row space retains dimension t since all challenge changes in Y coordinates lie in that space.
* If a≤t choose all challenge coordinates independent modulo rowspace A₀. Let C be the column span of A₀ and all subsequent Yv from challenge moves so far. Until dim C reaches t choose each qᵢ killing C. After j such moves the pairing of previous q rows with the corresponding Yv columns is triangular with unit diagonal. Indeed q kills all previous projected changes, so qYF=qY before entry. If qYv=0, after entry qY and b give the same row qY on an invertible frame, impossible. Thus the annihilator of C meets the span of rowspace A₀ and the j old q rows in dimension at most a. The annihilator has dimension greater than k−t, hence there is an independent choice. After reaching t fill arbitrarily maintaining independence, including z. There is room since a+t+1≤k.

In the second case the Y coordinates of the challenge differences are q₁, q₁+q₂,…,qₜ+z, independent modulo rowspace A₀. In A=A₀+Σ(Yvᵢ)dᵢ these independent coefficient rows dᵢ let us extract each Yvᵢ by testing a dual column annihilating A₀. Hence im A contains C, as required. Simply counting directions without this independence could overstate the residual.

## 6. One late basis forces many repairs

Put g=⌊t/2⌋. If rank E≥g, no return move can change those coefficients, so e≥g. Otherwise I+HY is within rank g−1 of an invertible matrix. Its nullity equals that of I+A by the maps Y and H on the kernels, giving rank(I+A)≥k−g+1.

**Choose the cut.** On coordinate columns put B=Aᵀ. Start W=span(zᵀ). Greedily append g pairs x,Bx independent modulo W, enlarging W each time. At step i<g avoid the three sets defined by

    x ∈ W,       Bx ∈ W,       (I+B)x ∈ W.

Their fractions of the finite space are bounded by 1/8, 1/2, 1/4 respectively. Indeed dim W=1+2i, and the three maps have ranks k, at least t, at least k−g+1. A map of rank h has at most fraction 2^(dim W−h) landing in W. This is counting. Deterministically try triples of annihilator basis rows, requiring one hit on each of the three images by elimination.

Choose a projection Pᵀ with image containing all x and kernel containing all x+Bx. Use a spare vector s outside W, putting s in the image and s+zᵀ in the kernel. Complete to complementary subspaces. Both components of zᵀ are nonzero. In each subspace choose a basis summing to its component, by replacing one basis member with the component plus all the others after first choosing a basis containing the component. Transpose and list the kernel basis first, then the image basis. This is a legal R, with P=R⁻¹ diag(0,…,0,1,…,1) R retaining precisely the second group.

At the cut between the groups **exact closure would prescribe** I+H P Y. Its nullity is that of I+A P, at least g because Pᵀ Bx=x for every chosen x. The actual frame must be invertible. More explicitly, expand the terminal residual in the input basis (b,U,RY,additional rows). At the cut its coefficients on (b,U) and the already consumed rows are already final. The others on the remaining rows are still those of HY. Therefore the cut differs from I+H P Y by a column restriction of the terminal residual in this basis, of rank at most e. Correcting nullity g needs e≥g. The same argument applies even if the final edge is only the normalized leg of a larger restoration.

## 7. Scope and resources

The public template rule and any one instantiated word use O(t²) bits at the stated widths, including the masks. Explicitly listing the menu can take exponentially many entries. No enumeration is needed by the small controller or adversary. At arbitrary width n≥r, O(mn⁴+n⁶) bit operations and O(mn²+n²) working and trace bits suffice with ordinary binary arrays, including recomputation of inverses, rank factorizations and the triple search. This excludes a black-box controller's own running time. The Python adversary uses the threshold width. Actor lists and a public word cost O(mn) bits for the compulsory implementation. Each binary turn has an O(n)-gate, O(log n)-depth fan-in-two circuit. Sequential simulation and ordinary tape simulation have polynomial cost. Direct parity without the mandated clean presentations can use O(mn) gates and cache results. No complexity separation follows.

The finite comparisons, causal collision, minimal rank repairs and exact closure use no primitive geometry, probability or analog precision. Clean all-input access, F18 actors, public schedules and adversarial placement are model assumptions. The [six-prime replays](TEMPORAL-SOURCES.md) implement the small policy with a spare public coordinate. They do not realize the asymptotic lower bound on six axes. This result concerns repeated service with an available sensor. It supplies neither new prime synthesis on sealed data nor physical realization.
