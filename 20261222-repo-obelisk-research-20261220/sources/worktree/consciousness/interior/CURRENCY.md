# When is memory of a miss still valid?

[Lean](Currency.lean) · [Exact enumeration](currency.py) · [Replay](currency.log) · [Earlier internal cycle](BINDING.md)

Keep model m and question q fixed with B(m,q)=0. Let the source initially be y with B(y,q)=1. The original false negative is established. The internal record in Binding can keep reporting it indefinitely even as the actual source evolves independently. An update is a discrete native turn, and continuity here means at every such boundary. No access to an external clock is assumed in the algebra. A reliable change log, if used, must cover the interval being assessed.

## Which information is necessary?

If the current source v is turned about u, the answer changes by

    d = B(v,u) B(u,q).

This follows by expanding B(v+B(v,u)u,q). For any sequence of turns, the current error is one plus the XOR of the d bits (endpoint). The error persisted uninterrupted exactly when every d was zero (throughout). When all turns are known to hit, their control charges alone suffice since d=B(u,q) (log_only). Without that assumption, the hit factors matter. A known guarantee that every control is orthogonal to q suffices even if the times, charges and hits are otherwise unavailable. This is a case where no new observation is needed.

By [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7), a reading R, including any internal simulation, determines present error exactly when the parity of changes is constant on each R fibre (current_iff). For uninterrupted error the corresponding test is whether each fibre agrees on the absence of any changes. This follows from throughout and the same recovery theorem. A deterministic cycle run from the same old record cannot separate two worlds with different answers and identical inputs to that cycle.

## Three histories with every control active

| Controls | Source path | Error bits | Status |
|---|---|---|---|
| q, q | y → y+q → y | 111 | Uninterrupted |
| y+q, y+q | y → q → y | 101 | Returned |
| q, y | y → y+q → q | 110 | Resolved at the end |

The first two paths are identical at the start and end, even as raw source charges. They also have the same number of positive encounters. If no trace of the intervening controls or states survives, all subsequent common deterministic observations coincide. A fresh check cannot tell whether the error ever vanished. In a two-turn gap these paths can replace one another while fixing every observation outside the gap. Thus an endpoint-only sampling policy cannot guarantee uninterrupted validity over such gaps when both paths are admissible.

## Sharp costs under that domain

All bounds apply Obelisk.recovery_iff_constant_on_fibres to the three paths above and the full domain of active two-turn trials with fixed start and question.

* Given only the old record and elapsed count, the current answer takes both values. Exactly two additional symbols suffice, for instance the change parity (now_min).
* With the final raw source too, the uninterrupted and returned paths still collide. Exactly two additional symbols suffice, such as a flag set at the first change and never cleared during the interval (history_min).
* With only the old record, classifying all three statuses needs exactly three symbols (status_min). A three-state monitor starts at uninterrupted. A zero change leaves it alone. A change sends uninterrupted or returned to resolved, and resolved to returned. This computes the classification for arbitrary lengths without retaining all past states.

These lower bounds assume the alternatives coexist. A narrower law of motion can eliminate them. A fresh source test answers the present question under reliable access, while a complete stream of relevant change signals can answer both questions without redoing the original experiment. Neither access nor a drive to obtain it is derived here. The extension to a moving model at fixed q follows by adding its own response changes to the source changes modulo two, counted at the same comparison boundaries.

Run bash check.sh here. Lean proves the arbitrary-length update results, explicit active fork and sharp finite bounds. Python checks all single turns, including inactive ones, and all active two-turn paths for every initially positive y,q in dimensions 2, 4 and 6.
