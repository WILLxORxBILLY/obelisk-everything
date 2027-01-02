# A Lean-checked obstruction on 233 signed states

[Lean template](Game.lean.in) · [Extraction](subset.py) · [Indices](evidence/subset.json) · [Complete Lean instance](evidence/Game.lean) · [Axiom log](evidence/Game.log)

Trying only the all-absent history fails. [Blind search](blind.py) finds 24 words at length four that already rule out this history. An adversary needs to adapt too.

Give the player all ten slot answers before each choice, without charging for readings. The player may stop if the surviving class has size at most one. Otherwise the player can choose any of the eight actors as a function of everything observed. For each full observation at the current frame the predicate Can requires either immediate identification or some successful next actor at one less budget. All future choices may depend on this branch. Known signed reference changes permute the observation codes bijectively. A player that sees the whole chart can simulate one that reads only selected slots.

The dual certificate offers a realizable answer leaving at least two states and a further certificate against every actor. Extraction takes the union of the leaf pairs for an adverse subtree, leaving **233 distinct states**. No minimality of this subset is claimed. The resulting guide nominates one answer per node of a complete depth-five eight-way tree, 37,449 entries including 32,768 leaves. Each entry is an index encoded by two base-sixteen digits A through P. Lean filters the actual candidate list at every step. An invalid or empty nomination cannot certify a node.

Feedback.sound proves by induction that a checked obstruction contradicts Can. Feedback.noFive applies it to the concrete packed coefficient table and comparison rows. The finite evaluation uses native_decide and therefore Lean.ofReduceBool. The induction does not. This proof does not import the C++ optimizer or either Python lower-bound recursion. The mapping of the generated table to historical states, grade coding and cases is checked in the executable replay. Solving the full bank would solve this subset. The mean optimizer and the geometric sign and neighbor arguments remain outside this Lean theorem.
