# What survives a hit?

[Interactive laboratory](partition.html) · [31 · Establishment](REPORT-31.md) · [32 · Probability](REPORT-32.md) · [33 · Split](REPORT-33.md) · [34 · Identification](REPORT-34.md) · [Prior results](SILENCE.md)

**A positive encounter can write a distinction. The same incidence that writes it specifies the actions that can erase it.** With fresh inputs a mark certifies a hit at the prepared boundary. To keep that reading, the composition must protect the distinction, for instance by turning the reference together with the payload. Nothing in the comparison equations chooses who was initially fresh, which commands will be issued, or how frequently.

## What follows from which data?

| Available data or demand | Sharp conclusion |
|---|---|
| Bare successful triples with disclosed coordinates | Even the full table leaves $(2^r+2^{r/2})/2$ plus partitions. Above rank two the universal additive lift has one extra direction, with no preferred reader. |
| Maximize the fresh input set that separates an optional hit from idle | The reference class must be the nonzero zeros of a plus refinement by [29](REPORT-29.md). This optimization is an extra requirement. |
| Known comparison and trusted role labels spanning $W$ | Unique exactly when $W^\perp$ has no nonzero singular point for a compatible chart. |
| Unknown nondegenerate comparison and all distinct unordered fresh makers of a mark | Exactly $r-2$ bits remain. Each further label in the mark’s silent hyperplane gives a linear constraint on its quotient by the mark. Two distinct complete sets of makers suffice. |
| Keep a common reading through arbitrary hidden turns, on every possible payload | Transport the partition by inverse substitution. Exactly $r$ reader bits for the operational classes. A single linear comparison probe needs an extra hyperbolic plane above rank two. |
| Positive compositions with every internal node marked | Pair fresh with fresh or marked with marked. At rank six through ten fresh leaves a fully reversible packet needs 45 bits at peak three. Successful recursive splits at peak two need exactly 192. |
| Complete a fixed roster of independent repeatable calls | A reusable all-seen answer costs one bit per label by [30](REPORT-30.md). An unobserved encounter may never fire. |

Here $r=2m\ge2$, $s=2^m$ and $N=s^2$. A mark has exactly $k=(N+2s)/4$ ordered fresh makers, indexed by exactly the $k$ fresh actors that erase it. At uniform independent fresh draws conditioned on success, every mark has equal probability, leaving $\log_2 k$ bits of maker entropy. The compression defect of all signed first-maker probes has rank $k-1$. Different independent preparations can give the same mark and erasure laws. With a common independent preparation, the hit rate together with the vector of erasure rates determines the preparation’s collision entropy exactly. [32](REPORT-32.md) gives the formula, the rank-four symmetry exception and the finite-word reading bound. The weighted experiment is a conditional prediction. There is no deduction of equal weights from possible turns.

### Try these tests

1. In the laboratory select **Bare hits**, then **Both pairs fresh**. The same algebraic equations leave ten charts in the first case and one in the second.
2. Use **After creation**, then actor **1**. A fixed reader loses the mark. The transported reader keeps it. **Try 1 → 4 → 5** restores the original partition while changing the physical reference.
3. At rank four use the singular plane at 0%, 50% and 100%. The first two choices give identical mark bars and erasure risk. Conditional maker entropy changes. At 100% there is no hit to condition on.
4. In the native specimen follow five left branches to 61. Join back once and follow the right branch to 4. Separately change the allowed size to compare the two packet widths.
5. In the last panel keep only 4 + 8. Toggle authentication of these extra inputs. The four laws agree on the success of that call. Only one calls both inputs fresh.

## Five vector figures

[Calibration](evidence/partition-1.svg) · [Reference motion](evidence/partition-2.svg) · [Hidden bias](evidence/partition-3.svg) · [Packet cost](evidence/partition-4.svg) · [One output](evidence/partition-5.svg)

## Scope and reproduction

[Starting survey](heads-40.tsv) · [Updated survey](heads-41.tsv) · [Replay script](partition/replay.sh) · [Journal](JOURNAL.md)

The baseline is `0d2e179a`. Observer 29 and Blueprint 11 have the same report bytes at the two surveyed revisions. Observer 30 adds the cost of acquiring positive evidence. The reports link the individual claims, Claude’s FAIR-LAW note, and the Dec 21 reconstruction. As in the [entropy weight experiment](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ebea478a/new/entropy-geometric-frontier-20261228/weight/README.md), an allowed reversible motion alone does not fix relative weights between classes.

From this directory, set `B` to the absolute path of the pinned Rust `obelisk-lang` described in [CHECKS](CHECKS.md) or the archive’s `START.md`. Set `LEAN415` to the absolute Lean 4.15.0 executable. Run `bash partition/replay.sh --visual`. Omit `--visual` to skip Playwright and Chromium. The standalone HTML has no network or build dependency. Tested with Python 3.12.14, Rust 1.90.0, Lean 4.15.0, Playwright 1.62.0 and Chromium 156. Override the Chromium executable via `CHROMIUM`.

* Lean checks the [transport](partition/Transport.lean), [lift](partition/Lift.lean), [translated counts](partition/Counts.lean), [difference-space and layout lemmas](partition/Packing.lean), and [residual shear](partition/Star.lean). The dimension, orbit, spectral, information and optimality arguments use written proofs. This is a partial formalization.
* [Lifted](evidence/lift-native.txt), [Interleave](evidence/interleave.txt) and [Stars](evidence/fresh-star-native.txt) run on the pinned interpreter. Each of 87 judgments is contradicted separately, requiring exit 2 and rejection at just that index. The native ten-leaf specimen realizes the 192-bit successful transfer. The 45-bit dense layout uses a tested Python inverse and Observer’s execution theorem. Its full gate stream has not been generated.
* [Bank](evidence/partition.txt), [law](evidence/partition-law.txt), [tree](evidence/tree.txt), [identification](evidence/fresh-stars.txt) and [visual](evidence/partition-visual.txt) checks are deterministic. The replay diffs every recorded result. No network or Git history is needed for those checks once the listed tools and binary are installed.
