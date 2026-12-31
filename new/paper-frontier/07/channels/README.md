# Five-axis implementation and distortion

[Exact channel and admissible inputs](Channel.md) · [Minimax proof, canonical Holevo guarantee and iteration](Price.md) · [Conditional entropy theorem](../quantum/Spin.md)

The dimension-eight fixture admits an exact physical extension on the real language tables by averaging four signed permutations. It ceases to be exact on general complex states. For full complex input the optimal trace distances are $1/4$ for a single unconstrained pass, $1/3$ for canonical outputs, and $1/2$ for indefinite reuse. The half diamond norm price is $5/8$. For centered channels constrained to canonical output the sharp guaranteed conditional Holevo comparison at sweep $v$ and initial radius $b_0$ uses the radii $b_0/3$ and $\sqrt{b_0^2+v}/3$. The analytic results are written derivations. No priority or device claim.

## Evidence and limits

* [Lean](Twirl.lean) imports the pinned [actual axes](https://github.com/WILLxORxBILLY/obelisk-everything/blob/531d20f7fb660a8cfdeba99df274367bb9621eba/obl-20261223/checks/ManyQuestions.lean#L305-L317). Over the upstream ordered-ring assumptions it checks preservation of inner products by each branch, the complete matrix-entry equality of the four-way average with the canonical projection on arbitrary real pure tables and sums thereof, both scalar minimax lower inequalities, and the scalar isotropic and signed singular-value bounds. It clears denominators. [Axioms](Twirl.log) are propext, Classical.choice and Quot.sound. Representation theory, channel optimization and entropy remain written arguments.
* [Exact checks](exact.py) and [outputs](exact.json) verify the real twirl using all 64 matrix units, the integer Choi diagonalization on all 64 full-system vectors, the ten hidden directions, the promise witness, directional gains, signed weights and 143,533 channel-promise tests on a rational grid. The three half-diamond entries correspond to gain pairs $(1/2,1/4),(1/3,0),(1,1)$ in that order. The last is a norm distance to a non-CP target and can exceed one. All arrays use small integers.
* [Native input](Sectors.obl) uses the sixteen conjugation sectors in basis order $I,Q_0,\dots,Q_4,Q_iQ_j$ with lexicographic pairs. Input $q_i$ records a sign flip of axis $i$ by conjugation. The negative Choi flag of the ideal projection is exactly four sign flips. Any four signs determine the fifth and the flag. Three specified signs leave an ambiguity. The bivector sign uses the native other operation on two comparison bits. [Receipt](native.json), [restricted certificate](Sectors.cert.lean) and [axioms](cert.log) check these finite fibres. The interpreter does not perform matrix conjugations or certify CP. The exact Python test reconstructs the source from the matrices and checks it byte for byte.

## Reproduction

Use the [parent setup](../../README.md#reproduction-and-proof-scope) in a git checkout with the pinned blobs, Python 3.12.14 with NumPy 2.3.5, Rust 1.88.0, and an absolute path in LEAN36 to Lean 4.36.0. From this folder run

```sh
python3 -I verify.py
```

[The verifier](verify.py) checks the upstream Lean source digest, compiles it in a fresh directory and compares the arithmetic and theorem logs. It then invokes the [existing locked native replay](../../replay.py) in a separate temporary directory. All five judgments and the five single-inversion negative controls passed. The build uses the repository's comparison stand-in. The unmodified native certificate lacks the external StandardComplexity import in this environment. After dropping only that unused import, twenty dependencies, the model and five judgments were checked. No full original compiler certification is claimed.
