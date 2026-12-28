# Evidence and reproduction

[Main conclusions](Synthesis.md) · [3D viewer](Fork.html) · [Screen counts](scope.log) · [Coverage by segment](coverage.tsv)

## Scope

At 03:20 Chicago on 18 December, the file screen covered all 718 locally visible rollout files under the sessions and archived_sessions trees. That includes 329 Zstandard files and 30 archived files. The two counts can overlap. [Screen code](screen.py) and [counts](scope.log) reconcile the files with 709 state IDs, 694 history IDs and 181 desktop index IDs. No ID in any of those sets lacked a file. Nine history-only continuations account for the gap from 709 to 718. The inventory count was unchanged on a later spot check.

This is a breadth screen of visible user and assistant answer text plus workspace metadata, with targeted history checks and current file inspection. The 708 broad Obelisk tags include workspace matches and inherited context. 576 segments were flagged as subagents. 22 files yielded no visible user or final message to the extractor. The 4,677 extracted answer slots contain handoffs, repetitions and inherited responses, with 3,896 distinct whitespace-normalized strings. No voting or claim of 718 independent experiments. Active threads can change. No claim of full manual reading, coverage of unavailable machines, or rerunning every theorem. The coverage table deliberately contains no message text.

Earlier [December 16 reconciliation](/Users/will/Developer/obelisk-v6-wt/session-review-2026-12-16/Review.md) and the [December 17 joins](/Users/will/Developer/obelisk-v6-wt/minimum-recovery/SESSION-JOINS-2026-12-17.md) supplied signposts. The current results and their precise hypotheses take precedence. The source comparison is in the [main report](Synthesis.md). All work here is in the NIST study. The shared checkouts and both native packages stayed read-only.

## What was actually checked

- Read the route guidance, core primitives and recovery theorem, then queried the canon and closed routes. [Query extracts](routes.log) and [access checks](access.log). The new route asks which **other** stored observations a decoder may access. The depth remains two. The test does not assume that a table of histories stays small as depth grows.
- [Previous fixtures and independent input audit](fixtures.log) cover the 713 positive transitions, 1,230 directions, 512 carry inputs and raw-data comparison. [Previous report](../REPORT.md) supplies the performance measurements. No new CPU or peak memory comparison is claimed in this review.
- Fresh scratch replays include [completion tests](checks/continuation.log), [observer acquisition](checks/acquisition.log), [17,282 labeled relationship states](checks/inner.log), [spin and composite checks](checks/tomography.log) and [public-noise optimum](checks/law.log). The last check verifies the numeric value. The stronger statement about every optimizing instrument comes from the separate source argument. [Guard controls](checks/guard-positive.log) and [SAT runs](checks/guard-negative.log) are computational checks separate from Lean.
- [Lean file](Probe.lean) and [output](lean.log) check the guarded memory specialization, the criterion for one record-dependent measurement of a single-valued target, recovery of an arbitrary function from the coherent singleton table with positive known coefficients, and the shared-choice criterion for a restricted controller. Only propext, Classical.choice and Quot.sound occur. These are general implications. The experimental data and enumeration are outside the kernel. One file was checked with the shared cache and no Lake build.
- [Full-table decoder](recheck.py), [outputs](global.json), [bounded execution manifest](audit01/manifest.json), [validation](validate.log). Validation covers input hashes and the recorded execution. It is a self-check. The decoder reads old columns, mask identities, order and desired coefficient rows. The external comparisons read the reference weights and new sums. Giving it fresh target coefficients is essential. For empty old sensors it never fills an unknown weight with the true value. The table stores every eligible singleton in both datasets. The complete table guarantee applies only where all masks derive from the same underlying weights.
- [Native finite replays](native.log) and [conditional results](conditional.log) use the unmodified 549,248-byte Swift engine, SHA-256 257b04c06e7812ac9638a93f75cfdd4458a9a9d1ffbdc0fe9fad70c3c322c00e. [Requests, results and checked repeats](native/) contain expected-digest replays. The engine compiled and applied decoders on all frozen B → C nonempty leaves and the 43-case forced repair. For conditional tests, the host partitions by old record. To meet the 12-probe interface it collapses cuts having identical separation sets on conflicting pairs and drops empty sets. This preserves the exact cover minimum. 12 of 15 routing wins had no ties and were also replayed this way, along with the optimal leaf. The three tied cases use the independent integer checks below. The [two explicit controller tests](rule.log) supply a single conditional count column computed by the host. The native engine verifies a repair of one and applies the decoder. The host supplies candidate sets and search comparisons. This is not a claim that a native autonomous scheduler exists.

## Why the aggregate counts cost 358

For an isolated block let z be an arbitrary vector of nonnegative integer multiplicities. Let R be the old sensor rows, D the new selected rows. A set of aggregate threshold rows Q suffices exactly when the row space of the stack R,Q contains D over the rationals. Sufficiency follows by evaluation. On failure, a rational null vector killed by R and Q but visible to D gives two indistinguishable integer multiplicities after clearing denominators and separating signs. In the worst case adaptivity cannot lower this particular cost. Choose one integer null witness per insufficient subset. There are finitely many. At a single sufficiently large strictly positive z, every one of these perturbations stays nonnegative. If the adaptive strategy stops there with an insufficient subset, the corresponding perturbation follows the same transcript.

In increasing A order, transform each row f to (f₀, f₁−f₀, …). The thresholds plus total become the coordinate basis. On the unmeasured columns of the transformed rows there must be a linear map carrying the old coefficients to the new ones. Charge one per remaining column. A zero old column with nonzero new coefficient must be measured. Proportional combined columns can all be kept or all charged. Branch on a group. Either pay for it or impose its equation by eliminating an old pivot in every other column. The recursion covers both cases. Once the cost of keeping is no larger than the price of paying for that group alone, pruning is exact. The returned measurements are independently rank-checked. For B → C the optimum never uses total. For A → B a separately paid total is essential in 18 contexts with no old sensor and a missing first coefficient. Networks use enumeration of actual masks. Each transition conditions on the **original** prefix, not on a simulated history accumulating all substituted threshold readings.

[Algorithm](access.py) · [Totals](access-results.log) · [Tomography queries](counts-access.json) · [Network queries](networks-access.json)

## Why the local policy comparisons are sharp

[Finite scan](finite.py) groups original leaves within a context by their whole old vector. It also groups synthetic relocations within a known leaf by the corresponding updated vector. Exact loss and the deterministic tie-zero guess are stricter than allowing any optimal guess. [Independent margins](actions.py) examine every opposed pair directly, using the original target masks. For each bit, optimal guesses form a singleton or both bits on a tie. A group has a common word exactly when no bit is strictly forced both ways. A relocation changes a margin by at most two, so when all original absolute margins are at least two no strict reversal is possible.

A precommitted list must hit the set of cuts separating each conflicting pair in every class of that leaf. The exact recursion chooses an uncovered pair and tries every cut separating it. The adaptive recurrence within each observed class takes zero for compatible groups, otherwise one plus the smallest worst child depth over splitting tests. [Second enumeration](routed.py) rebuilds every reported ambiguous leaf from the shuffled bytes and checks all singleton and two-cut solutions by direct enumeration. Empty cases, notional moves, tied bits and duplicate cases are handled explicitly. [Results](menu.json) · [Selected histories](cases.json) · [Tally](actions.log).

[Tree search](guard.py) enumerates 93,258 tomography and 14,685 network plan descriptions including stopping and some redundant descriptions. It checks the nominal incumbent score in every context and then minimizes subject to no conflicting leaf. [Search results](guard.log). All counts across leaves are scenario counts, not independent samples, error bars or estimates of future drift. The additional aggregate count reads an entire block. It is not a third binary observation on an individual shot.

## Reproduce locally

Run from this directory with the frozen enclosing study and packages in place. Use a scratch copy to preserve captured receipts. No network calls are needed. The final two optional steps use the installed Mathbox runner and the prior study's Playwright installation.

```sh
export PYTHONDONTWRITEBYTECODE=1
python3 access.py
python3 finite.py
python3 actions.py
python3 guard.py
python3 routed.py
python3 port.py
python3 recheck.py
python3 direct.py
python3 native.py
python3 conditional.py
python3 checkchannel.py
bash ../check.sh
python3 view.py
bash audit.sh audit02
node test.cjs
```

The [desktop preview](preview.png) and [phone preview](mobile.png) are browser captures. [Interaction check](view.log) covers both displayed contexts, all 14 ambiguous records and three access modes. Coordinates are orthogonal coordinate projections of centered measured quantities in a finite real Hilbert space. The plot has no role in deciding equality.
