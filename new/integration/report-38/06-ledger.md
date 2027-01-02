# 38.6 · Verification and handoff

## What is forced

~~~
F8 charge and F18 optional turns
  → minimal writer, real product test, Choi rank           Report 34
    → compress retained support, then use exterior test    Reports 32, 35
    → ranks 8 through 28 remain possible by that test
      ├─ symmetric proof copies                           Report 37
      │   → exact comparisons → input symmetry trap       §38.1
      │   → joint Pauli price → repaired trials           §§38.2–3
      ├─ readable labels → pivots → cubic → Euler         §38.4
      ├─ supported stabilizers → simultaneous cuts        §38.4A
      └─ zero correlations → odd dependency → distance   §38.4B

Proof addresses → charge collision → minimum F8 repair   §38.5
~~~

## What is supplied

The base is [Integration 37](../report-37/README.md) at e74c17c086424e384ce4b621e84f9b5cf4f2278f. The character and real-chart reduction, exterior calculation, two-label theorem, 26-level lower bound and 64-level construction are inherited. The replay does not reprove them.

The standard tools include the transposition content formula and Schur-Weyl duality, binary Reed-Muller distance, Pauli propagation, Euler angles, quadratic Gauss sums and [finite bosonic de Finetti estimates](https://arxiv.org/abs/1310.0698). For circuit background see [Aaronson and Gottesman](https://arxiv.org/abs/quant-ph/0406196) and [stabilizer decompositions](https://arxiv.org/abs/1808.00128). The results here concern the simultaneous numerical prices, cancellation and symmetry obstructions for this experiment. General priority for the underlying tools is not claimed.

## Minimum repair and proof

From this directory in a complete checkout or the extracted archive run

~~~sh
bash replay-engine.sh --render
~~~

Omit the flag for logic only. [verify.sh](verify.sh) can instead use an existing executable named by OBELISK. The [replay](data/replay.log) uses Python 3.12, NumPy, a C++17 compiler with GCC builtins, Lean 4.36, Node, Rust and Cargo with locked dependencies. The native engine is rebuilt with its pinned core stand-in. Rendering uses Playwright, Chromium, Pillow and local fonts. The optional [paper](paper.py) uses Pandoc and MathML. Toolchains and standard package caches are external.

* Written proofs establish the reductions, Schur and Fourier formulas, all-angle coverage, and the interference bounds. The eight-gate exclusion is a computer-assisted proof. [circuit.cpp](circuit.cpp) exhausts the discrete cases in four disjoint shards. [sieve.py](sieve.py) compares the count with an independent rank recurrence and tests end removal and Euler replacements. [paths.py](paths.py) checks the 468 distinct chosen replacement lists in all eight phase classes by direct Pauli products. It starts with a character on five qubits and uses the triangular part of the polar as the phase bits. It flips each dependent axis independently, realizing every relation sign. It does not repeat the full first census. This is finite computation outside Lean.
* The [source frame](frame.py), [matrix replay](matrix.py) and [sector replay](sectors.py) use integer contractions and rational fractions. [independent.py](independent.py) recomputes the sector readings, the octonion identities, a sign perturbation and dropped-comparison controls. [overlap.py](overlap.py) checks both odd dependencies. [cuts.py](cuts.py) tests the cut lemma and individual basis failures. [Core.lean](Core.lean) checks the dictionary cardinality, twin, Boolean identity, blank and pivot arithmetic, endpoints, counts and rounded-up ratio bounds. Nine individually reversed decidable conclusions must fail. The pinned dictionary uses its extracted Covers dependency. The channel and spectral theorems are not formalized in Lean.
* [Leakage.obl](Leakage.obl) runs eleven judgments, all reversed together and individually. [index.html](index.html) works offline. The browser replay exercises three widths and the live controls. Plot interpolation and rounded labels are illustrative. The fractions and exact tests govern acceptance.

### Resources and limits

The padded feasibility problem has 229,376 complex entries before constraints. The symmetric proof space has dimension $\binom{8192r+k-1}{k}$. Our trial calculation uses balanced row lengths and rational arithmetic, without diagonalizing this space. The circuit list enumeration is exponential in general. For ordered rank $R$ lists of length $t$, count the lists in a first-appearance basis by the recursion in sieve.py, multiply by $2^{R(R-1)/2}$ alternating forms and allow $2^{t-R}$ signs. Validity can cost $2^{t+R}$ path and character pairs per list. No efficient uniform decision algorithm follows. Searches over real angles were avoided only in this bounded proof. The archive contains no path sample, hardware execution claim or assumed acquisition oracle.

## Next irreducible reduction

**Integration and capacity.** An actual solution still requires one common isometry at a surviving support or a converse against every such isometry. For the spectral route, any successful test at order at most 6,067 must use information beyond the complete two-copy input marginal and the single score. One targeted test is to require the product-condition operator on one input-output pair against arbitrary marked spectators. The scalar average is too weak. Report 36 already treats the full polynomial conditions at four copies.

**Origin and native computation.** The six-space comparison is a reusable negative fixture for dropping relative signs. The least native repair separates addresses. It does not license access to an unobserved branch.

**Circuit and geometry.** For ten rotations on nonsquare support, a rounding moving any blank into the message now forces lifted dimension seven, axis rank seven and nullity three. The square pivot proof cannot simply be copied if a switched observable fails blank compression. For arbitrary senders the seven-label sign simplex is a test of any proposed strengthening based only on paired means.
