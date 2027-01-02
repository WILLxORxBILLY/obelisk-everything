# Core XLIV — One hidden reference, 4,096 phase controls, and a four-act exact compiler

## Main theorem
Extend the two-act reference holonomy of XLIII to all metric-preserving charged axes of the same geometry. The resulting actual control groups are **F₂¹² (4096 full actions)** for the 15^⊥ repair and **F₂¹⁰ (1024)** for the 63^⊥ repair. Every action is synthesized with at most two of the original paired return words, i.e. at most four native doubled-comparison transvection attempts. The result is not merely a count of hypothetical phase states: every group element has an explicit bounded-length construction. The two charts agree on every expressed action; the larger group conceals an additional chart-dependent internal reference action on exactly half its elements.

## Algebra forced by the paired loop
Use the notation of XLIII. Let W be the span of the metric-preserving axes, v=B_E^{-1}z=B_U^{-1}z. Exact catalogue checks show v∈W, Q(v)=0, B(v,W)=0, and every w∈W with q(w)=1 is an eligible isometric axis in both charts. Here q=Q_E|W=Q_U|W; the same holds for their polar B on W. In both repairs all charged axes are paired by s↔s+v.

For any s∈W define the full dual map

    G_s(u)=u+(u·v)ℓ_s + [(u·s)+q(s)(u·v)]z.

If q(s)=1 this is exactly the two-act word T_{s+v}^*T_s^* of XLIII, not an invented generator. If q(s)=0 it is a prospective composite. Since u·v is invariant, direct substitution gives G_sG_t=G_{s+t}, using q(s+t)=q(s)+q(t)+B(s,t). Also G_v=I, and G_s=I iff s∈span(v): on the returning sector u·v=0, the visible control u·s would otherwise be nonzero. Hence the full group is precisely W/span(v) with addition, including on *non-returning* profiles. The quadratic charge term is not optional: it cancels the composition cocycle. This is an exact quadratic/combinatorial law, not an assertion of a new abstract group.

## Exact compiler and distances
The quotient q descends to W/span(v). Its polar rank is 10 for z=15 and 6 for z=63. Given any nonzero neutral control t (q(t)=0), the hyperplane B(s,t)=0 retains polar rank at least 4 in either quotient (restriction reduces rank by at most two). Therefore it contains some charged s. Then q(s+t)=1 as well, so G_t=G_sG_{s+t}: two paired words. Charged controls themselves take one pair and zero takes none. Thus the exact minimum number of *paired words* is 0/1/2 according as control is zero/charged/nonzero neutral.

| z | rank W | group elements | one pair (2 acts) | two pairs (4 acts) | zero |
|---:|---:|---:|---:|---:|---:|
|15|13|4096|1984|2111|1|
|63|11|1024|448|575|1|

These are exact length classes within this specified pair-word library. They are not lower bounds against arbitrary native pulse sequences, nor costs for source binding, occurrence or hardware.

## Common expression and chart-sensitive hidden action
For s∈W, the eligibility-difference radical criterion of XLII gives (ℓ_E(s)+ℓ_U(s))|D=0, hence ℓ_E(s)+ℓ_U(s)=c(s)z for a binary linear character c. The full E/U group actions differ only by (u·v)c(s)z, which is invisible on the expression quotient. On z=15, exactly 2048 control actions have c=0 and 2048 have c=1; on z=63 every one of 1024 has c=0. Thus an exact common expressed permutation is insufficient to certify a common internal operation, even though the compiler and quadratic charge are the same. The 63 geometry's smaller phase-control group also has stronger full-chart agreement. This is an actual tradeoff between the two sufficient repairs, not a universal recommendation based solely on count.

## Critical binary exponential and coherent reference
On the returning sector u·v=0, G_s is the flip of the single reference bit controlled by u·s, while the entire expression is unchanged. Under the explicit coherent label lift, a reference prepared in the X-odd state gives relative phase (-1)^(u·s); an X-even reference makes every such phase trivial. Distinct controls in W/span(v) are distinct characters on the returned expression quotient. The uniform coherent superposition over that finite quotient witnesses orthogonality of all 4096 or 1024 resulting character states, respectively. Thus if the control history is unknown, its exact action class requires 12 or 10 classical bits to record, despite the physical *logical reference factor* in this construction being a single two-state degree of freedom. These are not 4096 independent states of that one bit: they are distinct controlled transformations on the shared expression. This distinction is central to the historical critical binary exponential and prevents confusing a history-effect space with state memory size.

The common expression remains deterministic and metric-preserving under all these paired words; intermediate internal signs may not be disposable in coherent composition. The quadratic composition identity connects force/charge, return holonomy, the signed quaternionic fixture (3,80,83), exact compilation, orthogonal phase character counts, and F09's reference-dependent loss. No ambient continuum or probability is necessary to derive the discrete group. The Hilbert-space lift and phase preparation are explicit added conditions; no true physical coherent action, quantum babbling protocol, general speedup, or Born-law derivation is implied.

## Reproduction
Run `node core44-phase-control.js`. It independently verifies all group elements, exact membership of charged generators, both chart differences, the diameter-two paired-word census, and additive group action against every basis generator on every basis profile in both charts. This verifies the concrete compiler and its finite group law. No Rust/Lean or physical run is claimed.

Sources: XLIII `3e467c223cb07d01fbd894e4cd7e335ae6c9827c`; XLII `3dd62d4ab2ffde8c34947f43542da3acc66d31f0`; XLI `b695ef76d7efccf2d8c59efb4204fa2e27323180`. Original quaternionic reference: XVI pinned in XLIII.
