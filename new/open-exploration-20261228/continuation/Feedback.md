# Can a test supply the very activity it reports?

[Main theorem](End.md) · [Turn criterion](../generation/Profile.md) · [Checks](Feedback.py)

Consider an expression that can change somewhere indefinitely and cannot do so elsewhere. A proposed way to turn this distinction into action is to require a reversible turn that moves **exactly where indefinite change is possible**, counting the turn itself in the possibilities. This is a consistency test on a proposed operation. We can solve it without assuming the expression already has that operation.

Use the finite shared-word model with old live set K. Allow an extension preserving all old products, the identity, display and absorbing zero. Old rows remain distinct. Require the operation to be an actual word acting on profiles as one nontrivial F18 turn. Write P for the set of old states that are live in the proposed larger system.

## All possible answers

**The possible P are exactly the subsets with the following properties.**

* They contain K and exclude zero.
* They contain the product of any two members.
* Whenever a product belongs, both factors belong.

Thus start with K, add products and all factors of members, and repeat until stable. If zero appears, no such turn is possible, even allowing old dead states to become live. Otherwise this computes the least possible live set on old states. If old answers must remain unchanged, the only candidate is K itself, and it works exactly when K is closed under products. Factor closure of K is automatic by the [dead ideal proof](End.md).

**Necessity.** Since appending a word commutes with prepending any context, the [turn criterion](../generation/Profile.md) implies that its movement bit b is multiplicative, b(xy)=b(x)b(y). This holds also on restriction to the old words. Old infinite paths persist, and zero remains terminal. The three properties follow.

**Sufficiency.** For the indicator b of a proposed P, use the one-letter case of the [reversible extension](../sparse/Completion.md). Its words are pairs (x,i) with i a bit, identifying equal future rows. Before identification the product and display are

    (x,i)(y,j) = (xy,i+j),       λ′(x,i) = λ(x)+i b(x).

All bit sums are XOR. Reciprocity follows from multiplicativity, and squares remain silent. Old states (x,0) remain distinct. Appending u=(1,1) twice restores everything. The change in the answer on any suffix (y,j) is b(x)b(y), so the profile changes by exactly the turn with axis the difference of the rows of 1 and u. The axis need only belong to the profile space. It is the operation u that must be an actual word.

The key computation for **any** such multiplicative candidate, even before checking that P contains K, is

    L′(x,i) = L(x) OR b(x).

If b(x)=1, repeated u changes the display forever. If b(x)=0, all products xy remain negative, both copies of x have the same future row, and projection to the old monoid gives exactly the old changing paths from x. This proves the formula, including after the identification of rows. Hence the test reports its own enlarged activity precisely when K is contained in P. The argument supplies an extension, with no inference that the new word was already executable.

## Smallest ambiguity

Consider the following commutative five-state system. The identity is 1, zero absorbs, and

    g²=1,    ge=e,    gt=t,    e²=e,    et=t,    t²=0.

The display is one just at g and t. In the order 1,g,e,t,0 the rows are 01010, 10010, 00010, 11100, 00000. Only 1 and g are live. There are exactly two solutions since t² excludes t and only membership of e remains open.

* For P={1,g} the operation is already g. It exchanges 1 and g, fixing everything else. The extension has five states.
* For P={1,g,e} the controlling bit is the old row of t. Its reversible turn is missing on the old word set. Supplying it creates three new states. In particular e can now alternate forever with its new partner.

**Both operations truthfully report the activity of their own systems.** The second makes its own positive answer at e true. The old answers alone do not prescribe this enlargement. Both systems retain a common stopping word.

Five is minimal for ambiguity with a live old state. Some admissible P must include an old dead state. Taking an idempotent power with exponent at least one gives a nonzero dead idempotent f in P. Since λ(f)=0 and f differs from zero, there is an a with λ(fa)=1. Thus f, fa and zero are three distinct dead states. Any infinite changing path has at least two distinct live states.

## Closure eliminates the ambiguity

With finite XOR closure there is only one nontrivial starting algebra allowing even one solution, the [four-state example](End.md). Every old dead row is nilpotent by the [cost proof](Cost.md), so has to remain outside P. Hence P=K. For any nontrivial idempotent p, both p and 1+p are live and their product is zero, which is impossible. Thus the only idempotents are 0 and 1. Every nonunit is then nilpotent by taking an idempotent power, so is dead by multiplicativity. All units are live since the identity is live and the inverse is available.

There must be a nonzero nilpotent. Otherwise every nonzero element is a unit. No unit other than 1 can square to 1, since then its sum with 1 is a nonzero square-zero element. Hence every unit has odd order and is a square, contradicting a nonzero display. For any nonzero nilpotent t, deadness gives tu=t for all units u. For a nonunit a, 1+a is a unit, so ta=0. Thus t has the same row as the live indicator, since λ(t)=0 would make its entire row zero. The single-reading classification in [Cost](Cost.md) finishes the proof. Conversely the four-state example has such a turn already.

There the self-consistency condition has a **unique** answer and its operation is already executable. The maximal history ending at zero after a positive diagnosis still exists. Hence neither ambiguity over the bit nor a missing operation explains the failure to force continuation.
