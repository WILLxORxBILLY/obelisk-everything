# How much work can successive returns share?

[Interactive bounds](shared.html) · [Vector plate](shared.svg) · [New policy](shared.py) · [Evidence](SHARED-SOURCES.md) · [Handoff](HANDOFF.md)

At odd rank r=2k+1 let N(k) be the least number of scheduled observations forcing 2k extra F18 turns between width r and saturation. Four results narrow the possibilities.

* [The sweep theorem](SWEEP.md) gives the exact maximum projection rank under arbitrary unit moves and the exact gain from choosing reuse rows late. The gain can grow linearly.
* A release interval forces a free direction choice somewhere inside it at compulsory narrow cost. With lead at most D slots the lower bound is **3k+max(2,⌈k/(D+1)⌉)**. Immediate disclosure therefore costs at least 4k. Release calendars with unbounded lead can share a choice across overlapping intervals.
* A four-read entrance replaces the first five-read test of **every** large block. This saves exactly the number of blocks, Θ(log k) as k grows. At rank 201 the new construction uses 1,238 observations and has exact prices 2,478 and 2,678 turns.
* A class of schedules allowing one sweep to both erase and reload, with arbitrary chain lengths and nonincreasing slot counts, has sharp leading coefficient **9** under the independent inverse-image and test assumptions of §4. The proof identifies the cost of budgeting separately for old inverse images.

**The sharp unrestricted coefficient remains open.** The unrestricted bracket is still 3k+1 through 9k+(8+4√2)√k+O(log(k+1)). Only the upper count at finite k improves here. At k=1 the [separate optimum](GRID.md) is five. The new 4k statement requires both the stated timing and compulsory narrow cost.

![Intervals of advance disclosure and price comparisons](shared.svg)

## 1. When can one direction choice serve several announcements?

Use the public game of [REACH §§1–2](REACH.md). Binary rows, nonzero labels, changing neighbors including implicit b endpoints, finite public relation templates and release calendar, every injective placement preserving b, deterministic public actions, whole-cube clean presentations and exact closure. A difference of sensor rows separates some input. A shared history commits both continuations to the same actions.

For frame F and edge d a unit change F+v d requires bv=1 and dF⁻¹v=0. It uses comparison uᵀy+vᵀx and conditional addition with the two actors (u,0),(u,v), uᵀ=dF⁻¹. Clean distance is twice rank difference by [ORDER](ORDER.md). The [sensor-first reduction](DIMENSION.md) includes arbitrary intermediate work. Here assume narrow cost 2(M+1) at M observations. Thus at minimum width there is one direction per edge including home.

**A cut test on a single word.** Fix a history through a cut and a continuation template. Process all remaining edges, including the implicit home, in reverse order. Mark an edge if already in the span of its strict successors. If there are L edges of rank s, precisely L−s edges are marked. This is ordinary elimination. The following causal consequence matters.

Take any subinterval [a,j] of the remaining observed slots. Suppose the label due at j is outside the span announced strictly before slot a. Then the interval contains a mark. To prove it, shorten to the earliest such j. In two placements agreeing through all releases before a, the abstract coefficient equation for closure is identical,

    Σ vᵢ dᵢ = I − F_cut.

Here dᵢ are abstract rows in a basis starting with the rows disclosed at the cut. F_cut−I factors through those initial rows, with the same coefficients in both placements. A first direction difference between the plays must occur at a mark. Indeed in any output coordinate where it is nonzero, subtracting the two equations expresses that edge by later ones.

If [a,j] had no mark, both plays would use identical directions through j. Change the placement by adding the preceding label to the label at j, fixing all rows known before a. This is an invertible shear since the preceding label is in the earlier span and the label at j is outside. All earlier observed labels are unchanged, even if some intermediate releases differ. At j the frame F and v are identical but the edge gains bF. Thus dF⁻¹v toggles by bv=1. One play is illegal. This proves the claim even for controllers that exploit the numerical embedding.

**Computing the budget.** For each suffix observation j outside the cut span take [a,j] where a is the first slot by which its label belongs to the span of disclosed rows. Discard intervals already covered by earlier selected points, selecting the right endpoint of the first uncovered interval in end order. The selected intervals are disjoint, and their right endpoints hit them all. Thus the maximum number P of disjoint intervals equals the minimum number of points covering all intervals. The count is sharp for this interval constraint. A cover alone need not be a feasible controller.

Use the saturating path from the nested simulation in [REACH §2](REACH.md). In brief, each unmatched independent disclosure can add at most one discrepancy column in a nested wide section. Full penalty forces all k failures from public rank k+1 through 2k. At the first failure there have been t≥k+1 observations. The narrow displacement image contains the old kernel of dimension k. The terminal displacement image injects into the old coordinates since the k discrepancies lie in the kernel of the same projection on the final section. Consequently the remaining observed edges span ≥k old rows and k new dimensions. See REACH for the rank argument. Here we cut just before the release batch containing that failure, processing any earlier releases in that batch as known and fixing them under shears. The remaining L=M−t+1 edges have rank at least 2k. Hence

    P ≤ L−2k,                 M ≥ 3k+P.

If every release is at most D observations early, each interval has length ≤D+1. At least k labels outside the cut span are needed for the k new dimensions. Their deadlines are distinct, so one point can cover at most D+1 of them. This proves the stated lead bound together with the earlier 3k+2 lower bound. In particular asymptotic 3k+o(k) at compulsory narrow cost would require unbounded lead and o(k) disjoint intervals on the saturating path. No such premise is imposed on the unrestricted problem.

## 2. One common move, two kinds of collision

Keep [REACH §§3–8](REACH.md)'s schedule and all its invariants except at step zero of each block of size m≥10. After loading, U is the ordered m-row list independent with b. H=b+y for a fresh y. Announce only y, take the H edge, then announce the three remaining labels together. All branch indices and the route are read from these edges. Set

    dᵢ=Uᵢ for 1≤i≤m,    d₀=b+ΣUᵢ.
    i*=i for positive i and 1 for zero.   Rᵢ=U_(cyclic successor of i*).

Let fᵢ(p) have b evaluation zero, U coordinates e_(i*), zero on the public old complement and y evaluation p. Use the ordered complement from REACH. Then dᵢ fᵢ=1 and Rᵢ fᵢ=0. The zero-based implementation puts the checksum last.

|Route|p|All four edges|
|---|---:|---|
|Direct|1|H, dᵢ, Rᵢ, H+dᵢ+Rᵢ|
|Prior|0|H, H, dᵢ, dᵢ|

The routes sum to zero. All edges and labels are nonzero by independence, including the checksum case. On the prior route the second observed label is b. The first direction cannot exploit this information.

### Wide necessity

Use the wide adversary at b. Older protected inputs and inverse images of their independent displacements are killed by U and b. Choose y independent, killing F−I, and relift old inputs to kill y as in REACH. For an arbitrary first direction Fw, bw=yw=1. At G=F(I+wH),

    dᵢG⁻¹ fᵢ(p) = dᵢ F⁻¹ fᵢ(0) + p dᵢ w.

Indeed fᵢ(1)+fᵢ(0) lies in the old kernel and is fixed by F. The d rows sum to b. At least one hits w. For this index one p gives zero, even if F acts nontrivially on the old coordinates. For p=0 the second H edge preserves the inverse image of f since H kills G⁻¹f. Throughout, the inverse images of the earlier displacements are unchanged.

Over the d leg or d,d pair the frame agrees with its starting value on ker d. Both f and all earlier displacements have preimages there. Sending f into f plus their span would contradict invertibility since df=1. Subsequent edges kill f. This forces one new independent displacement. Continue with the same active rows, hyperplane choice and paid signaling as in REACH.

**Deletion control.** Drop the prior alternatives. At the first load take the legal frame F=I+e₂ U₁ in coordinates dual to U, using the load's common column plus e₂ on the first edge only. Take w hit by b,y and killed by U. For ordinary rows the inverse diagonal is one. On the checksum, d₀F⁻¹f₀(0)=0 but d₀w=1. All direct inverse tests pass. This defeats the collision certificate, without implying a general winning strategy for that reduced menu.

### Narrow sufficiency

F=I+Z with Z=ΣzᵢUᵢ for a basis zᵢ of the old kernel. Q=y(F⁻¹−I)=Σ(yzᵢ)Uᵢ is nonzero. Choose any j with yzⱼ=1. Use Fw on H where bw=yw=1 and Uw=eⱼ. For the subsequently disclosed test abbreviate d=dᵢ, R=Rᵢ, f=fᵢ(p), u=dw, ρ=Rw and q=Qf. Then u implies q, including the checksum where u=0.

On the prior route choose the [one-slot supplement](REACH.md) N=F+Zf d+z′H. Here z′ is zero or in the new kernel. Take Fw+z′ on the second H edge, then t,t+Zf with bt=1, dt=0. Intermediate invertibility follows from the load rows killing the old kernel, and N fixes f.

On the direct route put B=H+d+R. Choose

    N=F+Zf d+t R+z′B

by the same supplement with t=0 if ρ=0 and yF⁻¹t=1 otherwise. Concretely deleting f on ker b loses at most one image dimension. If it loses one choose t outside the residual image when needed, adding a missing vector to a functional witness if necessary. Then adding t R cannot decrease the residual rank. Supply a missing new-kernel direction through z′ on B with its independent y coordinate. All coefficients lie in the old kernel, z′ lies in the new one. Thus N is triangular and covers the new kernel on ker b.

The three directions are Fw+Zf+z′, Fw+t+z′, Fw+z′. They sum against their edges to N−G. In coordinates H,d,R relative to F their columns are (q,u,ρ), (ρ,u,ρ), (0,u,ρ). The first and last legality conditions reduce to

    u(1+q)=0,           u+ρ+u q+ρ²=0.

Both hold, and the middle step connects invertible frames. The endpoint is in the same triangular invariant as before. The remainder of the block is unchanged.

### Bill

For each block of [REACH §3](REACH.md) replace one of its five-read rounds by four. The first marker always fit since 2^(m−4)≥m(m+1)/2 at m=10 and the ratio increases thereafter. The compact tail and final observation are unchanged. With B(k) blocks,

    M_shared=M_reach−B(k),   T(r)=2(M_shared+1),   T(4k+1)=2(M_shared+1+k).

|Rank|Previous M|Shared M|Narrow turns|Wide turns|
|---:|---:|---:|---:|---:|
|27|237|234|470|496|
|65|535|528|1,058|1,122|
|201|1,247|1,238|2,478|2,678|
|1,001|5,072|5,060|10,122|11,122|
|2,000,001|9,014,150|9,014,127|18,028,256|20,028,256|

All prices are rank-movement prices for the indicated menu. The comparison across menus concerns the extremal number of presentations. It is not a timing benchmark.

## 3. A sharp capacity bound for repeating the opening

Let W be w working rows independent together with b, inside an m-dimensional active space. Consider the following single-commitment test class.

1. At b take H=b+y to fresh y before seeing the test. On the wide identity frame require the inverse-image collision on every legal commitment, using the direct or prior certificate of §2. Direct branches may choose any input with bf=0, yf=1 and any independent old d,R in span(b,W) with df=1, Rf=0. Allow either order d,R or R,d followed by H+d+R. Prior branches use yf=0 and H,d,d after the commitment.
2. Narrowly assume b,W act unchanged under F, and every nonzero m-bit q occurs as Q on the active input coordinates, with Qf=q·x for each tested lift x. The lifts are fixed by the menu. Require the endpoint to fix f with changes from F killed by b,W. The full-q condition is a uniform demand. After a history a smaller set may occur.
3. The direct certificate tests d alone when it comes first or the two rows through d when it comes second. This class does not exhaust all ways to force an error.

**Theorem.** For w≥2 the maximum m is w+1. The extra coordinate is genuine.

On the wide identity frame the prior route cannot force a collision since H kills f and df=1. Every direct collision requires dw₀=1 on the wide right direction w₀. Therefore the whole set of direct d rows spans b. Otherwise choose w₀ annihilating them and hit by b,y. Select a minimal subset summing to b. It is independent, of size ≤w+1.

Narrowly write v for the right commitment with bv=yv=1. Put u=dv, ρ=Rv, x=Qf. In relative coordinates H,d,R the endpoint has identity lower two rows by the working projection assumption. The first diagonal entry must be one by invertibility, and the first row must equal (1,x,t) for some t since the endpoint fixes f. To see this, the changes from F factor through H,d,R, and H F⁻¹(f−Ff)=Qf. Its H coefficient vanishes, so evaluation on f recovers the d coefficient. No specific choice of supplement is assumed.

The three independent suffix edges determine all direction columns in this quotient. For d first, legality implies u(1+x)=0. For R first it implies ρ(1+t)=0. In either order the last cut from the endpoint requires u+ρ+u x+ρ t=0. Hence u(1+x)=0 in both orders. At least one d in the minimal subset hits v. The corresponding lift must be hit by q. Since this works for every nonzero q, the selected lifts span m dimensions. Thus m≤w+1.

For equality take the first w active axes for W. Use the tests in §2 on W with the same cyclic R, replacing the checksum's active lift by e₁+e_(w+1). These w+1 lifts are a basis. When q hits a standard lift use the corresponding unit assignment to W. When none is hit use Wv=0, so only the checksum hits v and its lift is hit by q. The same cut proof, old-kernel supplement and wide collision apply. Load all w+1 active slots. This realizes the local bound, including a prior route for nonidentity wide frames.

Thus a stage of fixed active size m starting with ≤m working rows and discarding two per success can use this four-read contract only at its entrance. After one success even the best capacity is m−1. This conclusion depends on the full-q requirement and the projection rule. It does not say that every reachable frame has the full set of q values.

## 4. How far can a shared sweep go?

Here is an optimization theorem for an explicit class that permits chains of combined clear and load operations. It isolates an extra premise needed to infer a coefficient from that accounting.

Start a chain with a hidden load of size n and s₀=n active slots. Allow any positive number p of stages and nonincreasing slot counts s₀,…,s_(p−1). Stage j produces lⱼ≥1 new independent displacements. Write iⱼ=Σ_(a<j) lₐ and L=Σlⱼ≤n. At a reset start a new chain with the remaining hidden dimension.

* A first load costs ≥n+1 observations. A stage of size s ends with a return sweep using at least s+1 observations. **Allow that same sweep to prepare the next load at zero additional cost.** These charges hold for sweeps returning to b whose observed edges must span the s slots, since their XOR is zero. They also hold for a rank-s hidden change alone since all movement columns hit b. The span requirement for a combined sweep is part of the contract.
* At each shared boundary, choose the next slot space before knowing the old inverse images on it. Require a guarantee for **all** projections of the i prior inverse images onto its s coordinates. Use working rows that annihilate them. Then at most s−i working dimensions can be guaranteed if i≤s, and none otherwise. Indeed the rank can be min(i,s). Require two working dimensions spent per success, including the last. Thus iⱼ+2lⱼ≤sⱼ. This is an independent uncertainty assumption at the interface. Alternatively, for preselected slots within a swept pool with i visible inverse columns, [SWEEP](SWEEP.md) proves the same rank charge using legal online moves. A reachable sequence need not satisfy full visibility.
* Stages use five or more observations per return, allowing a four-read test under §3 on the full active slot space. By §3 at most one can occur per stage. The construction in §2 uses separate resets and satisfies this contract down to the bounded tail. One can allow any fixed-size tail at an O(1) change in the lower bound.

**Sharp leading coefficient.** Even with unlimited chains and free simultaneous loading, these rules require at least 9L observations per chain, up to the separately specified tail. To prove it put S=n+Σsⱼ. Show S≥4L.

* One stage gives 2n≥4L.
* Two stages give 4L≤2l₀+2s₁≤n+2s₁≤2n+s₁.
* With three or more stages let i,s,l refer to the last. Then 4L≤2i+2s≤2n+2s≤S, since two postinitial slot counts are at least s.

The p+1 loop overhead pays the at most p short-test discounts. Adding 5L proves the claim. Summing over chains, the construction realizes 9k+O(√k). The leading constant matches in this class.

**Why the inverse-image premise matters.** Drop only the charge iⱼ in the numerical budget. One can take n a power of two, sⱼ=n/2ʲ and lⱼ=sⱼ/2 down to size two. Then S=3n−2 and L=n−1, giving a formal bill 8n+O(log n). This is a counterexample to extending the accounting inequality without the premise. It is not a legal F18 construction by itself. To realize that saving a policy must actually control the ranks of the inverse images after a shared sweep, or avoid that interface. Likewise the interval bound counts commitments independently of these sweep assumptions.

## 5. Reproduction and limits

Run `python3 -c 'from shared import price; print(price(100))'` for the exact schedule and `python3 -c 'from shared import attack; print(attack(24))'` for a sampled wide policy. The controller uses public labels. The replay helper passes indices that can be decoded from the labels by §2 and [REACH §7](REACH.md). The new step adds only scans and binary elimination to the previous O(r⁸) bit and O(r⁴) scratch upper bounds per generated path, plus the tested controller's own work. Computing a minimax policy over all menus is a separate task. Each turn uses linear Boolean work and logarithmic bounded fan-in depth. No physical device, new norm partner search, Euclidean primitive or probability assumption is needed for this finite binary theorem.

## 6. A sharp interpolation for the numerical budget

The previous chain proof extends to a continuum of projection losses. Keep the nonincreasing slot counts, one four-read discount per stage, positive progress, and load/sweep charges. Replace the capacity rule by

    2lⱼ + α iⱼ ≤ sⱼ,         0 ≤ α ≤ 1.

For instance (1) of [SWEEP](SWEEP.md) gives this necessary inequality for preselected slots when at least the fraction α of prior errors remains visible and two working dimensions are consumed per success. Treating just these inequalities as a scheduling problem, the exact asymptotic coefficient is

    c(α) = 5 + 12/(4−α).

It runs from 8 to 9. This is a sharp optimization of a relaxation. At α=1 the construction in §2 also matches it in the F18 model with §4's rules. For α<1 the corresponding arithmetic schedule by itself makes no existence claim about legal frames.

**Lower bound.** Divide all dimensions and progress by L, so total progress is one and n≥1. Write S=n+Σsⱼ as before. One stage gives S≥4. For two stages let i be the first progress. Then i≤n/2 and s₁≥2−(2−α)i. Since s₁≤n this implies n≥4/(4−α). Hence

    S ≥ 2+n(1+α/2) ≥ 12/(4−α).

For three or more stages let i be the progress before the last. Summing capacities gives S≥n+2+αi≥3+αi. Counting the load, initial sweep and two sweeps of at least the last size gives S≥2n+2[2−(2−α)i]≥6−(4−2α)i. The larger of these two lines is at least their crossing value 12/(4−α), reached at i=3/(4−α). This covers every chain length.

**Matching numerical schedule.** Take two equal slot spaces of size n. Spend ⌊n/2⌋ successes on the first and ⌊(n−α⌊n/2⌋)/2⌋ on the second. This accounts for (1−α/4)n+O(1) successes at dimension cost 3n. Reset on the remaining size. There are O(log(k+1)) resets, and bounded per-stage overhead suffices in the counting model. If one also reserves O(√n) rows for a rectangular test grid in each stage, the leading term stays the same by geometric summation.

At α=1/2 the coefficient is 59/7. Within this budget, a claimed coefficient c below 9 would require a lower visibility guarantee no larger than 4−12/(c−5), or a change to another premise. In particular even eliminating the entire projection charge only reaches 8 in this relaxation. Approaching 3 requires changes beyond this type of sweep sharing.
