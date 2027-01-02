# What must survive a self-check?

[Lean](Adequacy.lean) · [Enumeration](adequacy.py) · [Replay](adequacy.log) · [Earlier decision problem](CONTINUATION.md)

The evaluator issues p before an actual report a arrives. First consider exact agreement on this trial. The report must describe the consequence independently of revising p after the fact. An observation verifies only the distinctions visible through its reporting channel. Trust in that channel, a working comparator and a specified question are assumptions.

## The same comparison algebra suffices

Take a positive partner x of s. Encode a binary report b by choosing x or s+x, the two roles of one realization. Applying the turn about s exchanges those roles. With two accessible operands in the same encoding, bilinearity gives

    B(x + p s, x + a s) = p + a.

Zero means agreement. The result can immediately control a temporary turn, followed by its inverse. Neither future access nor a permanent log is required to perform the comparison. This construction assumes both operands can be presented to the comparator. It does not force a forecast or prove physical erasure of all traces.

## Before, during and after

Every collision and minimum below uses [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7). A decoder exists exactly when equal readings imply equal targets. The target is equality of the two reports unless stated otherwise.

* Before arrival, the eventual reading is (save(p),a). If distinct forecasts p and q share a code, then (p,q) and (q,q) collide with opposite answers whenever both histories are admitted. On a full product of possibilities the minimum number of save symbols is exactly the alphabet size. Saving p achieves it. This counts all surviving information including the action, preserved context and anything from which p can be recomputed. See before_iff and before_min.
* On restricted domains, two forecasts can share a label exactly when every outcome possible for both gives the same correctness verdict for each. See restricted. Equivalently, connect conflicting forecasts by an edge. The minimum is the fewest colors assigning different colors to adjacent forecasts, directly by the fibre criterion. When no outcome admits both a right and wrong prediction, the outcome alone suffices.
* After comparison, when both answers are possible, a constant record merges agreement with disagreement. Saving the verdict alone attains the two-symbol minimum. With both inputs erased, a binary exact code must be the verdict or its complement. It need not identify either input. See after_min and no_log. If later recovery is unnecessary, no retained verdict is required.
* To answer whether a check actually ran, allow execution and skipping on identical data. Even both inputs together merge two histories with opposite execution flags. One additional bit is necessary and sufficient under a faithful logging mechanism (ran). This is a capacity result, not a guarantee that a record is truthful.

## Apply it to the preceding evaluator

The two attempts report 10 or 01 for a working link and 11 for a closed link. If all three predictions can face all three actual reports, exact checking requires three surviving forecast labels before arrival, then two verdict labels afterwards. The full product models possible errors or interventions. It is not implied by the three outputs alone. In particular a reliable decision to close always predicts 11 correctly. The closed transcript by itself certifies the predicted consequence if the prediction is known by construction.

Yet at fixed local x, partners x and s+x give the same closed transcript and different original rankings. Apply Obelisk.recovery_iff_constant_on_fibres with ranking as target. One bit repairs this collision by Continuation.minimum. The forecast of closure is correct in both cases. It does not establish whether the live alternative would have yielded a tie or strict preference. No criterion of normative adequacy follows from agreement alone.

Run bash check.sh in this folder. The Lean results prove the abstract decoding statements, native binary comparator, report encoding and closure example. The enumeration also varies all subsets of the nine report pairs and tests every three-label forecast map. The run/skip flag is a distinct question from report agreement.
