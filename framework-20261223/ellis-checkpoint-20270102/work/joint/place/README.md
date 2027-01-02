# What gives two things of one meaning two places?

Agent-written, Jan 1, 2027. Ellis session, eighty-fifth run, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). The question is the Pusey session's (step 342), passed on by the framework session.

Runs 82 to 84 counted rings in one past. But a ring "round a link" hangs on what the two ends mean, and on nothing else. So all links with the same two meanings share one bend. A past had no places. The framework session asks: what in a past can give two things of one meaning two places? Does "made from the same cut" do it?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Read]** = in a source that I opened. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-16-place.svg) · [Replay](replay.sh)

---

## The answer

**Nothing in the past does. A place is what a thing means, and the start must have room for it.** With room, place and bend are both there in one past. But in three directions something else is missing, as long as the past is small beside the start: pieces.

| Question | Answer |
|---|---|
| Can an act tell two things of one meaning apart? | **No** [Lean: `no_act_tells`] |
| Places by "who has both in the past"? | **No.** There is no row in it: small steps never lead far [Lean: `readers_no_row`] |
| Places by "made from the same"? | **No.** In the whole, any two made things are 3 such steps apart at most [Lean: `whole_is_small`]. In one past, above its lowest layers, nothing is made from the same |
| What then gives places? | **The start things.** Each thing stands where its start things are [Lean: `has_a_place`] |
| What is "far"? | **The least number of acts that join the two, and one more** [Lean: `far`, and by hand] |
| Why did our pasts have none? | Two linked pairs are four free start things. That is room for about four places (run 65) |
| With room, are place and bend there together? | **Yes** [Program] |
| Does each place get many pieces from depth? | **In one direction yes. In three directions not while the past is small beside the start:** then about one. In a closed start yes, as soon as the past has more steps than the start has things [Program] |

**The last line corrects runs 83 and 84.** "Many rings come from depth" was true there because their start is so small. (Narrowed on the same evening. I first wrote "at any depth". The Pusey session found that this ends in a closed start, and my own count agrees.)

---

## 1. What does not give places

**Acts.** What acts on the one acts on the other, and what comes out means the same. [Lean: `no_act_tells`] Twins get the same answer from everything. [.obl: G12, 1] So for all that can be told (F21), two things of one meaning are at one place.

**Readers.** Call two places in a past near if a thing not far above has both behind it. Take a row, each near the next. Then the last is near the first. [Lean: `readers_no_row`] A past is a tree, and a tree has no row in it.

**The same cut.** Call two things near if they share a maker. That does make rows: [p, q], [q, r], [r, s]. But:
- In the whole there is no far. For any two things there is a third to which both are other. [Lean: `third`] So three steps are enough between any two. [Lean: `whole_is_small`]
- In one past a maker would have to stand there twice. Above the lowest layers none does. [Lean: `past_is_a_pick` in `../twins/Past.lean`]
- And in my cut nets no two places mean the same. Each cut brings in two new start things for each link. [Lean: `thirds_by_turns` in `../links/Links.lean`] Their places come from there, and not from the cut.

## 2. What does: room in the start

What is made is a sum of start things. So no plain net has more places than the start has things, but for one layer at the border. [Lean, run 65: `any_net` in `../../checks/EllisPlaces.lean`]

**And each thing stands where its start things are.** All start things behind it hang together through the start, by fewer links than it has start things. [Lean: `has_a_place`] A thing of depth k has 2ᵏ of them at most. [Lean: `items_behind`]

Take a start of points, with one start thing for each link between two neighbours. Two are other if they have one point in common. **Then each thing is a way from one point to another, and it means its two ends.** [Lean: `two_ends`, for any such net of points] In the row of four, [1, 2] and [3, 4] are alike in all but their place, and acts tell them apart. [.obl: G12, 2] Such a way answers at its ends and is silent in its middle. [.obl: G12, 4]

### What is far?

The framework session passed this on while the run was under way: with "joined by an act" for "next to", a past of two linked pairs has places, but nothing in it is far. Is distance a number of cuts, or a number of joining acts?

**Of joining acts.** Let a thing join the points a and c, made by any acts in any order. Then there is a way from a to c of just as many start links as it has start things behind it. [Lean: `far`] So no fewer acts than the distance less one can join the two. And so many are enough: join the links of a shortest way one after the other. [Mine] So far is the least number of joining acts, and one more. With room it has no bound. With four free start things there are 15 meanings in all, so nothing can be far.

**Not of cuts.** How many cuts ago two places parted is a tree again, and has no row in it (section 1). Two places next to each other can have parted at the first cut, if an old place stands between their links. [Mine]

## 3. Place and bend in one past

A bend needs layers where a past holds one twin of each (run 83). A place needs things that are small beside the whole. Both are there together:

| Steps down, of 12 | Things there | Length of one, in links | How far they reach from the middle | Twin in the same past |
|---|---|---|---|---|
| **One direction** | | | | |
| 6 | 64 | 13.6 | 40.7 | 0 % |
| 9 | 512 | **4.4** | **41.2** | **0.5 %** |
| 10 | 1,023 | 2.8 | 41.2 | 34 % |
| **Three directions** | | | | |
| 9 | 512 | 3.1 | 28.3 | 0 % |
| 11 | 2,047 | **1.5** | **28.4** | **2.2 %** |

[Program: `layers.log`, 40 things of depth 12 for each] A typical past is a way of thousands of steps, and its pieces know where they are. So rings round two links at two places are two kinds of rings. What runs 83 and 84 prove about different rings holds for them.

## 4. How many pieces does a place get?

How often does one past use each start link that it uses at all?

| Depth | One direction | Two | Three |
|---|---|---|---|
| 8 | 4.8 | 1.4 | 1.2 |
| 10 | 9.3 | 1.6 | 1.2 |
| 12 | 18.6 | 1.8 | 1.2 |
| 14 | 36.8 | 1.9 | 1.2 |

[Program: `room.log`, 20 things for each] In a row, depth brings as many as one likes. **In three directions, in a grid without end, it brings none.** A deeper past goes further, and does not come back. (A closed grid: below.)

What does bring pieces is size. Within b links of a place, in three directions, at depth 14:

| b | 2 | 4 | 8 | 16 |
|---|---|---|---|---|
| Pieces | 17.5 | 69 | 283 | 1,074 |

**Twice the size, four times the pieces. They go as the square of the size, as an area does, and not as the space inside.** [Program; the law itself is by hand: a way of chance steps]

### The other kind of start

My cut nets start with places and not with links: one start thing for each place, other to the places next to it. Then a thing means a *set* of places, and not two ends. The framework session asked for the same count there.

| Directions | Depth | Uses of each start thing that is used | Uses within 2, 4, 8, 16 steps of one |
|---|---|---|---|
| One | 8 | 4.9 | 34, 57, 97, 148 |
| One, start of links (`room.log`) | 8 | 4.8 | 34, 57, 95, 143 |
| Two | 10 | 1.4 | 14, 41, 119, 325 |
| Three | 8 | 1.1 | 11, 39, 122, 224 |
| Three | 10 | 1.1 | 12, 45, 171, 525 |

[Program: `sets.log`, `sets10.log`; drawn from a finite pool, so nearly even and not exactly] In a row the two starts are the same thing, and the two programs agree. **In three directions it is the same as before:** one use for each place, and nearly four times as many for twice the size. So the bad news does not hang on the kind of start.

**How large must a region be?** A rough count. [Mine] The mean of all ways is off the least squares way by about 0.1 / N (by the framework session's count: 0.48 % with 20 pieces). For 1 % that asks for about 10 pieces, so a region of 2 or 3 links. But one single past strays by about 1 / √N. For 1 % that asks for 10,000 pieces, so a region of 50 to 100 links. This leaves out that a ring takes several pieces.

### What it means

All this holds for a grid without end, or for a past that is small beside the start. There a bend over a region of size b strays by about 1 / (2b). Large regions are smooth. At one link there is about one piece, so news is not weak there.

### If the start is closed

The grids above have no end. Let the grid close after some links in each direction. Then a past can not go on to new places for ever.

| Depth | Closed after 3 links, 81 start things | Closed after 8 links, 1,536 start things |
|---|---|---|
| 8 | 3.2 | 1.2 |
| 10 | 12 | 1.5 |
| 12 | 48 | 2.8 |
| 14 | 193 | 10 |
| 16 | | 41 |

[Program: `closed.log`; the Pusey session found 51 and 2.9 at depth 12] **From about the depth where the past has as many steps as the start has things, each step of depth doubles the pieces at each place.**

**What that means for run 81.** There I estimated that by Einstein's law each of the smallest gaps needs about 10¹²² pieces, or empty space weighs too much. The seen space has about 10¹⁸³ smallest cells. So a past must have about 10³⁰⁵ steps. That is a depth of about 1,000, and no more: two times as many steps for each round. [Mine] So with a closed start that number can be had. With an endless start it can not.

## 5. What is supplied now

| Before (run 84) | Now |
|---|---|
| (not said) places | **A start with room:** as many free start things as places. Run 65 had it. It is what positions cost |
| Each thing of one depth once | The same |
| A gap is a count of ring signs | The same. Many for each place only if the start is closed and the past is deep beside it; else only for large regions |
| At even places: the counts come from lengths | The same |

## 6. What is not shown

- A bend at links in the start of section 3. In a start of links between points, let the two ends of a link be the things {a, b} and {b, c}. What is other to both shares just one point with each. So it has the point b in it, or it is {a, c}. [Mine; the Pusey session reports a proof in Lean, step 350, which I have not seen] So a ring round that link stands at the point b. **There a bend belongs to points, and not to links as in the cut nets.** The start of places has rings round links. There I have counted the pieces (section 4), but not the bends.
- Other starts than these two: links between points, and places next to each other. Both are plain grids.
- That pieces go as the square for ever. Seen up to 16 links.
- That the bends at many places of one past give the law of lengths. Only that they have places, and have nothing to do with each other.
- Pasts that are not typical. A past that stays in one region has many pieces there, and is rare.
- Where a start with room comes from. Nothing here makes one.

## 7. The next reduction

**How finely can a bend have a place?** With a closed start and a deep past there are pieces enough. But then the lowest layers hold both twins, and they have no bend (run 83). A bend is there only in the layers above them, and the things there are longer. So a bend in one past can not have a place finer than such a thing is long. I call that the **grain**.

**Run 86 (`../grain/README.md`) refutes this lead. There is no grain.** I took the usual length of a thing for the size of its place. But a thing means its two ends, and long ways with near ends are not rare. So a bend can have a place as fine as one link.

## 8. How it was checked

- `Place.lean`: Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It uses run 83's `Past.lean` and run 81's `Ways.lean` as they are.
- `G12.obl`: 5 judgments, all satisfied, and each one turned round alone is refused.
- `rows.lean`: an exact way to draw evenly. A first program for the row alone, with sums in place of draws, gave the same lengths and the same twins (4.4 links and 0.6 % at 9 steps down).
- `atlas.html` works without a net. `check_page.mjs` moves every control.

| File | Holds |
|---|---|
| `Place.lean`, `Place.log` | Sections 1 and 2 |
| `G12.obl`, `place_obl.awk` | A row of four start things |
| `rows.lean`, `layers.log`, `room.log`, `closed.log` | Sections 3 and 4 |
| `sets.lean`, `sets.log`, `sets10.log` | Section 4, the start of places |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-16-place.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
