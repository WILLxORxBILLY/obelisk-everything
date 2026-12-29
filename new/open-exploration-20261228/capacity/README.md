# Can protecting the capacity for further distinction require progress?

**[When preservation forces irreversible progress](Crossing.md)** Every allowed command that preserves the ability to distinguish the outcomes of future experiments is irreversible in this combined model. [Lean](Crossing.lean) · [One consistent menu out of 32](Menu.md)

**[The cost of further distinction](Budget.md)** Every irreversible step preserving future distinctions loses and gains a pair at every finite test horizon for finite menus and displays. One extra action suffices per step in the combined model. [Lean](Budget.lean)

**[Can every preserving act create a new distinction?](Motion.md)** Reversible moves can force strict gains. All four combinations of strict gain and irreversible movement are possible. [Lean](Motion.lean)

**[A forced first gain that blocks the next gain](Signed.md)** One of 135 questions preserves every currently attainable report. On one reply it makes a new distinction available. Protect that one too, and every further advance is forbidden. [Independent checks](Signed.py)

This investigation separates occurrence, a change in what can be distinguished, and a change that no allowed word can undo. The [earlier return theorem](../preserve/README.md) applies when the cases are fixed continuations and the record is the displayed answer. The signed question here uses a different D4 problem with the original labels as cases.

## A general obstruction for changing obligations

A report in the signed model is any guaranteed function of the input label. Collect all currently obtainable binary reports. Two labels have the same complete tuple if and only if they agree on every attainable report of any size. Indeed any difference in a larger report can be isolated by a binary question about its value.

If one finite strategy preserves all current binary reports through each possible reply and ends with every surviving report settled on every branch, the starting tuple must itself have been jointly obtainable. At each leaf all original binary reports are still obtainable by restriction and hence constant there. Label the leaf with their tuple. This proves the necessary condition directly.

The five inputs show that even having such a finest report at the start is insufficient. New individually recoverable distinctions can make joint recovery impossible after a forced step. Keeping the original obligations alone still allows success. This is a distinction between preserving a possibility at each step and possessing one strategy to deliver it.

## Reproduce

With the consolidated v8 stand-in B exported as in [REPLAY](../REPLAY.md), run `sh replay.sh` here. [Local output](replay.log), exit 0. Lean 4.36.0 and Python 3.12.14. The Lean theorems report propext, Classical.choice and Quot.sound, with no holes or additional axioms. All ten native judgments passed. Each individual reversal failed.
