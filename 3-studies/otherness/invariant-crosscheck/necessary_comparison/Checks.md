# Checks and limits

All new work is in this folder. The theorem names refer to [the derivation](README.md).

| Evidence | Exact scope |
|---|---|
| [Dependencies.lean](Dependencies.lean) | Port terms with equality branches. Proofs of the merger, sensitivity with explicit guards, live input obstruction and the first separating question for a discrete decision tree. |
| [Lines.lean](Lines.lean) | Guarded rational harmonic exchange, covariance under affine reparametrization, all within-line word equalities, the collision, its sharp Boolean augmentation and the obstruction to any common exchange homomorphism. |
| [Local.lean](Local.lean) | One actual extrapolation vote in normalized coordinates, including both degenerate inputs. Also the comparison of the raw and corrected values at the single write site. |
| [Verification log](verify.log) | Lean 4.36.0, single job, warnings fatal. The printed dependencies are confined to propext, Classical.choice and Quot.sound. Each module imports Obelisk.Recovery. |
| [network.py](network.py) | The circuit sees opaque handles. Arithmetic on addresses, loop counts, scores and labels is control logic. Port operations are exchange and equality only. |
| [audit.py](audit.py) and [run log](audit.log) | Independent exact rational semantics and expected states. The instrumented circuit compares the full event lists for equality before hashing them. Every exchange records all three equality guards, including redundant ones, and its input addresses. The checker additionally compares output handles, read labels, selected fault positions and strides. All tested transitions are inverted using the output only. |
| [causal.py](causal.py) and [wire evidence](causal.log) | Controlled substitution on one reference, healthy consecutive transitions, actual downstream use of the damaged port on tick 40, and comparison of writer and adjacent reference motions. |
| [view-check.cjs](view-check.cjs) | Exercises the interactive illustration in a simulated DOM across 3,640 view states. Layout test estimates text margins. No browser screenshot or physical interpretation of the drawing is implied. |

The 52-update equality audit compares one full tour of a persistent fault, 642,408 comparison answers and 144,820 exchange calls per run. The growing archive audit compares nine updates, 325,959 comparisons and 86,477 exchange calls per run. A clean pair with different row and column poles provides a separate eight-update check. The additional 1,248 trials cover 52 locations, four inputs at each location including a clean control, two labels and three families after an invertible projective chart change.

The general count for majority repair, projective chart argument, fault routing, inverse and induction connecting the program to the formal line profiles are written proofs. Lean does not execute Python or verify the whole compiler. The illustrative rational model is sufficient to disprove a universal assertion. It does not classify every possible exchange algebra or every way to encode the same archive. The 13 by 4 construction is a witness without a claim of optimal size. The detected proper endpoint is a property of the given repair law. No observer, route oracle, clock input, metric or coupling to gravity is used.

## Reproduction

Run from this directory. The checker uses the existing read-only libraries and the pinned environment in the neighboring study. It runs no build, native engine or prior fixture.

    ./verify.sh
    ./verify.sh full

The second command also regenerates the long exact audit in work/ and checks it against audit.log. The archived long run was executed independently as python3 -Bu audit.py. The integer reader uses a number of iterations proportional to the stored integer. This construction is about logical dependence and makes no practical storage or computational complexity claim.
