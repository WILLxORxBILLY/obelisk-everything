# A reversible alternative that preservation rules out at every step

[Lean proof](Crossing.lean) · [Native check](Products.obl) · [Finite controls](Crossing.py) · [Testing with the allowed actions alone](Menu.md)

## Two ways to apply the same definitions

For a fixed present history, Q(t) is what the display would say after t. Write Q_s(t) = Q(st). In [F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) and [F22](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md), the complete function Q_s is the state reached by s. The observation and the continuation domain are supplied. Use D4 with the same continuations s,t as cases.

* Compare **displays**. Ask that Q(s) ≠ Q(t) imply Q(as) ≠ Q(at). With finitely many answers any such action has a returning power by the [finite-answer theorem](../preserve/README.md).
* Compare **capacity for further distinction**. Ask that Q_s ≠ Q_t imply Q_as ≠ Q_at. Here s,t are distinguished when some common experiment following them gives different displays. After a, the experiment witnessing the difference may change. This uses just the F22 states as the answers in the earlier theorem. There can be infinitely many even with a finite display.

Call the second condition preservation in what follows. There is no requirement to grow a quantity, bring about a new distinction or take a step. Call a step irreversible if no legal word at all restores the original Q, even allowing actions that fail preservation.

The [archived future comparison theorem](../../../3-studies/exchange-and-witnesses/future-encounter/README.md) asks about applying the same operation *after* two different preparations. Here the operation is *before* the same two experiments. The order matters. For instance a physically invertible crossing below fails this test.

## A model with three commands

Use one binary comparison plane. The nonzero meanings are a,b,c with c=a+b. Distinct nonzero meanings compare positively. The population starts with one copy of each meaning including zero. Keep the complete strict majority display of the [pending enactment model](../occurrence/Majority.md). The original four things remain available. The following is a specific combined execution law, supplied for the test.

An ordered pair of references to original meanings starts at (a,b). The [F19 rewrite](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) cycles the references through

    (a,b) → (c,a) → (b,c) → (a,b).

* X performs this crossing, leaving the population alone.
* P appends the product of the current pair by one positive F18 act, leaving the references alone.
* A appends the product of the original pair (a,b), also leaving the references alone.

The products of P in order are c,b,a. A always adds c. No command waits. No control state, count, clock or trace is shown to the observer. X uses an admitted rewrite of the ordered pair. The fact that the factors give the same composite transformation after the rewrite does not imply equality under experiments on the factors themselves. The menu permits such an experiment P.

**Theorem.** At every reachable state an action preserves all distinctions between future states **if and only if** it is irreversible. Exactly P and A pass. The unrestricted dynamics always have the three-step X cycle. Every continuing sequence of passing steps goes through distinct F22 states forever.

### Proof

Let n(y) count appended products y and L their total. The majority margin at nonzero y is m(y)=L−2n(y). Product y lowers its own margin by one and raises the other two by one. The display gives only the three tests m(y)>0. Zero always says no.

**1. The complete observable state consists exactly of the margins and the pair phase.** For equal phases, rotate to any desired product, append it repeatedly, then rotate back. This can shift any one selected margin by any integer. Two different margins at the same probe can be separated by moving the smaller to zero. Conversely equal phase and equal margins determine all future observations.

At a given phase the future after P equals that after A exactly when the current product is c. Otherwise their margins differ in the same phase, which the preceding test detects. From two distinct phases, apply the same number of crossings to put just one at c. If their entire responses were equal, equality of the responses to those two extended tests would have to agree as well. This proves separation of phases. Finally the sum of the three margins is L and each count is (L−m(y))/2. No count was assumed readable.

**2. Every append preserves.** Starting with an extra product translates the final margins by the same vote vector for every future word. It leaves the final phase alone. Cancel that common vector. Two words reaching different observable states still reach different observable states. The converse also holds, so the partition of future words by complete state stays exactly the same.

**3. Every crossing loses a distinction.** Choose j in {0,1,2} so that after one crossing and j more, P will produce c. Compare the two words X^j P and X^j A. Before the crossing, the products differ. After the crossing they coincide, giving identical states, hence identical answers to every further experiment. This is a loss even though two more crossings could restore the original state.

**4. Irreversibility.** Each append increases the sum of the margins by one. No word decreases it. That sum is determined by the entire response, so no return even with unrestricted future actions is possible. X returns after two more crossings. ∎

A consequence is easy to miss. The expression can advance irreversibly while the **partition** of future words by full state stays unchanged. In particular this theorem gives neither a pressure to create new distinctions nor a unique choice of command. At the initial phase P and A have identical effects. At the other phases they differ.

## What produces the obligation?

Delete A while keeping X,P and the same display. Now every product made by a given word from the next phase is the cyclic renaming of the products from the old phase. Hence equality of the product counts of two words is unchanged. Equality of their ending phases is also unchanged. The states are still exactly phase and margins. For different phases, repeat P long enough that the yes set consists of the two points other than the current product. Same-phase calibration works as before. Thus X now passes, and the reversible escape is back.

More generally suppose a finite controller rotates by one step around a cycle, with one or more append commands whose product depends only on the phase. Assume all three colors occur across the table. Identify phases with identical cyclic future tables. They are distinguishable otherwise by rotating and repeating an append that differs. Calibration works in every phase.

A rotation by k preserves exactly when rotating the product table by k induces one permutation of the three colors. Indeed compare any two cells by rotating to the desired row, using the desired append and rotating back. Equality of their products after the shift must imply equality before. The finite three-color range turns this implication into a permutation. Conversely that permutation preserves count equality for all words, and cyclic shifts preserve equality of final phases. This is also a test for a block's net effect. Intermediate moves may fail. In the example X³ passes as a block but each X fails individually.

## Checks and scope

[Crossing.lean](Crossing.lean) proves complete, safe_iff and progress for the reduced three-command margin model over **all** integer triples. The reduction from positive turns and majority votes is the calculation above. The file does not import the archived population implementation. [Products.obl](Products.obl) computes the actual three turns and tests collisions against all three fixed products in the larger menu. The immediate product collisions are checked natively. The passage to full future equality uses the proof above. [Crossing.py](Crossing.py) separates all 3,403 pairs among the 83 reduced states reached by words through length six by direct population votes. [Replay](replay.log).

Both the combined execution law and the choice to preserve the F22 state distinctions are explicit hypotheses. The theorem does not say that F19 mandates a rewrite, that the original majority law already had a crossing command or that a positive command must occur.
