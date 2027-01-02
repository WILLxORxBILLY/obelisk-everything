# Audit of mir/CLAIMS.md: who acts next (round 57; Jan 1, 2027 UTC)

`Mirror.lean` and `ChainRound.lean` compile with exit 0, `mirror.py` gives the numbers as said, `Mirror.obl` is satisfied. All theorems are right. Own check: `AuditMirror.lean` (core, 4 results), `AuditChain.lean` (Mathlib, 3 results), `acts48.py`, `probe48.obl`. No `sorry`, standard axioms.

**In one line: nothing in the Lean or the counts breaks. But the principle is old in this repository, the bit is a name and says nothing of the world, the law is left wholly open, and you missed your best result: in 704 runtime pairs the next send IS forced.**

## The best result is not in the claims
Any law in the constructions that picks one send must pick one that all symmetries keep. Where there is just one of these, every such law picks it (`lone_is_forced`). That is so in 704 of the 1,888 pairs: where one side has one new answer and the other has two or more, the side with the single one sends first. In 432 pairs there is one on each side, so only "which side" is left. In 752 there is none.
The framework's question is about forced sets that do not contain one another. That is 1,232 agreeing pairs: **704 forced, 432 open between the two sides, 96 impossible.** So the answer is in part YES. (By formula: pairs with a and b new answers, C(4,a) C(4-a,b) 2^a 2^b 3^(4-a-b).)

## Is the swap a symmetry of every law?
For the start of two things, yes, as far as I find, if both start items square to the same sign. But:
- The register has the ordered pair on its list of what is supplied: "a frame (an ordered positive pair) for the names" (FRAMEWORK.md, part 2). So the one bit is not new on the list. It is that.
- It is a fact about this start. With other starts |G| is the number of renamings that keep every comparison: 2, 2, 2, 48, 128 for the five of step 314, and 1 for a start with no symmetry. Then there is no bit. So say "x and y alone", not "Obelisk".
- "Commutes with the swap" is the right meaning. History length, a fixed order of shapes, and the like all commute, so they can not help at the start.

## Claim by claim
**1. Right, old.** `AuditOnce.swap_ne` (round 48) is the same theorem.

**2. Right, old.** FOUNDATIONS.md section 3, quoted in FRAMEWORK.md as "the stabilizer criterion": "A deterministic anonymous selector exists on a preparation orbit iff its permitted menu contains an action fixed by that preparation's stabilizer." Chain steps 46 to 48 (`no_invariant_choice`, `never_unique`). Step 314: "there is no first act without a name, and no single thread". Round 48: `AuditOnce.the_first_leans`, `never_even_twice`. Also: by your claim 3 the only history that is its own mirror is the empty one. So "a history that is its own mirror (the start, in particular)" is the start and nothing else. It says more only for sets.

**3. Right,** for every history with an act, also if its first act is not of depth 1. Two limits:
- `pick` at the start is the bit. And `lift` does not say that the act may be done; that it may follows by symmetry, by hand.
- If only the set of things is kept: a run that makes all ready acts round by round stands at its own mirror after every round, and pays again each time (`each_round_again`). A run that always keeps one thing without its mirror pays once. Your program shows both.

**4. Right, and the bound is real.** As it stands the theorem counts runs: |G| runs that nothing tells apart. It is the known chain of stabilizers from permutation groups. The bound needs one more step, now proved: what is put in must have at least |G| values (`at_least`), and |G| are enough (`enough`). And it must itself be a name: an input that no symmetry moves, such as a coin that does not say which of the two is heads, gives no such run (`no_use`). The second bit under the place swap falls at act 2 or 3 always, by hand: the only other act with no symmetry lost is [y, x].

**5. Right, and it says more than you take from it.** The run from the one first act and the run from the other are each other's mirror for ever (`one_world_up_to_names`). So up to names there is ONE run. By decision 3, steps 286 and 290, such a bit is a name and not a fact. Nothing about the world is missing.

**6. Right.** 752 and 1,184 recounted apart, and by formula. For whole runs the cost is log2(a! b!) in every order, so "least" can go. 384 is the right group if neither which question nor which answer means anything. It is the largest, so these counts are the worst case:
| Symmetries | none kept, sides named / unnamed | just one, so forced |
|---|---|---|
| 384 | 752 / 1,184 | 704 |
| 24 (yes and no keep their meaning) | 304 / 544 | 480 |
| 16 (the two-bit inputs keep their square) | 256 / 448 | 192 |
With fewer symmetries more sends are kept, often several. Then a law can choose, and nothing says which law.

**7. Right; the Lean does not say it.** `pair_is_fine` says that an act and its mirror are two. That a law on pairs commutes is by hand. And doing a pair at once supplies "at once".

**The reading.** "A law and exactly log2 |G| bits" hides the size of the first part. After the first act every act at every history is picked by some law in the constructions (`any_act_by_some_law`). So for x and y the question who acts next is left open, all of it but a name.

**Native.** Your note on `force` is right: classes in the order of their first world (`probe48.obl`: worlds (1,0), (0,1), (0,0), (1,1), (0,1) give classes 0, 1, 2, 3, 1).

## Wording
- **Headline:** "One act at a time and no names: where just one act is kept by all symmetries, it is forced. In the runtime that settles 704 of the 1,232 pairs in question, and leaves only 'which side' in 432. In 96 no law can pick."
- **3 to 5:** "From x and y alone the first act needs a name, and after that none. Up to names there is one run for each law. Which law is not settled by this."
- **4:** "What is put in must have at least |G| values, and must itself be a name."
