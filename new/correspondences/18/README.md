# Correspondences 18 · The cost of feedback

**Papers** · [Interactive laboratory](atlas.html) · [Four vector plates](Plates.pdf) · [Portable archive](release/Obelisk-Correspondences-18.zip) · [Replay](Replay.md) · [Evidence ledger](Ledger.md)

**A directed cycle changes the dimension required for reusable computation.** With fixed command words of F18 turns, an acyclic graph needs profile dimension at least $2^n$ to implement the reversible NOT, controlled NOT and Toffoli interface on a clean code. That bound is attainable. Even unrestricted hidden records leave an exponential lower bound. Any directed cycle suffices with a suitable bank of dimension $2n+4$. Two roles already suffice.

![Space and the direction of influence](feedback.svg)

[The directed-cycle theorem](Feedback.md) gives both proofs, the exact hidden-state inequality and a constructive compiler. In the published alternating 527-actor packet we identify 263 pairs realizing the construction for up to **261 data bits**. The local operation takes 34 issued turns. Nothing in that command changes according to an external observation. Five instructions use the other resident as the actor. The workspace returns to its exact starting value.

![Two resident trajectories](trace.svg)

[Compiler](machine.py) · [Native three-role example](Cycle3.obl) · [Lean gate proof](Logic.lean) · [Composed test](machine.txt)

A 261-bit test computes 87 independent majority outputs and then restores the input by reverse execution. It takes 2,342,626 turns each way in this straightforward routed implementation. This is an existence and memory result. A moving-actor turn has real computational cost.

## What happened to the sign problem?

[The sign theorem](Sign.md) identifies the entire nonlinear discrepancy at an intermediate cut with one crossing form. The full canonical pass cancels that form. Reordering only commuting actors reduces the worst independent cut calculation from two Boolean products to one. A separate six-turn pulse updates an **encoded** sign using grade operations. An unencoded scalar fault remains undetectable through grades alone.

![Exact sign costs by position](cuts.svg)

## A physical-scale record of the computation

[CAD solid](Contacts.step) · [Triangle mesh](Contacts.stl) · [Construction](card.py)

The 320 holes are the 320 positive comparisons of 32 local inputs by 34 instructions. The plate is a scale drawing and solid model for inspection. No physical realization or device test is claimed.

![Projection of the contact plate](contacts.svg)

The proofs grant a bank, preparations, directed permissions and scheduled execution. They derive neither a first event nor evidence of original physical identity. The clean lower bound assumes uniqueness at each logical command boundary. The second lower bound drops that assumption.
