# Whose input? Whose product?

[Lean](Interface.lean) · [Native experiment](Interface.obl) · [Type check](TypeCheck.py) · [Replay](replay.log)

**An input of this expression may be the output of an earlier expression.** Both descriptions can be true of one handoff. Obelisk can distinguish roles in an expression whose derivation is given. A role at the receiving end alone cannot tell how the arriving item came to exist.

## The positive result is native

[D3](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D3/text.md) distinguishes an input leaf from a constructor. [F13](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F13/text.md) preserves derivations even when two expressions have the same value. [F14](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F14/text.md) separates syntactic, extensional, mechanical, trace and contextual equivalence. [F20](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) concerns enacted interactions. The [implementation account](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Implementation.md#L117) explicitly distinguishes source occurrence, semantic value and enacted interaction.

The difference is observable in the actual evaluator. Start with a positive two-port comparison. The [test](Interface.obl) evaluates

    u = a
    p = produce(a,b)
    v = produce(p,b)
    w = other(other(a,b),b)

All of u,v,w answer 0 against a and 1 against b. The engine reports u as a port and v,w as profiles with the same coordinates, same answers and same representative a. The two generated results still have different derivations. The checker accepts line(u,b) and rejects both line(v,b) and line(w,b) because [a generated profile is not a boundary port](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/checker.rs#L551). [TypeCheck.py](TypeCheck.py) exercises all three. Merely agreeing on comparisons would be insufficient to substitute these terms in every typed context.

## Exact scope of an intrinsic answer

Suppose the receiver is given the same declared inputs, with the same views and permissions, in two preparations. Allow the supply of an input whose value someone already constructed. This comparison of presentations does **not** cast a Profile to a Port inside a native program. It compares two possible origins of the *same supplied interface*. No rule in the bare register says that a port of a receiving model must have had no previous producer anywhere.

More generally, consider value terms made of supplied values and positive products. To change the boundary at a root, supply its value directly to the receiver. A report is unchanged by every such change of boundary **iff it is a function of value alone**. For the forward direction define the function on v by applying the report to the one-leaf expression supplying v. The equality follows by cutting at the root. Conversely supplying the same value leaves any such function unchanged. [Interface.cut](Interface.lean) formalizes this equality. It applies to the value model with those presentations available. A trace-sensitive report can and should change when its specified trace changes.

Now take a positive pair x,y. In the [F8](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md) algebra,

    B(x+y,y)=B(x,y)+B(y,y)=1,       (x+y)+y=x.

So one can give x directly, or produce a new occurrence with exactly its meaning by **two positive contacts**. This uses no silent call. On the visible side the same input is declared both times. A receiver asked to deduce the origin before handoff has to distinguish cases with identical data. Every adaptive experiment limited to those data gets identical answers by induction on the transcript. This includes the complete [F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) future response function when permissions, transition and display factor through the same local state. It does not include an experiment with access to the earlier wiring, original term tags or an unreported history-dependent permission.

### All prior origins can vary independently

Fix n incoming values each having some positive partner. Grant one fixed preparation containing all those original positions and partners. Perform the two contacts above once per position in fixed order, retaining originals and copies. The whole preparation and even its execution count can be held fixed. For each receiving slot, deliver either the original or its produced copy. The unreported choice of which occurrence was delivered is the only variation. Even if the roster of upstream acts is known, a list of acts without the association to delivered positions need not answer the question.

Every one of the 2ⁿ supplied-versus-produced patterns gives the same value tuple. Any additional record enabling exact recovery must therefore take at least 2ⁿ distinct values, **n bits** in a fixed-length binary representation. One bit per position suffices. [Interface.histories and Interface.extra](Interface.lean) check the legality and equality of each choice of terms and the injectivity requirement. The small native example reuses one intermediate p to create both copies, checking all four patterns. The labels of the origin choices are data for the test.

If an item has no positive partner in the full fixed space, this positive construction makes no claim for it. If only comparisons within the incoming roster are specified, every roster admits an upstream extension with one additional position positive to every incoming item. Keep the original table and append one row and column of ones off the new diagonal. This is an F2 table and the same construction now applies to **every** input. This last argument preserves the visible table. It may split previously equal profiles on the extra probe.

## What if there is no hidden preparation?

In the [permanent production model](../events/Birth.md) fix all the positions that ever existed, with no deletion, and count only positive acts adding a new position. The same three named positions a,b,c with c=a+b and B(a,b)=1 admit a history from a,b producing c and another from a,c producing b. No item is duplicated or hidden. Both histories have one act and the same starting comparison on two inputs. They give the same final named table and all future answers depending on it, while the origin of c differs. Labels here identify positions, without encoding creation order. The supplied roster itself differs, which is the fact being tested. If its names are given there is no ambiguity.

For any such table, a position belongs to some productive triple iff it **could** have been produced. Supply everything else and perform just that triple. A position outside every triple must have been supplied. Every position could have been supplied by starting with everything. These answers use no irredundancy. They rely on a closed account of which positions survive and which productions are possible. The [earlier result under an economical starting supply](../presence/Origins.md) is a different conditional statement.

Neither a possible derivation nor a generated term tag establishes which physical preparation occurred. A complete actual history with input and output identities settles local provenance immediately. The information that settles it is exactly what the value-only projection can lose.
