# 12 · What survives the next call?

[18-page report](Notes.pdf) · [Print source](print.py) · [Interactive atlas](atlas.html) · [Dependency diagram](map.svg) · [Proof controls](Law.lean) · [Native carrier](Carrier.obl) · [Replay](verify.sh) · [Head snapshot](upstream.txt) · [Research index](../README.md)

Follow-up to [11](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a8bff118f38e67b59f3306db390cf6369753109/new/paper-frontier/11/Glue.md#L3-L21) and the [shared experiment](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d6130fd885585d265fcab542095295302018416b/new/joint-acquisition-frontier/NEXT-WAVE-2111.md#L5-L33). The main test is whether one installed choice can survive every required continuation. The answer depends both on what is left on the carrier and on what a later question can legally expose.

![Dependencies](map.svg)

## Proof and counterexample ledger

| Result for review | Proof, data and controls |
|---|---|
| Common product, two forms, named actions, marks and inverse paths. Exact ambient minimum with free completion. | [Carrier](Carrier.md), [binary construction and Origin parity controls](core.py). |
| Shared residual rank and duals. Three calls decide the quotient-lift problem with a unit edge. Every pair can work while their triangle fails. NP-completeness without the record versus two-coloring with it. | [Roles](Roles.md), [exhaustion](closure.py), [census](census.json), [Gram](joint.svg), [trace](trace.svg), [weighted partitions](mass.svg). |
| All shortest lifts with a unit edge. Six calls are sharp for connected demands. One exceptional third role defeats global duplication for disconnected diagrams. Polynomial validation by lifted reachability. | [Wider theorem](Wide.md), [enumerator](wide.py), [tables](wide.json), [late failure](delay.svg). |
| Exact reuse of the radical in a reversible roster meter with three extra ticks. Six slots on one 22-coordinate profile. Losing the role at an ambiguous unit cut raises auxiliary cost from 16 to 18 for state recovery. | [Boundary](Boundary.md), [joint echo](echo.py), [execution](machine.py), [traces](machine.json), [meter](meter.svg). |
| Legal questions can give a 3 versus 4 separation. Four supplied forward advances, or immediate compulsory refusal, force 13 in both models. | [Contexts](Contexts.md), [coloring and cycle](context.py), [pair witnesses](context.json), [conflicts](conflict.svg). |

## Experiment and evidence

In F12 terms the input X is the installed base, captured active phase, declared roles, available actors, actual references and, for the meter, a classified stream. S consists of the available queries including stipulated permission reads. T asks for product agreement, calibrated hits, a fair descending label and, where contracted, exact terminal roster acceptance. A consists of supplied common contacts, issued turns, comparisons and declared inverses. C is the chosen resource, distinguished throughout as comparison dimension, label capacity or charged actions. The cases share the same base comparison when stated. The Yu–Oh subgame restricts the source. It uses fresh projected advances. The dirty role test retains the actual residual. Neither provides a physical right to initiate a call.

The preliminary chart criterion, Blueprint length theorem, Origin refinement, entropy packet and nonlinear records, Papers monitor bound and legal-context coding are prior inputs linked in the proofs. Hyperbolic completion, polynomial lifting, automaton refinement, graph homomorphism dichotomy and orthogonal representations use established mathematics. The joint laws and examples are deductions here, with no literature-priority assertion. No simulated test authenticates an actuator, original identity, complete event boundary, timing or quantum hardware.

* [Standalone Lean](Law.lean) verifies the anchored split implication for arbitrary vertex types, integer pricing equivalence, both clock updates, Q under D and the two concrete failures. [Axiom report](law.log). The all-block enumerations are exact executable Python proofs. The general geometric, capacity and complexity arguments are written proofs.
* [Native generator](emit.py), [result](native.json), [certificate](Carrier.cert.lean), [axioms](cert.log). Six judgments including two non-determination tests, each also inverted separately. The actual carrier operations are binary comparisons and actor turns. The schedule, initial preparations, input cases and diagnostic probes are supplied. No compiler-correctness claim.
* In a repository clone with the [pinned commits](upstream.txt), set LEAN36 to the executable path for Lean 4.36.0 and run **bash verify.sh** here. CPython 3.12, Cargo 1.88, Playwright with system Chromium and the [locked native recipe](../README.md#reproduction-and-proof-scope) are used. [Shared replay](../replay.py) builds the compiler with the documented comparison stand-in and checks 20 imports and 36 statements after removing the single unused unavailable StandardComplexity import. [Visual replay](plates.py) regenerates the [offline page](template.html) and seven SVG exports. The archive does not bundle toolchains or Git history.

## Next questions in order

1. Find a dimension-independent cutoff or a growing lower bound for arbitrary disconnected shortest-lift diagrams. The polynomial witness bound is sufficient.
2. Extend the moving-meter construction to general deadlines, and price terminal decision alone at a lost-reference cut where only a strict subset of offsets occurs.
3. Price joint actor preparation, compulsory capture and reversal in a physically bound installation. A copied record and an unobserved additional contributor remain separate obstructions.

**Replay record.** On the isolated continuation of 1a8bff11, **bash verify.sh** exited zero with Lean 4.36.0, CPython 3.12.14 and Cargo 1.88.0. All seven standalone declarations printed their axiom reports. No sorryAx or errors occurred. The native judgments, all six separate negative controls, byte comparisons, restricted certificates and exact enumerations passed. Visual controls covered 27 block views, 3,456 three-call traces, 18 partitions, 136 meter settings, 130 context settings and 2,176 six-call traces. The link audit resolved 182 heads, 257 pinned links and three archives. Use **python3 -I print.py /tmp/Frontier12.pdf** with Pandoc, Inkscape, XeLaTeX and Liberation fonts. Proof links in the PDF use c1d12ec8f8b2dcf1a70d57aca039f2ba00f1c910.
