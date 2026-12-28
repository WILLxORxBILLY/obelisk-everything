# The rank threshold and the signed obstruction

**Rank six is sharp for uniqueness of the coherent population action. Displacement parity survives below it.** The central radical turn has a genuine action on the extra plane. A minus sign appears in a Pauli commutator. These are different operations.

[Single-file proof](SpReduction.lean) · [Reference theorem](../sp-cocycle-lean/SymplecticPopulation.lean) · [Axiom output](SpReduction.log) · [Kernel replay](replay.log) · [Core receipts](receipts.tsv)

## Verification and reproducibility

The reference file and its compiled object are inputs. The new file imports SymplecticPopulation, Mathlib.GroupTheory.Perm.Sign and Obelisk.Readings.BinarySign. It contains 96 new named theorems with axiom reports, plus checks of three imported results. The audit allows only propext, Classical.choice and Quot.sound. The signed proofs use the actual BinarySign.Word.mul convention. No evaluator outside the kernel supplies a proof.

Run `bash verify.sh` from this directory for Lean 4.36.0, single-file verification, axiom auditing and kernel replay. The main command is

```sh
lean -j1 -DwarningAsError=true -o SpReduction.olean SpReduction.lean
```

Run `bash verify-native.sh` for the finite checks. [Census.py](Census.py) enumerates populations, eliminates binary triangles, closes the two lift actions and calls comparison, operator, finite, charges, recovery, composition and finite_model. [CensusParity.py](CensusParity.py) verifies low-rank parity by orthogonal frames. [signed_check.py](signed_check.py) evaluates signed words and Gaussian-rational operators. [audit_native.py](audit_native.py) replays 32 batches comprising 230 Core steps, including prior controls, with each native expected digest. Local calls have saved request/output pairs and file checksums. They are distinct from Core's native receipts. [Native audit](native-audit.log) · [Files checked before and after](parent-after.log) · [Proof hashes](hashes.sha256).

## What the record forced

The input is a connected spanning population of distinct nonzero points in a nondegenerate binary alternating space, closed under positive thirds. Enumerating all 7 and 32,767 nonempty subsets at ranks two and four gives the following labelled survivors. The triangle rank counts independent positive-triple equations. In particular, the free-word kernel printed by charges must first be reduced by the triangle relations.

| Base rank | Points | Labelled sets | Triangle rank | dim U | dim rad U |
|---:|---:|---:|---:|---:|---:|
| 2 | 3 | 1 | 1 | 2 | 0 |
| 4 | 10 | 6 | 6 | 4 | 0 |
| 4 | 15 | 1 | 10 | 5 | 1 |

The ten-point sets are the edges on five marks. The full set is the edges on six marks. The audit reconstructs the marks as maximal stars. Lean proves the universal property of the edge presentation and the three radical dimensions in Reduction.Low.universal and lowRadicals. The complete enumeration of subsets is finite computation. Without positive closure, keeping only triangles already present, the connected spanning rank-four histogram for h=0,1,2,3,4,5 is 3336, 16356, 9315, 1950, 105, 10. [Raw census](CensusData/closed4.json).

The largest isotropic dimensions at ranks two and four are one and two. Neither rank has the seven-point flat. At rank six all 135 such flats passed on all 256 completed vectors. The unrestricted rank-six-and-up statement is the imported theorem. The exact computations for both orthogonal types at lower ranks checked 553,728 generator products on exhaustive frame sets. Parity remained additive. [Parity evidence](CensusParity.md).

For the full rank-four population, RankFour.exactlyTwo constructs and classifies the two actions. The six-mark description identifies the generators with transpositions. Twisting the even section by Tᵣ on odd permutations gives the ordinary section. The two sections coincide on 360 of 720 group elements and differ on the other 360. RankFour.evenSelection proves that requiring even displacement on just one named generator selects the corrected section. This is an extra requirement.

The edge inclusion still kills its radical precisely when 4 divides N for even N ≥ 6. Reduction.Edge.stripEdge uses the prior Collective bridge and independently drops complement descent and positive additivity. Without descent, a single endpoint coordinate is additive and the matching sum is one. Without additivity, the complement-invariant function (xᵢ+xⱼ)(xᵢ+xₖ) has matching sum one for distinct first-half indices. Thus both requirements matter even at N=8. Elimination at N=6,8,10,12 independently returned survive, vanish, survive, vanish.

## What it did NOT force (exact collision witnesses + supplied choices)

**Rank four.** In the finite chart use the paired bit masks (1,2), (4,8), (16,32), r=16, e=32, [1]=17. The two lifts T₁₇ and T₁₇T₁₆ agree on all 32 elements of r-perpendicular and send e to 49 and 33. They induce the same base action. Future products in the tested four-element subgroup retain the collision. [Ordinary](CensusData/lift0.json) · [Corrected](CensusData/lift1.json) · [Composition](CensusData/compose.json). The Lean sharpness example uses the isomorphic six-mark chart and proves that the two probe values differ by one without fixing their absolute orientation. At rank two the triangle already has nondegenerate U. A separately supplied plane admits two actions in the finite enumeration, but the triangle does not require that enlargement.

**Centrality.** The turn Tᵣ is central relative to the population lifts. It sends e to e+r. A scalar −I fixes every Pauli word by conjugation. Consequently it cannot implement Tᵣ. For involutory Pauli representatives Pₑ and Pᵣ with pairing one, the exact bridge is

    Pₑ Pᵣ Pₑ Pᵣ = −I.

The minus sign measures anticommutation. Centrality of Tᵣ supplies no identification with a scalar, metaplectic group, Pin group or Pauli double cover. In the full signed-word group phases run modulo four. Its scalar center includes ±iI as well.

**Signed choices.** For a Hermitian Pauli P the supplied Clifford representative is C(P) = ((1+i)I + (1−i)P)/2. It implements the binary turn. Its conjugation fixes commuting words and sends an anticommuting word W to iWP. Lean proves the resulting signed-word automorphism and its square. Core independently checks the operator products. C(P)²=P. In the chart Pₐ=XIX, Pᵣ=IIX, Pₑ=IIZ, conjugating Pₑ by C(Pₐ) gives −XIY, while C(Pₐ)C(Pᵣ) gives −XIZ. They have the same readout on all original probes. [Words](signed-evidence/central.json) · [Operators](signed-evidence/clifford.json).

**Seven-turn ambiguity.** Take the seven nonempty X subsets of the first three sites, each multiplied by X on the fourth site r. In this fixed convention the seven ordinary operators multiply to C(Pᵣ)†. Correcting each with C(Pᵣ) gives Pᵣ. Correcting each with its inverse gives I. Both induce the identity on binary labels. Signed.signedSevenLaw proves the conjugation results for every four-site word and phase. Core verifies the exact operator scalars [here](signed-evidence/seven.json). This example is a fixed flat, not a classification of all signed lifts.

There is a second obstruction. For an old word commuting with r and anticommuting with a, the square of the corrected conjugation negates that word. Signed.signChoiceDefect proves this for all four choices of the two axis signs. Core checks it with ZII [here](signed-evidence/order.json). Fixing one seven-turn relation by a sign choice therefore fails to produce a group action of the original involutions.

## Exact minimum repair

All collision and repair claims in the Lean file use Obelisk.recovery_iff_constant_on_fibres directly. On the promised pair of coherent rank-four actions the old record is constant. Any successful refinement must assign two distinct values. The one-bit reading Ω(ρ(τₓ)e,e) suffices, with values 1 and 0 in the finite chart. [Native minimum](CensusData/sharp.json) · [Local recovery](CensusData/recovery.json) · [Finite model](CensusData/model.json).

For a binary or signed turn at a perpendicular to r, the comparison of the output on w against t changes exactly when

    Ω(w,r) Ω(r,t) = 1.

Signed.probeCriterion proves necessity and sufficiency. The same supplied partner e can serve as input and test. If the input remains inside r-perpendicular, even the two signed conjugations coincide on it. If only the tests remain there, their comparison bits cannot see the displacement. The distinction is accessible through a relative commutation sign once the extra coupling is supplied. An unreferenced global phase supplies no such test.

For the two seven-turn conventions the complete binary action collides. The sign of IIIZ after conjugation is negative versus positive. Signed.signedSevenCollision and signedSevenRepair prove the lower bound and the attaining bit. This bit separates those two conventions. It does not repair the failed involution law. [Native repair](signed-evidence/signed-repair.json).

## Next foundational reduction

Allow a general Pauli correction Dₓ before each supplied Clifford turn and quotient out global scalars. First solve the generator-square equations. Then impose commuting pairs, positive-triangle conjugation and the seven-turn relation simultaneously. A surviving assignment must also respect every relation of the base group. If the constraints conflict, extract a smallest inconsistent collection and exhibit the exact central or Pauli-valued residual. This tests whether the defect is intrinsic to the signed extension or specific to the axis-sign family just ruled out.
