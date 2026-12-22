# A one-bit completion of the five-way boundary decoder

**One closed sign suffices, and zero extra bits cannot suffice.** Compare sliding a charge twice with closing its pairing. The measurement uses the same C₄ × C₂ boundary throughout. The decoder takes only an object-ring class and a sign. It never asks for an ambient element, involution count, group order, bulk flux, second boundary or compactification.

This is the five-model problem of the [previous reduction](../README.md), with the same marked gauging and zero bulk and boundary cochains for the three rivals. We retain the object ring, access to invertible simples and electric lines at the boundary, and the ability to compare parallel maps in a one-dimensional fusion space. The minimum counts **additional binary coherence outputs**. Choosing a line by its fusion and transport is allowed. Preparation cost and the number of elementary operations needed to estimate a sign are separate questions.

| Object ring | Positive sign | Negative sign |
|---|---|---|
| 0, commutative with involutive invertibles | D₈ × C₂ | Q₈ × C₂ at zero |
| 1, with an order-four invertible | Q₈ × C₂ at C76, skip the measurement | same singleton |
| 2, noncommutative | Q₈ ∘ C₄ | M₁₆ |

Ring class 1 can also be recognized by the mod-two Frobenius test in the previous study. A skipped measurement is encoded by a dummy zero bit. All four cases requiring a physical comparison have trivial bulk and boundary cochains.

## How to perform the comparison

1. Pick a square-trivial invertible object X with **nonidentity** transport F on the group B of electric lines End(1)ᵡ. Determine F by the isomorphism X ⊗ c ≅ F(c) ⊗ X, or the inverse convention. Here F² is identity on line labels. Both eligible objects work. The other two invertibles have identity transport.
2. Use additive notation on B. In ker(1+F), choose a line c of maximal order outside im(F−1). These operations involve only lines and transport. The admissible orders are four for ring 0 and two for ring 2. All choices give the same result.
3. Pick a nonzero pairing v from c ⊗ F(c) to the vacuum line. A square equivalence X² ≃ 1 induces the return map α from F² to the identity. Compare two maps from F(c) ⊗ F²(c) to the vacuum. The first uses the tensorator of F, then F(v) and the unit constraint. The second uses id ⊗ α_c, then the electric symmetry interchanging the two lines and v. Their ratio is the sign. Equivalently, close one path with the inverse of the other. Reversing the convention inverts a sign and leaves the answer unchanged.

The observable uses the **relative** phase of parallel paths. A component of α by itself depends on a choice of slide.

## Derivation in the boundary model

Here is the derivation of the finite equations used in Lean. In the untwisted graded bimodule description, a full-stabilizer invertible on a coset has one simple point at each degree of the coset. Left and right multiplication move the points freely. In a skeleton a boundary line c on the unit has scalar character χ_c as its relative left/right module constraint. One may put the character entirely on one side by choosing bases along the free action. Equivalently the stabilizer of the identity point is the diagonal A, with one-dimensional representation χ_c. We use the orientation giving χ_c for a positive translation.

Choose a point x of the support for the calculation only. Write A additively. Put ρ(b)=xbx⁻¹ and r=x². A line slide at point a x has scalar u(a). Left translation by d gives u(d+a)=χ_c(d)u(a). Right translation by b is left translation by ρ(b). The transported character is therefore χ_c ∘ ρ. Conversely the function χ_c(a)u(0) solves both equations, so the slide space has exactly one scalar freedom. The same object sits on both sides of the intertwiner, hence its module associativity scalars occur once on each side and cancel. This includes either H² decoration. One does not need an identification of the two decorations.

In the balanced product, (a x,b x) represents the degree a+ρ(b)+r. Comparing the unit slide there to the two slides, normalized at their respective origins, gives

```text
χ_c(a + ρ(b) + r) / (χ_c(a) χ_F(c)(b)) = χ_c(r).
```

Changing the balanced representative leaves this ratio unchanged. A choice of square equivalence contributes its component and inverse at the same degree. Changing that equivalence by a unit line conjugates the electric comparison by that line. Its double braiding with c is identity in the symmetric electric category. Equivalently the scalar of the new intertwiner cancels on the two sides. Tensoring the normalized slides multiplies their characters, hence the normalized tensorator is one. The electric exchange is the ordinary flip. This gives exactly the two paths above. The sign can also be read with the reciprocal convention.

**Rephasing audit.** In additive phases let u,v be the two slide choices, w the vacuum slide, p and p' the two ordered cap bases, and D the common endpoint basis change. In one orientation the two total phases are

```text
tensor route   (u+v−w) + (w+p) + D
square route   (u+v+R) + (p−p') + p' + D
```

R is the normalized return calculated above. The difference is R for arbitrary phases. Each intermediate basis change occurs with its inverse on the adjacent map. In particular a change of the tensorator matrix must also be propagated to the image of the cap. An independent change of a structural map with no corresponding change of basis is a change of theory. Lean proves the cancellation over every additive commutative group, including real turns modulo one. The statement concerns coherent rephasings of this diagram. It imposes no finite-root restriction on basis choices.

Changing x to a x adds a+ρ(a) to r. Each admissible c kills this norm since c+F(c)=0. The selection rule is intrinsic under any relabeling preserving line fusion and transport. Neither a preferred point nor a preferred character is required.

## Exact finite inputs and independent checks

Encode A and B by i+4j for (i,j) in C₄ × C₂. Pair (u,v) with (i,j) by u i+2 v j in quarter turns. In the frozen order the two action types and squared starting points are as follows. They are used to generate the response, never supplied to the decoder.

| Model | F(u,v) | Starting square | Permitted charge codes | Return |
|---|---|---|---|---|
| Q0 | (−u,v) | (2,0) | 1,3,5,7 | −1 |
| Q76 | skipped | skipped | skipped | skipped |
| central product | (u,v+u mod 2) | (2,0) | 2,6 | +1 |
| dihedral product | (−u,v) | (0,0) | 1,3,5,7 | +1 |
| modular | (u,v+u mod 2) | (1,0) | 2,6 | −1 |

For inversion the norm kernel is all eight characters and the maximal order forces odd u. For the shear the kernel has even u and the image of F−1 consists of the two characters with u=0. Thus u=2 is forced. In particular the raw nonidentity square (2,0) in the central product gives a **positive** sign. Its class modulo norms is trivial.

[verify.py](verify.py) computes the ring partition from all four hundred products per model, solves the transport equations from the frozen group realizations, and checks all eight starting points and every pair of translated factors. It also tests all four-valued assignments to five scalar choices. The universal cancellation is proved separately. The functions select, measure and decode use only boundary information. [boundary.json](boundary.json) contains ring code, line permutation and parallel path phases in quarter turns for admissible lines. Null entries are unused. The decoder consumes just one eligible comparison. [verify.txt](verify.txt) reports the outcome.

[Coherence.lean](Coherence.lean) proves the finite character, choice, norm, equivariance, balanced comparison, rephasing and recovery statements. Theorems boundary_evaluation and measured connect the two paths to the sign. Theorems realize and deletion verify existence and failure after dropping the comparison on the same trial space. Theorems necessary, minimum and decode_correct give the lower bound, recovery under arbitrary valid choices, and an explicit decoder. The Lean inputs are the two finite action formulas, starting squares, ring IDs and scalar equivariance model. Their interpretation from graded bimodules is the written derivation above. The proof does not formalize the entire bicategory or rederive the earlier ring census. [Probe.lean](Probe.lean) checks the guarded continuation rule for two interchangeable ways of obtaining a detector after the ring branch is known.

Run `bash replay.sh` here. It verifies the preceding study and parent hashes, checks both Lean files individually against the read-only cache, replays the native request with its saved expected SHA-256, and compares the regenerated data. See [Lean transcript](lean.txt), [checked native receipt](checked.json), [local recovery](recovery.json) and [manifest](SHA256SUMS). The native engine checks the five-row partition and each two-row collision independently. The closed swap-defect and unsigned-memory routes are unused. The measurement supplies a relative phase beyond unsigned fusion counts.

## 1. What the record forced

The common ring together with the closed sign identifies the model among the five supplied inputs. The decoder uses no ambient lookup.

## 2. What it did NOT force

Deleting the sign leaves exactly the Q0–dihedral and central-product–modular collisions. Even the full electric permutation agrees within each pair. The sign alone also collides across ring classes. The choice of gauging, the five inputs, the available electric operations and the ability to compare parallel phases are supplied.

## 3. Exact minimum repair

Any sufficient extra record must separate rows 0 and 3 and rows 2 and 4. These two inequalities are sufficient by constancy on fibres. A constant auxiliary record fails. The sign column in model order is negative, skipped, positive, positive, negative. Thus one additional binary coherence outcome attains the minimum. This does not establish a shortest possible experimental circuit.

## 4. Next foundational reduction

For larger electric groups, characterize when all such norm-kernel return signs jointly distinguish lift classes and when a single charge suffices for multiple unresolved fibres. The present proof covers the specified two actions and five models.
