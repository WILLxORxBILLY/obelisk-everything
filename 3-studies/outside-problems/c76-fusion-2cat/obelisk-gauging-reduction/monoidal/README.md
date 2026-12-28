# C76 after removing copy-factor exchange

**The canonical monoidal maps of the free–forgetful adjunction do not generate the four-wire detector.** In the two-site matrix model, every finite closed calculation built from these maps and the previous wire operations has the same value for zero and C76. This includes both projection formulas, their inverses and the induced fusion operators. A proposed exchange through the projection formula changes a payload by exactly the inverse action needed to remove the signal.

A separate one-operation repair exists without exchanging copies. It keeps the copy label fixed and lets it control the boundary transport. It gives **7 for zero and 5 for C76**. This control is extra. The proof excludes its generation from the canonical maps.

[Lean proof](Monoidal.lean) · [Guarded check](Probe.lean) · [Kernel log](monoidal.txt) · [Guard log](probe.txt) · [Exact replay](verify.py) · [Arithmetic results](verify.txt)

![Projection and return on two exchange arrows](comparison.png)

## Scope and inputs

Use the [previous adjunction](../adjunction/README.md) and the [joint-operation study](../joint-phases/README.md). The target bit t is zero or C76. Fix the two-site boundary in the odd crossing of a quaternion graph. We use the reduced Q = Q₈ chart with elements ordered 1,i,j,k,−1,−i,−j,−k. Boolean characters x,y send i to (1,0) and j to (0,1). Transport by g adds y(g) to both endpoints of a slot. L = ker y is the stabilizer. Lean uses 0 for the identity and powI for the four powers of i.

U forgets equivariance on two-site matrices. F sends a plain matrix Y to the direct sum of its translates. The entry at p,q has a summand for each g, with payload from Y at g⁻¹p,g⁻¹q. Call g the tag. For e = p XOR q, the signed action on a free wire is

    ρ(h) |g,v⟩ = (−1)^[t e x(h)x(g)] |hg,v⟩.

The unit η inserts the identity tag. The counit ε folds a free tag into an equivariant payload by its action ρ. The row with one seed vector to either destination induces R. Set A = RR. Use ordinary matrix composition (sum over the intermediate site), matched dual bases, transposes, wire cups and caps, reassociation, cyclic rotation and shared whole-circle averaging. Arbitrary tag-free seed maps and application of F and U to available maps are allowed. Include all continuations in this language. Common coefficients, finite sums and classical processing of the closed answers are allowed.

The test strips the ability to exchange two tag factors while leaving the payloads fixed. It retains no independently supplied map mixing equal copies, no simple-line sweep, no contraction of End(R), and no independent closure of the two vacuum spaces. Restriction in this generation problem does not grant arbitrary maps on its output. Granting all such maps would already allow the operation studied in the earlier adjunction calculation.

## Which monoidal structure is canonical?

U preserves the unit and composition of the underlying matrices. Take the colax monoidal maps on its left adjoint F by the unit and counit of F ⊣ U. In the orthonormal finite-sum convention also allow the transpose lax maps from the right adjunction. The terms are the following.

| Structure | Effect on a basis term |
|---|---|
| U tensor and unit comparisons | Keep each matrix term |
| F(XY) → FX FY | Send (g,u,v) to (g,u) and (g,v) |
| FX FY → F(XY) | Keep equal tags, merging them to one. Unequal tags have coefficient zero |
| F𝟙 → 𝟙 and reverse | Fold each tag with weight one, or sum over every tag |
| F(X UY) → FX Y | Send (g,u,v) to (g,u) and ρ_Y(g)v |
| F(UX Y) → X FY | Send (g,u,v) to ρ_X(g)u and (g,v) |
| Projection inverses | Keep g and apply the inverse signed permutation on the transported payload |
| Left fusion on a free second factor | (g,h) goes to (g,gh) with the free-action multiplier |
| Dual comparison | Preserve the matched tag and reverse the dual word |

Here 𝟙 denotes the tensor unit. The new maps are derived from the retained adjunction. The mate of the two units sends the identity summand to the pair of identity summands. Extending equivariantly forces the pair (g,g) on summand g. The two factor multipliers multiply to the composite multiplier because the slot offsets add modulo two. Mono.forced proves uniqueness for the entire tag matrix at fixed payload entries. Mono.unit_forced proves the nullary version. The transpose obeys the equal-tag rule, and Mono.frobenius checks the special Frobenius equations on basis tags. No strong monoidal isomorphism for F has been assumed. The diagonal comparison misses all unequal pairs.

Restricting a comparison to an equivariant payload and then applying its counit gives the projection formula. Its inverse must use the coefficient at the preimage. For example in the twisted chart on one exchange wire, inverse transport at i of the identity arrow gives minus the basis vector labelled −i. Applying ρ(i) gives the identity vector back. Simply replacing i by −i in the forward action can lose this minus sign. Mono.inverse_phase proves the projective correction for any ready word.

## The attempted exchange

Apply the projection formula at tag g, move the exposed tensor-unit factors, and undo the projection at h. Even allowing a free choice of the intermediate unit tag in the bound, the induced transition on the payload is

    (g,v) → (h, ρ(h)⁻¹ ρ(g)v).

The final counit applies ρ(h). Its total action is therefore ρ(g) for every h. The sign at the inverse step cancels the sign at the final step. Mono.coherent_change records the enlarged path support and Mono.cancellation and helper_identity prove the cancellation including signs. Mono.central checks the ordinary central comparison obtained from both projection formulas. The argument does not assume that every intermediate tag change can be separately programmed.

The prior successful exchange would have sent (g,v) to (h,v) on the detector factor while returning the borrowed tag on the other. For v with two exchange indices (1,j), changing the outer identity tag to i would move the flattened indices to (i,k). Mono.bare_forbidden excludes this for every nonidentity h in L. The true inverse comparison at i instead prepares (−i,−k) and the fold restores (1,j).

## Obstruction for all depths

Mono.Map expands the specified generators into signed matrix terms. Each leaf carries its list of nested tags. Pushing g over a concatenation is literally the concatenation of the two pushes. Thus duplicating a tag across two factors does nothing to the expanded leaves, and the transpose can only keep such terms. The nullary tag remains an external summation index on the empty word. A projection formula is a counit on one side of the concatenation, tensored with an identity. Its inverse is a transpose. The signed fusion operator is the special case of a free equivariant payload.

Mono.eliminate proves by induction that each such term belongs to the older Tower.Generated relation. Mono.same_support gives equality of the expanded path relations when whole-circle translations and adjoints are interspersed. This is equality of term support and relative signs in the enlarged path language. It does not assert that arbitrary choices of individual terms constitute physical maps.

For a tag stack g₁,…,gₙ, flatten it to g₁⋯gₙ. The old proof counts exchange indices modulo two at every flattened arrow. For each exchange leaf the XOR of x(gᵢ)x(gⱼ) over i<j accounts for the signs generated by folding the stack. Adding the whole-circle orbit potential gives one correction bit at each endpoint. Mono.endpoints proves that every history has twist exponent equal to the XOR of these two bits. Every return has zero exponent. Mono.collision equates the entire record of weighted closed histories. Mono.impossible invokes Obelisk.recovery_iff_constant_on_fibres. Mono.no_detector rules out a common program giving the earlier split scalar.

Even in a single fixed theory, the independent projector has an entry +1/32 from (1,j | j*,1*) to (i,k | j*,1*). Mono.missing proves its raw numerator is one and excludes every canonical path between those endpoints. The input is balanced at each exchange index and the output has four indices with odd multiplicity. This also excludes generating the projector itself.

## A repair that never exchanges copies

Use the nullary transpose to prepare the uniform sum over tags of U F 𝟙. Keep the tag g fixed. On the first two wires apply the following **additional** control. If g fixes the site, act on A by ρ_A(g). If g moves the site, act by the identity. Then use the nullary fold and divide by eight. Both nullary maps were already available. Supply just the controlled operation on the payload.

    C |g,v⟩ = |g, ρ_A(g)v⟩     when y(g)=0
    C |g,v⟩ = |g,v⟩            when y(g)=1.

This map is well typed on the restricted matrices since each applied action preserves both sites. It commutes with every diagonal rephasing of the helper index. The tag on input and output is literally the same, so the scalar occurs once on either side. Mono.intrinsic, phase_safe and reversible check the rule, tag preservation and signed inverse. The condition uses site action only and does not choose an axis generator or a simple summand. The new resource is the ability to use an index as a control for its corresponding action on a **different payload**, without the inverse that accompanies the projection formula. It requires a tag-to-action correspondence. In the previous joint-phase test every new copy matrix was required to be the identity on payloads, so its negative result does not apply to this extension.

This repair cannot hide inside a canonical wiring. With the helper at i on the first pair, (1,j | j*,1*) becomes (i,k | j*,1*). Mono.breaks_balance proves this particular branch impossible in the old path relation. That witness supplies a lower bound on implementing the control. The closed-record collision supplies the separate lower bound on all detection.

![Branch scores for the canonical identity and the fixed-tag control](branches.png)

### Derivation of the scalar

Start at b,c*, insert a and a* around them and average transport h over the entire four-wire circle. If the helper selects ℓ in L, the first pair feels ℓh and the second feels h. The middle cap and the final trace require

    b = ℓha,    c = ha,    ℓhb = hc.

There are eight choices of a. A surviving term has sign (−1) raised to t y(h) x(ℓ). Mono.branch_formula uses the existing exact signed cut calculation for these indices. Tower.trace_table sums over a and h. Each even power of i contributes 64 in either theory. An odd power contributes 32 for zero and −32 for C76.

For the site-based control the eight helper actions, in the chart order, are 1,i,1,1,−1,−i,1,1. Six are even and two are odd. The normalization is 8 for the helper and 8 for the shared average. There is no additional division by the number of starting arrows.

| Reading | Positive terms | Negative terms | Raw sum | Divisor | Trace |
|---|---:|---:|---:|---:|---:|
| Canonical compensated return, either twist | 512 | 0 | 512 | 64 | 8 |
| Added control, zero | 448 | 0 | 448 | 64 | 7 |
| Added control, C76 | 384 | 64 | 320 | 64 | 5 |

The control is the average of the identity and the four-element stabilizer average on this slot. That also explains the midpoint between the earlier 8,8 control and 6,2 split scores. The decoder returns C76 exactly when the new trace is below 6.

### Full single-insertion test

Allow any assignment f of one of the four stabilizer actions to each of the eight helper tags. Keep the helper index unchanged. Write m for the number of tags on which f selects i or −i. Mono.affine, gap and sharp give

    raw zero = 512 − 32m       raw C76 = 512 − 96m
    normalized gap = m         recovery iff m ≠ 0.

The proof uses raw sums so half-integral traces are preserved. The integer division in Mono.reading is used for the two explicitly divisible policies only. The displayed formulas for general normalized traces use exact division by 64. Among all 4⁸ = 65,536 assignments, 2⁸ = 256 use only even actions and collide. The remaining 65,280 separate in this wiring. Exactly 256 times the binomial coefficient (8 choose m) assignments give gap m. This larger control menu is a diagnostic and grants individual choices beyond the one site-based operation.

![Distribution of all control choices](policies.png)

## Evidence and replay

* [Monoidal.lean](Monoidal.lean) includes the required Cups and Tower proofs from the frozen earlier files and 41 new Mono results (121 audited theorems total). It imports Obelisk.Recovery and the guarded CosetTransport module. [Probe.lean](Probe.lean) has eight audited theorems and imports Obelisk and the guarded C76 gauging module, uses the guarded transport and continuation results, and checks factor additivity for composite offsets. The ambient tables are comparison witnesses, never inputs to a detector.
* The proofs are of signed matrix paths, their coefficients and the specified operations. The passage from typed diagrams to path expansion, extension from integer-weighted terms to common complex coefficients, and interpretation of the abstract gate set are written deductions. No general category-theoretic coherence theorem or microscopic implementation is assumed proved.
* [verify.py](verify.py) evaluates 32,768 entries of the tensor equivariance condition and checks the inverse at the preimage against the unreduced phase data. Of 196,608 tested comparisons, 178,176 change the intermediate payload and 66,752 require a nonzero phase correction. Every correction cancels. The [216 samples](returns.json) comprise 192 gauged samples and a separate 24-case order-16 central check. The gauged samples span four quaternion graphs, eight boundary coordinates, three axes and both twists. The auxiliary order-16 check gives 16 versus 16 and 14 versus 10. Those auxiliary cases are numerical only. The unbounded theorem uses the reduced quaternion chart.
* The [native finite request](request.json) collides at rows 0 and 24 on the common control score. An added bit tests whether the new score is below three quarters of the old score, matching the two normalizations. The native receipt was [resubmitted](expected.json) and [checked](checked.json). Its digest is `08ae73c4687f10663e37d1f25745f24db8b26af4e69f472cd5b0509e47cf00e6`. Native and [local recovery](recovery.json) both return minimum one. This finite check is distinct from the all-depth proof.
* [Queries](queries.txt) identified the closed neutral-associator route. Its odd defect sign can vary while the neutral data stay fixed. Here the input explicitly includes the two possible twists. We compare closed return records and never infer a defect sign from neutral data. The controlled-write primitives of the earlier register exchange are also outside the canonical maps.
* Run `bash replay.sh` here to check all saved digests, both Lean files separately with `lean -j1 -DwarningAsError=true`, the axiom audits, [19 historical fixtures](replay/fixtures.log), [11 later controls](prior.txt), the arithmetic and the interactive controls. The shared Lean 4.36.0 cache is used read-only. The three scientific figures can be regenerated with `python3 -B figure.py` on macOS. The checks here ran in stages. [Staged audit](audit_run.sh) · [Verification log](replay.log) · [Source hashes](sources.sha256) · [Manifest](SHA256SUMS).

## 1. What the record forced

The canonical comparisons preserve the old closed-record collision for zero and C76 at every finite depth. Equivariance and the adjunction unit force the diagonal tag comparison. Its reverse cannot merge different tags. The inverse transport accompanying a projection formula cancels the apparent new shift.

## 2. What it did NOT force

The two twists give the same canonical return 8 and the same complete closed record. The matrix entry +1/32 of the independent projector is absent in either theory's generated maps. We retain a fixed seed and boundary, monoidal adjunction, matched wire duality, shared whole-circle averaging and exact scalar readout. A gate that uses a tag to apply a transport to a separate payload is additional physical structure. The cost counts such operations and output bits, without a claim about gate synthesis in hardware or the whole fusion 2-category.

## 3. Exact minimum repair

No finite canonical circuit suffices. One use of the fixed-tag control on the first pair suffices. Thresholding at 6 gives the one-bit decoder. For the broader menu of single tag-controlled insertions the exact criterion is at least one odd action. The width-four witness supplies an upper bound on wire width for this extension.

## 4. Next foundational reduction

Remove the correspondence between a helper tag and its action on the other payload. Determine which index-preserving interactions remain if naturality is required in the helper and detector separately. The test for a proposed construction is whether it can change the exchange-index balance without simultaneously undoing the transport. If every such interaction still admits the endpoint correction, the collision persists.
