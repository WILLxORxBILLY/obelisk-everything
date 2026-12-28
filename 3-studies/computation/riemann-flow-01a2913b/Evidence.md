# Evidence and reproduction

[Overview](Report.md) · [Interactive study](explorer.html) · [Last run](verify.log)

Run `bash verify.sh` here in the original workspace. No Lake build is used. The only project outputs are in this study. The pinned Obelisk core and the local compiler are called through the [existing launcher](../frontier-01a290db/native/launch.py) with its output redirected to [native](native/). Python 3.9, SymPy and Node are used. The isolated deps directory contains python-flint 0.6.0 for Arb interval arithmetic on the local Mac. The HTML has no external script or network dependencies.

| Check | Inputs and scope | Evidence |
|---|---|---|
| ξ | 48 consecutive integers and 48 primes, rigorous interval elimination. Eight synthetic even polynomials with exact root counts and rational pivots | [code](xi.py) · [log](xi.log) · [data](xi.json) |
| Fluid | Seven signed mode pairs, all 128 fields, two evaluations of the same cubic, nonlinear energy balance, triad expansion | [code](flow.py) · [log](flow.log) · [data](flow.json) |
| High-frequency obstruction | Integer packets and their negatives, 6 to 2,058 signed modes | [code](packets.py) · [log](packets.log) |
| Recovery | Minimum menus, all intervention classes and independent exhaustive checks | [code](engine.py) · [log](engine.log) · [data](result.json) |
| Translation | Native classes compared with half-period translates. Rank checks through 4,630 conjugate pairs | [code](translation.py) · [log](translation.log) |
| Phase extraction | Scalar offsets evaluated on all 256 translation-fixed quarter-turn inputs | [code](phase.py) · [log](phase.log) |
| Interactive display | Script execution on all tested settings, plus visual inspection of static captures | [generator](display.cjs) · [preview](preview.png) · [flow](flow.png) |

The two native executables have different roles. The core computes probe and memory results. The local compiler independently receives the 11 minimum-panel cases. Each of the 14 core requests has a saved result, expected-digest request and replay receipt. The verification compares digests and returned values. The eight synthetic functions have identical four-sample records, checked as fractions before encoding as one observation class. The native ξ result concerns this finite family. The actual ξ interval computation and infinite index proof are separate.

The [history](../observatory-20261219/reconstruction/lineage.md) connects early fluid questions to later debates about axes. The older [non-transfer warning](../../obelisk-v7/research/v7/codex-sources/worktrees/dynamism-readout/obelisk-v3/theory/DEAD_ENDS.md) concerns other models. Neither is a theorem about these two problems. The previous [four-sector study](../selection-01a2913b/Report.md) motivated testing both instantaneous and reusable records. Mathematical source links and precise assumptions appear beside the arguments in [Riemann](Riemann.md) and [Flow](Flow.md). The infinite proofs are written arguments. They have not been formalized in Lean. The controls do not certify a zeta zero or simulate a fluid singularity.
