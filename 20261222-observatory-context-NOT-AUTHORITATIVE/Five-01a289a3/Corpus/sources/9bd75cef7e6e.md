# What can two incomplete observers learn without another register?

[Lean proofs](Access.lean) · [Axiom reports](access.log) · [Replay](access.sh) · [Earlier capacity results](Participation.md)

**Interaction can move a relational answer into an existing display. Even a reciprocal interaction sensitive to that answer can keep it hidden.** There is a sharp exception for a reversible transformation of two binary values.

## Definitions and the preservation question

Use a set of possible worlds S, an interaction U, a fixed accessible reading R and a target T describing the original world. By [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L7), recovery means precisely that equal readings imply equal targets. Every collision and supplement bound below uses this theorem. An available decoder is a statement about information. Its physical implementation requires an allowed operation.

Three promises are different.

* Exact restoration of the complete state means U(w) = w. Then the same reading returns the same value. A changed record would have to lie outside that restored state.
* Preservation of the answer means T(U(w)) = T(w). If U is a permutation of all admissible worlds, the answer is recoverable from R after U exactly when it was recoverable before U.
* Preservation of the information means U is invertible. The original answer may move between degrees of freedom.

For the second claim take two worlds x,y with R(x) = R(y) and T(x) different from T(y). Their predecessors under U give the same reading after the interaction and still require different answers. Every original collision reappears. This argument needs surjectivity on the set of admissible worlds. A restricted preparation can evade it. See [stillHidden](Access.lean#L16).

For a finite permutation, if all previous R distinctions remain readable from R after U, then every newly readable task was already readable. Repeatedly pull the recovery implication backwards around a full permutation period. Further, a new record cannot remain readable at every sufficiently late repetition of the same finite permutation because the complete system eventually returns ([noFreeGain](Access.lean#L32), [permanent](Access.lean#L397)). A protocol may stop interacting or restrict the preparations.

An answer hidden in the current reading can still be accessible through a future experiment. If it is absent from the entire profile of permitted future readings, no word of that same menu can expose it. This is [futureAccess](Access.lean#L54).

## Exact capacity criterion

For full input and output X × Y with all permutations allowed, a binary target can be exported to X alone exactly when the number of true inputs is divisible by |Y|. For each value of X, all |Y| possible outputs in that row must have one common target. Conversely choose the requisite number of rows, then match the two target classes bijectively to their respective rows. The proof [possible](Access.lean#L125) uses the Obelisk recovery theorem and finite bijections. It does not prove the permitted dynamics can implement that bijection.

Both fields cannot separately recover the same nonconstant answer when all output pairs occur. Between outputs (x,y) and (u,v), the cross-pair (x,v) must agree with the first answer through x and with the second through v. This makes all answers equal ([shared](Access.lean#L61)). If labels are fully interchangeable under common renaming, the interaction commutes with it, and the target is invariant, a single bare label likewise cannot reveal a nonconstant answer ([anonymous](Access.lean#L84)). A marked display is a substantive resource.

## When two binary inputs force disclosure

Take all four pairs of binary conditions. The target is whether the inputs differ. Neither field alone initially answers it. Each output bit of a permutation takes each value twice. The six possible true sets of size two are the two rows, the two columns and the two diagonals. Dependence on both inputs leaves precisely the diagonals. Thus a local output genuinely sensitive to both inputs must report agreement or disagreement. The converse also holds. By [force](Access.lean#L213) and [noDoubleMix](Access.lean#L227) at most one output can have that dependence.

The map (x,y) ↦ ([x differs from y],y) is its own inverse. It displays the original comparison, but the current comparison need not equal the original one. This example assumes distinguishable output markings. The original two labels together already determined the target.

Three labels permit a reciprocal counterexample. Choose a three-cycle. If the labels agree, move both forward. Otherwise move both backward. Each output depends on both inputs, each field changes every time, and exchanging fields commutes with the interaction. After three moves both return. Equality is preserved and no fixed-time local reading exposes it ([Three](Access.lean#L234)). The chosen cycle is extra structure.

## A distinction hidden even from both current displays

Each field has a display and an internal tag. Write the complete state as ((x,a),(y,b)), with binary entries. The only immediately accessible reading is (x,y). The target q is whether a and b differ. Each visible pair is compatible with both values of q. The mathematics uses Boolean inequality as a truth table. No linear structure or physical cost is imposed.

**Mask.** Keep both tags fixed. Exchange the displays when q is false. When q is true, exchange and complement both. Both fields respond to the distinction. Applying the interaction twice restores the entire world. No single joint snapshot after any fixed number of steps reveals q. Even the whole time series of either one display alone is insufficient. The old second display and the next first display together determine q by comparison. Temporal access to both values is an extra capability ([dark](Access.lean#L288), [localTrajectories and twoTimes](Access.lean#L418)).

**Exchange.** Set the first display to q and the first tag to the disagreement of x with b. Keep the other field fixed. The new tag disagreement equals the old x. This permutation exchanges the displayed bit with the hidden relation. Applying it twice restores the whole original world. Both operations commute with simultaneously reversing both tag names.

By Obelisk.recovery_iff_constant_on_fibres the new displays fail to recover the previous displays. Vary x alone while holding y and both old tags fixed. The two outputs have identical visible readings and require different old x answers. Exactly one supplementary bit suffices, namely the new tag disagreement. This is a code using information still inside the system. Reading it requires access to the tags ([trade](Access.lean#L299), [minimum repair](Access.lean#L375)).

## Preserving the source while making a record

In the same sixteen-state example, allow a subset of preparations and require the interaction to be injective and to preserve q. If the final displays recover the original q, the displays and the final second tag determine the entire output, since q determines the missing first tag given the second. By Obelisk.recovery_iff_constant_on_fibres and injectivity, at most eight input worlds are admissible. For a still-hidden target the general [binaryRepair](Access.lean#L71) also gives a two-symbol minimum supplement when the original reading is kept.

The upper bound of eight is attainable. Prepare x false, leaving y,a,b unrestricted. Flip x iff the tags differ. Both tags and the entire second field are untouched. The operation is its own inverse, and the first display records the answer. The target was initially hidden even from the joint displays. No new physical register was added. The prepared condition halves the allowed input space. The proof concerns distinguishable alternatives and gives no energy cost ([maxEight and eightAttained](Access.lean#L326)).

These finite results supply no interaction angle, continuous action metric or square-root-of-seven ratio. The earlier optimization has separate control assumptions.

Run bash access.sh from this directory. The script reads existing v7 imports and invokes Lean 4.36.0 with one worker and warnings as errors. All 37 theorem reports use only standard Lean axioms.
