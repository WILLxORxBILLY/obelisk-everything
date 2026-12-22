# C76 without a helper lookup table

**Separate naturality for transport intertwiners allows detection.** A single coupling that is the identity whenever either argument is the tensor unit gives **6 for zero and 2 for C76**. Close the helper with a wire cup and cap. Preparing and folding the uniform helper gives **8 in both theories** for exactly the same coupling.

There is a sharp qualification for the [previous fixed-index question](../monoidal/README.md). A natural gate that leaves each helper tag in place can only apply one common operator to the detector. If this operator is required to be trivial in the absence of the helper, the entire gate is identity. If allowed, a detector-only operator already gives **+4 and −4**. Naturality alone does not impose the trivial-unit condition.

[Lean](Naturality.lean) · [Guard](Probe.lean) · [Proof audit](naturality.txt) · [Guard audit](probe.txt) · [Exact calculation](verify.py) · [Results](verify.txt) · [Replay](replay.log)

![Uniform preparation accepts all half-turn paths. Ordinary trace keeps only the original tag.](closures.png)

## What is available

The unknown is the twist bit t on the fixed two-site quaternion boundary. Retain the restricted matrix model and all finite continuations from the monoidal study. These include free induction F, restriction U, their unit and counit, the canonical monoidal comparisons and projection formulas with their inverses, composition of matrices, tensoring, matched wire cups and caps, adjoints, common coefficients, and shared averaging around the entire current circle. Keep the fixed seed for the free wire R and exact scalar returns. There is no separate closure of either vacuum space, arbitrary contraction of endomorphisms, simple-line sweep, copy swap or tag-to-action lookup.

In the reduced chart, Q is the quaternion group with labels 1, i, j, k, −1, −i, −j, −k, numbered 0 through 7. Transport by g moves both endpoints by y(g), where y(i)=0 and y(j)=1. The stabilizer L is cyclic of order four. On a free wire of endpoint difference e the multiplier for successive actions g,h is (−1) raised to t e x(g)x(h), where x(i)=1 and x(j)=0. On the equal-endpoint blocks the action is honest even when the interior wires exchange sites. The helper H is the diagonal free tensor unit F𝟙, with eight tags at each site. The detector A is RR. Write h and d for stabilizer generator actions on H and A respectively. Both orientations of either generator give the same proposed interaction.

The operations below are endomorphisms of the composable product, natural separately in its two arguments. Only the equal-endpoint helper and detector blocks carry a new gate. Extend it by identity on other blocks. Endpoint projections and inclusions are natural for site-preserving maps. The two chart choices are related by simultaneous inversion or no change. The guarded calculation in [Probe.lean](Probe.lean) checks this action, the multiplier, and the guarded C76 and zero comparison. Lean's chart proof uses the signed reduced model. The lift to the saved gauging data is also tested by direct finite calculation.

| New gate class | Outcome in this model |
|---|---|
| Natural for arbitrary linear maps of each underlying site block, with common scalar rules | Collision at every finite depth |
| Natural for transport intertwiners, fixed helper indices, identity on a unit helper | Same obstruction for the regular helper and helpers reached by its orbit maps |
| Natural for transport intertwiners, fixed indices, arbitrary unit component | Exactly a detector-only action. One insertion suffices |
| Natural for transport intertwiners, moving helper, identity on either unit | One genuine binary insertion suffices. Two simple product terms are necessary and sufficient |

“Fixed” means commuting with independent tag rephasings while holding the numerical gate fixed. Covariance under a change of basis, transforming the gate and actions together, is weaker. The binary witness obeys covariance and fails the fixed-tag condition. Admitting a natural transformation as a new operation is a change of regime. The canonical adjunction does not supply every natural transformation. No monoidal coherence law on this extra family is assumed.

## The obstruction and the failed control

For plain maps, commute the gate with all matrix units on the first argument. Its entries vanish off the helper diagonal and all detector blocks there agree. Repeat on the second argument to get a scalar. This is Separate.plain_iff for arbitrary nonempty basis sets, with empty blocks vacuous. Inter-object inclusions transport that scalar to other dimensions. Common weights may depend on the site block but cannot encode t.

For equivariant maps, the invariant inclusion ι of 𝟙 into F𝟙 sends 1 to the sum of all tags. Naturality gives

    T(H,A) (ι ⊗ I) = (ι ⊗ I) u(A),     u(A) = T(𝟙,A).

Thus every row sum over input tags is the same detector matrix. Folding and dividing by eight returns u. This holds even if the gate moves the helper. The former controlled operation fails this one square. On the detector's regular orbit at input 0 and output 0 the row sum for tag 0 is one and that for tag 1 is zero. Separate.old_fails rules out every possible unit component for that gate.

Independent helper signs force off-diagonal entries to vanish. Each surviving diagonal block is then u. Separate.fixed_factor and all_helpers give the result on the regular helper and along any family of orbit maps spanning the new helper. For an honest diagonal helper and a vector v at a chosen site, the free map sends the identity tag to v and the other tags to translates of the corresponding seed, taking the unused site seed zero. The proof uses precisely this map's identity column and naturality square. It does not assume that a unit vector spans a nontrivial representation.

With u equal to identity these new gates preserve every basis path. Separate.erase and strip reduce arbitrary finite contexts to the old monoidal path proof, including repeated induction, bending, composition and shared circle averages. At a closed return the twist signs cancel term by term. Separate.collision equates the whole observation functions, and Separate.impossible applies Obelisk.recovery_iff_constant_on_fibres to the two distinct targets. Arbitrary common postprocessing cannot break the collision. Integers encode signed numerators. Clearing common denominators or taking common linear combinations of identical terms preserves the equality.

## A natural coupling

On the diagonal blocks define

    W = (I + d − d² + d³) / 2
    P = (I − h²) / 2
    B = I ⊗ I + P ⊗ (W − I).

The coefficient rules use the identity, the unique half-turn, and the two order-four elements together. No helper basis index is read. W is the detector reflection that reverses the d = −1 eigenspace. P isolates the part where the helper half-turn is negative. The sign sector is implicit in the supplied polynomial operation. Its physical availability is an assumption. Neither a chosen simple object nor a measured character label is an input.

Every intertwiner on one argument commutes through its powers and leaves the other argument unchanged. Separate.natural proves this for all linear maps intertwining the two action families, including maps between dimensions. Separate.chart_change checks inversion by reindexing both sums. Separate.involutions and symmetries check convolution squares and adjoints with denominators cleared. Thus W and B are self-adjoint involutions in unitary representations. The two sums in both_units give both unit conditions. On the regular product the entry moving by (2,1) is −1/4. The coefficient matrix has a nonzero two-by-two minor.

On regular cyclic orbits, commuting with the two right translations forces a kernel k(i−x,j−y). Separate.determined proves this equivalence. The image of the joint identity vector gives the coefficients. For any pair of representations the two orbit maps send basis element (a,b) to hᵃv ⊗ dᵇw. Naturality transports that column to the action on v ⊗ w. Separate.universal proves this inference given the orbit map and its square. Linearity extends the result from pure tensors. This describes the honest stabilizer blocks. It does not classify arbitrary transformations outside the stated block model.

![The four-by-four coefficient array and the two effective detector rows.](weights.png)

![Joint eigenvalue signs for W and B. Only two entries of B are negative.](spectrum.png)

The [Gaussian integer transform](spectrum.py) checks every eigenvalue and inverts the transform exactly. B changes sign only for helper eigenvalues ±i paired with detector eigenvalue −1. Each helper eigenvalue occurs twice. On that detector sector the normalized helper trace averages two positive and two negative signs to zero. The uniform vector belongs to the +1 helper eigenspace and misses both flipped signs.

## Measurement and exact criterion

Insert the ordinary outer cup at the middle pair b,c*, average a single translation g on the four wires, then act on the first pair. For B, create a matching helper and dual just around that insertion, and close them immediately. The trace of a helper shift by a is the number of tags x satisfying iᵃx=x. This is eight for a=0 and zero otherwise. The helper was absent during shared translation. No separate averaging of a subword is used. In a uniform preparation both helper shifts contribute equally, killing P. The normalized partial trace instead gives (I+W)/2.

For a detector shift ℓ=dᵇ, the middle cap and trace require the first middle label to be ℓga, the second ga, and ℓg(ℓga)=g(ga), where a is the outer label. These returns force the first pair to close at its site. The old signed contribution is exactly Tower.contribution. Tower.trace_table sums over a and g and gives the following values after division by eight.

| Detector action | I | d | d² | d³ |
|---|---:|---:|---:|---:|
| Zero | 8 | 4 | 8 | 4 |
| C76 | 8 | −4 | 8 | −4 |

For effective coefficients c, the normalized gap is 8(c₁+c₃). Separate.sharp proves recovery exactly when this sum is nonzero using the raw numerator. With a regular helper trace the test becomes k(0,1)+k(0,3) ≠ 0 by actual_trace and traced_iff. This is the criterion for the specified single insertion. Opposing odd weights cancel even when both are present. Separate.prepared_no excludes the uniform single insertion for every unit-trivial coefficient array. Separate.readings and minimum compute exact integer answers for the displayed divisible witnesses.

One product a⊗b satisfying both unit laws must be the identity. Summing over one index forces the other vector to be supported at zero, since its multiplier cannot vanish. Apply both laws and normalize. Separate.one_rigid, rank_minimum and attained prove the lower bound and the two-term upper bound in the integer action algebra with any common nonzero denominator. This is product rank of the interaction, distinct from the number of invocations, experimental repetitions or wires.

## Verification and scope

All checks ran in stages. The [staged audit](replay.log) passed. A redundant [second pass](full-replay.log) was stopped during Probe under heavy system load, hence the truncated comparison there. Run `bash replay.sh` here for a fresh sequential check. Both files use Lean 4.36.0 with `-j1 -DwarningAsError=true`, one at a time on the shared read-only cache. No builds. All 151 theorems in the main file, including 41 in Separate, and nine guard theorems have printed axiom audits. The only permitted dependencies are propext, Classical.choice and Quot.sound. The main file carries forward the earlier closed path proof for a single-file check. The translation from tensor diagrams to the stated matrix and path semantics is a written argument. There is no kernel construction of the entire fusion 2-category.

The [exact replay](verify.py) uses the frozen boundary solver and evaluates phases at their actual preimages. It covers 4 quaternion graphs × 8 boundary choices × 3 axes × 2 twists, plus 24 separate order-16 central checks. In those checks every cyclic generator choice agrees and the raw scale doubles. All [216 rows](returns.json) match the independent earlier branch calculation. Rows store group, stabilizer, twist, tags, actions, branch scores, positive and negative counts, unary, uniform binary and traced binary. Of [81 signed coefficient rows](coefficients.json), 54 separate and 27 collide. The finite engine sees the baseline and the two independently computed threshold bits. Its first collision is rows 0 and 24. The local recovery tool checks the traced bit. These finite tests complement the unbounded path proof.

[Checked native receipt](checked.json) · [Local result](recovery.json) · [19 historical checks](replay/fixtures.log) · [13 follow-up checks](prior.txt) · [Queries](queries.txt) · [Frozen inputs](sources.sha256) · [Manifest](SHA256SUMS). Regenerate the three figures with `python3 -B figure.py` on macOS. The display test checks each closure and restored selection against all gauged rows.

## 1. What the record forced

Separate equivariant naturality removes the helper lookup table. The uniform return equals the operation at the unit. Fixed helper indices force that same operation on the entire regular helper. The signed odd-power sum determines the four-wire gap.

## 2. What it did NOT force

Zero and C76 collide at 8 with the canonical return and with uniform B. All closed records coincide in the plain or fixed-unit-trivial language. We supply the boundary, free seed, matched duality, shared circle average and exact readout. The positive test additionally supplies access to a polynomial in stabilizer actions. The nontrivial unit component in the unary version and the moving helper in the binary version are different permissions.

## 3. Exact minimum repair

Zero added gates and zero extra bits fail. A single separately natural gate and one threshold bit suffice. Under fixed helper indices this requires allowing a detector-only action, with C76 exactly at negative W return. Requiring genuine coupling and both unit laws gives minimum product rank two, achieved by one B with a helper wire trace. C76 is the return below four. With both fixed indices and trivial unit action no finite number suffices.

## 4. Next foundational reduction

Strip access to arbitrary stabilizer polynomials. Require the natural coupling to obey the tensor coherence equation for composing auxiliary systems. Test whether such a coherent family can retain a nonzero sum of odd coefficients in the helper trace. The present family is separately natural. Tensor coherence is an additional constraint.
