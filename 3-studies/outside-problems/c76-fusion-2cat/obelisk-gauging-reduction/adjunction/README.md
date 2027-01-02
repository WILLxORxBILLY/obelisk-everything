# Can the adjunction generate the four-wire C76 detector?

**No finite composite of the induction–restriction unit and counit with the previous wire operations detects C76.** This holds with arbitrary nesting, transposes and repeated shared vacuum averages. One extra linear operation on the restricted free object recovers the four-wire detector. It can treat all copies alike. Whether the plain category supplies that operation is the decisive distinction.

![Two choices between the unit and counit](copies.png)

[Lean proof](Adjunction.lean) · [Guarded comparison](Probe.lean) · [Axiom log](adjunction.txt) · [Guard log](probe.txt) · [Exact replay](verify.py) · [Results](verify.txt) · [Native receipt](checked.json)

## The two meanings of restriction

Use the two-site matrix boundary of the [previous calculation](../duality/README.md). Fix the quaternion graph boundary, the odd central crossing and a cyclic axis. Our target is the bit t specifying zero or C76. The reduced chart uses Q = Q₈ ordered as 1, i, j, k, −1, −i, −j, −k. Lean uses 0 for the group identity. The bits x,y are homomorphisms to the additive group of two elements, with (x,y) equal to (1,0) on i and (0,1) on j. Write L = ker y. The site action adds y(g) to both endpoints of a matrix entry. The offset e is the XOR of the endpoints.

I use the free–forgetful adjunction F ⊣ U. U forgets equivariance. On plain two-site matrices Y the free object and its action are

    (F Y)[p,q] = ⊕ over g in Q of Y[g⁻¹p,g⁻¹q]
    ρ(h) |g,v⟩ = (−1)^[t e x(h)x(g)] |hg,v⟩
    η_Y(v) = |1,v⟩
    ε_X |g,v⟩ = ρ_X(g)v.

The original free wire R comes from a row at site 0 with one vector for each destination. The dual carries the inverse transpose, the same signed permutation on its matched basis. Matrix composition sums over intermediate sites. The formula for the relative multiplier is checked against CosetTransport.B in Cups.multiplier. The action of a composite is diagonal. Since the offsets add modulo two, it has the required projective multiplier at the outer offset.

* **Generated maps.** Use plain seed maps before induction, F and U on available arrows, η and ε at every level, identities, composition, tensor products, duals, cups, caps, cyclic shifts, adjoints and a shared whole-circle vacuum average. Sums and common scalar coefficients are allowed. No independent vacuum closure is available. Neither forgetting the action nor applying F to a map creates a new arrow between arbitrary summands. This is the generation question.
* **Full plain linear access.** If one can use all ordinary matrix maps after restriction, the canonical copies of a common seed can be folded together and copied back. This supplies the additional map below immediately. There is no need to resolve simple lines, select exchange support, measure End(R), or close two vacuum vector spaces independently.

The distinction matters even though the extra map is natural in Y. Natural transformations available in an ambient linear category need not be composites of the specified generators. A row-only version of restriction discards branches of the full matrix description. The negative inclusion argument survives this restriction. The positive construction below uses the same-source block on each occupied site.

## How Lean excludes every depth

For a fixed seed column and target basis vector u, equivariance forces the coefficient of the translated row g·u to be the seed coefficient times the sign of ρ(g) on u. Tower.twist_law, equivariant_extension, restrict_extend and extend_restrict establish this correspondence on moving integer coefficients. The triangle identities are triangle_free and triangle_restrict. In particular, the simple composite Uε after η is the identity. The triangles alone leave open more complicated networks.

Expand each gate into its matrix terms. Each wire has an orientation, an offset e and a stack of induction indices, outermost first. An index shared by a composite appears on every leaf of that composite. In the following equations addition of exponents means XOR.

    a(s) = g₁ … gᵣ                 for s = [g₁,…,gᵣ]
    d(s) = Σ over j < k of x(gⱼ)x(gₖ)
    cost(u) = Σ over leaves z of e(z) d(s(z))
    p_f(u) = Σ over leaves z of e(z) f(a(s(z))).

The empty product is 1. The unit pushes 1. The counit folds g into the top index h, replacing [g,h,…] with [gh,…]. The flattened product stays fixed and the change in d is exactly x(g)x(h). This accounts for the actual sign in the counit, including a nontrivial sign on two exchange wires.

![A negative coefficient and the return that cancels it](cancellation.png)

Tower.Generated includes each expanded term of the generated maps and relaxes some typing constraints. Seed maps act on forests with no indices and the same total offset. F pushes the same index on both endpoints of a term. U retains its entries. Cups insert a matched word and reversed dual, and caps remove a matched pair. Every generator preserves all p_f. When F pushes g the extra cost at each endpoint is x(g)p_x, so the two extras cancel. By induction, Tower.flattening shows the sign exponent of every generated term u → v equals cost(u) + cost(v).

A vacuum average is allowed only on the entire current circle. Its group summands can translate the profile. For a closed path the number of exchange wires is even. The previous Cups proof gives a potential on these profiles. To see why, if x(g) = 1 then g² = −1. Mark the negative representatives with x(a) = 1. The XOR of the mark at a and at g²a is x(a). A profile fixed by g therefore has p_x = 0. Thus the translation sign vanishes on every stabilizer, and transport from one representative per orbit defines the potential.

Tower.Run allows arbitrary sequences of generated maps, shared translations and their reversals. Tower.endpoints combines the potential with cost. Every path sign depends only on its endpoints. Tower.every_return makes it positive on every closed return. Hence the full scalar record, indexed by **all** finite returning experiments, agrees pointwise. This includes future continuations in the same language. Tower.tags_blind even permits attaching common labels to individual returning terms, filtering them and retaining their signed weights. Open coefficients in a fixed external basis are a different record.

The integer proof works term by term. Clearing denominators handles rational averages, and multiplying equal terms by common complex coefficients preserves equality. Summing over starting states yields traces. Disconnected products, adaptive choices based on previously closed answers and classical postprocessing preserve this collision. These extensions and the expansion of typed diagrams into the path semantics are mathematical deductions. Lean formalizes the signed path semantics, not a general theory of fusion 2-categories.

## Recovering the detector without closing two vacuum spaces

Write A = R R. Between η on U A and the restricted counit U ε_A insert K on U F U A. For a plain Y, the operation on U F Y is

    K |h,v⟩ = (1/4) Σ over k with y(k)=y(h) of |k,v⟩.

The summands are copies of the exact same plain slot. The formula commutes with all seed maps. It uses the identity identification of repeated copies and their common relative phases. No named element of L is required. Tower.block and unlabelled characterize the blocks by their site actions. Tower.ones_squared proves J² = 4J for the unnormalized matrix. Thus K is an idempotent. The induced operation U ε_A K η on a closed half averages the four stabilizer actions. Its availability as an operation on restricted words is the extra assumption.

Insert a, a* around b, c* to obtain a, b | c*, a*. First translate all four by h in the ordinary shared average. Do the new operation on the first two wires. The forward pair now feels g = ℓh and the dual pair feels h. The bijection between (ℓ,h) and the 32 pairs with y(g)=y(h) follows from relative_pair and distinct. On a closed half the projective multiplier is trivial, so the composite has the correct sign, as checked in on_half. Cap the middle two wires and trace. The index conditions are

    b = ga,    c = ha,    gb = hc    ⇔    b = ga, c = ha, g² = h².

The sign is (−1) raised to t y(g) (x(g) XOR x(h)). Tower.reduction identifies each term with the prior calculation. One separating term has a=1, h=k, ℓ=i, g=−j, b=−j and c=k. Both middle indices become −1. Only C76 contributes a minus here.

| Relative ℓ | Raw sum at zero | Raw sum at C76 | After dividing by 8 |
|---|---:|---:|---:|
| 1 | 64 | 64 | 8, 8 |
| i | 32 | −32 | 4, −4 |
| −1 | 64 | 64 | 8, 8 |
| −i | 32 | −32 | 4, −4 |
| Uniform sum divided by 4 | 48 | 16 | **6, 2** |

The identity column is the triangle alone. The mixed average has 192 positive terms for zero, and 128 positive plus 64 negative terms for C76, all divided by 32. Tower.trace_table and restored give the equality to the earlier split scalar. Return C76 precisely when the measured average is less than 4.

## Which added operations work?

Take an integer matrix on the four copies, or clear common denominators. Only its identity input column c reaches this insertion. The raw difference is 64(c₁+c₃) and the difference after shared averaging is 8(c₁+c₃). Opposite weights on the two odd powers can cancel exactly. A change to −1 alone also fails. Tower.separates_iff proves necessity and sufficiency for this wiring.

If simultaneous relabellings of the copies leave the matrix unchanged, all diagonal entries equal d and all off-diagonal entries equal m. Tower.anonymous_form and anonymous_iff give the criterion **m ≠ 0**. The trace gap is 16m. Along (1−s)I + sJ/4 it is 4s. For exact arithmetic any nonzero rational s separates. This gives no finite-noise guarantee.

Tower.retag_missing uses two exchange leaves with indices (1,j). Pushing a nonidentity element of L in place of 1 changes the parity of the identity arrow. No generated term can implement that change while keeping the payload fixed. Simulated asks for a generated term supporting every required transition on every payload. With m=0 a scalar multiple of the identity works everywhere. With m≠0 even that support condition fails. Tower.dichotomy proves the equivalence between failure of this support test and recovery for this permutation-invariant family.

![The two-dimensional subspace of anonymous output columns](plane.png)

Here the two orthonormal directions are the identity summand and the normalized equal sum of the other three. The displayed vector is the output of a linear map on a unit vector. Its norm need not be one. K is a projector, and interpreting it as a deterministic quantum gate would require extra physical input.

### Two stronger negative checks

**The split matrix is missing even within one theory.** Call a word balanced if every exchange arrow occurs evenly after flattening. A generated step preserves the full parity profile, while a global translation just permutes it. Tower.balance proves preservation of balance in both directions. Consider the transition

    (1, j | j*, 1*)   →   (i, k | j*, 1*).

The source is balanced. Each of the four target indices occurs once. Tower.fixed_missing excludes every run between these words. In the independent projector, only g=i and h=1 realize the entry, with positive sign in each theory. Tower.fixed_present proves the raw coefficient is 1, hence the normalized entry is 1/32. The zero entry for generated maps persists under all linear combinations. This separately excludes generation of the original matrix, whereas Tower.forbidden excludes any common closed program reproducing its distinguishing scalar.

**Anonymous copies may still require relative phases.** Relabelling the four summands simultaneously on input and output leaves J unchanged. Demanding the same numerical K under conjugation by every independent diagonal sign matrix is strictly stronger. A sign flip on just one endpoint negates each off-diagonal coefficient in turn. Tower.independent_signs proves the fixed matrices are exactly diagonal, and unframed_blind excludes recovery in this insertion. In particular no such fixed block can help even when repeated, because each diagonal insertion only reweights existing histories. Independent phase invariance implies independent sign invariance. A passive change of basis is different. If the matrix, unit and counit are all transformed consistently, the internal basis changes cancel and the trace stays fixed. The positive operation uses the direct sum's specified identifications of equal copies.

## Checks and reproduction

Run `bash replay.sh` here. The script checks the frozen inputs and previous manifests, runs `lean -j1 -DwarningAsError=true` separately on each source with the shared read-only Lean 4.36.0 cache, compares all logs, then checks the earlier fixtures, arithmetic, native receipts and controls. No Lake build is involved. To regenerate the three static figures on macOS run `python3 -B figure.py`. [Replay](replay.log) · [Inputs](sources.sha256) · [File digests](SHA256SUMS) · [Canon and closed queries](queries.txt)

* **Kernel proofs.** Adjunction.lean contains 82 previous Cups theorems and 61 Tower theorems. Probe.lean has six theorems including the guarded comparison, continuation criterion and stabilizer identification. Axiom output is checked for every declaration against propext, Classical.choice and Quot.sound. The two-input target uses Obelisk.recovery_iff_constant_on_fibres. The previous comparison ties the zero and C76 decorations to their composition tables. The obstruction itself uses the reduced CosetTransport multiplier. The ambient comparison tables are never observable inputs.
* **Independent arithmetic.** [Every case](returns.json) records group, axis, t, ordered relative indices, scores, positive and negative counts, and final average. The direct evaluation derives the phases from the frozen parent finite model before comparing with the previous vacuum-composition calculation. The 192 gauged samples cover four quaternion graphs, eight boundary coordinates, three axes and both twists. They give 8 versus 8 and 6 versus 2. The separate 24 order-16 central samples give 16 versus 16 and 12 versus 4. The order-16 checks are numerical only. The unbounded Lean obstruction concerns the reduced quaternion chart. The chart comparisons are finite tests, with no classification of all possible realizations of F and U.
* **Adversarial checks.** The replay runs 19 earlier fixtures plus seven controls from the closed, unlabelled and duality studies. It tests 299,584 single-leaf merges including 74,896 negative terms, 32,768 nested two-leaf cases, 2,401 signed columns and all 65,536 Boolean matrices. Four Boolean matrices are permutation invariant. Of those four, only zero and identity remain invariant under independent copy signs. The controls check 17 mixing strengths against the actual trace rows.
* **Native recovery.** The [finite request](request.json) uses the triangle-only trace across all 216 samples. Rows 0 and 24 of returns.json collide at 8 with opposite targets. The new bit tests whether the mixed trace falls below half the triangle trace. Both [local recovery](recovery.json) and the [checked engine](checked.json) give minimum one. In the Boolean permutation-invariant family there are two optimal choices, J and J−I. The [resubmitted digest](expected.json) is `6571f168acea30da2a9abe45086ae2e27c05ab2e28fb54431cc82ec788aa696c`. The native engine tests finite records. The general obstruction is the Lean induction.

## 1. What the record forced

All finite returns in the stated adjunction calculus give the same closed record for both twists. Reading an index, retaining it in a transcript or postselecting a returning branch cannot expose the open sign. Generating the four-wire detector from these maps is impossible.

## 2. What it did NOT force

The inputs zero and C76 collide despite the opposing counit signs on the example with outer i and inner indices (1,k). The missing 1/32 entry also blocks the projector in either theory. The calculation supplies the boundary, seed, ordinary wire pairings, free–forgetful functors, common coefficients and exact scalar readout. Full access to linear maps after restriction is an additional choice. The obstruction makes no claim about all physical realizations or all morphisms in the ambient 2-category.

## 3. Exact minimum repair

Zero added operations fail at every finite depth. One use of the equal-copy projector on the first pair of the four-wire circuit suffices. A single output bit, average below four, decodes exactly. In the permutation-invariant matrix family a nonzero off-diagonal coefficient is necessary and sufficient. The cost counts added operations and output bits, with four wires sufficient. No minimum width claim is made for every possible extension of the adjunction.

## 4. Next foundational reduction

Remove the coherent identification of equal summands. A single fixed copy matrix invariant under independent signs is already ruled out. The remaining question is whether a supplied joint operation on two restricted objects can cancel their unknown relative phases while changing the flattened parity profile. To reproduce the split matrix it must respect sign invariance and reach the missing 1/32 entry.
