# At the twelfth loss, ambiguity and inability to act come apart

There are two different experiments in this book. In [the report experiment](Thresholds.md), a fixed population has unknown arbitrary parent sign changes, and some four-body **reports** are missing or corrupt. Here a fixed split is known and the calibration is promised to be one of the 128 coherent choices. Individual **signed parents** disappear. The target is their exact restoration. Both the inputs and the error model have changed.

With that promise I get a complete classification at the first failure of direct commuting-triple regeneration.

| At exactly 12 missing parents | Patterns | Calibrations per surviving record | Can a direct return start? |
|---|---:|---:|---|
| Information itself lost | 63 | 2 | No |
| Information intact, elementary operations stalled | 168 | 1 | No |
| All other 12-loss patterns | 30,421,524 | 1 | Yes, and they finish |

The 63 and 168 split and the rescue counts below are finite deductions made in this pass. The 11-loss guarantee appears earlier in J05. A **direct** return here has three distinct surviving commuting inputs and their ordinary product must have exactly the requested sign. No free negation. Produced parents stay available. A different operation library changes the classification of stalls.

## Proof of completeness

Represent the missing set by E. A block t in T can produce a parent just when $|t\cap E|=1$. After that production, delete the recovered parent from E. No remaining missing parent can lose a previously available triple as a result. The final unrecoverable set is the largest subset of E with no block meeting it once. Indeed no member of such a subset can ever be the first member restored. Conversely the state at termination has precisely that property.

Enumerate all nonempty such sets of size at most twelve. Begin with each singleton. Whenever a block meets the partial set exactly once, any stalled extension must add at least one of the remaining three members of that block. Branch on those three choices. Discard partial sets past the size bound and coalesce identical partial sets. Stop on a stalled partial set. This last pruning finds every inclusion-minimal stall, since a minimal one cannot have a smaller nonempty stalled subset. The [search](stopping.py) visits 406,837 distinct partial sets and finds 231 minimal stalls, all of size twelve. Hence there are no smaller stalls, every twelve-set stall is minimal, and every other twelve-set completes once a single parent returns. The total number of twelve-sets is $\binom{28}{12}=30{,}421{,}755$.

## Why precisely 63 are ambiguous

Two coherent calibrations differ by a member of A. They agree everywhere still visible exactly when that difference is supported on E. The smallest nonempty support has size 12 and there are 63 of that weight. Each such support is a stall because every block meets it evenly. At size 12 the only possible nonzero invisible difference has to occupy all of E. Thus one bit is missing in each of these cases. Access only to functions of the surviving signs cannot restore it. The other 168 stalls have a unique completion. Their signatures are also different. Each meets eight T blocks in zero positions, twelve in two positions and eight in three positions.

## Restore a unique but stalled history

Remove the following labels.

    9, 13, 19, 22, 26, 29, 36, 39, 44, 46, 50, 57

All sixteen survivors are known. No elementary triple works, yet the native fibre test separates all 128 possible calibrations. Two ways out expose exactly which extra capability matters.

**Keep the inputs commuting and permit a longer word.** The three available labels 11,41,43 XOR to 9. Their product has the wrong sign in every order. Since $L_{11}^2=-I$, the following works.

$$L_{11} L_{41} L_{43} L_{11} L_{11}=L_9.$$

**Use three inputs and permit an ordered noncommuting product.** The surviving labels 15,51,53 XOR to 9. Of their six orders only two work.

$$L_{51}L_{15}L_{53}=L_{53}L_{15}L_{51}=L_9.$$

For example $\beta(51,15)=0$, $\beta(51,53)=1$ and $\beta(15,53)=1$, giving even crossing parity in the first word. Swapping 51 with 15 reverses it. Both constructions survive every allowed affine calibration by the XOR identity and odd length.

After restoring 9, the original direct rule alone suffices. The same conclusion holds for **any** missing parent restored first in any of the 168 cases, since only eleven then remain absent.

The finite check finds exactly 30 commuting quartets with one missing member per uniquely determined stall. Every one has the wrong direct sign and admits a five-factor repair by repeating a surviving input twice. There are also 74 noncommuting quartets meeting each such stall once. Every one admits both signs by ordering. The three-factor rescue is shortest among arbitrary ordered words and five is shortest for pairwise commuting input labels with repetitions. An even word fails under simultaneous reversal, a single surviving parent has the wrong address, a repeated-input triple has a surviving address, and a distinct commuting triple is excluded by the stall.

**The same number twelve has three precise roles.** It is the smallest support of a hidden coherent calibration change, the smallest count of missing parents that can prevent every elementary return, and the minimum support including the target required to cancel every unknown split in a universal word. The first and third are governed by the same linear space. The middle is a condition on the actual list of available operations. The 168 extra stalls measure their difference.

[Enumeration and order checks](stopping.log) · [Native paired collision and decoder](receipts/twelve.json) · [Source](stopping.py)
