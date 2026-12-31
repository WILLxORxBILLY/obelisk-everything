# Every root changes

[Interactive atlas](pulse.html) · [50 · Physical criterion](REPORT-50.md) · [51 · Causal adversaries](REPORT-51.md) · [52 · Native and peer audit](REPORT-52.md) · [53 · Whole learning runs](REPORT-53.md) · [F1–F22 and 32 words](APERTURE-LEDGER.md)

**A zero product no longer excuses a missing visit.** Make the change of the actual receiving root supply the operand. Every accepted honest call then changes every requested position twice during forward service, once to obtain its resident and once to recover it on return. The two changes are each undone. An effective visit and its payload are separate tests on the same live state. A skipped silent arithmetic expression remains invisible.

This combines [Observer 40's original writable positions](https://github.com/WILLxORxBILLY/obelisk-everything/blob/225f074c895d445101ffad6134aeb665300441fb/new/observer-composition/REPORT-40.md) with [49's matching criterion](REPORT-49.md). The physical trust boundary is continuity of the held root versions through the actual arithmetic, before/during comparison and release. No receipt flag, stable route across calls, blank receiving bank or hidden elementary-frame index is an input. The public chart and local programs are supplied. Arbitrary movement of every observation point remains invisible.

## Exact reduction

Hold a basis of $n$ actual roots. Each current signal can make one return attempt to one destination. Replacing a signal uses that attempt. Any root with no attempt is unchanged. If all $n$ roots changed, counting forces a single delivery to each, irrespective of collision behavior. Test the actual difference at each recipient.

| What the receiver reads | Exact obstruction to source identification | Minimum signal dimension on the two pairs |
|---|---|---|
| Only whether each root changed | A directed cycle of positive alternative contacts | 6 and 8 |
| Its full change | Two current roles can send the same word | 3 and 4 |
| Its full change, with any of the preceding $L-1$ batches available for substitution | A repeated current word or a word shared with the replay stock | $\lceil\log_2(nL+1)\rceil$ if this fits the bank |
| Everything, with an unrestricted current copy or all observations relocated | The physical histories have identical visible versions | No finite solution at this cut |

The dimension counts the fixed span available to routed **actors** with the existing roots left in place. Checking a full word costs more local reading than a single hit. The accepted binary contact matrix still has rank $n$. Detailed proofs and the Hall condition for arbitrary signatures are in [50](REPORT-50.md). The native actor is recovered from a turn at the occupied root. The actor on the return leg changes the destination, whose difference supplies the operand to the subsequent product. An arbitrary old constant on a wire cancels by taking its change. An active writer can still make a new change from an old signal.

| A swap with all hits and the right product | An old signal with a good hit and the wrong word |
|---|---|
| ![Two swapped signals are rejected](evidence/pu-swap.svg) | ![A stale write hits but fails the word comparison](evidence/pu-stale.svg) |

[Honest zero output](evidence/pu-zero.svg) · [Same output with one omission](evidence/pu-omit.svg)

## Freshness has two different prices

At maximum width, 63 available nonzero signals serve 10 complete six-root batches. At eight, 255 signals serve 31 batches. Thus the earlier stock can cover at most **9 or 30 preceding batches** respectively. Reuse after that window needs actual expiry and an advancing controller. Restoring a previous phase while its old signals remain usable defeats it.

| Last disjoint batch | First repeat |
|---|---|
| ![Ten complete batches at rank six](evidence/pu-full.svg) | ![The eleventh batch exposes the first collision](evidence/pu-wrap.svg) |

For arbitrary active substitutions committed **before** a fresh private draw at dimension $d$, the optimal worst-case miss is $2^{1-d}$. At a given target just half the $2^d$ signals can hit. A uniform hitting signal meets the guessing lower bound. At the deterministic routing threshold, a single draw of $d-1$ shared bits suffices to obtain that uniformity and still exclude every current swap. At full width this gives $1/32$ and $1/128$. A responsive copy can instead pass with certainty. The draw and its protection are charged. Randomness cannot reduce a zero-error price in this finite model.

| Committed replacement | Choice after exposure |
|---|---|
| ![One of four hitting signals passes](evidence/pu-fixed.svg) | ![A responsive copy can always pass](evidence/pu-later.svg) |

For hit-only, route-only tests with a precommitted adversary, [51](REPORT-51.md) also proves exact miss $1/409$ and $1/16064$ at rank $n-1$ with a mixing circuit. [Directed cycle plate](evidence/pu-cycle.svg). This guarantee fails if an arbitrary saved pulse may be inserted.

## What the other sessions can use

* **Observer.** Current routes can change freely between calls. Which individual roots answered is relative to the continuing bank. Commissioning against complete relocation needs an actual external connection to each independently replaceable component.
* **Blueprint.** The optional scalar $g(M_1 2,4)$ on the same captured operands pins the frame type among E and U for two further turns per root and one scalar read. A commissioned type bit can reject frame drift, while two physical instances of that type agree. All 218 clean and coded twin queries were reissued using native rooted words. The remaining 1,513 log entries were cross-checked numerically. The [completed Blueprint 18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/88882ddb0a47443ea5cd85fbff47a9c43714c1f9/new/blueprint-quadratic/REPORT-18.md) adds 30 paired requests, all reissued with disjoint words in [53](REPORT-53.md).
* **OBL.** Independent enumeration of all 4,194,304 ordered tests at rank six recovers the sharp $27/64$ rejection floor for stable invalid calibrated products. A physically substituted correct product has zero numerical disagreements. The physical risk bound and the algebraic audit cannot substitute for one another.

![Scalar delivery and the later channel flip](evidence/pu-read.svg)

## A learning run can outlast its supply of distinct words

At rank eight the original paired-column learner can request 35 scalars. Only 31 complete disjoint batches fit. If every earlier pulse stays available for substitution, the exact probability of exceeding the limit is $88/35433$. Draw the first nontrivial selector uniformly from the even words. Then every branch fits in **25 calls or fewer**. [Proof, assumptions and all path probabilities](REPORT-53.md).

| Original policy | Even first split |
|---|---|
| ![Long branches use more than 31 batches](evidence/pu-long.svg) | ![All branches now fit](evidence/pu-short.svg) |

## Replay

Extract the archive and follow `START.md`. From `new/relational-origin` with `B` pointing at the absolute path of the supplied Rust evaluator, run

```sh
bash pulse/replay.sh --visual
```

The [script](pulse/replay.sh) uses Python 3.12, sha256sum and Lean 4.15.0, overridable with `LEAN415`. The pinned evaluator sources build with Rust and Cargo 1.90. The optional visual suite uses Python Playwright with Chromium and an optional `CHROMIUM` path. Omit `--visual` to skip that suite. The interactive HTML is self-contained. Playback time is never an input to the service. [Archive builder](direction/bundle.py) · [Source snapshot](heads-51.tsv).

| Evidence | Verified scope |
|---|---|
| [Pulse.lean](pulse/Pulse.lean) · [dependencies](evidence/pu-Pulse.txt) | Single-delivery equality including old or missing words, dirty differences and counting |
| [Root.lean](pulse/Root.lean) · [dependencies](evidence/pu-Root.txt) | Root turn, recovered operand, multiplication, undo and erasure of a silent letter |
| [Exact allocations](pulse/prices.json) · [counts](evidence/pu-prices.txt) | Hall subsets at all widths on both twins, simultaneous local tables, random matching factorizations, directed-cycle witnesses |
| [Native six](pulse/Root6.obl) · [native eight](pulse/Root8.obl) · [outcomes](evidence/pu-calls.txt) | 68 declared scenarios, full restoration checks and ten individual judgment reversals |
| [Bridge ledger](pulse/bridge.jsonl) · [counts](evidence/pu-cross.txt) | Source digests, reconstructed rooted calls, recorded flips and independent algebra checks |
| [Paired paths](pulse/paired.py) · [counts](evidence/pu-paired.txt) | All length probabilities and 30 additional scalar evaluations with no repeated signals within each run |
| [Visual regression](evidence/pu-visual.txt) | Twelve plates, all cases and calls, 178 allocation views, 112 challenge states and six viewport widths |

The general matching, rank, freshness and minimax proofs are written arguments. The programs model declared wiring and external issuance. They provide no independent observation of an external actuator, private randomness source or physical memory expiry.
