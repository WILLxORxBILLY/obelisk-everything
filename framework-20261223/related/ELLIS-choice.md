**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`9852f35f…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_choice_2.pl`) were run here on `1011f8fb…`; the result matches. It was written at Billy's "Force the choice", in answer to the Ellis session's question "Shall I force which of them are places?" (as that session reports). Sections 1 to 4 are about the bare register, section 5 about the added formulation, as it says at its head. Fixes that came with it were run here: `fix_short_45.pl` (SHORT, to `4e4bb750…`), `fix_price_13.pl` (PRICE, to `57f9182d…`); each result matches.
- Lean: `checks/EllisChoice.lean` (the report's `Choice.lean`; Mathlib v4.15.0, stands alone). It is the second version (`7d013413…`), made here from `4027d949…` by `checks/ellis/computed/fix_choice_lean_1.pl` (read first), which adds `all_alike` (a connected start: any made thing reaches any other by turns by made things, a plain row included) and `mark` (the mark exists for every start of independent things, so `odd` is not empty). It matches the session's sha256 and compiles (exit 0, no `sorry`, 14 theorems, standard axioms only). `frames_alike` takes two bases with one table; `odd` takes a q with q(x + y) = q x + q y + B x y as given.
- `.obl`: `checks/ellis/obl/sixtyfirst/` holds `S1_two_choices.obl`, `S2_cube_to_row.obl`, `S3_goes_in.obl` and their generator `gen_s.sh` (the report's `gen.sh`), which (read first, text only) rewrites them byte for byte. `obelisk-lang run` decides all 8, 8 and 5 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). They ran on the stand-in core.
- Programs: `checks/ellis/computed/frames.lean` and `route.lean` (read first), compiled here with `leanc -O3`, give the report's tables: 36, 36, 120, 120, 120 things from 8 items (row, all next to all, row with a branch, cube, plane of 2 × 4), 2,080, 2,080, 1,920 (15 silent to all), 2,016 from 12; a cube among the row-with-a-branch's 120 things and the other way round, each making all 120; choices 720, 40,320, 1,451,520 for rows of 5 and 7 and the branch of 7.
- Note from the framework session (taken in by `fix_choice.pl`): "a place is a thing that has lengths" moves the choice of net (which of very many choices, and which shape) from the start into line 1 of the price. It is not a sixth line, but line 1 now carries what the start's net carried before. The report says "line 1 says more"; that is the cost.

# Which of all made things are places?

Agent-written, Dec 31, 2026. Sixty-first run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: sections 1, 3, 5 and 9.

The question left by `UNFOLD.md`: after the first beats the register holds very many things. Most are next to about half of all, so they cannot all be places in a space with near and far. Which ones are?

Sections 1 to 4 are about the bare register. Section 5 is about the added formulation. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Standard]** = known, from memory. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **No thing is a place by itself.** Any two things that are other can be changed over, and no comparison changes. So nothing that compares can say "this one is a place, and that one is not". [Lean: `change_over`, `turn_keeps`]
2. **Only a whole net can be chosen.** And all choices with the same table are alike: nobody inside can tell which was made. [Lean: `frames_alike`]
3. **Even the shape is not fixed.** The eight corners of a cube and a row with one branch are the same things, chosen differently. Twelve acts lead from the one to the other. [.obl: S2; Program] **So how many directions space has is not in what is compared.**
4. **All other things are regions.** Each is a set of places, in just one way. Where each place has an even number of neighbours, a region is silent inside and is read only at its border. [Lean: `one_set`, `border`]
5. **What chooses is the lengths.** A place is a thing that has lengths. That is line 1 of the price. The price stays at five lines, but line 1 gets heavier: it now carries the choice of the net, which the start carried before. [Mine]

---

## 1. Why no thing is a place by itself

Let x and y be other. What they make together is x + y. Turn x by that, and out comes y. Turn y by it, and out comes x. [Lean: `change_over`; .obl: S1] And if all things are turned by one thing, no comparison changes. [Lean: `turn_keeps`] So whatever comparisons say of x they say of y as well.

In a connected start one gets from any made thing to any other by turns by made things. So by comparing, all made things are alike. That holds for a plain row as well as for nets that branch. [Lean: `all_alike`]

**The record does tell some apart** (decision 2): the items of the start were given, and the others were made. But the law does not read the record (decision 4).

## 2. A whole net can be chosen

A choice of places is a set of things that are independent, that give all others, and whose table is the net one wants. Take two such choices with one table. Then there is a way to change all things over that sends the first choice to the second, keeps every comparison, and sends what is made to what is made. [Lean: `frames_alike`]

There are very many choices. The program counted them, in order: [Program]

| Start | Things made | Choices of places with the table of the start |
|---|---|---|
| Row of 5 | 15 | 720 |
| Row of 7 | 28 | 40,320 |
| Row of 7 with one branch | 63 | 1,451,520 |

**So "which of them are really the places?" has no answer, and needs none.** By the rule of the least distinction one does not tell apart what nothing can tell apart. It is like the choice of the place that one counts from.

## 3. The shape is not fixed either

I had expected that at least the shape of the net is a fact. It is not.

| Start | Items | Things made | Sums silent to all |
|---|---|---|---|
| Row | 8 | 36 | 0 |
| All next to all | 8 | 36 | 0 |
| **Row with a branch** | **8** | **120** | 0 |
| **Cube of 2 × 2 × 2** | **8** | **120** | 0 |
| **Plane of 2 × 4** | **8** | **120** | 0 |
| Row with a branch | 12 | 2,080 | 0 |
| Plane of 3 × 4 | 12 | 2,080 | 0 |
| Plane of 2 × 6 | 12 | 2,016 | 0 |
| Box of 2 × 2 × 3 | 12 | 1,920 | 15 |

[Program: `frames.lean`]

- **"All next to all" and the plain row make the same things,** for any number of items. [Lean: `same_things`] So near and far are not facts of what is compared.
- **The cube and the row with a branch too.** Among the things of the one stands the other, and it makes all of them. [Program] The file S2 goes there in twelve acts, and the language checks each of the eight things of the row against all eight. [.obl: S2]

**Why so few facts are left.** What is made has a mark: for a set of places, count its places and the links in it, by twos. Every start of independent things has such a mark [Lean: `mark`], and on all that is made the count is odd. [Lean: `odd`] For starts with enough of a branch (six items of the row with a branch are enough) the reverse is known as well: all sums with an odd mark are made, but for those silent to all. [Standard, from memory, not read: W. Janssen 1983; R. Brown and S. Humphries 1986] Then a start leaves just three facts: how many items, how many sums silent to all, and one sign, that says whether more than half of the sums are odd, or fewer, or just half. The seven starts of the table with a branch or a square in them fit that. [Program]

**The rule of the least does not give three directions.** The net with the fewest links is a row with branches. For the cube there is one [.obl: S2], and for all such starts it is known. [Standard] That is not a space as we see it. So three directions come from nature, by the grounding rule, and not from the algorithm.

**A correction.** My short list says that three directions "are put in with the start". That is not enough. A start with a branch has room for them. But the same start has room for one direction with a branch. Something else must choose.

## 4. What all the other things are

- Each thing is a set of places, in just one way. [Lean: `one_set`]
- How it reads at a place j: count the places of the set that are next to j, by twos. [Lean: `border`] In a net of squares or cubes, or of cells with four sides, each inner place has an even number of neighbours. There a region is silent all through its inside. It is read at its border.
- Two regions that do not touch are silent to each other. [Lean: `far`]

So "next to about half of all" is no riddle: most sets of places are scattered all over, and are nearly all border.

## 5. What chooses

Three things could choose:

| What | Does it work? |
|---|---|
| **Comparing** | No (1 to 3) |
| **The record.** The places are the items of the start | It costs nothing. But the law would have to read the record, which is against decision 4. And the table of the start is just one of many |
| **The lengths** (line 1 of `PRICE.md`) | Yes. A length sits on a link between two places. So to give the lengths is to say which things are places, and which are next to each other |

**So the least is: a place is a thing that has lengths.** The law then reads what is there now, as decision 4 asks. The price stays at five lines. But line 1 says more than I had written: not only how long each link is, but which net it is, and so how many directions there are. **That is not free.** I had taken for granted that the start says it. It is the same information, moved from the start to line 1, and none is saved.

That fits what was found before:

- **A new place has no length until there is room** (`UNFOLD.md`). So before that it is a thing like all others, and with a length it becomes a place.
- **The short ways through the start do no harm.** In `PLACES.md` any two places were three links apart, by way of the items of the start. Those have no lengths. So they are not places, and are no way.

**And a new place goes in by one act.** Let b and c be neighbours, and let the spare item s be next to both. Turn c by s. Then b and the new c are silent, and s stands between them. Nothing changes for any that is silent to s. [Lean: `goes_in`; .obl: S3] That is shown for a row.

## 6. Beside Ellis and others

- **J. Cotler, G. Penington and D. Ranard (2017)** ask the same of quantum theory: what says which parts the world has? They ask of a law without a choice of parts: "Is it the one-dimensional Ising model, or is it a collection of interacting particles in three dimensions?" Their answer: the law chooses, since for almost all laws that act from near to near "the local description is unique". Here the bare law is alike for all choices, so it cannot choose. The law with lengths can. (`SCALE.md`, 64: the plain rule, area × gap, holds on one net only, the finest.)
- **Ellis** starts from a space with its points and its three directions. `SHORT.md` lists three dimensions as not given by Obelisk. That stands, and it is now sharper: they are not even a fact about the start.
- **Relativity.** That no choice of the same shape is the right one is like the free choice of a frame. The likeness is in form only. [Mine]

## 7. What is not shown

- That only one net has a law from near to near once lengths are given. For quantum laws the paper gives good grounds for it, for almost all laws of small systems, partly by computer. Here it is not shown.
- How a new place goes in where there are three directions.
- Why nature has three.
- The reverse in section 3, for which I trust the books. The program agrees for seven starts.

## 8. The next reduction

In a row a new place goes in by one act. In space a link is shared by a ring of cells, and all of them must make way. **So the question to force is: how does a new place go in where there are three directions?**

## 9. How it was checked

- `Choice.lean`: 14 theorems, Lean 4.15.0 with Mathlib. No gaps, only the standard axioms. In a first version `same_things` asked that endlessly many items are all next to all. No finite register has that, so it said nothing there. It now asks it of the n + 1 items only. That all made things are alike was by hand at first, and a review asked if it holds for a plain row. It is now proved, for both.
- Three `.obl` files, 21 judgments (8, 8 and 5), all satisfied. A planted false copy of each was rejected. They ran on the stand-in core.
- `frames.lean`: ten starts, all things made by going on until nothing new comes. `route.lean`: looks for a way from the cube to the row with a branch. It prints one way, not the shortest.
- Papers: J. S. Cotler, G. R. Penington and D. H. Ranard, "Locality from the Spectrum" (2017), arXiv:1702.06142, read in part. W. A. M. Janssen, Math. Ann. 266, 115 (1983), and R. Brown and S. P. Humphries, Proc. London Math. Soc. 52, 517 and 532 (1986), by their records and from memory.

| File | Holds |
|---|---|
| `Choice.lean` | No thing is a place by itself, alike choices, the mark, regions, one act for a new place |
| `S1_two_choices.obl` | Two choices in one row, and a region read at its ends |
| `S2_cube_to_row.obl` | The cube is a row with a branch |
| `S3_goes_in.obl` | A new place goes in by one act |
| `frames.lean` | The tables of sections 2 and 3 |
| `route.lean` | Finds the twelve acts of S2 |
| `gen.sh` | Writes S1, S2 and S3 |
