# C76 gauging separation in Lean 4.36.0

**All seven maximal proper subgroups detect C76 in the tested gauging data.** The mechanism depends on the subgroup. All 18 proper restrictions of the bulk class are trivial. That alone does not determine the gauged data.

| Subgroups | Count | Change from 0 to C76 |
|---|---:|---|
| Central, including the trivial subgroup | 5 | Ambient factors vanish on central pairs. The diagonal tables agree in the exact replay. |
| Cyclic of order four | 6 | The change in each loop class is zero. H² of the cyclic stabilizer is trivial. The diagonal tables agree in the replay. |
| Graphs of Q₈ → C₂ | 4 | Nonidentity loop goes from exact to class 4 in C₈. Full stabilizer is lost. On each of the three indicated cyclic stabilizers the rank-one transport law goes from D₈ to Q₈. |
| C₄ × C₂ | 3 | Loop classes agree. A lift square goes from exact to the nonzero order-two class Z in H². This distinguishes the two extensions of C₂ by C₂. |

Every involution is central, so D₈ cannot occur as a subgroup. Its appearance is in a **composition table**. Abelian subgroups have order up to **eight**. A claim that all seven maximal subgroups have nontrivial H³ loop obstruction would contradict the explicit abelian primitives.

## Kernel results

[C76GaugingSeparation.lean](C76GaugingSeparation.lean) uses the registered product `QuaternionFourClass.G` (locally abbreviated `G16`), its `gmul` and `half4 om`. The entry point is `C76Gauging.C76GaugingSeparation`. The auxiliary results below are separate checked declarations. [lean.txt](lean.txt) gives the axiom audit. The file imports only the required guarded modules. [Probe.lean](Probe.lean) imports the aggregate Obelisk and checks the continuation rule on a menu of four available graph probes.

* `census`, `complete`, `shape`, `smaller` and `no_dihedral` prove the partition. A subgroup is a Boolean predicate containing 0 and closed under multiplication. In this finite group that suffices. Completeness lifts it to the even copy in the registered swap extension, uses the guarded 54-subgroup theorem and projects the masks back. The proof uses no swap-odd probes.
* `blind_dichotomy` applies `ComparisonTheorem.only_blind` to arbitrary abelian-blind rational cocycles, giving zero or C76 modulo a global coboundary. `proper_blind` adds explicit graph origins to the guarded abelian restriction theorem. Bulk nontriviality is the registered integral-cycle obstruction.
* `two_exact` is an exact rational identity before reduction mod 1. Write x,y for the two quaternion bits and a for the extra bit. With front-positive insertion, the double slant at g,h is the coboundary of u(p) = (y(g)a(h) − y(h)a(g))x(p)/4. In particular this works on the common centralizer of **every commuting pair**. Raw values can differ, as `two_can_be_nonzero` proves on (2,8,1,1). Blindness is for classes and the specified gauge-invariant observations.
* `operational` uses the actual domain of `OperationalAnomalyDetection`. For every homomorphism (C₂)ⁿ → G16 the image squares to 1 and x vanishes there. The one-slant pullback is pointwise zero. The proof identifies its exponential with the guarded trivial normalized cocycle and obtains flux complete index 1. This does not apply the elementary-abelian theorem to a non-elementary group.
* `quaternion` quantifies over **every** rational ψ. The two appearances of the common boundary phase cancel on the central t loop. The value on the registered resolution generator is 4/8 modulo integer turns. The proof checks normalization, closure and failure of any rational primitive modulo integers. `transport` uses the guarded `CosetTransport.end_iff` and table incompatibility for all four graphs and all three cyclic axes. `triangle` checks the joint overlap theorem, with 32 of 512 triples compatible versus zero, while two overlaps alone admit 32 on each side.
* `abelian_square` uses `CosetSquare.extension` and `square_trivial` with their signed six-factor correction and return prism. `ambient_link` checks the scaling of the input. All integer carry and lift parameters are allowed, including the 4 × 2 × 2 representative choices and both lifts. The second conjunct of Valid supplies dB = α mod 16, so the loop is exact. The third gives the returned square modulo a coboundary. `inv_square_class` proves that Z is closed, killed by two and nontrivial.
* `all_abelian_loops` checks a separate explicit primitive for the **difference** in loop cochains at all 16 representatives on each axis after adding that axis's boundary origin. Any common boundary summand cancels. Restrict the primitive to the eleven smaller rows using the proved inclusions. `central_factors` checks all six ambient positions with two central arguments. `cyclic_four` proves directly for arbitrary rational cocycles that H²(C₄; ℚ/ℤ) vanishes by telescoping from the generator.
* `collision` and `least_repair` fix the admissible inputs to the two marked bulks, the record to exactness of each double slant, and the target to the bulk bit. The record collides. Every successful decoder must distinguish two readings. One binary graph loop exactness test attains that minimum on achieved values. The lift-square test also suffices by the guarded `CosetSquare.recovery`. The menu permits adding further graph tests, without changing the input. No access to individual phase entries is assumed for this recovery result.

## Scope

Lin–Wang–Zheng Theorem 3.1 is an object multiplication formula. The Lean conclusions concern the explicit loop, stabilizer, signed square and transport data in the guarded conventions. Their interpretation by that paper, including the passage from lift squares to Inv ≅ C₂² versus C₄, is a mathematical deduction. The file does not construct an abstract fusion 2-category or prove a categorical equivalence classification. The iff in `separation` characterizes the rows carrying these two named witnesses. It does not exclude every other invariant on the remaining rows.

The full table census, the simple-object counts 12 → 11 and 20 → 20, the enumeration of 119 boundary classes per twist, and the 4,224 mixed comparisons remain exact Python results. The Lean carry statement proves the square for every supplied coordinate. Exhaustiveness of the carry representatives is checked separately in Python, not by a new Lean Smith-normal-form proof.

## Cross-check and receipts

Run `bash replay.sh` here on the supplied machine. It reads the shared cache using `lean -j1 -DwarningAsError=true` one file at a time. There are no Lake commands. [SHA256SUMS](SHA256SUMS) covers the study files. [parent.sha256](parent.sha256) freezes the three original files from before the work. [sources.sha256](sources.sha256) covers the key external source and launcher inputs. The exact Python test is [crosscheck.py](crosscheck.py), with [output](crosscheck.txt). It uses the standard library, the unchanged parent verifier and integer certificate data read from the guarded sources. The check of all masks containing the identity is independent of the Lean subgroup projection.

| Local Lean declarations | Python check |
|---|---|
| G16, C76, Abelian, Sub, size, masks, row, graph, axis, up, down | Same names, full element table, direct subset census and comparison to the parent |
| slant, two, primitive, bulk, readClass | Same names, exact fractions on all 65,536 tuples per twist and the full exponent-two image |
| LoopWitness | Same name, guarded graph masks, resolution Dtab recursion, all eight generator shifts, normalized bar solve and overlap counts |
| SquareWitness | Same name, sixteenths, all carries and both lift tables, comparison to parent H² keys |
| rightArg, axisDelta, axisPrimitive | Same names, conjugation and all 24,576 checks of the differential |

The Python mirrors of propositions test finite representatives or explicit witnesses. Universal quantification over rational cochains, homomorphisms of arbitrary rank and decoders belongs to the Lean proofs. The Python transport check finds actual isomorphisms to the guarded normal forms, independently of the parent's local label order. The full parent replay in [replay.txt](replay.txt) is byte-identical to the frozen receipt. The native group-curvature run in [group.json](group.json) and [native.json](native.json) was repeated with the digest in [expected.json](expected.json) and gives [checked.json](checked.json). It verifies the supplied multiplication-table input through the frozen launcher only. Curvature is not used as evidence of gauging separation.

[queries.txt](queries.txt) records the canon and closed searches. The two gauging hits concern a Klein mirror with a non-invariant twist and a half-gauging duality of a 0-form datum in four dimensions. Neither construction is assumed here. The registered C76 smoke case and full receipt were replayed before the new calculation. All writes for this study were confined to this directory.
