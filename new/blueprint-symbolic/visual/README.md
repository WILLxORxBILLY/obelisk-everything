# 26 · Independent symbolic execution atlas

[Run locally](index.html) · [Eight print plates](plates.pdf) · [Audit](audit.log)

The standalone HTML recomputes its results from the two original rosters, calibrated paths, Gram rows and grammar. It uses no archived prefix or transition table. This is an independent browser implementation of the mathematics. Host invocation, custody and raw measurement remain separate obligations. The layout and test harness adapt the preceding Blueprint atlas.

| Experiment | Diagnostic |
|---|---|
| [Source](source.svg) | Both rosters yield the same complete paid comparison graph after the commissioned path. The signless silent update has separate authority. |
| [Admit](admission.svg) | Compare the trap after AACBEB → C with CDDC → E. The numerical panel is identical. |
| [Count](counts.svg) | Select the actor and initial-positive counts. Expand the full decimal answers. Counts use BigInt and the fixed transparent marker has no effect on inversion sign. |
| [Pop](rollback.svg) | Try AACB and CBAA. Change the local rank. Pop receives inventory, parity, marker status and local rank with no externally supplied prior actor. |
| [Join](fragments.svg) | Enter two operands and a candidate. The grouped domain test checks admissible depths, retaining witnesses. Productive equivalence preserves the histogram. |
| [Quotas](capacity.svg) | Use larger integer quotas, select a transparent cut and check an interval certificate. Even the billion-quota example uses small exact integer arithmetic. |
| [Limits](boundary.svg) | Vary four local offsets. A transparent marker followed by all four A actors can occur precisely when a subset of 3, 5, 7, 9 sums to the selected depth. |
| [Scale](growth.svg) | Compare binary lengths of grid cardinality and grouped state count. A fresh terminal query at each scale charges the visited cells and grouped additions. |

## Independent implementation

[engine.js](engine.js) computes the installed form, admission, parity, count, interval return, composition and grouped domain witness. Starting with the two-sided and paired-hit reductions at `986a078b`, it groups the count recurrence by the four possible **kinds** of last actor. In the canonical ordering, P precedes N and each type orders unused, open, closed. Deleting an opening of type P toggles by the number of higher open P actors plus the number of open N actors. As the removed actor varies, the first term visits 0 through open-P-minus-one exactly once. The count of each parity follows from integer halves. For a closing P the toggle is the number of open N actors. The two analogous N rows drop the suffix of N actors of opposite type. Every deletion in a group has the same aggregate predecessor. The resulting recurrence visits at most a cubic number of tuples by open balance, with at most four grouped terms per tuple. Arithmetic is exact, and the cost per term depends on integer length.

[capacity.js](capacity.js) handles complete cross hits with arbitrary quotas. After fixing first and last endpoint witnesses, it splits the remaining counts into forced and free parities. In one free group with intervals [L,U] and t odd choices, the minimum sum is ΣL + |t − number of odd L|, and the maximum is ΣU − |t − number of odd U|. Every intermediate sum of the same parity occurs. Swapping two parity assignments changes the lower endpoint by at most two, and the exchange graph is connected. The two type groups must satisfy a common balance constraint. Only two representatives per finite endpoint type are needed, including the possibility that both witnesses use the same actor.

See [exact scaling data](scale.csv) and [its generator](scale.js).

## Replay

Run `python3 -B check.py --browser` with Node, Chromium and Python Playwright. Omit `--browser` for the independent arithmetic checks and byte comparison of HTML and all SVGs. `python3 -B build.py` rebuilds the artifacts. [check.js](check.js) alone enumerates historical paths and explicit small cases for falsification. It never feeds the browser compiler. The occupancy and domain models are mathematical controls. No probability, enactment rule or physical input assertion is inferred.
