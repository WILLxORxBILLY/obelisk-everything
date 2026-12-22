# The recursive information theorem

**A restriction can hide at most one new binary direction. Earlier hidden directions can disappear. Even when the final comparison table and the marked expression agree, the original sum can vanish in one realization and survive in another.**

[Interactive atlas](atlas.html) · [Lean algebra](Info.lean) · [Lean fork and budget](Fork.lean) · [direct checks](checks.py) · [spectrum](spectrum.py)

## Scope and observable

Use the [finite classification](../Zoom/Classification.md) and [recursion](../Recursion/README.md). Start with a separated, symmetric Boolean comparison table with zero diagonal. For every positive pair a row represents their whole-profile XOR. The original row span V over F₂ has an alternating form B given on rows by comparison. This descends by linearity since a zero row combination pairs trivially with every generator. It is nondegenerate by separation of profiles in the span. Distinct connected components span orthogonal direct summands. An optional zero row is treated separately.

Choose an active row a. Hide probes pairing positively with a, retain positions individually identifiable on the remaining probes, then restrict both axes to these survivors. In the current nondegenerate profile space the retained probes span the perpendicular of a, using positive thirds to replace positive probes in pairs as in the previous restriction argument. Equivalently the survivors are positions x with no current representative of x+a. See [one-step proof](../Zoom/Lift.lean) for the exact hypotheses on the silent sums. Each survivor keeps its original vector for purposes of the theorem. This is an analyst's comparison of embeddings. The final table has no such labels. Restriction depth indexes mathematical subconfigurations and assumes no physical time.

Let Wₖ be the span in V of surviving original vectors and Hₖ = Wₖ ∩ Wₖᗮ. Write hₖ = dim Hₖ. The observation of an aggregate w is its comparison against every survivor. Its kernel is Hₖ. Individual positions remain separated while sums can become indistinguishable.

## Transfer

Set W = Wₖ, H = Hₖ, W′ = Wₖ₊₁, H′ = Hₖ₊₁. Let D be the image of W′ in W/H and ā the selected current profile. Then

    0 → H ∩ W′ → H′ → rad D → 0
    hₖ₊₁ = dim(H ∩ W′) + [ā ∈ D].

Indeed the form descends, so a lift of any vector in rad D pairs trivially with W′. The kernel is exactly H ∩ W′. The one-step silent-sum lemma gives rad D ⊆ {0,ā}. Conversely all survivors are perpendicular to ā, so membership suffices. At depth zero H is zero. Induction puts Hₖ inside the span of the first k selected original vectors. There is no inference of compulsory retention.

## Five families

Omit the isolated slot for now. Count local restrictions t within each original component. Initially every contribution is zero, and exhausted active parts contribute zero.

| Original component | Active remainder | Contribution after a local cut |
|---|---|---|
| All nonzero vectors | Empty | 0 |
| Edges on odd N marks | Edges on N−2t marks down to 3 | 0 |
| Edges on even N ≥ 8 marks | Edges on N−2t marks down to 6 | 1 while active |
| Quadratic value-one set, plus type, rank ≥ 6 | Full nonzero space of rank d−2 after one cut | 1 while active |
| Quadratic value-one set, minus type, rank ≥ 6 | Same | 1 while active |

Use the triangle, odd five-mark edges and full family for the low-rank coincidences. Six-mark edges have a full rank-four profile space and exhaust on their next cut.

* In a full space, every other active vector has its translate present. The selected row can only return as an isolated slot.
* For edges, two edges are positive exactly when they share one endpoint. Overlapping edges have their translate present. Disjoint edges survive until a four-set becomes equivalent to an edge by complementation on six marks. The surviving edges span all even subsets of the remaining marks. On odd marks the dot product there has zero radical. On even marks its radical is the all-ones vector. Initially this is quotiented out. After a cut the remaining subset space embeds faithfully in that quotient because it misses two marks. Its all-ones vector now represents the sum of the removed disjoint masks.
* For either quadratic type, Q(a)=1. On aᗮ each pair x,x+a has exactly one value-one representative. Positive partners have their translate present. The active survivors project bijectively onto the nonzero vectors of aᗮ/⟨a⟩. Choose independent orthogonal nonzero cosets u,v there, possible in dimension at least four. The representatives of u,v,u+v sum to a since their sum projects to zero and has Q-value one. Hence the active span is all of aᗮ with radical ⟨a⟩. The next local cut exhausts it.

The isolated position toggles. If present it collides with the selected position, otherwise the selected position becomes isolated. The initial zero costs nothing. At positive depth a present isolated position is the latest selected original vector. It adds one independent direction except on the first local cut of an even-edge or quadratic component with a surviving active bit. In those cases it already generates that line. On later even-edge cuts the latest removed edge is outside the remaining span, since representatives on earlier removed marks prevent using complementation. Exhausted components have zero active span. Orthogonality makes the contributions additive.

## Exact spectrum

At original rank 2m, for 0 ≤ k ≤ m, put p = 1 exactly when k > 0 and an isolated position is now present. For either initial zero convention, across populations and routes reaching that depth the possible integers are precisely

    p ≤ hₖ ≤ min(k, floor((m−k)/2) + p).

Each active bit requires at least four current ranks. Each restriction costs at least two ranks since the new space is a subquotient of āᗮ/⟨ā⟩. The isolated slot contributes at most p and if p=1 its original vector is nonzero. Transfer gives the other upper bound. To realize h, cut h−p independent eight-mark edge components once each and exhaust k−(h−p) triangles. When p=1 put a triangle last, possible since h≤k. This uses half-rank k+2(h−p)≤m. Pad with untouched triangles. For rank 16 at depth four with zero initially present this gives exactly 1, 2, 3.

## Why the one-extra-bit theorem applies

Use active positions only. Let U have one binary generator per position modulo positive triangle sums. There are surjections U → W⁺ → W⁺/H⁺ where W⁺ is the original active span and H⁺ its radical. Surviving positive triangles still sum to zero in V because the original positive third survives and is unique. With K the kernel of the composite,

    0 → ker(U → W⁺) → K → H⁺ → 0.

The dual of K is the space of positive-additive labels modulo current linear comparison labels, by extension of functionals. The [one-extra-bit bound](../../witness-encounter/convergence/Bound.md) gives dim K ≤ 1 per connected active component. Thus a nonzero active radical uses the entire allowance and U → W⁺ is then an isomorphism on that component. An abstract extra label can otherwise measure a dependency already killed in the original span. An isolated slot is outside this argument.

## Three recovery questions

Every collision and minimum repair here uses Obelisk.recovery_iff_constant_on_fibres directly. A target is recoverable exactly when constant on each reading fibre.

1. **Aggregate profile alone.** Each fibre is w+Hₖ with 2^hₖ elements. The identity target varies if hₖ>0. Any further reading factoring through that profile has the same collision, including adaptive decision trees using only those comparisons. A repair must separate every pair within each fibre. Exactly hₖ unrestricted bits suffice by choosing coordinates along Hₖ in a splitting. This capacity statement provides no internal implementation.
2. **Presented active expression with zero current profile, known family and embedding rule.** A quadratic parent admits an intrinsic coefficient. Expand Q of the sum to obtain length plus the number of positive unordered occurrence pairs modulo two. The sum is either zero or a and Q separates them. For surviving even edges the coefficient is the common incidence parity on remaining marks. In the whole current table any four mutually positive edges form a star. A word edge pairs positively with at least three of them exactly when it contains the center. Sum this test over occurrences modulo two. Every such panel gives the same answer, so no distinguished center is needed. For remaining mark count 2 modulo 4 the quadratic formula also works by applying half the even weight modulo two. For mark count divisible by four the occurrence matrix alone can fail. Partition marks into fours, using a triangle in each block versus a three-edge star. The matrices agree but the sums are zero versus all ones. The fibre criterion rules out recovery and the panel bit is a sharp one-bit repair for this binary target. See [related reader work](../../witness-encounter/reader/README.md). An available expression is stronger input than its aggregate.
3. **Anonymous final table and marked expression, unknown route.** Start with 28 edges on eight marks, an independent triangle containing b, and zero. Compare the two orders of masks 12 and b. Both yield the same fifteen edges on marks 3 through 8 plus one isolated slot. The matching 34,56,78 sums to 12 in the original quotient. Mark that matching and the isolated slot.

| Mask order | Isolated original | h₂ | Original marked sum |
|---|---|---|---|
| 12 then b | b | 2 | 12+b |
| b then 12 | 12 | 1 | 0 |

The identical marked reading has two values even for the target “does it vanish?”. By Obelisk.recovery_iff_constant_on_fibres any repair on this two-route promise must separate the routes and one bit suffices. The full table cannot supply it. This rules out universal self-recovery even with constituents displayed. The route index is a choice of embedding, independent of any temporal interpretation.

## Evidence boundary

Run bash verify.sh here for Lean 4.36.0 with one job and warnings as errors. [Proof log](proof.log) records axiom checks and replay. The 15 declarations cover the linear exactness and dimension calculations, conditional one-bit bound, recovery criteria, coset transfer, six-mark and reduced two-bit fork, and arithmetic budget equivalence. The geometric family arguments, application of prior classification, and constructions above are written proofs.

[Direct checks](checks.log) cover 514 restricted states through rank eight with both zero conventions using component representatives, plus 1,034 native Core cases ([receipts](core.json)). [Spectrum checks](spectrum.log) traverse 413,389 prefixes across the 409 types through rank sixteen, evaluating both zero conventions. This latter check uses the family formula and is conditional on the census. Neither computation proves the all-rank classification.
