# 39.6 · Verification and handoff

## What is forced

The logic has two independent starting points.

~~~
F8 signed lines + exact fixed suffix
  → one isometry pencil
    → tangent kernels → exterior comparison on 12 variables
    → even sign orbits → rank at most 25                 §39.1

Full F18 language + minimum writer + Report 34
  → ONE common product chart
    ├─ restrict real inputs → five positive exclusions    §39.2
    │   → support width → real sharp obstruction          §39.3
    │   → clipping and decision loss                      §39.4
    ├─ assume complex readout → radical → packing        §39.3
    └─ remove full Gram → exact countermodel             §39.3B

F8 polar records → covers → twins → least repair         §39.5
~~~

## What is supplied

Start at [Integration 38](../report-38/README.md), 83bea7397cf3adbbddfc98f812272792913210ca. The [minimum writer](../report-32/01-writers.md), [exterior calculation](../report-32/02-lower.md), [group proof and its character data](../report-34/02-group.md), [64-level construction](../report-34/04-construction.md), [26-level lower bound](../report-36/README.md) and [path comparison](../report-36/04-stability.md) are dependencies. Their full verifications belong to the cited reports. The first rank theorem needs neither the character exclusion nor a circuit synthesis hypothesis.

Real orthogonal multiplication, complex topological K-theory, tangent spaces of fixed-rank matrices, Takagi factorization, the two-projections theorem, orthogonal and unitary diagram algebras, and trace-square bounds are standard mathematics. For background see Atiyah’s K-Theory, Halmos’s Two Subspaces and [Baez on octonions](https://arxiv.org/abs/math/0105155). The claims concern the deductions for this model, including the common-kernel restriction, the numerical exclusions and the simultaneous counterexample. No priority claim about the general theory of orthogonal designs is needed.

## Minimum repair and proof

In a full checkout or the extracted archive run

~~~sh
bash replay-engine.sh --render
~~~

Omit the flag to skip browser testing. [verify.sh](verify.sh) works with an executable named by OBELISK. The [replay](data/replay.log) uses Python 3.12 with NumPy, SciPy, SymPy and python-flint, Lean 4.36, Node and locked Cargo dependencies. The engine and documented stand-in are pinned in [engine.txt](inputs/engine.txt). Rendering uses local Chromium, Playwright and Pillow. [paper.py](paper.py) uses Pandoc and MathML. The package includes engine source. Toolchains and package caches are external.

* The rank, complex packing, Gram defect and stability arguments are written proofs. [descent.py](descent.py) checks the integer profiles, including failure of the corner, and independently divides the exterior series for all $k\le16,a\le32$. [split.py](split.py) tests the saturating parity example, a nongeneric failure, all nine joins and explicit collisions.
* The five slice exclusions are computer-assisted proofs. [audit.py](audit.py) and [algebra.py](algebra.py) verify positive local families. [thin.py](thin.py) and [exclude.py](exclude.py) reconstruct the exact comparisons. [adjoint.py](adjoint.py) adds a forward modular control. [transport.py](transport.py) checks each full row identity and [decision.py](decision.py) prices every split. Acceptance uses rational comparisons. Decimal output is for display.
* [Core.lean](Core.lean) checks the dictionary count, binary collision, polar identity, modular endpoints, rank implication conditional on the displayed inequalities, common dimension, split arithmetic and packing endpoint. The pinned dictionary imports the extracted Covers declaration. Five reversed decidable claims each fail separately. Lean does not formalize the tangent lemma, K-theory, diagram positivity or physical theorem. [force.py](force.py) checks both native files and their negative controls. The browser verifier tests controls and widths 390, 900 and 1400 offline.
* Optional search is separate. In a scratch copy, run discover3.py with 6, 7 or 8. For four copies set M to an empty scratch directory, run make.py with arguments $q$, 12, $w$, raw for each $w=0,1,2$, then distance.py and polish.py with $q$, 12. ROUND=1 on exclude.py writes a candidate. Searches can be numerically sensitive. At $q=18,r=14$ search gave no contradiction. This supplies neither feasibility nor an exact moment table.

**Computational account.** The physical problem at the new ceiling has $256\cdot32\cdot25=204800$ complex entries before constraints. The descent enumeration uses bounded loops on dimensions and integer minors only in the proof of genericity. For $n$ copies there are $((2n-1)!!\, n!)^2$ raw entries before symmetry. The four-copy transform has 6,350,400 entries and 930 free coordinates. Its optional packed search matrix has 246,381 rows, about 1.83 GB at binary64 precision. Replay needs no dense search matrix. None of this workspace belongs to the physical sender. Exact real feasibility at fixed dimensions is semialgebraic. No efficient scalable decision algorithm follows.

## Next irreducible reduction

**Capacity and geometry.** At rank 25 every fixed real partner forces the maximum profile of §39.1. A proposed realization must transport a two-dimensional common kernel into a seven-dimensional intersection on twelve real directions for every generic signed pair. At rank eight the square countermodel shows exactly which missing Gram entries defeat separate tests. Any further obstruction must constrain unsymmetrized, simultaneous products across the two inputs.

**Origin, entropy and native verification.** The parity fixture tests which sign words must coexist under orientation-preserving transport. The local fixture separately prices a demand on the actual coordinate labels. Neither the parity orbit nor the uniform test mixture is a source read. The exact tail inequalities can be reused with a stated observation and perturbation norm. The earlier spectral trials and circuit bounds still apply under their respective hypotheses.
