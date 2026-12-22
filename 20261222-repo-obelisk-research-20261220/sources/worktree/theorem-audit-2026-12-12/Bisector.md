# The exact bisector window

Read via git show at bccd86d3b7fe6d399ba24b95b8c645ccd1f27be7 in obelisk-v6, directory ObeliskV6/Analysis/Information. That commit registers the statements and edits headings. The underlying proofs entered in 1bd12ed and fa3a7be. The 14 guard entries report conventional Lean axioms. This is a source audit, without a build.

## A sharp converse to the local theorem

**Written result of this audit.** For η=exp(iψ), 0<ψ<π/2, 0<a<1,

    EdgeCone(a,η) holds exactly when a ≤ cos ψ.

The forward restriction was described as a numerical observation in MemoryBisectorCone.lean lines 39–45. Sufficiency is MemoryBisectorEdge.lean line 644. Here is a counterexample for **every** cos ψ<a<1.

Put f(u)=(1/a−cos u)/sin u, u=ψ−δ, w=ψ+δ and let δ be small and positive. Use the two oriented segments

    x = 1−i f(u),    x′ = 1+i f(w),    y′ = exp(iu)x,    y = exp(iu)x′.

Both turn strictly counterclockwise because f(u),f(w)>0. The first two required contacts a conjugate(y′), aη² conjugate(y) have real part 1 by construction, and imaginary parts (cos u−a)/sin u and (a−cos w)/sin w. Rotating the second segment back by −u takes its other two contacts to these same points. At δ=0 both contacts are strictly inside because a−cos ψ < 1/a−cos ψ. Continuity keeps all four inside for sufficiently small δ.

The initial squared-radius defect is R=f(w)²−f(u)²>0 since f′(ψ)=(1−cos ψ/a)/sin²ψ>0. The other defect is

    I = (1+f(u)f(w)) sin δ + (f(u)−f(w)) cos δ.

It vanishes at zero and its derivative there is 1+f(ψ)²−2f′(ψ)=(1/a²−1)/sin²ψ>0. Thus both initial defects are positive, excluding a mirror. The next squared-radius defect equals −R. This violates the positive implication of EdgeCone. ∎

An exact instance uses η=(4+3i)/5, a=9/10 and exp(iδ)=(24+7i)/25. The real part of every contact in the corresponding normalized edge frame is 1. Its imaginary part is 9/88 or 3/8 between endpoints −197/396 and 23/36. Direct rational evaluation gives R=175/1089, I=3325/14256 and the next radial defect −175/1089.

This breaks the **one-edge proof method** above threshold. These segments need not extend around a closed polygon. The argument supplies no competing global optimum.

## Eliminate the supplied polar data and classify the orbits

Require only OnEdges with the specified shift, positive consecutive cross products, k>0 and 0<a≤cos ψ. For each consecutive x,x′ the two equations Re(conjugate(p)x)=Re(conjugate(p)x′)=1 determine p uniquely because the real determinant is positive. The segment contacts obey these equations by affinity. Thus BisectorContact (MemoryBisector.lean lines 89–93) is automatic for this p.

The 14 results below therefore imply, with θ=πj/k,

    ψ ≤ θ < π/2,   ρ=exp(2iθ),   vᵢ=v₀ρⁱ,   a=cos θ/cos(θ−ψ),
    v₀/conjugate(v₀) = η ρ^(−c−1).

Here j is a positive integer, c the prescribed index. Strict orientation selects the upper half circle. Both cosines are positive, resolving the squared formula. The damping bound is equivalent to θ≥ψ. The phase follows from the propagated mirror. Conversely choose any such j and nonzero v₀ satisfying the phase. On edge i the contact points are aηvᵢ and a conjugate(η)vᵢ₊₁. Their segment parameters are t and 1−t, with t=sin ψ/(2 sin θ cos(θ−ψ)). Indeed 2 sin θ cos(θ−ψ)=sin(2θ−ψ)+sin ψ > sin ψ. This proves existence in both directions.

Damping decreases strictly with θ since the derivative is −sin ψ/cos²(θ−ψ). Thus for ψ=π/m and 3≤k≤m the largest damping **among these contacts in this window** occurs at winding one. Positive local turns alone also allow the pentagram k=m=5, j=2, c=−1, v₀=exp(iψ/2). Its damping is (3−√5)/2. The formal conclusion is a rotation orbit. To impose winding one use boundary order on a convex polygon containing the origin. OPEN.md lines 1352–59 still require a proof selecting the contact pattern for arbitrary extremizers.

## Fourteen-statement dependency check

| Source and lines | Verdict on the stated implication |
|---|---|
| MemoryBisectorCone 62,65,77 — defR_rev, defI_rev, reach | Direct reflection parity and cyclic reachability. Positive k is needed for reach. |
| 81 — exists_mirror_of_cone | Correct. Reflect once to make the two signs weakly agree. Without a mirror, the sign step forces strict agreement throughout the cycle, contradicting reversal of the radial sign. |
| 145,168 — coneStep_of_edgeCone, bisector_regular_of_edgeCone | Conditional on the edge implication, actual segment incidence and orientation. The latter composes the preceding result with the older one-pair rigidity theorem. |
| MemoryBisectorEdge 37,195,309 — coreNeg, corePos, core | The polynomial branches give mirror or strict propagation. In the positive branch the critical factor c²N−a²P²≥c²J²>0 retains strictness at equality. Here c=cos ψ. The disjunction follows by sign split. |
| 326,398,582 — frame, edgeCone_pos, edgeCone_neg | Frame substitution uses positive orientation and the segment inequalities. The negative case follows by swapping and reflecting the two segments. |
| 644,653 — edgeCone_of_le, bisector_regular_of_le | Both signs and the global result follow in the declared range. No contradiction to these statements was found. |

**Prior art, checked December 12.** Partial or adjacent result only. [Verbeken and Ginis, v3, §§1–2](https://arxiv.org/pdf/2609.26058v3) examine a polygon invariant under a single complex multiplier. Composing the two damped reflections gives such a multiplier, losing the two individual contact assignments. [Guglielmi and Protasov, invariant polytope algorithm, pp. 4–5](https://arxiv.org/pdf/1502.01192#page=4) test common invariance for matrix families. Their termination criterion concerns extremal norms and products. Neither supplies the signed local implication above. A targeted English search of invariant polygons, stochastic spectra, damped reflections and invariant polytopes leaves exact priority unresolved.
