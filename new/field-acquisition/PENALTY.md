# How many dimension increases can accumulate?

[Experiment](penalty.html) · [Vector plate](penalty.svg) · [Controller and adversary](penalty.py) · [Checks and sources](PENALTY-SOURCES.md) · [Handoff](HANDOFF.md)

**The penalty is unbounded and asymptotic to one F18 turn per unit of rank in the worst case.** At every odd rank r≥3 the largest possible increase from minimum width to saturation is exactly r−1 turns. One menu realizes the whole increase over consecutive widths, two turns at a time. At even ranks r≥4 the maximum is either r−2 or r. The two-turn uncertainty concerns the exact extremum at even rank. The leading constant and the entire width profile of the family below are exact.

![A rank seventeen menu costs 452 turns at width seventeen and 468 turns at width twenty-five](penalty.svg)

## 1. Quantifiers and results

Use exactly the [public F18 game](DIMENSION.md). A finite menu of linear relation patterns and its release calendar are public. Each word has m scheduled observations on the full input cube and the same fixed sensor b. All labels are nonzero, adjacent labels including implicit endpoints differ, and all announcements arrive by their deadlines. A placement is any injective binary linear map of the word's row span into n coordinates taking the designated sensor to b. Let r be the maximum rank including b, n≥r. A controller depends only on public announcements. Each scheduled read physically presents the requested parity at a clean boundary in the mathematical model. Restoration is pointwise. Define T(G,n) to be the least worst-case number of turns for menu G. Write T(G,∞) for the stabilized value at width 2r−1.

The same menu and disclosure rules are used at both widths. The larger width permits additional placements. A known old embedding simply padded with unused coordinates does not incur this penalty. The requirement to perform each ordered observation, even a repeated one, is essential.

**Universal upper bound.** For every such G and n≥r,

    0 ≤ T(G,∞) − T(G,n) ≤ 2 max(0, r − ⌈n/2⌉).                (1)

**Exact construction.** For integers k≥t≥1 there is an explicit finite menu G(k,t) of rank r=k+1+t, with m=t(3k+4)+1 observations, such that for every n≥r,

    T(G(k,t),n) = 2(m+1+s),     s = min(t, max(0,n−2k−1)).   (2)

For k=t this starts at minimum width 2t+1 and reaches its maximum at 3t+1. Taking k=(n−1)/2 and t=r−k−1 attains (1) for every odd starting width n with positive bound. At minimum width, k=t gives the exact odd-rank maximum. For even r take k=r/2 and t=k−1 to obtain r−2 turns. Thus for the extremal increase Δ(r) over rank-r menus,

    2⌊(r−1)/2⌋ ≤ Δ(r) ≤ 2⌊r/2⌋,      lim Δ(r)/r = 1.

All prices are even by the clean frame metric. The result is in rank. The construction uses quadratic word length in the balanced case and does not establish an optimal law in word length.

## 2. From comparison and collision to the universal price

All sums below are binary unless counting. The F18 comparison for actor (u,v) on (x,y) is uᵀy+vᵀx. The actor adds itself exactly when the comparison is one. At a clean read the prepared half is Fs for an invertible matrix F and input s. Two unequal sensor rows separate some input. Two equal public histories force the same action even when they have different future obligations. These are the two collision tests used below.

[ORDER §1](ORDER.md) proves that moving between clean frames costs exactly twice the rank of their difference, including arbitrary dirty intermediate work. In particular the displacement v d (column times row) is realizable in two turns when dF⁻¹v=0. Use (u,0) followed by (u,v) with uᵀ=dF⁻¹. The activations agree and the dual half clears. If bv=1 the sensor changes by d. If bv=0 the correction is invisible at that boundary.

We use the sensor-first normalization from [DIMENSION §1](DIMENSION.md). For clarity, on a move F to G with d=b(G−F)≠0 choose v in im(G−F) with bv=1 and dF⁻¹v=0. The two functionals cannot agree on that image, since agreement would imply bGF⁻¹(G−F)=0 and then bG=bF. Subtracting v d drops the remaining rank by one. Transport an old policy's move E to J through G=FE⁻¹J whenever bF=bE. Then rank(G−J)=rank(F−E). The triangle inequality pays the remaining discrepancy at restoration. Thus we can assume a single rank-one move per observation and terminal cost rank(F−I) in rank units, even in the lower bound against arbitrary controllers.

Let X contain the p independent disclosed rows so far, starting with b. Then F=I+CX, P=XC and F is invertible iff I+P is. A rank-one move on row difference dX replaces P by P+h d where h=Xv. At an independent disclosure a, first append q=aC as a new row of P and then pad with a zero column. The terminal rank is rank C. These facts follow by expanding the moves, as in [DIMENSION §§2–3](DIMENSION.md).

Simulate an optimal normalized width-n policy in any larger width. Maintain the same P and public coefficient history. In the larger implementation keep X injective on im C. This holds initially. At a move use v=Jh for a section XJ=I containing im C in its image. Then C+v d still has this property. Every actual disclosure therefore gives q in rowspace P. A dependent disclosure is already determined.

In the simulated narrow placement, let l be the rank of its C. The fibre realizing any such q has dimension n−l. The portion in the old row span has dimension p−rank P. If n≥2p+1, there is room for an independent lift, since l≤p. More generally, use an independent lift whenever possible. If none exists, choose any legal independent announcement in the simulated game, giving q' instead. Independent placements extend by basis completion. In the larger carrier choose z in ker X with az=1. Insert the single correction

    F ← F + z (q+q') X.

It preserves the sensor and realizes exactly the desired new table. Both old and new frames are invertible because the padded matrix I+P is block triangular with unchanged upper block and final diagonal one. The enlarged row list still separates the new image, since z is seen by a and invisible to X. This argument works also within a batch of announcements. At restoration the larger rank equals rank P and cannot exceed the simulated rank.

Only disclosures starting at p≥⌈n/2⌉ can require the repair. Each p through r−1 is crossed at most once. This proves the upper bound. Nonnegativity follows from the nested-space comparison in [DIMENSION §3](DIMENSION.md). The reduction counts the simulated policy's computation separately. It does not turn an arbitrary optimal table search into a polynomial algorithm.

## 3. The menu

The following rules describe a finite collection of templates. A release at the start of a block supplies the labels of that block. Rows are written as **edge differences**. Starting at the current sensor label, XOR each successive edge to get the actual requested label. This is the input accepted by [schedule](penalty.py) after expansion. Every round begins and ends at b, with its ending b observed.

* At round one disclose k rows u₁,…,uₖ independent together with b. In later active rounds allow any such ordered k-tuple in the disclosed span. Write U=Σuᵢ. Take edges u₁,u₁,…,uₖ,uₖ. The 2k labels are all disclosed at the start of this part.
* Now take y independent of the old public span, d=b+y. Disclose and take the two edges d,d+U. Their labels are y and b+U.
* Only after both reads, disclose one of the two suffixes. Each has k+2 edges.

|Choice|Edges in order|
|---|---|
|A|u₁,…,uₖ,d,d|
|B|d, b+u₁, u₂,…,uₖ, y|

In either case the suffix sums to U. Independence ensures no zero label and no zero edge. Each active round adds one independent y. All unobserved choices may be made beforehand by simulating a deterministic policy.

**Finishing rule.** After j active rounds, 1≤j≤t, allow the word to finish using L=(t−j)(3k+4)+2 further edges including the final unobserved return. If L is even repeat e,e. If odd begin e,f,e+f and then repeat e,e. Choose e, or e and f, independent together with b inside the current public span. This many independent rows are available. The last observation is followed by the final edge home. The finishing direction is known when it is needed. One can use the same release calendar on every word. Retain the block releases above even during padding and release the final observation at its own slot. If j<t then k≥2. The first 2k labels reveal the repeated e or the triangle and distinguish padding from a new active block. No other rows are needed to infer the remaining padding. If j=t only one observation remains.

All words therefore have m observations and maximum rank k+1+t. The option to finish early is part of the menu, not a claim about all restricted submenus. A polynomial-size rule describes the menu. Listing all choices explicitly can be exponential.

## 4. Controller attaining (2)

Here X denotes the whole public row basis just before y, of size p=k+1+i after i earlier active rounds. Start the round at identity. Choose k columns zᵢ from a basis of ker X, padding with zeros or truncating the basis as necessary. On the excursion uᵢ,uᵢ use directions wᵢ,wᵢ+zᵢ with bwᵢ=1 and uᵢwᵢ=0. Completed excursions add Σzᵢuᵢ. Both legs are invertible because all prior z's are killed by every u. Let qᵢ=yzᵢ.

If all qᵢ vanish, insert a single unsensed correction z u₁ with Xz=0 and yz=1, and replace z₁ by z₁+z. The displacement before the correction fixes z, so the step is invertible. Such a miss requires n−p>k, since independent y cannot kill the entire kernel. This can happen in at most s rounds. Let j be the first index with qⱼ=1 after correction. Choose g,h by linear systems

    bg=bh=1,     yg=yh=q₁,
    (uᵢg)ᵢ=e₁,   (uᵢh)ᵢ=e₁+eⱼ,

where eᵢ are coordinate columns. Use h then g on the common edges. Complete as follows.

|Choice|Successive directions|
|---|---|
|A|g+z₁,…,g+zₖ, w, w+g+h with bw=yw=1|
|B|h+z₁, g+z₁,…,g+zₖ, g+z₁|

All directions hit b. Both schedules sum to zero total displacement including the initial storage. The branches have the same actual prefix, even when a correction is required.

**Invertibility detail.** Put Z_S=Σ_{i∈S} zᵢuᵢ and U_S=Σ_{i∈S} uᵢ. Before h, I+Z_all is its own inverse. The first step is legal since d(I+Z_all)h=1+q₁+q₁+qⱼ=0. After g and during A the frames are

    I+Z_S+(h+g)d+g U_S,

where S is a remaining suffix of indices. For an input v in the kernel write a=bv, c=yv, P=U_S v, E=[1∈S], J=[j∈S]. Applying b and the u's gives a=P and (uᵢv)ᵢ=eⱼ(a+c)+e₁a. Summing over S and applying y gives

    P=J(a+c)+Ea,     c=J(a+c)+E q₁ a+q₁ a.

If E=1 then J=1. If E=0 and J=1 then q₁=0 by the first-hit choice. In all cases a=c=P=0, whence v=0. The final d,d legs leave I+(w+h+g)d then I, since d kills w,h+g.

After B's opening edge and while its middle edges are consumed the frames are

    I+Z_S+(g+z₁)(y+E b)+g U_S.

A kernel vector satisfies a=P+c+Ea, (uᵢv)ᵢ=e₁a, P=Ea and c=E q₁ a+q₁P. These force c=a=0 and v=0. The last y-edge restores identity. [Penalty.lean](Penalty.lean) checks the Boolean eliminations. Finish padding with one direction hitting every visited label, by hitting b and killing e,f. Those steps telescope to identity.

## 5. Why errors accumulate

The lower bound must prevent later moves from silently undoing earlier errors. We work against the normalized controller. Let M be a clean frame at b. Maintain i input vectors in ker b with linearly independent displacements (M−I)v. Require their images under the current public row list X to be independent as well. Initially i=0. Only their public evaluations matter, since every displacement factors through X.

Choose the next u₁,…,uₖ to kill these inputs. The public span of dimension p=k+1+i has a (k+1)-dimensional subspace doing so, containing b. Thus the opening excursions preserve their displacements. Write F for the frame after the excursions and D=F−I. We also maintain that the old displacements are independent when evaluated by X. This holds by the triangular test below.

**Choosing y.** We want yD=0 and y outside the public span. Write l=rank D and h=rank(XD)≥i. The left kernel of D has dimension n−l and intersects the public span in dimension p−h. A choice is available if n≥p+1+l−h, in particular when n≥p+k+2. In each of the first s rounds n≥p+k+1. Failure is possible only in the last of these rounds, with l=p, h=i, n=p+k+1. In that case rowspace D is the full public span. Choose yD=b instead. This y is automatically independent. Indeed rowspace(XD) has rank i and restricts injectively to the i retained inputs by the evaluated independence above. It cannot contain b, which kills them all.

After announcing y choose representatives of the retained inputs killed also by y. Add a multiple of a column in ker X hit by y. This preserves every old public evaluation and every old displacement. All subsequent edges this round now vanish on the retained inputs, so their displacements stay fixed. The new row y kills those displacements in both cases.

**The two-continuation obstruction when yD=0.** Denote the common directions by h,g, independently of our upper policy. Since yF=y and bF=b, invertibility on the first d step requires yh=1. For an endpoint G at b call its test y(G−I). If it lies outside {0,b}, some input in ker b gives a new displacement hit by y.

Suppose both endpoints fail this test. Right before A's last d,d steps the sensor is b. The two steps together change the y row by a multiple of d. That multiple must be zero, since otherwise the earlier y row would be y+αb+d, a multiple of b, impossible in an invertible frame. Comparing the independent coefficient of y in the preceding steps gives yh+yg=0. Hence yg=1.

Thus d kills both h and g and the common frame still fixes d on the left. The first B step, on d with direction w, forces dw=0 by invertibility, hence yw=1. Denote B's next k directions by vᵢ and its last by v. If the B endpoint test is a multiple of b, the uᵢ coefficients force yvᵢ=yg=1, and the y coefficient forces yv=yh+yg+yw=1. Its b coefficient is yh+yg+yw+yv₁=0. The endpoint therefore fixes y. Undoing just the last edge with yv=1 would give a zero y row. Contradiction.

Choose a separating branch and append a witness in ker b. Its displacement is hit by y while all earlier displacements are killed by y. This extends the triangular independence test using the now public rows. The input evaluations are independent as well, since the displacement factors through them. The construction works against arbitrary prepayment by §2.

**Exceptional last round when yD=b.** Choose A. Regardless of subsequent directions its endpoint test is b plus a combination of d and the uᵢ. This is nonzero by independence of b,y,u₁,…,uₖ. Append any input on which it is one. It need not lie in ker b. There is no further active round. Independence follows by the same triangular test.

**Collecting the cost.** Finish after s active rounds, or use the compulsory bound if s=0. The displacement row space V now has dimension l≥s in a public space of dimension p=k+1+s. Padding uses one direction e in row space, or two e,f for odd length. Choose their span W with b outside it and with dim((V+W)/W)≥s. To do so take as many independent rows modulo V+span{b} as possible up to the desired number, then fill independently with b excluded from W. There are at least p−l−1=k+s−l such independent directions if this number is positive. The required number is at most k because odd length only occurs when k≥2. At most l−s dimensions are lost.

All remaining normalized differences have row in W. The final displacement before restoration still has rank at least s modulo W and also contains the nonzero difference of the last label and b inside W. Restoration costs at least s+1 rank units beyond the m observations. This proves (2). The deterministic adversary can simulate both continuations and fix one transcript for each controller, so the proof uses only the stated finite menu.

## 6. Arithmetic, computation and scope

For the two-round case k=t=2 the exact widths 5, 6 and 7 cost 44, 46 and 48 turns with 21 observations throughout. [Concrete words](penalty.json) attain the respective bounds. Width six uses the bank (3,5,11,13,19,29) with sensor 2 (partner 313) or 63 (dyadic). At each observation D is the product of selected primes, at most 1,181,895 or 21 bits. A fresh fold uses five multiplications with unused leaves set to one. The fixed residue lookup uses nonsquares modulo 313 or classes 3 and 5 modulo 8. The table can be built by 313 squarings and reductions. Integer checks run separately from the native binary words. Widths five and seven have no additional arithmetic calibration here. The example is distinct from the protected ten reads.

For an explicit path, [penalty.py](penalty.py) solves binary systems, updates exact frames, then factors rank-one changes. A conservative O(mn³) binary operations and O(mn²) stored bits suffice, plus reading the public schedule. Each F18 turn has an O(n)-gate, O(log n)-depth fan-in-two Boolean implementation. Ordinary indexed storage or a Turing simulation adds polynomial overhead. A direct parity circuit with no service constraint costs O(mn) gates and can cache repeats. This is a movement price with mandated physical-form reads in an abstract model. Internal diagnostics on all 2ⁿ inputs are finite verification costs. The lower adversary uses simulated public endpoints, with two continuations per active round and polynomial linear algebra per endpoint in addition to the controller's own costs.

For general menus the rank solver of [DIMENSION](DIMENSION.md) still has exponential dependence on rank. No prime generator, hidden real precision, physical quantum device, unconditional circuit speed advantage or complexity separation is assumed. The exact even-rank extremum remains open here. In particular a result for a withheld last question cannot be applied to an already fixed last label. See the [adversarial controls](penalty-check.json).
