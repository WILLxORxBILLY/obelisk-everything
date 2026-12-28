# Obelisk · Proof register for the whole session

[Search the original questions and answers](index.html) · [92 entries](Map.md) · [56 executable models](models/) · [All 32 words](Words.md) · [Audit](verify.log)

The archived session contains several different kinds of statements. A finite relation can be checked directly. A proof about every word, every channel or a smooth field needs a quantified argument. A claim about what necessarily happens needs a law selecting actual histories. We retain these distinctions throughout.

**The executable result is 267 passing native judgments in 56 new programs.** These include counterexamples. There is no claim of having proved every statement in the archive inside the finite language. For example, a decision on supplied Boolean rows cannot establish that those rows exhaust arbitrary quantum channels. In several programs the domain itself is a mathematical construction. The generators are part of the evidence and remain outside the .obl kernel.

## The Concentration Theorem

**With one unit already installed on every edge of a cubic graph without a three-edge-coloring, any three odd-join layers that need only two more units must put both on the same edge.** This statement concerns the layer-by-layer routing model. It does not constrain the location of upgrades in every possible quantum circuit.

An odd join uses an odd number of incident edges at every vertex. Charge one extra unit for a second use of an edge and two for a third. If two joins were disjoint, each would have degree one at every vertex. Degree three for either leaves no room for the other. Their complement would then be a third perfect matching. The three colors are a contradiction. Thus all three pairs of layers overlap.

A double edge witnesses one pair. Two double edges cannot witness three pairs. [TwoOverlaps.obl](models/TwoOverlaps.obl) checks all nine possibilities. A triple edge witnesses all three and exhausts the budget. At either endpoint of that edge the two other incident edges must go together into one layer or neither can be used, by odd parity.

For Petersen, the [generator](generate.py) tests all 512 odd shores. Every one passes the three-unit cut test. The six perfect matchings alone require at least three upgrades in any triple. Allowing general odd joins changes that minimum. This distinction matters when quoting the value 17.

| Quantity | Exact value |
|---|---:|
| Odd joins among the 32,768 edge subsets | 64 |
| Unordered triples with repetition | 45,760 |
| Triples needing fewer than two extra units | 0 |
| Triples needing exactly two | 45 |
| With sizes 5, 5, 7 | 15 |
| With sizes 5, 6, 6 | 30 |
| Optima per upgraded edge | 3 |

The [enumeration](petersen.py) uses integer masks. It counts an edge once when at least two masks include it and once more when all three include it. The [45 witnesses](wins.json) cover all 15 upgrade locations. Each location admits one first shape and two second shapes. The [native concentration test](models/Concentration.obl) therefore refutes recovery of the individual routing from even the upgraded edge and shape together. A local three-valued slot suffices and is minimal since there are three alternatives in each fibre. The [Core run](CoreOutput.json) counts one extra allowed probe for this repair. That probe has three values. It costs two fixed-width bits.

The [separate rank calculation](spoke.log) was replayed from [the original checker](../../obelisk-v7/research/causal-boundary-rigidity/verify_spoke.py). All 120 residual maps have rank six. The arbitrary-channel lower bound uses [the support proof](../../obelisk-v7/research/causal-boundary-rigidity/rigidity.md). The extensive family also uses [the capacity argument](../../obelisk-v7/research/causal-boundary-rigidity/capacity.md). Enumeration of routings by itself cannot prove these stronger results.

## The common test

For a record R on a supplied domain X and target q, ask whether R(x)=R(y) implies q(x)=q(y). This is the content of Obelisk.recovery_iff_constant_on_fibres. A failing pair remains a collision under every postprocessing of R. A valid repair S separates every such pair inside each R fibre. Consequently the smallest unrestricted alphabet has size max over r of the number of distinct q values above r. Numbering the targets within each fibre proves sufficiency. If S must be selected from a menu, the minimum number of probes is a different problem.

[Boundary.obl](models/Boundary.obl) implements the elementary case. The hidden bit is x XOR y and the future answer is z AND (x XOR y). With z=0 the answer is forced false. With z=1 both answers are possible. Reading x and z alone leaves a collision. Retaining the hidden bit suffices. At z=1 one bit is necessary. The product cost is also exactly one. In a zero-product program the answer is affine in x,y,z. Restrict y to zero. The answer x AND z has odd weight on its four rows, impossible for an affine function. This proves the lower bound independently of the synthesis search.

[CoreInput.json](CoreInput.json) and [CoreOutput.json](CoreOutput.json) verify the following menu costs in order.

| Input record | Target | Additional probe menu | Minimum probes |
|---|---|---|---:|
| Constant | XOR | x, y | 2 |
| x | XOR | y | 1 |
| Triple edge | Routing | Shape, slot | 1 |
| Signed position | Thirteen-state receiver | Occupancy | 1 |
| Common two-port prefix | Device | Exit bit | 1 |
| Complement class | Five-bit string | Low bit | 1 |
| First side | Joint reference | Second side | 1 |
| Constant visible return | Hidden position | First bit, second bit | 2 |

A cost is relative to a specified experiment. Shannon entropy of the two-input merger with probabilities p and 1−p equals the binary entropy H₂(p), and equals one only at equal weights. Reversible replay of many possible words imposes a third accounting convention.

## Comparison, exchange and complexity

[Exchange](models/Exchange.obl) distinguishes unary exchange from binary XOR. [Ternary](models/Ternary.obl) checks all sixteen assignments to the three literals and the shared reference. A four-place not-all-equal test is equivalent to one of the two ways of filling a pair of ternary tests with opposite internal bits. With the reference interpreted as false, the four-place test enforces the clause. Relabeling both truth values preserves the test. The fixed gadget grows linearly with the number of clauses. This is a reduction. No determination of P versus NP follows. The [earlier negative encode compiler caveat](../concordance-3e80/Report.md) still applies to historical evidence.

[Geometry](models/Geometry.obl) starts with the table built by following alternating components of every pair of six-occurrence matchings. Its 225 comparisons agree with four-bit addition for distinct labels, returning the original label for a repeated matching. [SixCells](models/SixCells.obl) checks the 32 affine sign choices on zero, four basis vectors and their sum after the known quadratic term is removed. Total parity is even. The target 000001 has odd parity. Each five-condition fibre is nonempty and forces the omitted answer wrong. This proves the sharp witness at 6/16. The general density upper bound requires the earlier theorem linked at entry 15.

## Quantum information

On a stabilizer code, a Pauli anticommuting with a stabilizer has zero compression, since conjugation by that stabilizer both preserves and negates the compression. The commuting Paulis compress to an orthogonal logical basis modulo the stabilizer. Thus access to a retained Pauli space L determines exactly the logical labels in ((L ∩ S-perp)+S)/S. A linear section supplies representatives and preserves their commutation pairing. This argument presumes a Pauli-subalgebra interface. It cannot establish optimality over arbitrary channels.

[Weyl](models/Weyl.obl) checks the five-qubit example in the session using exponent and sign columns. In [generate.py](generate.py) an operator is encoded as (−1)^s ω^k X^a Z^b with ZX=ωXZ. The eight distinct labels give orthogonal vectorized qutrit matrices. Within each copied-bit block the two off-diagonal products have equal Weyl exponent and phase but opposite signs. The diagonal terms are identities. The compiled checks establish these finite equalities on the supplied products. For the isometry in answer 21, tracing over the copied bit and Bell partner then gives a constant complementary channel. The through-four exclusion and the arbitrary hybrid-carrier inequality are separate mathematical arguments. A colliding example of a smaller encoding never rules out every smaller encoding.

[ParityReference](models/ParityReference.obl) is a classical sign control. It cannot establish physical availability of parity-odd operators or imply ordinary tensor factorization of a graded algebra. [Invisible](models/Invisible.obl) computes the two toggles and swap after the specified mod-four crossings. Interference requires coherent access. [Complement](models/Complement.obl) shows exactly why the recorder interpretation from answer 76 was restricted at answer 77. A toggle descends through the complement identification, while the low-bit query fails.

## Time, reference and measurement

The 45-cycle calculation gives successive set sizes 4,9,21,41,45. At 41 the holes are ±6 and ±17. [FourHoles](models/FourHoles.obl) distinguishes four symmetric continuations with 1,1,3,540 possible pasts. Requiring both growth and retention picks one. Retention alone admits stasis. [Clock45](models/Clock45.obl) checks the common leaf coefficient at depths 1,13,25. Equality of the resulting functions does not imply identical construction histories.

[contacts.py](contacts.py) enumerates all 20,160 ordered bases of the four-dimensional binary space. Join two inputs whenever either local history agrees. A common target is constant on each connected component by transitivity. Conversely every component label is determined from either local history. The computed component counts are 1,1,1,15,210 after zero through four alternating moves. [Observation](models/Observation.obl) contains a concrete obstruction before move three and local decoder checks on selected rows. The component enumeration supplies the full-domain result.

[Seven](models/Seven.obl) checks the live register maps (0,c,b) and (c,0,a). Starting at 111, breadth-first closure reaches every triple except 110. The probes ε, 0, 1, 01 and 10 jointly recover the three coordinates, forcing at least seven distinguishable live states under the specified suffix contract. This is distinct from coherent closed storage of entire port histories.

[Visibility](models/Visibility.obl) tests ranks 1 through 56 in the single cycle (01)^d (23)^d (45)^d. Starting at the first zero, slot 2d has site 2 and slot 2d+1 has site 3, the fourth site. [Horizon](models/Horizon.obl) also implements the earlier two-cycle example. The all-dimension proof uses [SharpVisibility.lean](../SignArrow-3e80/Reveal/obelisk-clock-reduction/sharp/lower-bound-lean/synthesis/SharpVisibility.lean) and its [archived kernel log](../SignArrow-3e80/Reveal/obelisk-clock-reduction/sharp/lower-bound-lean/synthesis/SharpVisibility.log). This resolves the provisional status in answers 49–50. It was inspected, not recompiled in this pass. A finite observation horizon does not imply a positive uniform probability bound. In the supplied leakage family, 1−c⁴ tends to zero as c tends to one.

## Signed encounters and formation

[Sieve](models/Sieve.obl) uses [the earlier receiver equations](../SignArrow-3e80/Reveal/obelisk-clock-reduction/sharp/lower-bound-lean/synthesis/internal/first-event/mutual/emergence/relation/retention/autonomy/reference/simultaneous/return-crosscheck/encounter-origin/native-thirteen/Receiver.lean). The generator closes the reachable states of each of 4,096 rules before testing the word equations. Exactly 204 satisfy AA=BB, 194 also satisfy AA=ABAB, and two additionally distinguish ABAB from BABA at home. Their six base-four entries are (1,2,3,3,3,3) and (2,3,0,0,2,0). [Thirteen](models/Thirteen.obl) names the thirteen reached states by words and checks their columns. A supplied occupancy response matters. The four-contact motif also requires the selector law.

[Root](../native-formation-3e80/Root.obl) selects zero as the unique generator of all four profiles. The exchange of b and c fixes zero. A deterministic selector respecting this exchange must choose a, the unique fixed legal actor, and stays there. Either active choice merges zero with a. A witness of 85 distinguishable histories consists of ε, the first 56 positive B powers and the first 28 odd C powers. [The compiled lower and upper proofs](../native-formation-3e80/Proof.md) give an exact dimension under the fixed reversible replay contract. None of these equations obliges an active choice.

## Light, curvature and response

The ordered six-direction [walk table](../formation-3e80/two_continuations.obl) counts six returns, six straight paths and 24 turns. It describes a chosen walk. The symmetric 6 × 6 bivector array acts on a different space. [more.py](more.py) uses exact fractions to construct frames, check Lorentz orthogonality and eliminate the angular observation matrices modulo the Bianchi constraint. The successive ranks are 5,10,14,17,19 and 20 after adding volume. [Null](models/Null.obl) supplies nine rational null directions. Their evaluations on symmetric two-tensors have rank nine. The metric spans the missing line because g(k,k)=0. [Compass](models/Compass.obl) tests the finite rank record.

The metric, permitted laboratory frames and the focusing law are supplied. The nine-ray proof needs a relation to a conserved matter tensor. The activity-weighted count 9K+6K³ in [Backreaction](models/Backreaction.obl) presumes a kernel K and a rule for weighting cross-pairs. No field equation, passage of physical time or universal attraction was proved from a pairing alone. The [square cutoff samples](models/Scale.obl) check the supplied scalar inequality only. The polygon theorem needs the angular proof mentioned by the user.

## Evidence and reproduction

The [reader](index.html) indexes 108 user-role records, including environment and attachment records, and 92 final answers before the current request. It leaves archived text unchanged apart from display escaping and joins text blocks with newlines. Attached binary contents and intermediate tool events are outside this transcript. Original links were resolved where possible. A link means provenance, not fresh verification.

[verify.log](verify.log) separates 51 compiler certificates, three default-limit failures rechecked with higher limits, and two custom proofs. For Reciprocity the compressed joint record equals the origin index, so the same conclusion follows directly by identity. For Sieve five 4,096-bit masks represent the exact table columns and bitwise implications prove the five decisions. [large.py](large.py) performs this translation. In both cases the bridge to the source is code, not a verified compiler. Some generated certificates evaluate supplied literals. Their axiom reports do not verify the generation of those literals. The 270 reports are proof checks, not 270 independent discoveries.

Earlier evidence spans 164 paths and 155 distinct source hashes including selected parallel studies. One distinct program was rejected and 14 evaluated without judgments. [Refusal](models/Refusal.obl) tests refusal-aware reuse instead of applying compile to partial transitions. It does not certify the rejected minimal-class claims. Earlier receipts are kept separate from the 56 new models. See [replay.jsonl](replay.jsonl).

Run bash check.sh for the native suite and hashes. Use bash check.sh --lean for fresh certificate checks. Lean runs use the existing toolchain and local output only. No build is required. The .obl sources are separate because their case domains, argument types and permitted operations differ. Concatenating their declaration blocks would change or invalidate the programs.

The successful auto-generated programs are paired with their JSON receipts in cert. For Geometry, Petersen, Shores and Reciprocity the default generator emitted Lean before failing its automatic check. Their original emissions remain for comparison. Use the checked directory for the successful proofs. The Sieve proof uses bit masks directly. The prior reader is for local use and links to local sources. Its search index includes the original visible transcript.
