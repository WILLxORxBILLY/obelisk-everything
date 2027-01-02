# Scope and reproduction

[Study](Study.md) · [Interactive experiments](index.html) · [All verified sources and hashes](proof/verified)

The three requested independent readers ran on gpt-6.2-sol. They investigated the [star](port/Port.md), [unbounded support](growth/Growth.md) and [physical studies](physics/Bridges.md). The present integration adds the autonomous selector, its exact gate count, the two-register projective construction, their joint .obl realization, exact return counts, finite comparisons and visualization.

The [current session ledger](proof/session.tsv) records the path, digest and message locations at the initial cut. I scanned the local rollout, indexed its 190 user and assistant records through that point, reviewed earlier questions, results and corrections, and checked the current implementation and named sources. My prior [session concordance](../overlap-order-01a2915b/Concordance.md) and [16-thread index](../overlap-order-01a2915b/Reader.html) give the earlier lifecycle. The parallel updates include [positive actors](../necessity-29078/Read.md), [the endogenous fold](../generated-29078/Read.md), [history versus future state](../history-replay-29159/README.md) and [frame tests](../frame-query-01a290db/Result.md). This is a targeted audit and does not claim line-by-line proof verification of every related session.

## What ran

* Seventeen paired canon and closed-route searches are in proof/. Relevant prior obstructions include [fusion with no persistence](proof/closed-memory), [triangle calibration](proof/closed-angle) and [incompatible local cone readings](proof/closed-seed). The present result specifies the feedback, permits exact changed endpoints and proves distinguishability by a future bit. [499 earlier pinned requests](proof/replays) matched the previous ledger.
* [verify.py](verify.py) rechecks 13 executable .obl programs, 282 judgments in total, including the prior [all-32 program](../overlap-order-01a2915b/Core.obl) and three existing gravity programs. The dictionary matched the [v3-sovereign snapshot](../overlap-order-01a2915b/dictionary.json). The negative tests count as successes only on the requested refutations. The previous [first two-product guess](proof/choice-diagnostic.json) failed because a one-product implementation existed. The corrected [Choose.obl](Choose.obl) checks that construction.
* The five checked core requests in native/ cover [projective reflections](native/exchange.receipt.json), [choice](native/selection.receipt.json), [finite quotients](native/cycles.receipt.json), [minimum repair](native/distinguish.receipt.json) and [stochastic dynamics](native/shadow.receipt.json). The local compiler independently recovered both panel minima. [Growth](growth/Verified.json) contains the binary-line comparison and its separate receipt. Core operates on the supplied finite instances. The exact rational chart and induction describe the unbounded model.
* [F19 search and splices](port/verify.py) independently verify the 58 native crossing outputs. [Choose](Choose.json) is an inductive-domain test. Its rows are sorted, with all possible current configurations of the specified orbit represented. [Transfer](Transfer.json) uses signed six-bit addresses over 32 test inputs. [Coupled](Coupled.json) checks the 512-row product and [joint.py](joint.py) independently compares every next bit. [The replay](events.json) uses Python to iterate the same current-dependent rule and [the analytic check](verify.py) compares each release to the closed formula. No global clock is an input. The host repeats the recurrence and generates finite proof obligations. The .obl interpreter is not an infinite allocator or an executing physical device.
* [Frozen three-register baseline](proof/capacity.log), [rational angle reconstruction](proof/angles.log), [five-circle ranks](proof/circles.log), [signed defect, triangular shadow and curvature](proof/optical.log) were recalculated. [Defect.obl](Defect.obl) tests the support of the three-site signed square via its intermediate-bit coefficients. [optical.py](optical.py) directly multiplies signed matrices for N=1 through 5. The all-chain theorem is [DefectShadowAll](../../obelisk-v7/core/ObeliskV6/Bridges/DefectShadowAll.lean). No new Lean compilation, hardware test or independent physical measurement was performed.
* [Programmatic checks](test.cjs) exercise all 35 displayed contact states, 528 plots, 15 matched sizes, six tidal observation settings and five velocity planes. The HTML is offline. Angles, projections and interpolated figures use floating point for display. The claims depend on exact calculations and written proofs. [Preview](preview.png).

## Language concordance

The [32 definitions](../overlap-order-01a2915b/Words.md) and [20 grouped complexity entries](../overlap-order-01a2915b/Complexity.md) retain the implementation's actual meanings.

| Operations | Use and limit |
|---|---|
| model, port, line, case | Declare each finite problem. Port identity and currently transported comparison profile are separate. |
| bit, read, compare, other, change, branch | Compute the flags and outputs. XOR is fusion of binary profiles. A signed arithmetic change in the address chart is implemented by explicit gates. |
| turn, braid, witness, compose | Test genuine junctions and move the charge. A fixed position and its changing occupant are separate observables. |
| produce | The prior restricted hypothesis is removed from the new payload transport. |
| word, enact | Signed phases need a chosen operator realization. They are exercised in Core.obl. A classical traversal does not prove a coherent sign lift. |
| covers, force, perp, derive, cancel | Detect collisions, classify an attained fibre, separate opposite cases and test affine obstructions. Force concerns support, with no probability distribution implied. |
| build, encode | Gate cost for the selector differs from width of an added tag and cost of acquiring a panel. |
| compile, reuse, reversible | Check equivalence under future interaction. Native Core closes finite partitions. Invertibility of a full state alone does not imply closure of its observation. |
| switch, decide, perp_inf | The general definitions and finite checks are retained. A finite trace cannot by itself establish asymptotic hardness or eventual agreement. This study supplies its own orbit proof and running-time analysis. |
| prove, refute | Request positive or negative interpreter judgments. No interpreter receipt is counted here as a kernel-checked general theorem. |

## Run from the study directory

The expected files and hashes are already present. The scripts below use the local evaluator and read-only core installations. Python with SymPy and Node are required.

```sh
export PYTHONDONTWRITEBYTECODE=1
python3 port/verify.py
python3 growth/check.py
python3 run.py
python3 close.py
python3 joint.py
python3 optical.py
python3 angles.py
python3 verify.py
python3 build.py
node test.cjs
```

The gravity residue receipts already on disk are compared with fresh evaluator outputs in verify.py. The three-register and scan baselines can also be rerun using python3 proof/capacity.py and python3 ../gravity-five-circles/verify.py.
