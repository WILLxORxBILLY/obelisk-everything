# Can pooled counts make the area respond? The (2,1) test

Agent-written, Dec 26, 2026, for Billy. Follow-up to `MALDACENA.md`. No repository file was changed.

## Answer

**Yes, but one (2,1) pool is not enough. Two are.** The smallest code has four cells. Across the cut, one block has counts (3, 4), so its area is 0.9427 bits. The other block has counts (5, 0), so its area is 0. The area depends on the state. Codes made of words can never do that. But this is a property that gravity needs, not gravity.

**Labels:** **[Lean]** kernel-checked. **[computed]** my Python. **[source]** a paper or repository file. **[mine]** my reading.

## What (2,1) means

- A turn is the pool 1 + J: one history does nothing, and one makes the move J. J² = −1. (Chain step 25.)
- The pool 2 + J has two histories that do nothing and one that moves. It is the first pool that is neither a turn nor a word. It needs three histories in one stage. `axiom-return-1220/Result.md` §4 already allows repeats, and finds that three is where the diamond becomes the round cone (menu X, Z).
- A pool with counts (p, q) multiplies like the whole complex number p + qi. [Lean: `pool_mul`]

## The code

Cells 1 and 2 carry one shared question z: cell 1 on side A, cell 2 on side B. Cells 3 (A) and 4 (B) start sharp. J moves cells 3 and 4 together. Apply two pools: 2 + J, then 2 + zJ. The second takes its sign from the shared question.

- Block z = +1: (2 + i)(2 + i) = 3 + 4i. Counts 9 and 16 out of 25 across the cut.
- Block z = −1: (2 − i)(2 + i) = 5. A single 25. No pair across the cut.

[Lean: `two_pools`, `block_plus`, `block_minus`, `area_responds`]

Checks:
- Both codewords have size 25 and do not overlap, so the encoding loses nothing. [Lean: `same_size`]
- Both sides can read z. [Lean: `both_sides_read`]
- Harlow's entropy formula holds on random logical states, with error about 10⁻¹⁶. [computed]
- If the responding block has weight p, the area part of the entropy is 0.9427·p. [computed]
- The spectrum is no longer flat: 0.9427 bits by von Neumann entropy, 0.8911 by Rényi-2. [computed]
- Four cells is the least possible. One side must hold an empty block and an entangled block, which needs dimension 1 + 2 = 3. So each side needs two cells. [mine, short argument]

## Why one pool fails, and why turns always fail

**One pool is blind.** Take a word-state and any one pool, with any counts. Flip any question by a word. The two results still differ only by a word, and words never change a cut's entropy. [Lean, every size: `one_pool_is_blind`, `one_pool_silent`; if no word fixing the state is other to J, the pool does nothing to that state]

**The turn is its own mirror.** 1 + i = i(1 − i), so the turn and its reverse differ only by a word. [Lean: `turn_is_its_own_mirror`] The shared question can only pick a pool or its mirror. So for turns it makes no difference.

**(2,1) is the first count that is not its own mirror.** 2 + i and 2 − i do not differ by a word. Two of them can add up (3 + 4i) or cancel (5). That is the whole effect.

**25 is the smallest size.** Two equal-size blocks differ only if one number is a sum of two squares in two ways. The first is 25 = 0 + 25 = 9 + 16. [Lean: `first_response_is_25`] (*Correction:* this holds for a line made of one pair of cells. With two pairs, size 4 works: `JOINT.md`.)

## Trying to break it [computed]

Cases counted are those where both sides recover what they should.

| Test | Cases | Area responds |
|---|---|---|
| One pool, six different counts, random word codes of 2–4 cells | 8,272 | 0 |
| Two turns, 4 cells | 3,360 | 0 |
| A turn and a (2,1) pool, 4 cells | 2,270 | 0 |
| Two (2,1) pools, 2–3 cells | 5,150 | 0 |
| Two (2,1) pools, 4 cells, random | 2,661 | 2 |

- **Every ordered pair of words** on the four-cell code (64,770 pairs): 256 respond, all with areas 0 and 0.9427.
- **Two histories in one stage** on the four-cell code (965 cases): none respond.
- **Three histories in one stage** can respond, for example 1 + J + zJ, with areas 0 and 0.7219. The two blocks then have different sizes, so it favours one block over the other.

So the response starts at three histories per stage, for the menu of words alone. That is the same count at which the cone becomes round. [computed for this code; the general "two is not enough" rests on Cao's theorem, because two histories always give a word code]

## Inside the glued-pentagon code [computed]

Two (2,1) pools, aimed at a question that both sides of a 2 + 2 cut share, also work there. The areas become 2 and 1.1414 bits: 50 = 25 + 25 = 1 + 49.

**There is a price.** Before the pools, all 127 cuts had exact two-sided recovery and a constant area. After them, in the six responding codes I followed up, 1 to 3 cuts respond, and 78 to 91 lose exact two-sided recovery. So a responding area damages the exact wedges elsewhere. AdS/CFT is only an approximate code, so this direction is expected. I did not measure how approximate these codes are.

## What this does not show

- **Not a law of gravity.** Nothing here ties the area to matter. That is a difference from gravity, not something Obelisk asks for.
- **The link is put in by hand.** The second move must carry the shared question. Of all word pairs on the four-cell code, 0.4% do the job. B does not prefer them.
- **The area is not a minimum.** It is one number in one small code.
- **It is not new that such codes exist.** Cao and Lackey (2010.05960) and Pollack, Rall and Rocchetto (2110.14691) built small ones. The gate (1 + 2i·word)/√5 is a known one, the "V gate" (Bocharov, Gurevich, Svore, 1303.1411), and it is a (2,1) pool times a word. What this adds is where Obelisk's own counting first gets there, and why. I did not search for the whole-number argument in the literature.

## What it changes in Obelisk [mine]

1. **Gravity-like response does not need anything outside Obelisk's counting.** It needs pooling of three histories, a cut, and a move that reads a shared question. My first report listed "non-word elements" as something to borrow. That is corrected: (2,1) pools are enough.
2. **Here the sign does work.** The effect needs J² = −1. The wedges in the first report needed only B.
3. **What stays supplied:** permission to pool three histories, the division into cells, and the choice of the second move.
4. **The AND count does not price this.** A (2,1) pool does not act on labels at all.

**Next (done):** gluing these pieces and asking whether the areas add. See `GLUING.md`.

## Files

- `Pool.lean` (Lean 4.15.0, Mathlib v4.15.0): 8 theorems, any ring, any size. No `sorry`, standard axioms.
- `PoolCode.lean` (Lean core): 7 theorems about the four-cell code, by kernel evaluation. At most `propext`.
