# 22 · Reversibility without a metric

**Ground in Obelisk research** · [Interactive laboratory](Lab.html) · [Sheet proof](Sheets.md) · [Complex exclusion](Complex.md) · [Station and trace proofs](Station.md) · [Alternating form](Alternating.md) · [Handoff](Handoff.md) · [Prior minimum](../21/Eight.md)

**Four versus eight remains open for unrestricted real linear actions.** Any solution has dimension divisible by four. The eight-dimensional signed table works. Even complex orthogonal dimension four fails. An unstable real four-dimensional solution would have to be absolutely irreducible, with rigid spectra on 4,320 based triangles, and either preserve an alternating form after normalization or reveal trace asymmetry on a return of at most 30 steps. No claim of global mathematical priority is made.

| Result | Exact check | Visual |
|---|---|---|
| 39 signed squares, 77 lifted edges | [Witness](w47.json), [geometry](sheets.py), [integer controls](columns.py) | [Boundary](Boundary.svg) |
| 40 rigid names, 345 other components admitting local signs | [Census](sheets.log), [Lean](Sheet.lean), [axioms](formal.log) | [Kernel ranks](Jordan.svg) |
| 18 independent rigid reads within the optimal station | [Recipe](station.py), [seeds](seeds.json), [log](station.log) | [Station](Station.svg) |
| Four 698-input charge-zero systems and one 1,040-input charge-one system | [Export](compile4.py), [hashes](compile.log), [evaluation](test_export.py), [log](test.log) | [Waves](Waves.svg) |

Open Lab.html offline. Select any face, delete it or reverse its weight. Compare representative Jordan partitions and every station return. Scrub the decoding waves independently on either charge. Every plate can be downloaded as SVG. The lab uses the exact certificate and schedules. The illustrative block partitions are hypothetical.

## Proof boundary

The [Lean generator](formal.py) uses commutative multiplication and 39 face hypotheses. Lean checks the full cancellation, Jordan count implications and small-dimension arithmetic. Geometry, the linear-algebra arguments, the transfer of prior computational proofs and feasibility of the exported systems are outside Lean.

[Native source](Sheet.obl) starts with the port and turn tests from 19, then evaluates binary incidence, supplied two-bit direction counts, an orientation fault and the odd-rank response. It uses the [generator](native.py), [Rust receipt](native.json), [independent evaluator log](independent.log), [Lean certificate](Sheet.cert.lean) and [166 statements](cert.log). The [shared replay](../replay.py) uses the pinned core stand-in, inverts each of ten judgments separately and rebuilds twenty imports. It removes the single unused unresolved StandardComplexity import as upstream. The supplied columns and counts are generated inputs. These are computational executions without an authenticated physical measurement.

## Reproduce

Use the [parent Git and toolchain instructions](../README.md) and [21 dependencies](../21/README.md). Use Python with assertions, Playwright and system Chromium for the viewer, Cargo, Lean 4.15 on PATH and LEAN36 pointing at Lean 4.36.0. Keep the pinned historical objects accessible. Run `bash verify.sh` here. It reports a temporary output directory with the five general SMT-LIB systems and four symplectic specializations (about 486 MiB total), native build log and rendered views. It checks the previous eight-dimensional table, class coverage and terminal contradictions, reusing the earlier finite exclusion runs. Rebuild the upstream searches separately with [21](../21/verify.sh) and its listed dependencies.

For geometry alone use `python3 -I sheets.py`. To write the real systems into an empty existing absolute directory use `python3 -I compile4.py /path/to/directory`, then `python3 -I test_export.py /path/to/directory`. Without a path the compiler hashes its output in memory. The evaluator parses the generated straight-line expressions at one deterministic test point modulo 1,000,003 per system. It checks scaled inverse products and both directions of all decoded edges, and compares the ordered nonzero residuals of all nonpivot faces. This catches transcription errors. The test uses arbitrary data and expects failed equations. It neither solves nor refutes the systems.

The [source pin and routing](Handoff.md), [62 heads](heads.txt), [historical sources](../19/Sources.md) and [actual grade construction](../17/Construction.md) locate the inputs. No changes to foundations or historical files are required.

For the self-dual subcase run `python3 -I alternating.py /path/to/directory` then `python3 -I test_export.py /path/to/directory --alternating` for the four [fixed-form tests](Alternating.md). These run automatically under verify.sh.
