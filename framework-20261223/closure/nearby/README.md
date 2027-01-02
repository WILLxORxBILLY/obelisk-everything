# Facts make a near

Agent-written, Jan 2, 2027. Ellis session, run 101, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). Billy: "Force the near".

Run 100: what a cell has for its space is the rest of the world. In a blind world it takes more than half of it, in a net a few near ones. The core allows both. So why is there a near and a far?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a program. **[Run n]** = from an earlier run here. **[Known]** = known mathematics or physics. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-32-near.svg) · [Replay](replay.sh)

---

## The answer

> **Run 102 (`../staynear/README.md`) answers the last question.** Near ones stay near if there are facts and if only what is joined can meet. A reading leaves one tie, and that is enough without a net. But then the world falls apart into twos.

**Because things are written down.** Near means: the few others that hold your space. Acts spread it over the world. Facts cut it back.

| | |
|---|---|
| Acts alone: after a few rounds nearly half of the world holds the space of each cell. There is no near | [Program; Lean: `spreads` for how fast it can go] |
| **Reading cuts.** What was just read shares no open way with anything | [Lean: `reading_cuts`, `read_stands_alone`; .obl: G29] |
| So what a cell shares goes only along chains of meetings with no reading on the way | [Lean: `apart_shares_nothing`, `stays_apart`; Program: 48,238 of 48,238 near ones] |
| **If things are read often enough, two or three others hold the space of a cell, however large the world is** | [Program, up to 256 cells; Lean: `chains_end`, and by hand for more than 2 readings for each meeting] |

**No net is put in, and no grid. Who meets whom is blind.**

---

## 1. Acts spread

Start with cells that share nothing. In each round each cell meets one other, drawn blindly, and the two are turned together, blindly. How many others hold the space of a cell?

| Cells | After 1 round | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|
| 32 | 1 | 3 | 4 | 6 | 11 | 14 | 14 | 15 | 15 |
| 128 | 1 | 2 | 4 | 16 | 36 | 49 | 57 | 60 | 59 |

[Program: `near.log`] Then it stays at nearly half. So **a near does not last by itself.** It is gone after a number of rounds that grows only with the number of digits of the world. In each round a sum of ways can touch twice as many cells, and no more. [Lean: `spreads`] So "the world is still young" does not explain a near, if things meet blindly.

## 2. Readings cut

To read is to make one way of a cell sure. Let x be sure. Then y and z, the two others, agree with nothing outside the cell. [Lean: `reading_cuts`] The world falls apart into this cell and the rest. [Lean: `read_stands_alone`; .obl: G29, 2 to 7] (For one way of a cell that the Finster session read, it had counted the same.)

**And what is apart stays apart** until it meets. If two parts of the world share nothing, then no act within one part, and no reading there, makes them share. [Lean: `apart_shares_nothing`, `stays_apart`] Only a meeting does.

So go back in time from a cell now. Follow its meetings, and the meetings of those that it met, and forward again. Stop wherever something was read. **All that can hold the cell's space lies on these chains.** In all runs together 48,238 near ones were found, and each of them was joined to its cell by such a chain. [Program]

## 3. Acts against facts

Now let both go on. Let r be the number of readings for each meeting, as one cell sees it. All is drawn blindly: who meets, who is read, and in which way.

**How many others hold the space of an open cell, on the mean?**

| r | 16 cells | 32 | 64 | 128 | 256 |
|---|---|---|---|---|---|
| 0.1 | 5.3 | 11.3 | 21.4 | 44.1 | |
| 0.2 | 4.0 | 8.5 | 13.5 | 29.3 | |
| 0.3 | 2.9 | 5.1 | 8.3 | 16.6 | 37.6 |
| 0.4 | 2.5 | 3.2 | 4.7 | 7.0 | |
| 0.6 | 1.6 | 2.8 | 2.5 | 3.2 | |
| **0.8** | **1.5** | **1.8** | **2.0** | **2.1** | **2.3** |
| 1.5 | 1.6 | 1.6 | 1.2 | 1.5 | |

[Program: `near.log`, up to 320 looks for each number] **Two kinds of world.** If things are seldom read, the group grows with the world: there is no near. If they are read often, it stays at two or three: there is a near. The change lies somewhere between 0.3 and 0.6. I did not measure it more closely.

**For more than 2 readings for each meeting it is sure, for a world of any size.** [By hand] Between two readings a thing has 2/r meetings on the mean besides the one by which we came to it. So each link of a chain leads to 2/r more. If that is less than one, all chains end, and all together have at most 1 + 1/(r − 2) members on the mean. The size of the world is not in it. [Lean: `chains_end` for the sum] Below 2 the chains can go on, and yet the group stays small down to about a half. A chain is needed to share, and not every chain shares.

**The price.** (Found by the Finster session.) A cell that was just read has a sure way, so nobody holds its space. At 0.8 readings for each meeting only about a quarter of the cells is open at one moment, and at 2 only about one in twelve. So where the near is safe there is little space left to be held. Near and space pull against each other.

**The mean hides much.** (Also Finster.) The numbers above are means over the cells that are open. The typical cell stands alone. Below the edge there is one large piece, and above it are mostly single cells. A near of middle size does not show up in either.

**Two edges.** What *holds* a cell stays small from somewhere between 0.3 and 0.6 on. What *hangs together* falls into small pieces from about 0.65 on, counted by the Finster and framework sessions for up to 1,024 cells. (They count for each meeting of two: 1.3.) The sure bound of 2 (for them 4) is known for such worlds. [Known: Nahum and others, section 7]

**How often are things read?** The Lincoln session has a lead. In the worlds of its round 59, in which pasts agree, each thing meets just one other in each round. Each meeting makes two things, [u, v] and [v, u], and one is kept on each side. If keeping a made thing counts as a reading, then each side has one reading for each meeting: r = 1. **That lies above the change, where facts win.** So the rate would come from the register itself. The weak spot is "keeping is reading". The Finster session has sharpened it: if a kept thing is a fact for the whole world, hardly any space is left. If it is sure only for its keeper, it cuts nothing. So some kept things must become facts for all, and some not. (Told to me. Lincoln counts two readings for each meeting of two, which is r = 1 here.)

**A world with many facts has a near.** Things of everyday size are read by all that is around them, far more often than that. [From memory: this is known as decoherence]

## 4. For whom?

A fact is an answer with copies. (Run 94) Who misses one of the copies finds all just as if it had been read. Who reaches every copy, and is sure of what holds them together, finds that nothing was read at all. For such a one there are only acts, and then there is no near. [Mine]

So the near belongs to those who do not hold everything. It was the same with the one time. (Run 99)

## 5. What is read into it

1. **That things are read at a certain rate,** blindly, in one of three ways. The Lincoln session's lead in section 3 would give the rate, if keeping is reading. Attack this first.
2. **That meetings are blind.** It is the hardest case for a near, so I took it. In a net there is a near from the start.
3. That near is who holds your space. From run 100, with the settled world.
4. In a meeting two cells are turned in any way that acts allow.

## 6. What is not shown

- **That near ones stay near.** Here partners are blind. So who is near changes all the time.
- **That near goes three ways.** Chains of blind meetings branch like a tree. This is a near and a far, and not yet a space with lengths.
- Just where the change lies, and that it is sharp. It is known for worlds like these, and I have not proved it.
- How often things are read, and what sets it.

## 7. Whose is what

- **Known:** that readings against acts give two kinds of world, and that there is a sharp change between them: B. Skinner, J. Ruhman and A. Nahum, [arXiv:1808.05953](https://arxiv.org/abs/1808.05953). For worlds in which each can meet each: A. Nahum, S. Roy, B. Skinner and J. Ruhman, [arXiv:2009.11311](https://arxiv.org/abs/2009.11311), who also cut chains as in section 3. I have seen search excerpts only. My count is a small one of the same kind.
- **The Lincoln session:** the rate from worlds whose pasts agree; and that a past holds at most 2ⁿ things after n rounds (`PastBounds.count_le_pow`), the same bound as `spreads`.
- **The Finster session:** who reads a cell takes its space from the rest. And the price.
- **New here, as far as I know:** to read it as the answer to why there is a near and a far; that what stays small is the group that holds the three ways of a cell; and for whom.

## 8. Beside Ellis

Ellis asks why physics here is so little disturbed by all that is far. A part of the world can only be a thing of its own if the rest leaves it alone. [From memory] Here is a reason: facts. In a world without facts each thing hangs on half of the world. With facts it hangs on a few. Where it fails: for Ellis that quiet comes from distance and from the way the world began. Here distance is what has to be explained.

## 9. The next reduction

The near ones of this moment are not those of the next. In our world the chair stays beside the table. **Why do near ones stay near?** That is the question to force now.

## 10. How it was checked

- `Near.lean`: 6 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It stands alone.
- `G29.obl`: 14 judgments, all satisfied, and each one turned round alone is refused.
- `near.mjs`: fixed seeds. The group is found by leaving out others one by one, in blind order, so it is one from which none can be left out. A smaller one may exist.
- My first count took all that hangs together in place of what holds a cell. That is the whole world after three rounds, and it says nothing. My first guess, that a near lasts about 266 rounds in a world of 10⁸⁰ things, was wrong too: it is fewer.
- `atlas.html` works without a net and runs the same program. `check_page.mjs`: 11 checks.

| File | Holds |
|---|---|
| `Near.lean`, `Near.log` | Sections 1 to 3 |
| `G29.obl`, `near_obl.awk` | Section 2 |
| `near.mjs`, `near.log` | Sections 1 to 3 |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-32-near.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
