# Which comparisons suffice?

[Four-page proof](../../output/pdf/Obelisk-Comparison-Sufficiency.pdf) · [Orbit scores](OrbitScores.lean) · [Alignment](Alignment.lean) · [Decoder](TiePanel.lean) · [Exact checks](verify.py)

The [local reversal result](../local-reversal/README.md) established that an unmarked local table of normalized scores cannot recover a bag's internal disagreement rate. This note determines exactly how the answer changes with identified relabelings or with fixed, certified balanced references. Both settings use the same score K. They add different information about which records were compared. No physical access to a relabeling, a balance test, or a clock is assumed to follow from the Boolean primitive.

## 1. Information and operations

For a positive four-vector p write t = sum p, r = p/t, Q(p) = t² − p·p and m(p) = Q(p)/t². For a second bag q of total s,

    K(p,q) = 1 + 2 Q(p−q)/(3ts).

These are counts of ordered pairs with replacement and an algebraic extension to signed differences. The formulas apply directly to integer bags. Differential and open-set claims require positive real counts or a continuous extension from rational ratios.

Let G act by relabeling the four bins. Write U for the average of its permutation matrices. For a marked permutation σ,

    K(p,σp) = 1 − (2/3) |r−σr|².
    average over G = 1 − (4/3)(|r|²−|Ur|²)
                   = 4m(p)/3 + (4/3)|Ur−(1/4)1|².

Indeed U is a symmetric projection, averaging coordinates within each orbit. Its rank is the number of orbits. The invisible subspace of changes constant within orbits and with zero total has dimension one less than that number. For a transitive action the second term vanishes. For any nontransitive action there are distinct rates with the same table of orbit scores, even including all comparisons among the orbit points.

**A local version of the converse.** Take a nonzero vector d fixed by G with zero sum. Take p₀ = 1 + αd positive, with α small and nonzero. In a sufficiently small ball about p₀ use the reflection

    R(p) = p − 2 ((p−p₀)·d)/(d·d) d.

It preserves the ball, all totals, and the Euclidean lengths of differences. Thus it preserves every K. It commutes with G and fixed convex mixtures of its operations. But it exchanges p₀ ± εd, whose rates differ for ε nonzero and small. Even the whole local table on this domain with these operations marked cannot recover m. This does not apply to the global positive domain with arbitrary quantification, whose bounded profiles recover m by another argument in [the selection proof](../selection/README.md).

**The actual operations.** In order 00,01,10,11, [onIs and onBoth](../../otherness/Exchanges.lean) swap slots (2,3) and (1,4) in one-based indexing. They have two orbits and leave (1,−1,−1,1) fixed. Any one additional permutation carrying a member of one orbit into the other makes the generated action transitive. The six [cycles](../from-otherness/Cycles.lean) are separate relabelings. The Lean calculation takes the pullback along Cycles.cycle Forcing.Z, which sends counts (a,b,c,d) to (b,c,d,a). The direction of the cycle makes no difference to its self-comparison score.

### Sharp costs for different experiments

- Two fixed direct scores suffice, using one cycle C and its square. The rate is 3(1 + 2K(p,Cp) + K(p,C²p))/16. Any single nontransitive permutation fails by the fixed-vector test. For any four-cycle, in cyclic order, (4,2,4,2) and (5,3,1,3) have equal total and squared cyclic displacement 16 but different rates. Thus no single direct permutation score works uniformly.
- Mixing p with σp at a known positive fraction h multiplies the deficit 1−K by h². This implements both probes as closely to p as desired in the continuous model. It also amplifies additive errors by 1/h² on inversion.
- If a single marked mixture of several relabelings is available, use the orbit average U p for a transitive group. One score suffices since m = (3/4)(2K(p,Up)−1). This counts readings, not the work of constructing the mixture. The local variant follows by mixing toward U p.
- With a different resource, one known scaled copy c p, c positive and unequal to one, also suffices by the [preceding identity](../local-reversal/README.md). None of these counts is a minimum across all possible operations.

## 2. The three-reference theorem

A tie means m = 1/2 exactly. It is balanced between matched and mismatched ordered pairs. A uniform four-bin bag has m = 3/4 and is not a tie. In this experiment the only information about a probe consists of its K scores against a fixed list of tie references. The references also have known mutual scores. They are chosen before seeing the probe.

Put X = (a+b−c−d, a−b+c−d, a−b−c+d)/√3 for counts p=(a,b,c,d), Z = X/t, f = 4m/3 = 1−|Z|². With P = (1/t,Z,−tf) use B((u,Z,w),(v,Y,r)) = Z·Y−(ur+vw)/2. Then K is B on the lifted points. The image is open in the quadric B(P,P) = 1, because the first four coordinates recover the positive bag and determine the fifth.

### Calibration without copy labels

Let the two successive scores be 1+δ and the outer score be 1+4δ+3δ² for δ > 0. On the tie surface write Z = n/√3 with |n|=1, and τ = log(t√(2/3)). For each pair set A = sinh(|Δτ|/2), D = |Δn|/(2√2). Then

    K = (2/3)cosh(Δτ)+(1/3)n·n'
    (3/4)(K−1) = A²−D².

For adjacent pairs write (A,D)=(a,b),(c,d), and put h = 3δ/4. Then a²−b² = c²−d² = h. For the outer pair, its chord s satisfies |b−d| ≤ s ≤ b+d. Put u = √(1+a²), v = √(1+c²). Squaring gives ac ≥ h+bd and uv ≥ 1+ac, since the differences of squares are h(b−d)² and (a−c)².

When the outer τ values are on the same side of the middle one, the outer scaled excess is

    (av−cu)²−s² = (a−c)²−2ac(uv−1−ac)−s² ≤ (b−d)²−s² ≤ 0.

On opposite sides, expansion gives

    (av+cu)²−s² = (a+c)²+4(ac)²+2ac(uv−1−ac)−s²
                  ≥ 4h+4(h+b²)(h+d²)
                  = 4h(1+h)+4h(b²+d²)+4b²d².

The prescribed far score has scaled excess 4h(1+h). Hence only the second case works and b=d=0. All compositions coincide. Their totals, up to order of the outer pair, are s/c, s, cs where c>1 satisfies c+1/c=2+3δ. Here c and s are reused for the ratio and middle total. This also proves existence at arbitrary small separations by starting from any positive tie and scaling it in both directions.

### Recover the unknown rate

Against the middle reference scaled by r the probe scores Ar+B/r+J, with A = s/(3t), B = tf/(2s) and J the dot product of the two normalized contrast triples. Thus 9AB = 2m. For measured scores x,y,z in order,

    m = (9/8) [ ((x+z−2y)/(c+1/c−2))² − ((z−x)/(c−1/c))² ].

At δ=1/6, c=2 and the expression reduces to [9(x+z−2y)²−(z−x)²]/2. At small δ the denominators shrink. This is exact identifiability, without a claim of uniform numerical stability. The three tie marks must already be certified. An exact majority field on an open neighborhood crossing a tie also marks its transition surface: the spatial gradient of m in Z coordinates is −3Z/2, nonzero at every tie. Finitely many isolated strict-majority bits alone do not certify such a transition.

### Why two fixed tie anchors fail on every open set

Let L be the span of at most two reference lifts. Let Π be the B-orthogonal projection onto the two outer coordinates H, with kernel the three-dimensional middle subspace E. Then f(P) = B(ΠP,P). Suppose the scores determine f on some open part of the quadric. At P outside L the independent score constraints and the unit constraint have independent differentials, by nondegeneracy of B. The implicit function theorem gives the common level set tangent space (L + span(P))⊥. Since f is constant there, its differential 2B(ΠP,·) vanishes there. No regularity of the decoder is required. Thus ΠP belongs to L + span(P).

Let π be the quotient by L. The minors expressing linear dependence of πP and πΠP are homogeneous polynomials. They vanish on an open piece of the quadric and hence on an open cone by scaling. Thus they vanish identically. For l in L, apply this to P and P+l. For every P outside L, πΠl lies on the line of πP. As the quotient has dimension at least three, πΠl=0. The induced linear projection on the quotient preserves every line and therefore is scalar, by comparing two independent vectors and their sum. It is zero or identity. In the first case H lies in L, impossible because a tie has nonzero middle coordinates and dim L ≤ 2. In the second E lies in L, also impossible. This proves minimality within the fixed tie-reference experiment. No bound is claimed for nontied references, a marked copy, adaptive interventions, or discrete domains consisting of finitely many bags.

## 3. Which clock measures free fall?

Let K₀ be the score above. For positive counts put

    K₁(p,q) = 1 + Q(p−q)/(2√(Q(p) Q(q))).
    Kλ−1 = (K₀−1) (f(p) f(q))^(−λ/2).

All use the same signed numerator up to units. They agree on which changes are null, respect simultaneous relabelings and common positive scaling, and agree on the uniform ray. Taking the second-order coefficient of 2(1−Kλ) gives

    η = −dt²+|dX|²,     g₀ = η/t²,     gλ = f^(−λ)g₀,     g₁ = η/(t²−|X|²).

For W = −grad₀(log f)/2, put φ = −λ log(f)/2. Direct substitution of exp(2φ)g₀ into the metric connection formula gives

    ∇λ_V V = ∇⁰_V V + 2λ g₀(W,V)V − λ g₀(V,V) W.

For constant nonzero g₀ speed, the requirement that this be parallel to V fixes its parallel coefficient, giving exactly

    ∇⁰_V V = λ [g₀(V,V)W − g₀(V,W)V].

Conversely substitution yields ∇λ_V V = λ g₀(W,V)V. The affine parameter for gλ then satisfies dτ/ds = exp(φ) up to a positive constant. For null paths the unparametrized geodesics also coincide because the last connection term vanishes. This derivation identifies the paths of the previous family. It does not assume that an actual clock follows one of these laws.

For g₁ write (t,X) = exp(ρ)U with η(U,U)=−1. Then g₁ = −dρ²+η(dU,dU), so replication is an affine geodesic. For g₀ a nonuniform replication path instead has tangent acceleration −fW. On the same prescribed multiplicative change of counts exp(s), the elapsed metric time is |s| f^((1−λ)/2). The ratio between a tie and a uniform four-bin bag is (2/3)^((1−λ)/2), giving √(2/3) and 1 in the two named models. These are prescribed paths, not two free paths for both models. No physical measurements were made.

The [commutation argument](../local-reversal/README.md) still holds for the unmarked local score language. Carrying marked relabelings or marked ties through the comparison supplies additional data. Even though both normalizations are now computable, the arithmetic cannot tell us which clock or free motion to realize. Requiring the first metric's reversal to commute with reversible position-velocity evolution would impose the earlier conclusion.

## Replay and scope

Run from this directory, with a built v6 checkout and its Lake dependencies.

    bash check.sh /absolute/path/to/obelisk-v6
    python3 verify.py

[Lean log](check.log) · [Symbolic and enumeration log](verify.log)

The checkout and toolchains are external. The first lines of check.log identify the exact revision and Lean version. The script compiles 15 modules in temporary storage with warnings as errors. OrbitScores checks the repository cycle formula, its one-probe collision, the separate named actions, and local mixing. Alignment checks the scalar bounds from the hyperbolic addition identities and chord inequalities. TiePanel checks the decoder algebra, exact example, and conformal correction after the connection formula is supplied. General orbit arguments, the geometric setup, the differential lower bound and the clock interpretation are written proofs.

The independent Python checks use SymPy 1.14.0 and rational arithmetic. They examine all 30 subgroups of the four-label permutations, all 24 extensions by a single permutation, the two decoders on 6,561 bags, a symbolic probe against the integer panel, the conformal acceleration and the replication geodesic. They are consistency checks on the mathematics. They supply no empirical selection of a clock.
