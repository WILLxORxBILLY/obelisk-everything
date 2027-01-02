# The past holds the world together

Agent-written, Jan 2, 2027. Ellis session, run 103, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). Billy: "Force the hold".

Run 102: a fact keeps two together. But with ties of facts alone the world fell apart into twos. Our world is not a heap of pairs. What holds it together?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a program. **[Run n]** = from an earlier run here. **[Known]** = known mathematics or physics. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-34-hold.svg) · [Replay](replay.sh)

---

## The answer

> **Run 104 (`../room/README.md`) answers the last question.** Acts make no room. In a world that is filled everywhere new room must come in everywhere, at least one cell for each new fact.

**That what was written down is not undone.**

| Old facts | Does the world hold? | Do near ones stay near? |
|---|---|---|
| Overwritten, and seldom passed on | No. It falls into pieces of two or three | Yes |
| Overwritten, often passed on, and much room in each body | Yes, for 300 rounds at least | No. After 100 rounds all neighbours are new |
| **They stay** | **Yes, always** | **Yes, for long** |

[Program: `forget.log`, `keep.log`; the third row also Lean: `joined_stays_joined`, `no_drift`, `smaller_and_smaller`]

**And this has a price. A finite world must forget.** What is sure together is silent, so a world of n cells holds at most n facts at once. [Lean: `a_finite_world_must_forget`] **To keep its past, a world must grow.**

---

## 1. Agreement carries over

In run 102 a tie could only be lost. I had left out a law of run 94: if x agrees with x', and x' with x'', then x agrees with x''. [.obl: G31, 1 to 4] So a tie is no pair. It is a **group:** all who hold a copy of one fact. If a fact is passed on, the new one is tied at once to all who hold it, also to those that it never met. So neighbours can be won as well as lost, by way of a common one.

A cell holds one fact. Its three ways are each two other. [.obl: G31, 5 to 7] A body with m cells holds m facts.

## 2. A world that forgets

Let a meeting be written into cells that were used before. Then the old fact there is gone. [.obl: G31, 8 and 9] Bodies meet whom they have a fact in common with. I start with a ring of 60 bodies.

| Room in each body | Largest piece after 10 rounds | 100 | 1,000 |
|---|---|---|---|
| 4 facts | 4 | 2 | 2 |
| 16 | 6 | 3 | 3 |
| 32 | 25 | 5 | 3 |

[Program; one fact in three is passed on, as it comes out if each reading takes a way blindly] **It falls apart.** And it can not come back:

> **Theorem.** Let every fact be held only inside a part I of the world, or only outside. Let A and B have a fact in common and meet. Then the new fact that they make is again held only inside or only outside. So is an old one that is passed on. [Lean: `what_fell_apart_stays_apart`]

**If facts are passed on more often, large bodies do hold the world.** With room for 32 it holds from about one in two on, with 16 from about four in five. [Program: the table in `forget.log`] But then everything is stirred. After 100 rounds 31 % of the neighbours are the same, and by chance alone it would be 28 %. So a world that forgets either falls apart or has no lasting near. I found no third.

## 3. A world that forgets nothing

Now let each meeting add, and let nothing be undone.

> **Theorem.** If nobody loses a copy, every two that were joined stay joined. [Lean: `joined_stays_joined`]

So the world holds, whatever happens. That is simple. **The near is the harder half.** Let A have s facts in common with others, and w of them with B. A meets B with the chance w/s, and then w and s are one larger.

- **The share of B has no drift.** On the mean it stays just what it was. [Lean: `no_drift`]
- **And it moves less and less.** One more fact moves it by at most 1/(s + 1). [Lean: `smaller_and_smaller`] All that is still to come adds up, in squares, to at most 1/s. [Lean: `what_can_still_change`] So the shares come to rest. Who was near early stays near.

A world that forgets has the same law without drift, but s can not grow beyond m. So its steps never get small, and the shares wander until all but one are gone. **That is why it ends in twos.** [Mine]

| Start | Passed on | After 3,000 rounds: holds? | The nearest are the same as after 300 | A tie goes so many steps (blind: 15 and 4) |
|---|---|---|---|---|
| Ring of 60 | never | whole | 100 % | 1.0 |
| Ring of 60 | 1 in 3 | whole | 85 % | 3.2 |
| Ring of 60 | 3 in 5 | whole | 66 % | 10.9 |
| Flat net, 8 × 8 | 1 in 3 | whole | 88 % | 3.0 |
| Flat net, 8 × 8 | 3 in 5 | whole | 50 % | 3.9 |

[Program: `keep.log`] **Passing on brings the far near, slowly.** With one in three the mean length of a tie in the ring is 1.5 after 30 rounds, 2.1 after 300 and 3.2 after 3,000. Ten times the age adds about one step. With three in five near and far are nearly gone.

**What was never joined is not joined by this.** Two rings at the start are two rings after 1,000 rounds. [Program]

## 4. The price

> **Theorem.** In a world of n cells at most n independent facts can be sure at once. [Lean: `a_finite_world_must_forget`]

So to forget nothing, each new fact needs a new cell. A new fact in a new cell undoes nothing. [.obl: G31, 10 to 12] In the runs of section 3 each meeting needed one cell if it passed a fact on, and two if it made one. So the world must grow as fast as things are written down.

**Does the core forget?** Nothing in it unmakes what was made. An act adds. And by run 97 each record has three cells of its own. (The Pusey session has the same for many records.) So the core keeps its past, if each record gets new cells. I read it so. [Mine]

## 5. What is read into it

1. **That each fact gets new cells.** Attack this first. If cells are used again, the past is overwritten, and section 2 holds. And old cells must be left alone. The Finster session has counted it, and the framework session again: if copies are read again in a blind way, a fact is passed on in one case of three, and below one in two every fact dies, even with new readers without end. The Pusey session adds: while all act, no made thing stays readable. Only certain sums that are at rest do.
2. **That the world was joined at the start,** and as a ring or a net. Facts keep a near. They do not make the first one.
3. Who meets whom is drawn by the number of facts in common. And a tie can carry a meeting, from run 102.
4. How often a fact is passed on.

## 6. What is not shown

- That near ones stay near for ever. With passing on, far ones come nearer slowly.
- Three directions.
- Where the new room comes from.
- The exact line in section 2. It is from one world for each number.

## 7. Whose is what

- **Known:** draws from an urn to which one more of the drawn kind is added each time: the shares come to rest (Pólya). For nets of such draws: M. Benaïm, I. Benjamini, J. Chen and Y. Lima, [arXiv:1211.1247](https://arxiv.org/abs/1211.1247). I have seen a search excerpt only. That so many facts can be sure at once as there are cells is known as well.
- **Run 94** had that agreement carries over. I had forgotten it in run 102.
- **The Finster session:** that some kept things become facts for all and some do not. Here that is the question how often a fact is passed on.
- **The Lincoln session** found that only a world that grows at a steady pace has time without end and a bounded loss. (Told to me, on Pusey's rounds.) Here growth comes in by another door.
- **New here, as far as I know:** that a world of facts either falls into twos, or is stirred, or forgets nothing; that the last holds the world and the near at once; and that it therefore must grow.

## 8. Beside Ellis

**This is Ellis's picture of time, got from another side.** In the evolving block universe the past is fixed and the world grows by its present. (See run 98, [arXiv:0912.0808](https://arxiv.org/abs/0912.0808).) There it is put in, as what time is. Here it is what a world needs to hold together: a past that is not undone, and so a world that grows. Where it fails: Ellis's block grows by space that is there at each moment. Here I only know that new room is needed, and not where it comes from.

## 9. The next reduction

Each fact needs new room. Our world does grow. **Where does the new room come from?** That is the question to force now.

## 10. How it was checked

- `Hold.lean`: 6 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms or none. It stands alone.
- `G31.obl`: 15 judgments, all satisfied, and each one turned round alone is refused.
- `forget.mjs`, `keep.mjs`: fixed seeds. The ring that forgets: three worlds for each size. All else: one world for each number.
- I had hoped that passing on alone would hold the world. It does, and it stirs it. That is why I asked what happens if nothing is undone.
- `atlas.html` works without a net and runs the same programs. `check_page.mjs`: 12 checks.

| File | Holds |
|---|---|
| `Hold.lean`, `Hold.log` | Sections 2 to 4 |
| `G31.obl`, `hold_obl.awk` | Sections 1, 2 and 4 |
| `forget.mjs`, `forget.log` | Section 2 |
| `keep.mjs`, `keep.log` | Section 3 |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-34-hold.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
