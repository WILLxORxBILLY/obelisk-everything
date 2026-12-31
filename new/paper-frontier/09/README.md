# 09 · Five-unit wall rigidity

[Proof](Five.md) · [Integer checks](rigidity.py) · [Five patterns](rigidity.log) · [Lean](Contract.lean) · [Heads](heads.txt) · [Previous checkpoint](../08/README.md)

**K(5) = 8.** This closes the first open order in 08. The 2-adic proof covers unbounded offsets. The additive certificate uses 16 polynomials per pattern. It only needs four valuations and a Newton tail bound. Lean 4.36 checks the valuation contradiction and the interpolation parity lemma. See [axioms](lean.log). The ideal checks and analysis are separate. No priority claim.

Replay from this directory with Python 3.12, SymPy 1.14 and Singular 4.4.1 on PATH or set SINGULAR to its executable. Run `python3 -I rigidity.py` and compare [log](rigidity.log). Run `lean -DwarningAsError=true Contract.lean`. Both exited zero.
