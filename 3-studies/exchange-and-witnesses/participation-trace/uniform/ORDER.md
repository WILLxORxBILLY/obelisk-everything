# The Three Contact Theorem

[Inspect the forced triple](triple/Index.html) · [Try both sequential orders](order/Index.html) · [All rank-four schedules](width.json) · [Independent criterion](triangles.log)

**Every simultaneous round of the all-contact XOR law can be executed in groups of at most three contacts. Three is sometimes necessary.** There is an exact test for whether one, two or three suffice.

The requirement is to execute each initially active pair once and only once. Both inputs must be present at the start of their group. Group outputs toggle by parity, and the final population must be the original snapshot result. New contacts do not enter the list. We use raw role coordinates during the execution and permit reduction afterward. If the span stays full at the end it cannot have dropped in the middle. The schedule preserves final occupancy, but intermediate disappearances followed by reappearances need not preserve uninterrupted lifetimes. The result is a schedule existence and minimum theorem. It assumes the input contact list and allows a choice of order. Autonomous agenda formation remains open.

## The Last Send Theorem

Fix **any** selected list of distinct initial contacts, initial roles S and final roles Y. Write D = S ∖ Y. Start with the retained originals W = S ∩ Y. Work backward. One may add a nonempty group G of at most b missing originals to W when every x in G has some selected contact producing x with both inputs in W ∪ G. Iterate until no such group exists.

This exhausts S exactly when a schedule of maximum group size b exists.

- **Necessity.** In a legal schedule, look at the last group touching each deleted target. That group must toggle it off. Read these last groups backward. The inputs of a last send were present before that group. A deleted input must have its last removal in that group or later. Hence it is already in W or is among this group's deleted targets. At most b such targets can occur together. Taking any admissible backward step cannot hurt, since an enlarged W can absorb the remaining members of any previously admissible group.
- **Sufficiency.** Reserve one witnessing send for each deleted target. First run all unreserved sends in blocks by target, one send at a time. Each original target now receives an even number in its block. None of its producers requires that target as input, since two distinct nonzero roles cannot sum to either parent. Each block thus restores all original inputs before the next block. Targets outside S were never required as inputs. Now execute the reserved groups in reverse of the backward construction. Every input is present when used. All sends are consumed exactly once.

With just two sends, failure of both orders means each output is an input of the other. They share the same third role. For example, from {1,2,3,4,5,8} the sends (1,3) and (2,3) delete 2 and 1. No order executes both. The endpoint has rank four but capacity falls from 15 to 10. On {1,2,3,5,9} the same two sends drop the rank from four to two. Single sends preserve both rank and closure. [25,416 small schedule comparisons with exhaustive order search](serialize.log)

## Why three is the sharp bound

Return to the list of **all** initial contacts. Form the collection of additive triangles {x,y,z} contained in S with x+y=z and B(x,y)=1. Every pair in such a triangle emits the third member. Every deleted role belongs to at least one of these triangles because it was emitted an odd number of times.

1. For width one, start with retained originals. Repeatedly add the missing member of any triangle with two available members. Width one suffices exactly when this reaches S, by the last-send criterion.
2. For width two, a triangle with just one available member can recover its two others in the same backward step. Two suffice exactly when every component of overlapping additive triangles touches a retained role. Indeed a component with no retained member cannot start with just two, since its first recovered member requires two distinct other members of the same component.
3. For width three, take any missing member and one triangle containing it. All its missing members can be added together. Repeat. A single occupied additive triangle with all three contacts active disappears entirely. None of its three last sends can occur earlier than either other one. The bound is sharp.

Ordinary graph triangles only express three mutual contacts. Additivity also requires that each pair emit the other member. The distinction matters. Contacts outside a trapped additive triangle can produce other roles without providing any alternative last send for these three targets.

## The Forced Triple Theorem

On the [48-step orbit](batch/README.md) only transition 25 (array index 24) needs three at once. It has 26 original participants, 159 contacts and 25 additive triangles. The three roles 28, 47, 51 all depart, and the only occupied additive triangle touching any of them is their own. Thus the required sends are

    47 + 51 → 28
    28 + 51 → 47
    28 + 47 → 51

Each must occur in the same group as both others. All other contacts can be arranged in groups of one or two. At this transition the target includes 35 roles. The full cycle has 40 transitions requiring only single sends, seven requiring pairs and one requiring a triple. [Constructive schedules](width.log) · [Independent triangle test](triangles.py)

![The three mutually required sends in phase 25](triple/frame.png)

Across all 31,072 connected spanning rank-four configurations, weighting each representative by its orbit size, the exact counts are 7,486 requiring single sends only, 14,460 requiring pairs and 9,126 requiring triples. There are 18,780 cases where the old and new closures agree but the listed sends cannot be ordered one by one. The endpoint is reachable using a different list. Equality of closure answers a reachability question, whereas the last-send test answers an execution question.

## The Forgotten Schedule Theorem

By **Obelisk.recovery_iff_constant_on_fibres**, the anonymous present cannot recover the minimum group size required by its previous all-contact round. The same seven-member present reached from entries 0 and 66 of the [atlas](atlas.json) has respective minima one and three. Across all 110 rank-preserving anonymous inputs, at most two different minima occur in any one output fibre. Exactly one unrestricted bit suffices by indexing the possibilities in each fibre. [Checked minimum](native/timingBit.checked.out)

By **Obelisk.recovery_iff_constant_on_fibres**, a restricted menu of twelve binary tests instead requires exactly four tests chosen in advance. [The search](simultaneous.py) tests the low bit of each of the following quantities in order, indexed from zero.

    old size, closure size, contacts, graph triangles, additive triangles,
    removals, retained roles, entries, minimum degree, maximum degree,
    half the number of odd degrees, floor(old size / 4)

The native engine found five optimal sets. One uses graph triangle parity, additive triangle parity, minimum degree parity and the third binary digit of the old population. The first eleven tests together had failed on three pairs of histories, which prompted adding the last candidate. This is an exact retrospective result for the stated menu. No optimality over other possible measurements is implied. [Native receipt](native/timing.checked.out) · [Independent subset check](audit.log)
