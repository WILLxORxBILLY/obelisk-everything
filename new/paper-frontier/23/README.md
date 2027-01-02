# 23 · A four-dimensional controller would have to distinguish reversal

**Ground in Obelisk research** · [Interactive lab](Lab.html) · [Full symplectic proof](Symplectic.md) · [Fan lemma](Fans.md) · [Real coordinate reduction](Atlas.md) · [Minimal reuse failure](Reuse.md) · [Handoff](Handoff.md)

**The real symplectic branch is closed.** On the six mounted charts, even exponentially growing four-dimensional reversible linear maps cannot meet the negative-square task if their normalized charge-zero loops preserve a nonsingular alternating form. Combine this with [22.2](../22/Complex.md) and [22.4](../22/Station.md). Any dimension-four solution has **no invariant nonzero bilinear form** on those loops and a **trace-asymmetric return at grade 52 of at most 30 transitions**. Absolute irreducibility rules out degenerate forms and the symmetric and alternating parts of an invariant form are invariant.

**The unrestricted real minimum remains four or eight.** The [dimension theorem](../22/Sheets.md) rules out every intervening value. The [signed construction](../17/Construction.md) attains eight. Neither a real four-dimensional construction nor exclusion of the whole trace-asymmetric branch follows from this checkpoint.

## The obstruction

The two five-letter families force a plane decomposition or a complex structure in the symplectic case. The difficult part is preserving a single choice through the mixed moves. The orientation signs of real half turns give fifteen equations in which every triangle variable cancels but the required signs have odd sum. This forces transport across at least three of five core pencils. On that smaller menu, two linked returns must both have zero transport period. The resulting two-plane anticommutation is impossible.

| Experiment | Reproducible evidence | Static plate |
|---|---|---|
| Remove any row of the odd dependence | [Generator](octa.py), [proof](Fans.md) | [Fans](Fans.svg) |
| Try to avoid all paired zero periods | [Cuts](cuts.json), [geometry](checks.py), [full enumeration](audit.log) | [Links](Links.svg) |
| Compare the five concrete product examples | [Rational verifier](atlas.py), [results](atlas.log) | [Kernels](Bridges.svg) |
| Recover all 2,513 active maps and flip signs | [Schedule](recipe.py), [counts](recipe.log) | [Recovery](Recovery.svg) |
| Try to reuse negative-determinant blocks around a pentagon | [Characters](colors.json), [cycles](reuse.py), [results](reuse.log) | [Pentagon](Pentagon.svg) |

Open Lab.html offline. The square fan is a rotatable incidence model. The controls select actual IDs, bit assignments and decoding waves. Each view exports SVG. The [browser checks](viewer.py) compare all 250 kernel cells, all 26 single-failure witnesses, 30 fan states, 14 wave positions and 32 pentagon assignments. They check downloads and narrow-screen layout.

## What survives

[23.2](Atlas.md) gives a finite family of real semialgebraic tests with at most **160 continuous input coordinates per case** on charge zero, down from [698](../22/Station.md). This is a parameter bound. The number and size of the tests can still be large. The point verifier treats exact rational input and does not perform real elimination. Two of five sample pure tables fail the linear tests. Three specific extensions of the others fail sign consistency. The [pentagon](Reuse.md) shows why testing every set of four linked returns separately can also give a false positive. Its minimality concerns that fixed choice of tensor tags.

The decoding schedule uses 14 oriented returns in tree frames and 50 mixed edge representatives. At dimension four this would be 1,024 raw scalar entries. Its 2,315 pivots require two dense products each plus inversion and sign handling, followed by 9,635 other face checks. These inputs assume calibrated frames. The [single-station optimum](../22/Station.md) remains 62 exact whole maps and 187 transitions on this charge. With those maps available, the prior trace search needs at most 16,120 comparisons. No finite precision margin, physical preparation, authentication, selection, or free reversal of stored experimental records is inferred.

## Verification boundary

* [Forced.lean](Forced.lean) checks two Boolean contradictions and the fan dependence by decision procedure. [Axioms](formal.log) include Lean.ofReduceBool on the two larger decisions. [Pentagon.lean](Pentagon.lean) checks the transitivity step with [no axioms](pentagon.log). [Independent Python](audit23.py) verifies the geometry and exhausts both reduced period tables. The representation theory, real signs, parameter bounds and attachment of the Boolean formulas to the mounted geometry are written mathematics with computational checks. They are outside the Lean formalization.
* [Compass.obl](Compass.obl) retains the port and turn controls, evaluates the supplied fan incidences, tests the odd right side and checks the three-link collision by otherness, change, force and derive. [Generator](native.py) · [Rust receipt](native.json) · [independent evaluator](independent.log) · [Lean certificate](Compass.cert.lean) · [166 statements](cert.log). The [pinned replay](../replay.py) uses the core stand-in, omits the unused unresolved StandardComplexity import and checks the inversions of all ten judgments. These are executions on supplied data.
* With the history objects in the [parent checkout](../README.md) and [upstream dependencies](../21/README.md), run `bash verify.sh` here. Use Python with assertions, SymPy 1.14, Playwright and system Chromium, Cargo, Lean 4.15 on PATH and LEAN36 set to the Lean 4.36 executable. The script reports a temporary directory for renderings and native logs. It rechecks the eight-dimensional table, sheets, station and trace controls. The previous symmetric exclusion uses the [earlier computational proofs](../21/verify.sh), whose large searches are separate. No mathematical priority claim is made.
