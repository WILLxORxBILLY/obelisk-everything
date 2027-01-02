# 21 · The real minimum is eight

**Ground in Obelisk research** · [Interactive lab](Lab.html) · [Integer reduction](Rounding.md) · [Main proof](Eight.md) · [Exponential distortion](Stability.md) · [Handoff](Handoff.md) · [Previous result](../20/README.md)

An arbitrary real orthogonal four-dimensional controller cannot realize all six charts with one action per transition, inverse on reversal and negative return on each commissioned square on every input. **Eight is sharp.** The lower bound holds already on charge zero. The [existing signed table](../17/Construction.md) attains it on both charges.

This is a computer-assisted theorem conditional on the exact signed comparison contract. The spin coordinates are used in the proof. No experiment is assumed to read them. There is no claim that dimension eight follows from the unsigned grade comparison alone.

[Theorem 21.3](Stability.md) extends the minimum to all invertible real linear implementations with subexponential worst-case condition numbers under repeated use. Any smaller exact solution would admit a repeatable legal loop with exponential distortion, even after scalar normalization. The rate and length bound are existential. See the [control](stability.py), [log](stability.log) and [plate](Reuse.svg). This is a mathematical proof outside Lean.

## How the obstruction works

1. [Checkpoint 20](../20/Exclusion.md) removed 5,888 of 6,142 product signatures. [Theorem 21.1](Rounding.md) removes one continuum from all 254 remaining signatures. The possible obstruction is a factor of four in an integer invariant. Binary elimination and [4,009 exact rank comparisons](ranks.log) rule it out.
2. [Theorem 21.2](Eight.md) eliminates all 248 nonconstant records and reduces the six constant records to twenty classes of link data. Tetrahedra compare actual based returns at different grades. Nineteen classes fail the line tests.
3. In the last class, [forcing one split](axis40.py) among forty triangle names fails. Every active edge carries one of these names. The common line therefore propagates globally. Its orientation has two possible characters per tag table. [Eight sparse integer witnesses](relations.json) contradict all remaining real angles.

## Evidence and limits

| Layer | Check |
|---|---|
| A · integral lift | [Binary geometry](space.py), [SAT](torsion.py), [left](left.log), [right](right.log), [matrix](matrix.py), [integer kernel](rank.cpp), [plate](Lift.svg) |
| B · finite first tags | [Guarded search](sector.py), [seven runs](sectors.sh), [based tetrahedra](finalrays.py), [plate](Faces.svg) |
| C · second directions | [Symbolic word filter](words.py), [symmetries](orbits.py), [direction test](planes.py), [coverage](coverage.log), [split test](axis40.log), [plate](Transport.svg) |
| D · direct angle contradiction | [Eight records](finish.log), [checker](finish.py), [weight search](find.py), [independent sign expansion](formal.py), [plate](Sums.svg) |
| Lean | [Local implications and arithmetic](Rigidity.lean), [axiom report](formal.log), [1,249 exact integer tests](SignedSums.lean), [odd sums](sums.log) |
| Native | [Generator](native.py), [program](Axial.obl), [Rust receipt](native.json), [independent evaluator](independent.log), [certificate](Axial.cert.lean), [166 checks](cert.log) |

The Lean files prove local lemmas with their hypotheses, the expanded integer identities and the generated native judgments. The geometry, reductions, SAT encodings, solver runs, C++ rank certificates and correspondence between generated terms and the problem remain outside Lean. In particular [planes.log](planes.log) has three inconclusive entries. [The coverage check](coverage.py) accounts for them by explicit symmetry and the separate split argument. An inconclusive return never proves impossibility.

Native replay uses the [shared runner](../replay.py) with its published core stand-in. A 64-row comparison checks the reversal-sensitive formula against direct prefix arithmetic. Dropping either correction or the polar term fails. Omitting the direction flags gives a collision. Four supplied rows check the span guard, including coincident lines. The runner inverts each of the ten judgments separately and rebuilds twenty Lean imports. As upstream, the checked certificate removes one unused unresolved StandardComplexity import. The program contains 21 read declarations and 661 occurrences of other, 21 of change and 152 of turn. These are text counts. The supplied rows do not authenticate physical input.

## Replay

Use the [parent toolchain and Git history](../README.md) with Python 3.12, NumPy 2.3.5, python-sat 1.9.dev28 including cadical195 and minisat22, g++ 14, Playwright and system Chromium, Cargo, Lean 4.15 on PATH and LEAN36 set to the absolute Lean 4.36.0 executable. Keep assertions on. Run from this folder.

- `bash verify.sh` reconstructs all local proof layers including the expensive searches. It also checks the prior upper construction. Allow multiple minutes and several GB for the search. Run [17](../17/verify.sh), [18](../18/verify.sh), [19](../19/verify.sh) and [20](../20/verify.sh) separately to regenerate upstream proofs.
- `bash verify.sh --receipts` uses logged search results and checks coverage, the terminal witnesses, Lean, native, viewer, links and upper construction. It cannot establish the logged UNSAT results by itself.
- `python3 -I finish.py` checks the final conditional contradictions using only Python and repository files. It does not run SAT. `python3 -I find.py` reconstructs the integer weights by a deterministic search. The first two records supply the twists independently checked in finish.py.
- `python3 -u dual.py` feeds the same geometric clauses from the final split test to both CaDiCaL and MiniSat. This cross-check shares the translation. Counts in the logs depend on versions and branching.

Open Lab.html locally. The five views cover the two rank tests, the tetrahedral comparison, the 2,513 active edge incidences, all eight integer witnesses and repeated-word distortion. The visualizations use exact records except the adjustable example of three unit directions and the schematic embedding of a four-vertex clique. The final panel compares the actual rebased word with two separate matrix controls. The rendered positions have no role in deciding feasibility. Use the SVG button to save any selected state.
