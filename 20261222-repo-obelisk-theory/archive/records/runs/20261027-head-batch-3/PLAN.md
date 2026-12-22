# Head batch 3, 2026-10-27 evening: building on what batch 2 found

Will, 2026-10-27: "nah just keep going with what you were doing". Same rules as batches 1 and 2: no question to Will; every decision left in the queue with the head's pick; nothing reaches `main`. Base: head branch at a8c5aa0 (main 779d15c). Tracker #63–#69.

## What each issue does and why now

- **#64 Real-motion scope, revision 2.** Batch 2's results change the design: many stands with one window each decide the drawing where repeated looks at one stand cannot (#49), under two conditions that the data must be shown to meet; a writer settling on a target of his own passes every guard (#55), so that symptom is reported, not filtered; "lone" is a displacement rule run in full (#56); the blur a reader produces is not the Gaussian the tables assumed (#52). A population design with a pilot under pre-registered predictions.
- **#65 Blur bias of the gap.** The tent's one-cell gap is convex in the cell's position (#54), so blur pushes it upward; the other drawings are not convex. A reading is a gap change between two blurred records, so the bias can flip small readings and may differ by drawing. Measured, with predictions first.
- **#66 Lean: disjoint wedges.** The exact step of the proposed loneness rule and the package's wedge-group sum rest on "regions of cells with disjoint azimuth wedges meet only in the cone". Proved for the three drawings.
- **#67 Evidence per drawing.** One page per drawing saying what would be seen if it were right, every fact with its status, for Will's choice (#8).
- **#68 Register builder guard and citation check.** The builder would mint approved rows from superseded lines (#60); a forged citation passes every check. Guard and check, tested on scratch copies only; `build` stays forbidden.
- **#63 Register lane.** check_all fails on every run because the committed register is "stale" by design; the lane moves to the statement check.
- **#69 Prior art 3.** Identification from many short series, common-mode error, population-level tests of motion laws.

Rules in force: one writer per file; separate run folders; predictions committed in their own commit before any run (#64, #65); reviewer never the owner; agents do not commit or write the tracker; explicit paths only; never `claims_register.py build`; no merges; no spending.
