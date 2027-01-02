# The Future Closure Theorem

Obelisk · 16 December 2026 · [Two-cell experiment](index.html) · [Six-cell experiment](phase.html) · [Replay](replay.log)

**Keep the set of relationships that can never again raise the cost.** This is a canonical and minimal record for predicting the exact dimension β after arbitrary future additions in the [fixed Obelisk experiment](Contract.md). It includes the current relationships and can include others that are already free in every possible future.

This answers a specific version of the invariant question. The number of cells, label addresses, all single-question calibrations and the universe U of allowed triples stay fixed. A future may add any subset of U. The device may be redesigned when evaluating an optimum. There are no deletions, new cells, changes of calibration or demands to reuse a particular physical realization. The observable is β, the minimum common upper bound on the two local Hilbert dimensions. The predictor itself is classical.

## What to keep

For S ⊆ U put

    C(S) = { t in U : for every T ⊆ U, β(S ∪ T ∪ {t}) = β(S ∪ T) }.

Then for any S and R,

    C(S) = C(R)   iff   β(S ∪ T) = β(R ∪ T) for every T ⊆ U.

The update and readout laws are

    C(S ∪ T) = C(C(S) ∪ C(T)),        β(S) = β(C(S)).

**Proof.** Write S ~ R if they have equal costs after every common addition. This equivalence is preserved by joining the same set to both sides. If S ~ R then t is free everywhere above S exactly when it is free everywhere above R. Conversely add the members of C(S) to S one at a time. Each addition preserves equivalence, since the definition already allows all the others as context. As S ⊆ C(S), the result is S ~ C(S). Hence equal closures give equal futures. Taking the empty addition gives the readout law. Substitution gives the update law and idempotence. A relationship free above S remains free above any superset. Thus C is a closure operator and C(S) is the unique largest representative of its equivalence class.

If any exact predictor gives S and R the same internal state, applying the same future must give the same forecast. Therefore it can merge only inputs with equal C. This proves minimality by number of distinguishable states. With K distinct closures, the optimal fixed-length code needs ⌈log₂ K⌉ bits. A raw membership vector of C can use more. [Lean proof](Record.lean) checks the abstract equivalence, update and lower bound for any observable on a finite universe.

The preceding project result on maximal affordable extensions already characterized future equivalence by threshold profiles. The closure puts the canonical representative directly in the original relationship alphabet. The next test and the [array calculation](Arithmetic.md) give a way to define it from feasible systems without a precomputed cost table.

## The Replacement Theorem

For each budget D let a support mean the set of all triples whose product equations hold on the zero-offset support of a calibrated device of cost at most D. They are jointly enforceable because the joint measurement can depend on the triple. Let q=2ⁿ and m=4ⁿ. To decide whether t is in C(S), use this rule.

**At every integer D from q to m−1, every support containing S must admit another support at that same budget containing the entire first support together with t.** The same device may already do it.

If t is free, apply its defining condition with the first support as the future. Conversely take any future T, and choose an optimal device for S ∪ T. The replacement preserves at least S ∪ T at the same cost and adds t. Monotonicity gives equality. Budget m requires no test since the classical character construction satisfies everything. A failed replacement provides a concrete separating context, namely the first support minus S.

This test respects the order of the quantifiers. Finding just one optimal device that omits t proves nothing about replacements. A second device could satisfy strictly more for the same price. Also, equality of β before and after t today is insufficient.

[The Two-Rank Theorem](Arithmetic.md) eliminates explicit detectors and reduces these supports to quadratic identities in a matrix array. The proof includes the pure-source reduction, a finite integer grid construction and its scale limitation. In [tensor.py](tensor.py), `repair` can use any complete covering family of affordable masks. Its default grid is a theoretical algorithm with an enormous bound. The two-cell replay instead generates masks independently from Pauli signs and the six intermediate cases. [record.py](record.py) also computes every closure from a cost table in O(|U|·2^|U|) mask operations using intersections over supersets.

## The Five-Step Theorem

For the full two-cell experiment there are 15 triples, 32,768 selections and three possible dimensions. Exactly **23,713** future records are necessary and sufficient, so the optimal fixed-length predictor needs 15 bits. The present cost alone needs two bits. The minimal record count by present dimension is 23,706 at β=4, six at β=8 and one at β=16.

| Maximum number of future additions visible | Distinguishable classes |
|---:|---:|
| 0 | 3 |
| 1 | 475 |
| 2 | 11,285 |
| 3 | 22,417 |
| 4 | 23,698 |
| 5 or more | 23,713 |

For an explicit witness start with nothing on the left and triple 1 on the right. Both cost 4. No set of up to four additions separates them. Adding triples **2, 4, 5, 10, 12** to both gives 4 on the left and 16 on the right. The five additions complete a commuting grid only on the right. In contrast, triples 1, 2, 5, 6, 7, 9, 10 already have triple 14 in their closure. With or without 14 all 32,768 future answers coincide. [Try both examples](index.html) · [Numbered triples and tables](two.json)

The census starts with the earlier two-cell classification. [lift.py](lift.py) enumerates achievable signed lifts and checks the grid, Petersen and eleven-triple orbits. Ordinary signs give 28,626 cases of cost 4. For the six Petersen cases the native floor fails, so the [doubling gap](Contract.md) gives at least 8. The binary presentation has dimension six and admits a rank-six alternating form passing all sign checks. Put its three pairs on three qubits. The map to native labels makes the required shift functionals linear, and dependency consistency gives signs. This attains 8.

The other 4,136 cases contain a grid or an eleven-triple witness. [Menus.lean](Menus.lean) checks the two representative word deductions. In the eleven-triple witness all 16 labels commute. In the grid the four generating involutions commute. Identity and the nine displayed products give ten of the sixteen formal binary words. Every nonzero formal word is the difference of two displayed ones, since a ten-element set intersects each of its translates. Thus every nonidentity product has zero marginal expectation by orthogonality. Each of the sixteen joint sign projectors has expectation 1/16, requiring dimension at least 16. The classical construction attains 16. Relabeling through symplectic bases transports the certificates.

[record.py](record.py) tests the closure rule and a separate partition refinement. The refinement starts with the current cost, then splits states by the class reached under every single addition. Induction gives exactly the displayed depth interpretation. Stabilization proves completeness at all lengths. [audit.py](audit.py) checks all records again by intersecting maximal supports across budgets. There are 9,055 selections whose closure includes additional triples. The tests include every one-step transition.

## How much must be retained as the system grows?

| Question | Minimum classical bits, asymptotically |
|---|---:|
| All compatible triples, predict only whether the floor survives | (1+o(1)) m log₂ m |
| Disjoint products fixed, predict every future dimension | n²/2 + O(n) |
| All compatible triples, predict every future dimension | At least the first bound, at most (m−1)(m/2−2)/6 bits |

The final upper bound stores one bit per compatible triple. [Proofs and constructions](Size.md). These are storage bounds for a deterministic predictor with arbitrary decoding time. The sharp general size for **all** budgets remains open here.

For the disjoint-product case, [Phase Separation](Phases.md) proves that every inequivalent pair can be separated by at most n−1 triples involving at most four cells each. On six cells the 150,592 phase spaces collapse to 150,336 records, requiring 18 bits. [Compare equal parities with opposite signs](phase.html). The common probe (6,9,15) preserves β=64 on one side and raises it to 256 on the other.

## Reproduction and limits

Run in this directory with Python 3.9 or later. The full option adds Lean 4.36.0.

    ./check.sh
    ./check.sh --full

The full replay includes the imported two-cell word and phase identities. The quantum representation, integer grid and asymptotic arguments are written proofs. [Run log](replay.log) · [Browser checks](browser.log) · [Checksums](SHA256SUMS)

Open [index.html](index.html) or [phase.html](phase.html) offline. Browser tests require Node and Playwright with Chromium. Use `node test.cjs` with optional PW_PATH and CHROMIUM environment variables. EXPORT=1 regenerates the [SVG and 8,200 × 5,860 PNG plates](plates/). The three-dimensional coordinates encode counts or phase digits. No metric on Hilbert space is assumed.

The exact invariant and its finite construction do not establish an efficient general algorithm. No priority claim is made. Extending the notion of future beyond adding compatible triples would require a new equivalence test.
