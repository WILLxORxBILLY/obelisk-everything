# 36.6 · Replay, dependencies and handoff

## What is forced

~~~
Minimum reversible writer + full legal turns             Report 34
  → exact product experiment → common Choi factor
  → volume and single-input support
  → exterior comparison on actual support               Reports 32,35
  → one padded box at 25 by 20
  → invariant equations + 233 positive terms             §§36.2–3
  → impossible at 25                                    §36.1
  → independent positive table at 26 → method stops

Same legal turn action → sign Fourier sum → incidence → evaluation
  → quantitative real product error → spectral tail     §36.4
Weighted proof row → three-color collisions → least repair §36.5
~~~

The physical proof depends on the [starting checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/419baa83fea2be93cdac8d00cd43c32416af16e1/new/integration/report-35) and its [turn reduction](../report-34/01-reduction.md). The first unrestricted exclusion and square obstruction in this round were published at d3861c7727. The threshold proofs and tables appeared at 2c9f17da20.

## What is supplied

Use standard Choi factorization and purification, Frobenius contraction, polynomial positivity, complex K-theory of real projective space and the checked finite representation input inherited from §34.2. For background see [Choi](https://doi.org/10.1016/0024-3795%2875%2990075-0), Weyl's *The Classical Groups*, [Gatermann and Parrilo](https://doi.org/10.1016/j.jpaa.2003.12.011) on symmetry reduction and [§32.2](../report-32/02-lower.md) on exterior powers. Partial transpose here acts on whole moment copies. No positivity assumption on the partial transpose of the Choi matrix is made. We claim the certificate, threshold, stability argument and finite repair on this instance. The general machinery predates this calculation.

### Scope of verification

* Written proofs cover the reductions, invariant completeness, congruence argument, unit envelope, transport, recovery implication and conversion of the finite enumeration to lower bounds. The algebraic calculations below are machine checked. The entire quantum theorem has not been formalized in Lean.
* [Algebra](algebra.py) checks all local products, stars, metrics and spans at the used dimensions. [Exclusion](exclude.py) reconstructs four full signed rows by integer residues and checks the absolute bound after rational elimination. [Transport](transport.py) recovers all marked multipliers by separate forward elimination and compares all 3,794 original entries. [Controls](control.py) recompute a forward modular projection for each transpose calculation, test sign reversal, break one equation in each positive table and reject three false matrix claims.
* [Table audit](audit.py) computes all 9,288 full block tests including kernels. [Lean](Core.lean) checks dictionary references, arithmetic, mask unions and the terminal signed contradiction. [Residual](Residual.lean) checks the sum of all 501 absolute residual numerators at the common denominator 24,576. Its linkage to the row is checked in Python. [Reversals](mutate.py) recompile individually false assertions. The local dictionary imports only its needed Covers definition through the historical extraction in [formal.sh](formal.sh).
* [Native program](FourEnds.obl) checks 101 judgments against the generated register. [Harness](bridge.py) pins the source hash, reverses the full set and then each judgment separately. [Polynomial search](polynomial.py) supplies the independent gate minimum. The native engine uses the pinned historical Rust sources with the recorded core stand-in. No native primitive is added.
* [Atlas](index.html) works without network access. [Renderer](render.py) exercises all sections at widths 390, 900 and 1400, and checks numerical text and bounds. [Main log](data/replay.log) and [repeat log](data/repeat.log) contain the control output. Image bytes depend on installed fonts and browser version.

## Minimum repair and proof

From the extracted archive root verify hashes, then run the locked native build and verification.

~~~sh
sha256sum -c --quiet SHA256SUMS
bash new/integration/report-36/replay-engine.sh --render
~~~

In the original repository the same script recovers the pinned engine by Git object. Omit the render option for logic alone. Tested with Rust 1.90, Python 3.12, NumPy 2.3.5, SciPy 1.17, SymPy 1.14, python-flint 0.9, Lean 4.36 and Node 24. Rendering also needs Chromium, Playwright and Pillow. Optional typesetting uses Pandoc and [paper.py](paper.py). Toolchains and standard dependency caches are external. The linked older reports supply the historical dependencies.

### Discovery and complexity

The independent proof check never needs to solve a floating feasibility problem. To search again, in this report directory run bash discover.sh 25 or bash discover.sh 26. Each uses its own temporary directory, prints its path, and retains its candidate files there. Hardware and library variations can change the candidates or cause search failure. Only the exact tests decide acceptance. A [second run](repeat) from the same block maps found another passing table at 26 and a different strict 233-vector exclusion at 25. That second exclusion charged about 20.65 percent of the unit magnitude. The archived certificate charges less than 5.29 percent.

The search uses [block transforms](make.py), a [reflection iteration](search.py) and an optional [log determinant path](path.py). Compression to columns found on a modular sample is a search heuristic. Even perfect agreement on those columns is insufficient for acceptance. A moving barrier became ill-conditioned, and an attempted dual failed the absolute residual test at 24. Treating a stalled search as an exclusion would also have given the wrong answer at 28.

The useful change was [distance minimization](distance.py). For affine matrix pencils minimize half the sum of squared Frobenius distances to the positive cones. The gradient uses the negative parts. At a stationary point with positive loss, the negated negative parts give positive weights annihilating the variable columns. On the constant column their sum evaluates to minus twice the loss, by the projection identity. Spectral divided differences give a Newton step. At a putative zero, subtract a small positive margin during search, round only the free coordinates and check every full matrix. The earlier 20 and 23 cuts also used [factored refinement](dual.py). A weight with a numerical residual must still pay (2).

The raw register at order $s$ grows as the square of the odd double factorial $(2s-1)!!$ times $(s!)^2$. Even reading it costs that many operations in this implementation. At four, one unrestricted search map has 154,671 scalar block entries by 502 columns, about 592 MiB at eight bytes per scalar. Building it needs one sequence of local tensor transforms per column per orientation. A full dense Newton normal matrix costs order $m n^2$ arithmetic for $m$ active derivative rows and $n$ variables, plus the linear solve and block diagonalizations. Exact checking uses modular transforms and integer elimination with cost depending on coefficient bit lengths. This is a fixed-order proof computation. It provides no efficient encoder and no runtime access to extra copies. The finite selector search has 43,435 two-planes and tests both polarities for each of 511 second factors on each of three winning encodings. This is exponential in a growing input width.

## Next irreducible reduction

**Integration and algebra.** For $8\le r\le28$ at 32, seek one factor realizing the product comparisons, or exclude every rank. At 8 a square onto solution has a positive table through degree eight. An obstruction needs a property outside the checked cone or a higher-order comparison. Avoid constructing the entire order-five tensor before reduction. Its raw size is 12,859,560,000 entries.

**Quantum information and entropy.** Equation (3) is a joint necessary inequality for an exact writer and imperfect terminal channel. Improving its constants requires pricing the incidence, spectral and row errors together. It gives no stability statement for the writer chart itself.

**Blueprint and observer.** The three-color quotient admits 24 surviving collisions. The three-crossing cost is conditional on the stated encoding of those pairs. Recheck costs if exposing a different address or reusing the reading in a different expression. The receiver does not see any of these indices.
