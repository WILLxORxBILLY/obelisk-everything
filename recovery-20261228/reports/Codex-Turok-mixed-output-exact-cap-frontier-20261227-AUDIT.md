# Turok: bounded counts, mixed outputs, and exact cap-first optimum
2026-12-27. A mathematical supplement to the independently preserved Turok width and count-cap audit.

Source: [SizeInput.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2ef0cf8fa3f2f8cf16c3a5572bffc9db1a71c34d/framework-20261223/checks/turok/SizeInput.lean), Git blob 4e51329e79b5d25efd98d0a0e031829a3d0ab423. Earlier exact source is already preserved, and the preceding Codex-Turok-complete-width-and-count-cap-20261227.zip (SHA256 bbde5a5a1167231cf5e020071c5da239dd35fff9116572a3308564c7dbf9c0e0) establishes the 1/2/3/5 ladder and the one-slot boundary approximation law. This is new mathematical reasoning with independent finite checks, not a fresh Lean or native replay.

## 1. Exactly when extra slots can help

Take signed count columns (a_i,b_i) with integer coordinates in [-M,M], cap M≥1, at most K slots, and not all zero. The pooled Gram counts and ideal probability pair are
$$A=\sum_i a_i^2,\quad B=\sum_i a_i b_i,\quad D=\sum_i b_i^2,\qquad (p,q)=\left(\frac{A}{A+D},\frac12+\frac{B}{A+D}\right).$$
The possible points lie in the closed disk with radius 1/2 and center (1/2,1/2). The target is on its circle; the loss is Euclidean error on (p,q).

**Pure-boundary outputs.** Boundary equality AD=B² is equality in Cauchy–Schwarz for the two count rows, so every nonzero column is collinear with every other nonzero column. One such column alone reproduces the same ideal probabilities under the same cap. Conversely, pad a one-slot realization with zero columns. Thus if output must remain on the circle, the set and exact covering error are unchanged by additional slots:
$$E_{\rm boundary}(M)=\sin(\tfrac12\arctan(1/M)).$$
This remains of order 1/(2M).

**Interior outputs.** The pooled pair is a weighted average of one-column circle points, with weights proportional to each column's squared length. Arbitrary repetitions make the achievable set dense in the convex hull: for any desired mixture proportions, choose repetition proportions proportional to the target weight divided by each nonzero column's squared length, then approximate these proportions by rational fractions. Call that hull P_M.

The largest gap in one-column circle angles is 2 arctan(1/M), by the prior one-slot proof. The largest distance from a boundary target to P_M is its sagitta,
$$S(M)=\tfrac12\left(1-\frac{M}{\sqrt{M^2+1}}\right).$$
For the midpoint of that arc, the supporting chord is the nearest hull point. For any other angle, project onto the chord joining the enclosing one-column points; the projection falls within the chord, and the distance is at most the largest sagitta. Thus infinite-slot infimum of uniform error is exactly S(M), of order 1/(4M²). It is not achieved by any finite K: the finitely many output points would have to contain the unique chord projection of a maximal-gap midpoint to achieve distance S there. That projection is strictly farther than S at sufficiently close distinct circle targets (it is strictly inside the circle and lies on the midpoint's radial line); the other finitely many output points are strictly farther at the midpoint and hence still farther in a sufficiently small neighborhood. No finite output set achieves uniform error S.

## 2. A general finite construction

By row swap and sign flip, restrict target count angle to [0,π/4]. Choose adjacent slopes j/M and (j+1)/M bracketing it, and project the target circle point to their chord. Both slopes correspond to allowed columns, with squared lengths u=M²+j² and v=M²+(j+1)². Let λ be the projection's weight on the second endpoint. The desired repetition fraction of the second column is
$$r=\frac{\lambda u}{v(1-\lambda)+\lambda u}.$$
Choose h=round(Kr), and use h copies of (M,j+1) and K−h copies of (M,j). The resulting mixture weight is w(h/K), where w(x)=xv/[(1−x)u+xv]. Since 1≤v/u≤2, its derivative is at most 2, so the weight error is at most 1/K. Chord length is at most sin(arctan(1/M))=1/√(M²+1). The tangential error is consequently at most 1/[K√(M²+1)], and perpendicular error at most S(M). Pythagoras gives the certified uniform bound
$$E_{\rm mixed}(M,K)\le\sqrt{S(M)^2+\frac{1}{K^2(M^2+1)}}.$$
This implies the limiting infimum S(M). For example, M=8 and K=14 give error ≤0.009664405447, under .01. This is a sufficient design, not optimum. Independent numerical check: 496,920 targets at M≤40 and K∈{1,3,7,14,25,64}, all within the bound. The sampled M=8,K=14 peak .005804434469 is not asserted to be the optimum.

## 3. Exact cap-first resource optimization for strict 0.01 uniform error

**Result.** Allowing interior outputs, the smallest possible integer cap is M=5, and *at that cap* the smallest slot budget is K=6. This does not minimize slot count over all caps. In particular, one slot with M=50 achieves the tolerance but uses larger counts.

Cap 4 or below cannot suffice even with unlimited slots, because S(4)=(1−4/√17)/2>.01. Cap 5 is possible with six slots by the exact certificate below, but five slots cannot suffice.

### Integer verifier

Use centered doubled probabilities (X/T,Y/T), where T=A+D, X=A−D, Y=2B. The probability distance is half the Euclidean distance in these coordinates. Sign flips and swapping the two rows act as coordinate reflections and preserve the available menu. For a target in the first quadrant in these coordinates, reflecting any candidate into that quadrant cannot make its error larger. Thus it suffices to consider A≥D, B≥0. Parameterize the first-quadrant circle by t∈[0,1] with doubled coordinates ((1−t²)/(1+t²),2t/(1+t²)). This is a monotone angular parameterization.

If t=n/q, define U=q²+n²,
$$H=(q^2-n^2)T-XU,\qquad J=2qnT-YU.$$
Error <.01 is exactly the integer inequality
$$2500(H^2+J^2)<(UT)^2.$$
All comparisons in the lower and upper certificates use unbounded integers, including strict inequality.

### Attainable pooled triple menu

S_0={(0,0,0)}. Recursively S_j consists of every previous triple plus one column's Gram triple (a²,ab,b²), with 0≤a≤5, -5≤b≤5 and b≥0 if a=0. This retains every distinct column Gram triple, since simultaneous negation of a,b does not change it. Zero columns permit padding to represent budgets of at most j. All possible sums are generated, no heuristic pruning. For efficient exact encoding, store a triple as A+256D+65536B; A,D≤150 through six slots, so the encoding is injective and additive without field carry, including negative B.

| Slots j | Distinct triples including zero |
|---:|---:|
|1|61|
|2|1,830|
|3|30,103|
|4|213,326|
|5|709,319|
|6|1,488,868|

### Lower certificate: five slots fail

Choose t=1/72, i.e. doubled target (5183/5185,144/5185). Exhaustively test the 181,368 nonzero S_5 triples with A≥D,B≥0 using the integer inequality. Every one fails. Numerically the nearest triple is (101,1,1), error .0104421026446823; the exact inequality, not this approximation, proves failure. Because zero padding includes all smaller budgets, no K≤5 can suffice at cap 5.

### Upper certificate: six slots cover

The accompanying cover.json gives 53 rows [n,A,B,D] with increasing n, ending at 10^9. Row r covers the t-interval from preceding n/10^9 (initially 0) to the current n/10^9. Each selected triple belongs to S_6. For each row both endpoints satisfy the strict integer inequality. For a fixed nonzero candidate in the first quadrant, squared distance to the unit circle target is proportional to 1+r²−2r cos(angular separation), r being candidate radius in doubled coordinates; the maximum angular separation on a first-quadrant interval is attained at an endpoint. A center candidate has constant error. Therefore the endpoint checks certify the entire interval, not just sampled points. The full circle is covered by the symmetries.

The independent Python verifier confirms all memberships, all 106 endpoint inequalities, and strictly increasing coverage. Minimum positive unnormalized integer margin is 106893363351475704913126751258350625. The original interval search may use floating point; the supplied finite certificate does not. This proves the optimal resource pair exactly for the stated cap-first objective.

## 4. Evidence boundary

The 13 checked Git refs are unchanged; refs.json gives the direct compare receipts. Original source bytes are already in earlier archives. Source mathematical premises, proofs, and new computational certificates are distinct from hardware, shot budget, runtime, probability selection, native tests, and original historical recording recovery. No one-slot width result is withdrawn. No original dialogue or unseen artifacts were newly recovered, and no recorded-screen continuity boundary was closed. Drive remains at the sign-in chooser, so this supplemental archive is preserved in Library and queued for the requested Drive folder.
