# Signed lower bound without any support reduction

[Source](direct.py) · [Result](evidence/direct.log) · [Receipt](ledger/direct.json)

Take the first panel directly from the normalized historical covers statement. Generate its possible motions by parity against the ten original cases. Keep an explicit 4,320-bit mask of all signed states compatible with the complete history. No grouping by common support, size of a sign span, charge to neighbors or expected cost enters this calculation.

At a singleton, stop. If a current slot is nonconstant, split on every nonempty ternary outcome and require success in each branch at unchanged movement budget. This is exact when readings are free. Any policy can ignore the new answer, and a policy solving every child can first read this slot. A known reference sign merely permutes the three branches. Once all slots are constant on the surviving set no further reading in place can help. Try every actor, including those preserving the set, with one less turn. The recursion decreases either budget or surviving cardinality.

Five turns fail after 17,600 distinct subproblems. Six succeed, with 35,049 distinct subproblems across both decisions. This also covers strategies that depend on every observed sign or use different orders or reference signs. The strategies operate on the same stable object and have no additional information source.
