# 09 · Five-unit wall rigidity

[Illustrated report · 11 pages](Notes.pdf) · [Print source](print.py) · [Proof](Five.md) · [Integer checks](rigidity.py) · [Five patterns](rigidity.log) · [Lean](Contract.lean) · [Heads](heads.txt) · [Previous checkpoint](../08/README.md)

**K(5) = 8.** This closes the first open order in 08. The 2-adic proof covers unbounded offsets. The additive certificate uses 16 polynomials per pattern. It only needs four valuations and a Newton tail bound. Lean 4.36 checks the valuation contradiction and the interpolation parity lemma. See [axioms](lean.log). The ideal checks and analysis are separate. No priority claim.

Replay from this directory with Python 3.12, SymPy 1.14 and Singular 4.4.1 on PATH or set SINGULAR to its executable. Run `python3 -I rigidity.py` and compare [log](rigidity.log). Run `lean -DwarningAsError=true Contract.lean`. Both exited zero.

## Claim ledger

* [A · Unbounded labels](Five.md) proves the smallest attaining maximum offset is four. [08](../08/README.md) therefore gives a gap of order $n^{-8}$ and a fresh binary start cost of order $n^{16}$ at five units.
* [B · General upper bound](General.md) proves $K(Q)\le 4\lfloor Q/2\rfloor$ for $Q\ge4$, by reducing the endpoint to a regular polygon or a four-term polynomial over a quadratic field. [Residue.lean](Residue.lean) checks the two final congruences given the reciprocal equations and parity. [Axioms](residue.log). The two-way reduction to equal sums of like powers preserves the logarithmic growth exponents.
* [C · Experiment](Experiment.md) proves a joint rate under bounded calibration drift, authentic addresses and full reversible replay. [All finite bases](joint.json) · [optimizer](joint.py) · [address plate](design.svg). Among gap-optimal six-bin bases, the information optimum at ten bits is about 1.87 times the score of the basis in [six.json](six.json).
* [D · Construction](Construction.md) produces orders ten and twelve at mass six and ten. [Signed trades](wall.svg) · [spectral plate](edges.svg) · [compiler](wedges.py) · [integer results](wedges.json) · [controls](checks.log). The recovered unequal-length example, additive cubic identity and binary cocycle counterexample have separate hypotheses.
* [Offline laboratory](lab.html) has 38 moment views, 12 spectral views and 98 basis views. [Template](studio.html) · [browser checks and exports](plates.py). Download the laboratory to run it locally.
* [Native program](Trade.obl) · [generator](native.py) · [result](native.json) · [certificate](Trade.cert.lean) · [axioms](cert.log). A one-change formula singles out the positive witness on its whole nine-preparation fibre. The four underlying expectation columns are generated externally. The interpreter uses the pinned comparison stand-in. Raw certification encounters the missing StandardComplexity module. [Replay](../replay.py) removes just that unused import before checking 20 imports and six declarations. All five inverted judgments failed as expected. No sorryAx in the checked logs.

## Verification and priorities

Run **bash verify.sh** in this directory in the full checkout. Set LEAN36 to Lean 4.36.0, TMPDIR outside the repository and SINGULAR if needed. [Script](verify.sh) uses Python 3.12.14, SymPy 1.14, mpmath 1.3, NumPy 2.3.5, Chromium via Playwright, Singular 4.4.1 and the pinned Cargo build from the parent. The mathematical analysis beyond the named Lean lemmas and finite checks is written. No claim of literature priority or actual hardware.

1. Decide whether six units can reach twelve. The same alternative remains for seven. At six the product proof can miss the fifth elementary coefficient. The [new lower witness](wedges.json) rules out eight.
2. Find a computable offset bound for all masses or sharpen the Prouhet–Tarry–Escott reduction. Neither the staircase nor the finite certificate for five resolves the general growth exponent.
3. Tighten finite sample constants beyond the information objective. The memory equality prescribes transcript replay and a supplied clock. Weaker semantic reuse, unbound selectors and different placement require separate tests.

Full verification exited zero. The audit resolved 198 pinned links, 138 unique heads and three archive anchors across the research index. The PDF links to proof commit 58ff98b0. To regenerate it run `python3 -I print.py Notes.pdf` with Inkscape, Pandoc, XeLaTeX, Liberation fonts and DejaVu Sans Mono.
