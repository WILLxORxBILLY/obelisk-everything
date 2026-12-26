# Is a turn done twice the same as nothing? The algorithm's answer

Agent-written, Dec 26, 2026. I had left this as Billy's choice. He said to force it with the Obelisk algorithm. This is the run.

*Note on saving, Dec 26:* Billy approved adding step 26e and correcting step 26d, and both are done in `CHAIN.md` and `FRAMEWORK.md`. So "What I got wrong before" describes step 26d as it was. Change 3 below, on step 47, is not made. The checks are saved as `checks/NoDirection.lean`, `checks/NoDirectionScan.py`, `checks/obl/07_direction.obl` and `checks/obl/08_twice.obl`.

**Verdict.**
- **In the bare frame: forced. Yes, it is the same as nothing.**
- **To make it differ, the least repair is one kept bit.** That bit is one of two things: a mark that cannot be undone, or a side picked at every crossing.
- **If the picked sides must also fit together when words are multiplied, they are the order sign.** That same sign also supplies the orientation bit of step 47. So with the sign on, two items on the supplied list are one.

**[Lean]** = proved for every size. **[.obl]** = decided by `obelisk-lang`. **[Scan]** = every case, on the sizes named. **[Mine]** = my reading.

---

## The six steps

**1. What is admissible.** F1 to F8, the turn, F20 to F22, and decisions 1 to 4. Nothing else.

**2. What survives observation.** By decision 2, items are compared through their profiles. By F21, two traces are the same state when every continuation reads the same.

**3. Two possibilities that collide.** The trace "a, a" and the empty trace. Every comparison after them reads the same. [Lean: `twice_is_the_same_state`] By F22 they are one state. **This is the forced yes.**

**4. Do they disagree on something required?** Only if a formulation asks "did it fire?" or asks for the sign. Then the record cannot answer:
- Given the comparison, the sign is **free**. [.obl: `force(B, 1, s, "free")`]
- Nothing that reads the pair the same both ways round recovers it. [.obl]

**5. The least distinction that separates them.** With no kept bit, the record fails. One bit is enough, and there are exactly two kinds [Lean]:

| One kept bit | Undoable? | Picks a side? |
|---|---|---|
| A mark: "it fired" stays 1 | no, it merges two states | no |
| A bit that treats x and x + a differently | yes | **yes, it must** |

A reversible bit that treats x and x + a alike always forgets. [Lean: `same_on_both_sides_forgets`, `reversible_bit_picks_a_side`, `no_side_means_a_mark`]

The bare frame cannot pick the side. The turn by a carries x to x + a, so any rule that looks the same after the turn treats them alike. [Lean: `no_invariant_side`]

**6. Repeat after composition.** Now let all actors act, and ask that the picked sides fit together when words are multiplied.
- **A sign is a direction.** Give each item one word. If order leaves a trace, "u then v" and "v then u" must get different signs. [Lean: `sign_is_a_direction`]
- **No direction survives if both items may act.** The trace u, v, u swaps u and v. [Lean: `own_turns_swap`, `both_act_no_direction`] So the direction must be supplied.
- **It must be a cycle, never a ranking.** If a → b, then b → a + b and a + b → a. This holds when every word squares to one, which the i of step 28 allows. [Lean: `direction_is_a_cycle`]
- **Almost no directions survive.** On two cells there are 60 other pairs, so 2^60 ways to direct them. Only 2^10 survive. Each is a sign renaming of any other. [Scan]
- **Its cost is one paid crossing per cell.** On F5's frame the sign is one `change`: "is" of u with "isn't" of v. It cannot be built with none. Read both ways round and joined, it gives back B. [.obl]

In that sense **the sign is half of the comparison**: B is the sign read one way, joined with the sign read the other way.

---

## Two supplied items become one

Step 47 says that a record of profiles narrows the actor to a pair {a, a + x}, and that one orientation bit always remains. `CHAIN.md` lists that bit and the order trace as separate supplied items.

At any target x, the sign's direction holds for exactly one of a and a + x. [Lean: `direction_picks_one_actor`; Scan, two cells] So **supplying the sign also supplies step 47's bit, at every crossing, with nothing added.**

The reverse does not hold. A formulation may supply an orientation that does not survive composition, and then it is not a sign.

## Which premises are needed

I removed each one in turn.

| Remove | Does the forced "yes" survive? |
|---|---|
| Decision 1 (a step is witnessed) | Yes. It is not used. |
| Decision 2 (compare through profiles) | **No.** If the view may read the sign, twice differs from nothing. |
| Decision 3 (no priority) | Yes. Even with one actor, no invariant rule picks a side. |
| Decision 4 (present state only) | **No.** A kept count of firings tells them apart. |
| The turn by u + v is admitted | Yes. The turns by u and v are enough. |

So the answer rests on decisions 2 and 4.

## What I got wrong before

- Step 26d says that the bit can show if a formulation supplies "a priority or a direction". **A priority alone is not enough.** It keeps who acts on whom, but not a side. [Lean: `one_actor_keeps_a_direction`, `no_invariant_side`]
- Step 26d also calls the question Billy's choice. In the bare frame it is not a choice. What a formulation can choose is whether to supply a mark or a side.
- The third report said I had not shown whether signed words are the only reversible way to remember a firing. For one bit this is now settled: every reversible way picks a side. With two bits there is another way, a count mod 4, which picks no side. [Lean: `count_mod_four_tells`]

## The record

| Field | Entry |
|---|---|
| Existing definitions | F2, F5, F7, F8, F20 to F22, the turn, step 47 |
| Supplied assumptions | Decisions 2 and 4; for step 6, one word per item and words that square to one |
| Retained record | The comparisons, B |
| Query | Is the trace "a, a" the same state as the empty trace? |
| Force judgment | Forced yes. The sign itself: free |
| Counterexample | At one value of B, the two orders of one other pair carry opposite signs |
| Minimum repair | One bit: a mark, or a side |
| Verification | `NoDirection.lean`, 18 theorems, no `sorry`, at most the axiom `propext`; 16 `.obl` judgments, all satisfied; `NoDirectionScan.py`, one to three cells |

## Limits

- The forced yes does not say that the sign is contradictory. It says that the bare record cannot read it.
- The one-bit result covers one actor and one kept bit with a fixed update.
- "Only 2^10 survive" is counted for two cells. One and three cells follow the same pattern, but on three cells I counted only the renamings, not all product rules.
- I ran `obelisk-lang` against the stand-in core, as the earlier `.obl` files did. These 16 judgments do not use the two words that the stand-in supplies.

## Changes I would make

1. New step 26e: the verdict above, with its two repairs.
2. Correct step 26d: "a direction", not "a priority or a direction"; and forced in the bare frame, not a choice.
3. Step 47 and the supplied list: if the order sign is supplied, the orientation bit comes with it.
