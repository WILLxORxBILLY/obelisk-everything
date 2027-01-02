# Non-Abelian categorical overlap

**The corrected Fibonacci bound passes independent mathematical review.** In the fixed-vacuum, label-consistent cable model of [Theorem 4](fibonacci.md), the complete index is
$$
I_c=\frac{L F_L}{F_{L-1}}\quad (L=2\ \text{or}\ L\ge4).
$$
The $L$ weight-one sectors share one irreducible representation. It determines the maximum even if the fully active sector splits. The defect grows as $\log_2 L+\log_2\varphi+o(1)$.

**Three columns remain open for unrestricted lifts.** [The three-column analysis](three-columns.md) gives the exact alternatives 6 and 11. Index 6 holds for two infinite braid classes and for every matched signed word of total length at most 18. For independent uniform signed letters conditioned on any fixed matched permutation, the fraction giving 6 tends to one along the allowed lengths. At precision $N$, exactly $5^{1-N}$ of the uniform pure-braid image gives a zero residue modulo $(\zeta_5-1)^N$. A uniform proof using a fixed precision at this prime is therefore impossible. An actual zero would construct a leakage-free entangling gate on two encoded qubits. Neither the finite exclusion nor that implication decides the unrestricted question.

## Disposition by original number

| Number | Mathematical result | Standalone Lean coverage |
| --- | --- | --- |
| [1](overlap.md) | Require the actual common inclusion. Regroup the full represented commutants, retain charge weights, obtain the weighted index and spectral bound. | [Weighted estimates](lean/CategoricalMoritaIndex.lean) on multiplicity slots and spectral comparison given an eigenpair. |
| [2](overlap.md) | Universal free-charge forest acyclicity is false. A pure $SU(2)_4$ braid has index 3 on a tree. A sufficient trace-slice condition survives. | [Tree and braid](lean/CategoricalForestCounterexample.lean) with projective phases, channel intertwining under the braid and projector laws, weight ratio. |
| [3](overlap.md) | Use represented induction support. Faithfulness alone fails on a $\mathbb Z_3$ four-cycle, index 2 versus quotient order 3. Perfect groups still collapse. | [Support formula and iff](lean/CategoricalMoritaIndex.lean) given restriction and induction dimensions. [Cycle](lean/CategoricalForestCounterexample.lean) including faithfulness and exact fiber sizes. |
| [4](fibonacci.md) | The all-size conclusion above follows from the residue calculation, graph connectivity and support separation. | [First-order algebra and local matrices](lean/FibonacciPrimeReduction.lean), [connectivity and support](lean/FibonacciOverlapConnectivity.lean), [parity counts and index maximum](lean/FibonacciOverlapIndex.lean), [three-column leading coefficients, lifting and digit counts](lean/FibonacciThreeColumnObstruction.lean). |
| [5](overlap.md) | The reference-assisted test attains $D_{\max}=\log_2 I_c$ with probabilities $1,1/I_c$. Use the weighted trace and matrix amplification. | [Witness](lean/CategoricalMoritaIndex.lean) with weighted Cauchy–Schwarz, normalized slot masses, diagonal test and sharp scalar constant. |

These files combine related targets from the revised queue. The operator decomposition, category and braid constructions, group-theoretic identification, twist factorization, derivation of the allowed moves and conversion of the connected components to index rows remain **paper proofs**. The word-frequency limit is also a paper proof. The six standalone files verify 56 component theorems. They have no dependency on unproved local axioms. No result here has been promoted to the guarded Obelisk wall. The classification of leaf-removable braids and the proposed universal statement for modular categories without nontrivial invertibles remain open.

## Verification and provenance

The input was the supplied *Non-Abelian categorical overlap — referee decision*, 11 December 2026, SHA-256 `ce006d2b76ba31d73aed451a1993510d2ff5359537437c75abd032f17ddaac40`. The underlying five-theorem report was unavailable in this checkout. The model and claims here are reconstructed explicitly from that decision. Base revision `5b1fe8a204237ac0e46c1dc69506c7ff81084145`. The mathematical review included an independent derivation of the local compression coefficient, spectator constraints, support separation and the three-column arguments. The code and checks are separate from the input's numerical examples.

From the repository root with its Lean dependencies built, run

```sh
lake env python3 research/categorical-overlap/verify_lean.py
cd research/categorical-overlap
python3 -W error check.py
python3 -W error check.py --search
```

The first command checks all six sources with warnings as errors, prints dependencies for every declared theorem and rejects axioms outside `propext`, `Classical.choice` and `Quot.sound`. See [Lean output and source hashes](lean-results.txt). The second uses only the Python standard library. The third also compiles the [C++17 checker](fibonacci_three_search.cpp) in a temporary directory and runs the full bounded exclusion. Its arithmetic is exact. The graph sweep covers 66 pairs $(L,w)$ with $2\le w\le L\le12$. The general proof is independent of this sweep.

[Computation contract](contract.json) · [Inputs and runtime](replay/manifest.json) · [Results](replay/stdout.txt) · [Python checker](check.py). The manifest records a dirty checkout because the research files were new when run. The input hashes before and after execution agree.
