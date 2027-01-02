# 37.6 · Replay and cross-session handoff

## What is forced

~~~
F8 charge and F18 optional turns at minimum writer dimension
  → common product chart and Choi rank          Report 34
  → active support and exterior bound           Reports 32 and 35
  → five qubits reduce to one padded 32 by 28 box
    ├── four-copy positivity                   Report 36
    │   ├── signed sector and slot cuts         §§37.1–2
    │   └── disjoint and fifth-order tests      §37.4
    └── joint residual on the unit sphere
        → swap and Bell bond → spectral fork    §37.3

Separate proof addresses → collision → relative orientation §37.5
~~~

## What is supplied

The base is [Integration 36](../report-36/README.md). The finite group input, path chart, topology and explicit 64-level sender are inherited written results. This replay does not rebuild those prior proofs. Mathematical background includes [Choi on completely positive maps](https://doi.org/10.1016/0024-3795(75)90075-0), orthogonal and unitary invariant theory, Schur-Weyl duality, [symmetry in sum of squares](https://doi.org/10.1016/j.jpaa.2003.12.011) and [finite-dimensional bosonic de Finetti estimates](https://arxiv.org/abs/1310.0698). The coherent-state integral and symmetry reduction have classical precedents. The claims here concern the particular bond, strict margin and certified comparisons for this experiment. No priority claim about those general methods is needed.

## Minimum repair and proof

Run from the report directory with a complete Git checkout or from the extracted package with its engine sources.

~~~sh
bash replay-engine.sh --render
~~~

Without the optional renderer, omit the flag. [verify.sh](verify.sh) can use an existing executable named by OBELISK. The engine script checks the pinned historical source and core stand-in, builds with locked Cargo inputs, then runs the checks in temporary directories. Dependencies used here include Python 3.12, NumPy 2.3, SciPy 1.17, SymPy 1.14, python-flint 0.9, a C++17 compiler, Rust and Cargo, Lean 4.36 and Node 24. For rendering install Playwright, Chromium and Pillow. Optional [typesetting](paper.py) also requires Pandoc. Toolchains and standard dependency caches are external. The [log](data/replay.log) records the main run. The [addendum](data/addendum.log) records the additional mixture checks and updated Lean reversals.

* Written proofs establish the sector interpretation, spectral alternative, matching coverage, exact positivity criterion and composition law. [spectral.py](spectral.py) enumerates the bond signs and checks the two partial-contract counterexamples. It checks all 4,378 determinant intervals by exact fractions. It does not calculate large-order ground energies.
* Exact controls rebuild every local diagram algebra and all four inequalities, verify the new square table, reconstruct both fifth-order kernels, multiply all marked rows and evaluate the 459-row and negative controls. A forward modular evaluation cross-checks the transpose computation. Discovery eigenvalues have no acceptance role.
* [Core.lean](Core.lean) checks the dictionary count, a two-world force result, the Boolean repair identity, rank-nine arithmetic, spectral slack, four scaled comparisons and the two integer Gram sums. Eighteen separately reversed conclusions must be rejected. The dictionary uses its extracted Covers dependency. No Hilbert-space theorem is claimed as Lean formalization.
* [TwoPairs.obl](TwoPairs.obl) has ten judgments, all inverted together and individually. Only these predicates and finite calculations are native. The original protocol, dictionary and D/F register are in [inputs](inputs). The atlas uses local data and no external service. Plots use rounded labels, and the algebraic checks use exact fractions or integers.

### Resource accounting and discovery

The message is the entire transmitted space. A sender acts on 256 input dimensions. A dense specification at 32 by 28 would hold 229,376 complex amplitudes before constraints. This is a parameter count, not a gate or synthesis bound. No new preparation or acquisition oracle is used. The proof never requests a second copy from the device. No new upper construction is claimed.

The fifth register grows factorially before reduction. This instance has 4,113,960 and 1,597,819 nonzero unrestricted and square kernel entries respectively. The sparse row reductions have no promised polynomial scaling in copy number. The ground energy problem has exponential raw dimension. Equation (2) quantifies convergence and provides no practical finite deadline for a decision.

Optional discovery uses [make.py](make.py) for three orientations, [vary.py](vary.py) to search affine sections by squared distance to positive matrices, and [polish.py](polish.py) to correct ray coefficients. Set M to a writable scratch directory. The square zero-variance search uses ZERO then FULL with a small positive margin, followed by [join.py](join.py) for exact projection. The four signed cuts came from targeting $t=0.65,0.778,0.92$ respectively at ranks 8, 9, 28 and zero slot variance at 26. [discover5.py](discover5.py) records the greedy deletion step using a precomputed candidate Gram. Search helpers are exploratory and may overwrite candidates. The verified replay starts at the archived rational witnesses and needs no solver or discovery cache.

## Next irreducible reduction

**Capacity and physics.** The all-rank target is one certified lower bound $e_k\ge-5/k$ or a single exact isometry, including the full input trace condition. The determinant trial rules out rejection by this threshold through order 1,120,768. The one-equality repair of §37.3 removes these trial states. Its separate threshold is zero. A mixture survives through 1,024 copies. The second reading in §37.3A removes that entire family. A trial eigenvector gives the wrong direction for exclusion. Real rank ten and general complex rank eight are both live.

**Entropy and observer.** The signed skew mass and slot difference are quadratic comparisons of a normalized vector. They neither define a source law nor entitle anyone to the orientation record.

**Native and transport.** Reuse the least collision 10 and 12 with its source and reversed checks. The repair is available only where relative orientation can actually be read. The two-copy proof cannot be implemented by silently cloning an unknown state.

**Independent audit.** A fifth-order search must allow other fourth-order tables. The joined square passes the anchored Gram test, and extending the bare linear equations is insufficient. A new cut should explicitly certify positivity across all relevant sectors or be labeled as a partial control.
