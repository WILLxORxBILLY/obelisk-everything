# Can an expression's continued existence require a distinction to survive?

**Yes, for some expressions if existence requires continued operation.** An ordinary legal move can erase a specific difference that every indefinitely operating history has to keep. Storage of an unchanged expression alone makes no such demand. Nothing here makes continued operation obligatory.

**[What must survive of the first choice?](First.md)** Four named slots return to exactly the same values every three sends. Every continuing mechanism covering all four histories must still distinguish the first send forever. From five slots onward only its receiver must persist. [Lean](First.lean) · [Native turns](Fresh.obl)

**[Creating the next contact](Fresh.md)** A whole set of pairwise comparisons must persist, even with no degree guard. [General Lean theorem](Fresh.lean) · [Two bits of operating memory](Memory.md) · [Native turns](Fresh.obl)

**[Legal contacts](Gamma.md)** A distinction between two possible sends disappears one step before activity ends. Both sends are still allowed. [Closed tables and small graph census](Gamma.py)

**[Six sites](Hexagon.md)** After one pair of columns merges, the identity of the remaining different column becomes indispensable. Previously any one of the three pairs could merge. [Lean proof](Hexagon.lean) · [Native tests](Pair.obl) · [Complete classification](Hexagon.py)

## Exactly when survival makes a difference

Take the allowed steps from the actual law. Include whatever history determines the allowed steps, such as the last set of opened edges. This mathematical state need not be recoverable from the current expression. Computing an actual send from a record is a further requirement. For a contact it can be a legally executed contact. For a total rewrite with inert fixed points we can ask for a genuine change. A state is viable if *some* infinite sequence of these steps starts there. Set V to be all viable states. No strategy for obtaining that sequence is assumed. For a fixed start let A denote everything reachable by finite prefixes, including the start.

Let L be the states where a particular distinction is absent. For a named comparison this means equality of the named values. For a [future distinction](../dependence/README.md) between words u and v it means that their endpoints give identical answers under every common continuation, with the stipulated treatment of legality. Specify the record before calculating L.

    The distinction holds at every prefix of every continuing history
        iff    A ∩ L ∩ V is empty.

Indeed a counterexample prefix has a remaining infinite tail. Conversely concatenate any path to a point in the intersection with its witnessing tail. The claim is meaningful as an effect of requiring survival when the start is viable and A ∩ L is nonempty. Otherwise either no history qualifies or the law alone never allows loss. This is a statement about uninterrupted distinction, even if temporary loss followed by repair is possible.

For a finite state space S compute V₀ = S and Vₙ₊₁ = {s with some step into Vₙ}. Inductively Vₙ means n further steps are possible. The decreasing sets stabilize, and each remaining state has a remaining successor, so the stabilized set is V. Equivalently it consists of the states from which a directed cycle is reachable. If a reachable loss lies outside V, its last surviving index n gives the exact maximum number of further steps there. Thus on finite systems a survival requirement can rule out loss **before** the last step, with a uniform finite bound on the delay. The prefix argument itself holds on arbitrary state spaces.

### Limits

* Allow endless unchanged storage at every state and V is all of S. Continued storage selects no further distinctions.
* In the [three-factor example](../dependence/Three.md) every reachable state can keep operating and every crossing sacrifices some old distinction. Requiring operation there adds no protection. In the ring the same holds with R alone, whereas C alone allows no infinite changing history. Combining the two gives a genuine choice with consequences.
* The distinction can be maintained on a cycle. No implication to irreversible progress or compulsion to act follows. [Earlier progress question](../capacity/README.md)
* These results concern a specified expression, allowed operations and meaning of continuation. They supply no universal Obelisk rule for choosing them. The [historic question](../../../3-studies/otherness/gamma-logic-01a2913b/Turns.md#L804) separates necessity for successful continuation from what makes continuation occur.

## Reproduction

Set B to the locally built Rust evaluator following [these instructions](../REPLAY.md) and run `sh replay.sh` here. [Output](replay.log) includes each .obl judgment reversed individually. The build uses the consolidated core stand-in in place of the unavailable original v8 dependency. Native checks establish finite table facts. The general arguments are written proofs. Lean 4.36.0 checks the stated reduced-model results locally.
