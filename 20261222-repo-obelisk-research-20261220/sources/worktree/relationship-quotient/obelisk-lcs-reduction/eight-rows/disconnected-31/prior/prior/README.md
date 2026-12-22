# The Five-Site Path Theorem

**For holes 01,02,03,12 in the split exterior regime, every finite-dimensional solution has a Pauli replacement of no greater dimension.** Consequently the two minimum dimensions agree whenever a solution exists. Relabeling covers all 60 placements of this shape. The result concerns existence of another assignment on the same signed system. It makes no claim of unitary equivalence or preservation of measurement statistics.

[Operator proof](Proof.md) · [Block rank proof](Rank.md) · [Interactive atlas](index.html) · [8K poster](preview.svg) · [Lean](Probe.lean) · [Kernel output](Probe.log) · [Checksums](SHA256SUMS)

![Five-site path, contact matrix and endpoint correction](overview.png)

This is a written proof pending external review. It depends on the earlier written [one-neighbor transport](prior/prior/Transport.md), [start rules](prior/prior/Start.md) and [ordinary-hole correction](prior/prior/Holes.md). Their inputs are specified in the proof. The new correction and simultaneous dimension lemma are proved here. The full operator theorem remains outside Lean. The unrestricted eight-equation problem is open outside the established cases.

## Checks and reproduction

The original workspace has the read-only native executables and Lean cache. From the study directory run the following commands. The optional prior replay writes only to the copy under prior.

~~~sh
shasum -a 256 -c SHA256SUMS
bash replay.sh
bash replay.sh --prior
~~~

| Scope | Evidence |
|---|---|
| Frozen inputs | [Prior replay](prior.log) passed the four-edge star study and its predecessor chain. Both the copied and original star manifests passed 428 entries. [Canon queries](queries) found no directly registered solution of this case. |
| Incidence and finite start | [Verification](verify.log) checks all 60 placements, 18 mask antichains and all 1,701 reduced lists. The 1,687 direct solutions pass 13,496 row checks. The 14 remaining lists admit a complementary two-color start. These are lists for a sufficient construction, not a count of systems or solutions. |
| Independent finite pass | [Second implementation](independent.py) tests [all lists](choices.json) independently, including all 14 failures of the direct rule, checks the two dimension cases, and acts on every basis vector of the three examples. |
| Noncentral test | [Rational computation](stress.py) checks 16 rows across the two stages of the last-hole correction in dimension 16. |
| Lean 4.36.0 | [37 new declarations](Probe.log) cover algebraic identities, geometry, finite recovery, the missing-qubit exclusion and 24 concrete signed rows. Only propext, Classical.choice and Quot.sound are permitted. The row encoding is explicit. A separate lemma uses Obelisk.BinarySign.compiled_action. The bridge from arbitrary operators to the finite tests is mathematical. |
| Native | [Checked core request](native/retention.checked) and [results](native.log) give comparison ranks 6,4,8,10 and one-bit repair. The first two are the core and active-total forms. The last two are forms of the displayed realizations including the auxiliary coordinates. The rank ten is a witness rank only. Local recovery, finite_model and charges were run after list and schema. |
| Graphics | [Simulated DOM checks](atlas.log) exercise three contact views at each of 60 placements, rotations and 448 basis paths. Graph locations are for layout. The two-dimensional coefficient plot and ket indices are literal. The example rows remain in the representative labeling. |

The word encoding is (p,m) for i raised to p times the product with successive bit pairs of m giving X and Z exponents in that order. Masks a,b,c have weights 1,2,4. [Data](data.json) uses sites in lexicographic order on pairs of vertices 0 through 4. Each tag is a pair of label and mask. Extra-row factors W,V are on ac and bc. Each row a,b also has one private factor equal to its other factors' product. All examples have core signs ++++− and extra signs +++.

## 1. What the record forced

The full record gives supports and signs. Admissible inputs are the common-space Hermitian involution solutions of [Proof §1](Proof.md), with pairwise row commutations and signed row products. The five odd-dependent rows and private a,b with split exterior ac,bc are hypotheses. Choices include merging duplicate columns, restricting to invariant sectors and changing assignments. All cleared tags may be identity.

The active graph is 14–23–04–13–24 plus 34. The previous star argument cannot choose a site independently for both of its incident crossings. Instead the interior witnesses settle 01,12,02. At the remaining hole 03 the two endpoint ratios have a common square, allowing one joint correction. Each path site then has at most one independent tag beyond the signed background. The isolated tag and the exterior factor may have to be treated jointly. The [Block Saturation Theorem](Rank.md) accounts for all choices on one simultaneous type space and yields a completed binary form K with rank at most twice the base-two logarithm of the input dimension.

## 2. What it did NOT force

**The Site 24 Collision Theorem.** Keep just two systems, erasing whether the sole tag at 24 is a or b. There are no heavy tags. The complete fixed data, apart from the indicated choice, are these masks.

| Site | 01 | 02 | 03 | 04 | 12 | 13 | 14 | 23 | 24 | 34 |
|---|---|---|---|---|---|---|---|---|---|---|
| Tags | empty, c | empty | empty | a | empty | c | a | a, c | a or b | a |

All other data are as in the examples above. The encoded record [23,0,7,8,9] identifies the common hole bitmask and four site indices 01,23,24,34, with the remaining table fixed. The target is minimum dimension. In the a case use the empty total at 01 and c total at 23. Put W=I and V=C*. All tests hold on the three-qubit pentagram. The core lower bound makes the minimum 8.

In the b case W fixes P₂₄ since star 4 expresses it by 04,14,34, all in a. V fixes P₂₄ directly. Thus C* fixes P₂₄. Its factor P₁₃ anticommutes with P₂₄ and the c factor at 23 commutes with it. Therefore G₀₁ must anticommute with P₂₄. Similarly C₂₃ must anticommute with P₀₄ because its complementary a tag commutes with P₀₄. Both c factors have negative flips. They have the form P₀₁ times an auxiliary involution and P₂₃ times another. Their commutation forces the two auxiliary involutions to anticommute, proving dimension at least 16.

Use G₀₁=P₀₁ Z₄ and C₂₃=P₂₃ X₄ with complements Z₄ and X₄. Again W=I and V=C*. This attains 16. The kernel check oneQubitMissing independently excludes the smaller dimension on the reduced core labels. This separates two systems. Each has equal unitary and Pauli minimum.

**The Heavy Swap Example.** The third [assignment](data.json) uses two heavies omitting 3 and 4, both Z₄. Use G₀₁=Z₅. At 34 put Z₄X₅ on a and P₃₄X₅ on b. Other holes use their empty totals and the path alternates b,a,b,a,b. Use W=X₄Z₅ and V=X₄. Both anticommute with the actual isolated total P₃₄Z₄ and both swap heavy sectors. This realizes the two-letter branch in dimension 32, with no minimality claim.

## 3. Exact minimum repair

For the two-system diagnostic the sole permitted observation reads which private row includes site 24. There are no future operations. By Obelisk.recovery_iff_constant_on_fibres the common record cannot decode the two different targets. Every sufficient refinement has at least two symbols. Read zero for a and one for b. Return 8 times two raised to this bit. The repaired target is constant on fibres, so the converse of the same theorem proves sufficiency. The exact record repair is one bit. In the b system one additional physical qubit above the core is necessary and sufficient by the anticommuting auxiliary pair. These are distinct cost models.

## 4. Next foundational reduction

The 60 placements are disjoint from the 392 earlier sufficient patterns, giving 452 of 1,024 empty-mask patterns under the combined written results. This counts support geometries only. The next representative by bitmask is 01,03,04,12. There the new issue is to certify compatible corrections when one active vertex has three active neighbors and two holes lack individual interior witnesses. The rank lemma applies whenever the independent conjugation condition is established. Its assumptions must be verified anew for that configuration.
