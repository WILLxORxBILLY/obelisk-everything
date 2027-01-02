# The exact price of changing the actor menu

[Original cases](../discovery-37/roots.py) · [Menu census](menu.py) · [Qualifying triples](evidence/single.json) · [Fresh discovery](solve.py) · [20 programs](evidence/plans.json) · [Signed path prices](evidence/costs.json)

The unit operation in the original question is one reading or one turn by a member of the original eight. That model has optimum **25**. Consider explicitly changing the menu, retaining the original reader frame, sign convention, identity demand and fixed state.

**Theorem.** Of 112 other charged grades, exactly 19 bring the optimal joint maximum to **24** when a turn by the new actor costs one. The other 93 cannot reduce 25. Even granting all 120 charged actors together cannot beat 24. The minimum number of new unit-price actors required for this one-operation gain is one.

    14 22 39 41 46 49 53 71 73 77 103 146 163 167 178 203 207 211 243

For the lower bounds apply [delay plus two](TWO.md). Even all charged actors cannot make every support visible in two turns. For a nine-actor menu, enumerate all triples in fixed coordinates. Exactly the listed menus give any triple exposing every support. Thus any other single addition still forces six turns alongside 19 readings. The original policy remains legal.

For attainment, infer the earliest possible forced hit from exposure. At that delay plus two turns, try to retain the [neighbor charging condition](../discovery-feedback/MEAN.md). An absence is legal for this construction only when its unique neighboring support through the tested grade is still present. Each hit must increase the sign span. Failure with free current slots rules out that residual movement budget. Search reads and actors recursively, with answers splitting the required continuations. Only the bank and actor menu are inputs. The order and feasibility pruning are implementation choices. This is a construction, not a lower-bound restriction on competitors.

The [search log](evidence/solve.log) records last actor, delay, budget, success, cached free problems and candidate subproblems. The original eight and all 19 qualifying extensions succeed. In plans.json key 0 denotes the original menu and each other key is the additional grade. At node [−1−j, child] apply actor j in the ordered list 1,2,4,8,16,32,64,128 followed by the optional new grade. For [x, absent, present] read the current grade x, keep its sign if present and follow the selected child. Null ends a realized run. Readings use 1 for absence and 0 or 2 for the two signed answers. [Audit](audit.py) checks every state against actual moved slots. All policies have mean 11.5 and maximum 19 readings, exactly 16 states achieving the combined maximum and distinct raw responses on all 4,320 inputs.

The [audit log](evidence/audit.log) gives menu key, worst joint cost, turn sum, maximum and total extra-actor calls, states using it, and joint maximum if each such call costs a second operation. These are witnesses, not necessarily minimum deployment costs. Changing the native comparison profile by other can describe a new actor. Whether the equipment can execute that profile at the same unit price is separate. There is no cost-free expansion of the original menu.
