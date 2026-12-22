# Obelisk and P versus NP · reconstruction and proof audit

**The original orthogonality idea has a formal equivalence. The panel-cost argument gives a different, sufficient condition. The HC₄ work establishes a finite interval.** No checked result here supplies the sequence or the growing family needed to separate the classes.

## 1 · What the original question became

The [December 12 user turn and replies](exchanges.md) start with “p is orthogonal to np”. The [force work](../../force-complexity-01a288cc/README.md) distinguishes a feasible space of completions from a claim about what all those completions force. Empty feasibility makes universal consequences vacuous. Checking one completion, establishing existence and establishing that a bit is forced are different tasks.

The [asymptotic notes](../../minimum-recovery/asymptotic/README.md) explain why a fixed pair cannot do the job. Given distinct strings x and y, a program testing equality with x separates them. The order of quantifiers changes everything.

* Choose **one** NP language L and **one** sequence of pairs (xₙ,yₙ). L disagrees on every pair.
* For each fixed P test T there is a threshold N(T) beyond which T agrees on every pair. The threshold can depend on T.

[StandardComplexity.lean, line 1436](../../fundamental-9d56c052/lean/StandardComplexity.lean#L1436) makes this equivalent to ClassP ≠ ClassNP in its machine model. See the [imported type and axioms](standard.log). Why the converse works matters. Enumerate P tests. If a finite prefix already determined L on every joint answer pattern, a finite lookup table following those tests would decide L in P. Otherwise take a disagreeing pair inside one cell for each prefix. This is an existence argument. It supplies neither an explicit hard language nor an efficient procedure for choosing pairs.

That is the precise connection to bit recovery. A finite set of readings determines the target bit exactly when no cell contains both answers. The sequence formulation lets each fixed test join the readings eventually. Distributional entropy, correlation and the number of remaining inputs alone do not answer that question.

## 2 · A different implication through circuit cost

[Cycle 7](../../pnp-cycle7/StandaloneComplexityBridge.lean#L1256) was rechecked from source. In the file's encoding, P is contained in P/poly and membership in P/poly implies a polynomial upper bound on the scalar cost J₁ of length slices. Its contrapositive needs **one L in NP** such that for **every k and C** some length N has

    J₁(sliceAt L N) > C (N+1)^k.

That would put L outside P/poly and hence outside P. This sufficient condition asks for a nonuniform lower bound. The sequence equivalence only quantifies over uniform P tests. They cannot silently be substituted for one another. A new record at one length, a linear or superlinear bound, a vector output, and a restriction on how gates mix inputs all leave different obligations.

## 3 · What survived on actual circuits

HC₄ here is the parity of the six directed Hamiltonian cycle monomials on twelve directed edges. The model counts binary AND gates, with affine operations and reuse free. The parity output differs from the decision question of whether any cycle exists.

| Claim | Evidence |
|---|---|
| **9 ≤ J₁(HC₄) ≤ 14** | [Nine.Target.noEight](/Users/will/Developer/obelisk-v7/ObeliskV6/Analysis/Complexity/HC4Nine.lean#L1403) rules out eight. [Hermes construction](/Users/will/Developer/obelisk-frontier/lanes/hcfour/HC4Fourteen.lean) uses six preliminary products and two four-product computations. Both sources passed Lean here. |
| **J₂(HC₄) ≥ 8** | [noSevenTwo](/Users/will/Developer/obelisk-v7/ObeliskV6/Analysis/Complexity/HC4Nine.lean#L1491) even allows an arbitrary final Boolean function of two affine readings. [Types and axioms](check.log). |
| Exactly versus at most | Unused gates pad smaller circuits. Claude flagged the quantifier in the [session index](turns.tsv). ArkenOS wrote the [bounded versions at lines 81 and 98](/Users/will/ArkenOS/obelisk-v7-ship/palomar/hc4-nine/Solution.lean#L81). I inspected that source separately. The Lean run used the original fixed-size statements. |

The next scalar lower bound would require excluding every nine-gate realization. The [kernel split](../../multi-cut-complexity/hc4-kernel-and-scaling/REPORT.md#L60) treats d = dim ker M. The written parity argument excludes d ≥ 3. The injective d = 0 branch is the subject of Cycles 14–18. Even granting that entire branch, d = 1 and 2 still need separate coverage in the chain inspected here. [HC₅](../../multi-cut-complexity/hc4-mod16-and-hc5/REPORT.md) has separate directional histogram obligations. I did not certify its reported 16/15 bounds.

## 4 · Why the latest closure is narrower than its title

[Cycle 15](../../pnp-cycle15/REPORT.md#L29) corrected earlier even entries. I regenerated all nonincreasing positive odd lists of length 2^a and sum at most 9 for a = 0,1,2. These rules alone give **15**, including (2,[5,1,1,1]). The published list has 14. An additional admissibility condition could account for the difference. It has no effect after imposing length ≤ 3. [Enumeration](profiles.py) · [output](profiles.txt).

| Operation | Remaining |
|---|---|
| Length ≤ 3, sum ≤ 8, and 12−a ≤ 18−sum−length | (0,[5]), (0,[3]), (0,[1]), (1,[3,1]), (1,[1,1]) |
| [Cycle 16](../../pnp-cycle16/REPORT.md) replaces 18 by 17 | All except (0,[5]) |
| [Cycle 17](../../pnp-cycle17/REPORT.md) filter explicitly rejects both a = 1 entries | (0,[3]), (0,[1]) |
| [Cycle 18](../../pnp-cycle18/HC4D0Cycle18.lean) filter explicitly rejects both remaining entries | Empty |

The last theorem computes the table. [FilterOnly.lean](../FilterOnly.lean) checks independently of the preceding mathematical lemmas. The [Gemini export](/Users/will/Downloads/‎Google%20Gemini-2.md#L2141) also contains the exclusions. [Statement comparison](handoff.txt) matched 13 of 15 normalized headers including the final one. Two equivalence symbols were lost in the rendered text. This comparison does not establish identical proofs. The [earlier repair and validation notes](../README.md) distinguish the local copy from the reported run.

The missing implication is concrete. Starting from an arbitrary nine-gate DAG computing this target with injective M, associate an admissible profile, derive the numeric bounds, then derive each of the last four impossibilities from properties of that same DAG. A theorem whose conclusion only mentions a constant list cannot by itself supply those implications. The four entries are arithmetic survivors before explicit exclusions. No circuit realizing any of them was found by this audit.

## 5 · A separate failure in the degree argument

[Cycle 14, line 10](../../pnp-cycle14/REPORT.md#L10) uses Boolean-affine factors to infer integer degree at most three. [The Lean lemma](../../pnp-cycle14/HC4UniversalClosure.lean#L146) assumes the needed vanishing fourth integer difference. Here is a direct test of that inference.

Take five constant-one indicators with zero weights and four identical indicators z = x₁x₂ with weights x₃, x₄, x₃ XOR x₄, 0. All supports have codimension at most two. The count m = 5+4z is odd everywhere. Over the integers,

    Y = (m−1)/2 + z(x₃+x₄+(x₃ XOR x₄))
      = 2 + 2z + 2z(x₃+x₄−x₃x₄).

Its low bit vanishes everywhere. Its fourth difference along the coordinate axes at zero is −2. The fourth difference of the next bit is odd. [Lean witness](Indicator.lean) · [axioms](indicator.log). The integer lift of XOR contributes the product term.

This refutes the stated general inference from the indicator conditions. A target-specific constraint might exclude the example. The conditional Lean lemma stands. The [terminal-gate argument](../../pnp-cycle14/HC4UniversalClosure.lean#L212) has separate premises. This witness neither constructs an HC₄ circuit nor refutes every other exclusion.

## 6 · Other branches and corrections

These are readings of the cited work, with no fresh verification beyond the checks identified above.

* [Multi-cut](../../multi-cut-complexity/REPORT.md) treats additive cost for fresh disjoint conjunctions. [Disjoint cubics](../../multi-cut-complexity/multi-output-amortization/REPORT.md) reports J₁ = J₂ = 2m and J₃ = 2m−1. Changing what the decoder sees changes the cost. [Frontier referee notes](/Users/will/Developer/obelisk-frontier/lanes/p-vs-np/REFEREE.md) distinguish cut rank and depth restrictions.
* [Cycle 2](../../completeness-pnp-cycle2/) pursued reuse, SQS top-three, orbit 9222, triangle decompositions, quadratic reuse and the standard bridge. [3](../../pnp-cycle3/REPORT.md) studies query mixing depth. [4](../../pnp-cycle4/REPORT.md) records one gate spanning 922 of 924 cuts. Summing individual cut requirements can charge the same gate repeatedly. [5](../../pnp-cycle5/REPORT.md) and [6](../../pnp-cycle6/REPORT.md) develop shared lifts and panel cost. [7](../../pnp-cycle7/REPORT.md) connects them to complexity classes.
* [8](../../pnp-cycle8/REPORT.md) treats vector inversion and cubing with reported bounds 2n−3 and 3n/2−2. [9](../../pnp-cycle9/REPORT.md) examines nonlinear fibres in finite trials. [10](../../pnp-cycle10/REPORT.md) records a ceiling of n for the global Walsh method. A ceiling on a lower-bound method does not upper-bound the circuit.
* [11](../../pnp-cycle11/REPORT.md), [12](../../pnp-cycle12/REPORT.md) and [13](../../pnp-cycle13/REPORT.md) trace 64 orbit charts through slack 12, budget 460. The stated rank floor is tied to the formal chart. A correction lowering the rank changes the premise.
* The [recursive correction](../../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/CORRECTION.md) replaces an affine assumption by a quadratic invariant. [2709](../../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/recursive/correction2709/REPORT.md) retains all seven mass columns and records 38 rank-five and ten rank-six embeddings requiring global compatibility. [Exterior 9222](../../multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/exterior9222/REPORT.md) treats 64 placements in two families and records 5,008 gap-at-least-six orbits. The two counts of 64 refer to different objects.

## 7 · Scope and reproducibility

[Session search](recover.py) found [996 matching messages](turns.tsv) across December Codex including compressed archives, Antigravity, Claude, ArkenOS, Hermes, Letta, GrokBot and steering records. It used local Observatory indexes for non-Codex sources. It excludes two recent reconstruction IDs and omits tool payloads in raw Codex. [Selected exchanges](exchanges.md) preserve excerpts with locators. Hits include duplicates and unrelated matches. [PDF screen](pages.tsv) covers 2,644 pages by text tags and fragments. [Excerpts](pdf.txt) include a separate five-page physical proposal. No proof here depends on that proposal.

[Catalog](catalog.tsv) contains 6,128 paths in [selected roots](catalog.py), 3,887 distinct hashed contents and 14 large files recorded by size. [Declaration index](theorems.tsv) contains 7,305 lexical matches including copies. These are screening counts, not a claim of complete reading or independent proof checks.

[Check script](check.sh) uses Lean 4.36 and existing imports. Source rechecks passed for HC4Nine, HC4Fourteen, the Cycle 7 bridge and Indicator. The sequence theorem was inspected through its compiled import. No full dependency rebuild. [Upper bound log](fourteen.log). The script stops on error and successful silent checks can leave empty logs.

Mathbox proof-audit guidance informed this self-review. Pendar required reauthentication. Undermind and the [NIST classification paper](https://www.nist.gov/publications/multiplicative-complexity-6-variable-boolean-functions) provide a finite multiplicative-complexity comparison. Its six-variable classification does not establish the twelve-variable result or any asymptotic separation. No literature priority claim.
