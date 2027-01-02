# 32.6 · What the replay proves

**Lineage.** Integration, Check What to Pursue Next, on research/integrative-20261229-d92abba, from [015996e36d](https://github.com/WILLxORxBILLY/obelisk-everything/tree/015996e36dbc0f6c56ee3bd0b8854d1fca930bda/new/integration/report-31). Use the [32-word dictionary](inputs/Dictionary.md), [D1–D7, F1–F22](inputs/spec) and [§4.1](inputs/Algorithm4.1.md). The two JSON source inputs are byte copies of the earlier signed and cancellation calculations. No new foundational rule is required.

~~~text
Ten-case pairing → signed turns → finite line tests
 |                                     |
 |                         minimum memory and tower
 |                                     |
 +→ cancellation on singular planes    +→ exterior-power exclusion
 |             |                       |
 |        five-label limit         Gram feasibility
 |                                     |
 +→ ordered signs → three lists → Bell isometry → corrected tag
                    |
               fourth-list obstruction under Pauli products
~~~

### Operational and computational ledger

* The mathematical input per write is an indexed ray. Its name takes 13 binary positions as a fixed length address. Supply root preparation and the signed rotation paths of [the prior calculation](../report-31/05-rays.md). The ordinary decoder never sees those addresses. A basis for the external paths already has at least $16^T$ mutually orthogonal names on the coordinate subalphabet. The full set of write-only controls has $4320^T$ names. Unbounded optional turns require variable program access. These are additional resources when realizing the control, outside the message dimension. No external random law is inferred from incidence.
* For $T\ge3$ the sender transforms $4T$ input qubits to two sets of $2T+1$ qubits. Two extra local clean qubits suffice for an abstract isometry extension by a unitary. One concrete compilation first maps the first twelve bits into the 4,096 indicated signed Bell vectors on fourteen bits. This fixed isometry can be installed by a basis permutation with signs, completed on unused indices, followed by the common Bell transform. Later four-bit cells control right multiplication on the common factor and map bijectively to their respective two-pair Bell labels. Right multiplication is transpose on the second half. The factors must be applied in the declared order. There is no selector record left over. The fixed classical table of three lists has 48 labels of 14 bits before phases. The receiver applies the inverse path-dependent product. It can compute the selected line and sign reversibly from the supplied path and uncompute its lookup. All decoding rotations come from finite menus on at most a fixed number of coordinates per factor. Such exact controlled gates are supplied operations. This gives linear slot work after compilation plus processing the actual turns, without pricing an arbitrary controlled unitary as a native F18 call.
* Discovery enumerates 16,383 nonzero masks, joins compatible order-five cycles and tests the remaining difference sets in groups of five. The first acceptable triple after symmetry restriction suffices. The direct audit multiplies 4,096 signed permutations of order 128 and counts 16,777,216 ordered differences. Replacing the final list by a duplicate creates 16 fibres of size 16 and 1,920 of size two. Omitting the square correction flips six signs. This is a failed implementation of the claimed unitary list, even if the address labels are unique.
* In §32.5 five independent labels produce five binary coordinates, 15 bits of quadratic coefficients and ten unknown pairing coefficients. The elimination replay checks all $2^{15}$ quadratic tables. The seven-plane example [Odd184.obl](Odd184.obl) uses change twice per coefficient column before any circuit simplification. The rows are the two chosen plane generators. Add a zero row with zero demand to give even length. Every alternating column cancels and the demanded column fails. [The six-dimensional audit](bounds.py) finds at least 13 failed singular lines out of 45 by checking all 32,768 alternating forms on a minus six-space.
* The general flag feasibility test is a decision method. Quantifier elimination in its unreduced variables is not an efficient numerical scheme. A semidefinite relaxation without the stacked isometry constraints would change the question.

### Prior results and transfer

**Algebra and geometry.** The [coordinated state theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f86809486d83a35fc0c2828353fcb285ba6edd9/new/joint-acquisition-frontier/core-concordance-v1/STATE-GEOMETRY-THEOREM.md) supplies the 4,320-ray family and 270 polarizations. This report uses the four-coordinate planes to force operator multiplication from just binary terminal probabilities. For the language and Observer lanes, the first missing assumption in a static quotient is the simultaneous nested write action. Omitting it allows unrelated layerwise rotations.

**Information and physics.** Compare [orthogonal designs](https://doi.org/10.1109/TIT.2003.817426), [orthogonal pairings](https://doi.org/10.1307/mmj/1029002504) and [real-state masking](https://arxiv.org/abs/2010.07843). Here an isometric embedding of the *full history basis* and one fixed sender marginal are mandatory, while the sent system may depend on the history. Standard topological inputs in §32.2 are complex K-theory of projective space, the Thom exact sequence and exterior-power operations (Atiyah, *K-Theory*, 1967). The projective bundle calculation is given explicitly. This is a scoped comparison, not a global priority claim.

**Blueprint and compiler.** The three-list search is a concrete replacement for the [two-list construction](../report-31/clifford.py). The sign data and the new shift/sign masks are in [triple.json](data/triple.json). Use the same coordinates when testing the actual decoder. Passing a grade-only collision check does not verify the sign correction or prove that the declared input was attached. The high-value next test is a non-Clifford isometry in dimension at most 32 for two writes satisfying the **whole** flag problem. A construction which leaves five approximate Pauli labels on the sender side is already excluded. For four writes the next candidate needs to evade the common-coordinate Pauli product factorization.

### Verification boundary

Run from the extracted bundle root

~~~sh
sha256sum --check --quiet SHA256SUMS
bash new/integration/report-32/replay-engine.sh --render
~~~

The engine script also works in the repository with historical commit d92abba4 reachable. The locked historical Rust interpreter is compiled in release mode against the documented repository core stand-in. The replay uses Rust 1.90, Python 3.12 with NumPy, Lean 4.36 and Node. Rendering uses Playwright, Chromium and Pillow. Omit the final render option to skip browser checks. Optional typesetting uses Pandoc, Chromium and [paper.py](paper.py) with an output PDF and revision. Engine, source and generated-result hashes are checked or compared bytewise. The regenerated images are checked for layout and interactions, not renderer-independent pixel hashes.

* [Native](synthesis.py) and [negative controls](checks.py) run four signed panels, one 4,096-row crossing and eight odd witnesses. The 499 judgments are all reversed. Bulk reversals must fail at every expected position. There are 31 isolated reversals as well.
* [Lean](Core.lean) checks the historical token count, a Force twin, polarization of the shear, the conditional XOR join, the width identity, parity and bound arithmetic. The [formal script](formal.sh) compiles the unchanged historical ForceDictionary with the minimal original Covers import and runs ten separate false statements. Standard dependencies are listed in the replay. No extra axiom or admission is used.
* [Orbit](orbit.py), [exterior coefficients](bounds.py), [odd-plane search](five.py), [operator products](audit.py) and [Walsh controls](checks.py) are finite exact computations. The 33 four-list controls test the proof adversarially. They do not establish the universal lower bound.
* The normal form, K-theory argument, scaling law, Pauli exclusions and stability bound are written mathematical proofs. Recovery is a mathematical control experiment, with no physical authentication claim.
