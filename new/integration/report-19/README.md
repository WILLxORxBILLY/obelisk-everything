# Integration 19 · Exact decisions from noisy binary trilinear queries

[Interactive atlas](index.html) · [Proof of acquisition](03-global.md) · [Terminal upper bound](02-certificate.md) · [Terminal lower bound](07-pairs.md) · [Replay log](certificates/replay.log)

A proposed answer has only two possible verdicts. **Even this yes-or-no test costs quadratically many scalar queries** when it must distinguish one specified orthonormal frame from every other frame. The proof finds a family where a scalar can compare three edge labels at once. The questions that exploit this geometry attain the exact clean bound on that family.

## What the decoder receives

Fix an unordered orthonormal basis $F$ in a public binary chart of rank $r\ge4$ before sampling the decoder's random tape. Each question chooses three vectors and receives one bit
$$
 C_F(x,y,z)=\sum_{f\in F}(f^tx)(f^ty)(f^tz)
$$
possibly flipped. The same $F$ applies throughout. Any $T$ answers can be flipped, including consecutive answers and repetitions. The algorithm knows $T$. Choosing vectors is unrestricted. The budget counts individual binary answers, including every component of a coded batch. These are abstract mathematical experiments.

| Task | Optimal order of scalar cost | Guarantee |
|---|---|---|
| Acquire the promised frame | $\Theta(r^2+T)$ | Worst-case expected cost, polynomial expected computation, zero incorrect returns |
| Verify a supplied frame from scratch | $\Theta(r^2+T)$ | Deterministic fixed list for the supplied candidate, lower bound even with feedback |
| Learn an arbitrary stable symmetric trilinear form with the same diagonal and unit | $\Theta(r^3+T)$ | Worst-case, polynomial computation |

For acquisition one bounded attempt uses $O(r^2+T)$ questions and random bits. It can end inconclusively. For each fixed frame at least half the tapes succeed against **all** permitted flip patterns simultaneously, including patterns chosen with knowledge of the tape. Thus $j$ independent attempts leave at most $2^{-j}$ probability of no answer. No deterministic quadratic deadline for polynomial-time discovery is asserted. For stochastic noise of full support absolute finite certainty is impossible. [§03](03-global.md) gives a separate small-error guarantee under conditional flip probabilities bounded away from one half.

## Exact results

Set $d=2T+1$. The fixed verification column concerns one proposed frame under the frame promise. The two identification columns concern all unknown frames at that rank.

| Rank and budget | Adaptive identification | Fixed identification | Fixed verification |
|---|---:|---:|---:|
| 4, any $T$ | $d$ | $d$ | $d$ |
| 5, any $T$ | $3T+3$ | $\sum_{i=0}^3\lceil d/2^i\rceil$ | $\lceil5d/4\rceil$ |
| 6, zero | 5 | 5 | 3 |
| 6, one | 9 | 9 | 6 |
| 6, two | **12** | **13** | **9** |

At rank six the fixed verification price for *every* budget is $\max(3,1+\lfloor5d/3\rfloor)$. For general ranks put $m=\lfloor r/2\rfloor$, $k=\binom m2$. Every always-deciding exact verifier needs at least $2T+1+\lfloor k/2\rfloor$ calls in the worst case. On the $2^k$ paired frames of §07, $1+\lfloor k/2\rfloor$ is sharp at $T=0$. The leading constant for unrestricted verification remains open here.

## How the proofs fit

~~~text
Stable frame promise
  ├─ projections → packed product codes → path checks → weighted backtracking
  │                                                       ↓
  │                    one-point functions → fixed test of the proposed frame
  │                                                       ↓
  │                                            correct return or retry
  ├─ paired axes → quadratic restrictions → binary parity → verification lower bound
  ├─ finite scalar incidence → decision trees and distance certificates
  └─ two frames + common reversible letters + missing letter acts as identity
                                      → exact space for completion and decision
Removing the frame promise leaves a cubic-dimensional calibrated family.
~~~

1. [Audit and promise](01-audit.md) reproduces the pinned checker byte for byte and compares two exact slice recurrences. It separates frame recovery from learning or validating arbitrary tensors.
2. [Deterministic terminal test](02-certificate.md) uses a unique leading pole and binary coordinate expansion. Its general uniform construction invokes published algorithms for one-point spaces. The executable implements a rational-line variant through rank 42, tested at ranks 4, 6, 8, 10 and 12. The general tower construction is a written proof.
3. [Corruptions anywhere](03-global.md) proves a sliding-window lower tail, tests all earlier projections in one form and charges delays by actual damaged bits. It credits the product code and the independent private-randomness walk.
4. [Small ranks](04-exact.md) derives the all-budget laws and the rank-six adaptive tree. [Fixed length twelve](06-twelve.md) excludes every panel of that length at two flips. The 13-query list has minimum distance five over 496 pairs.
5. [Reversible decision record](05-record.md) proves an additional, conditional result. For two frames, identity on omission, reply-only reversible updates, payload size $b$ and deadline $q=2T+1$, completion plus exact identification costs $b(q+1)(q+2)/2$ points or dimensions. This is a different resource from the scalar count.
6. [Paired family](07-pairs.md) gives the feedback converse and an exact triangle construction. At rank 14, for example, eleven queries suffice within the paired family of $2^{21}$ frames. They also give a lower bound of eleven for the full clean problem.

## Inspect and replay

The [atlas](index.html) works offline. Choose a frame and two error positions. The decoder sees only the delivered bits. In the last panel, move the question slider to see which edge labels are forced and how many compatible paired frames remain.

[Decision tree](figures/01-tree.png) · [Distance and exclusion](figures/02-fixed.png) · [Exact prices](figures/03-prices.png) · [Rejected proposal](figures/04-walk.png) · [Growth rates](figures/05-scaling.png) · [Corrected split](figures/06-walk.png) · [Paired geometry](figures/07-pairs.png)

Two finite stress tests replace whole valid batches. At rank six, 64 substitutions produced a wrong split caught by 24 discrepancies in 128 checks. At rank eight, 1,764 flips produced a wrong proposal rejected with 10,952 discrepancies. Both runs recovered the original frame. The short schedules illustrate the failure modes. Only the clean rank-four control uses the full conservative schedule. The probability claims come from the proof.

From this directory, keeping the adjacent report-18/packet files in place, run

~~~sh
bash verify.sh
bash verify.sh --render
~~~

The second command includes the first suite and regenerates the seven plates. The replay used Node 24.22.3, Python 3.12.14, g++ 14.2 with C++20, Lean 4.36.0 with Std, Bash and coreutils. Rendering also requires Python Playwright and Chromium. The [certificates](certificates/) include exact JSON data, dependency hashes and logs. The Python scripts recompute and compare the JSON. The C++ enumeration uses no external solver. The atlas build checks the embedded data against those files.

[Acquisition.lean](Acquisition.lean) and [Pairs.lean](Pairs.lean) check 26 supporting statements including the all-budget play potential, charging inequalities, distance rounding, triangle identities and binary parity steps. The general probability, function-field, combinatorial and dimension arguments are written proofs. The finite exclusions use reproducible exhaustive computation. The atlas checks all 2,528 rank-six frame and error-position combinations against the decision-tree histogram, including positions after early stopping.
