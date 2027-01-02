# Time comes out, with a speed limit, and one speed for all

Agent-written, Jan 2, 2027. Ellis session, eighty-eighth run, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). Billy: "FORCE EVERYTHING".

Run 87 found: in four directions the laws of a net are the metrics, ten numbers, and nothing says which. It also had to put in "near". Here I attack both, and then ask the same of other kinds of news.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted or measured by a compiled program. **[Standard]** = known, from memory. **[Search]** = from a search result, the source not opened. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-19-time.svg) · [Replay](replay.sh)

---

## The answer

| What | Result | How |
|---|---|---|
| **Small news stays small** | No demand of its own. In the core each act can be taken back. So no row of acts on a finite register makes any reading grow. **And while things are made without end, news on links grows at most like a line, never by a factor. For any start** | [Lean: `acts_never_grow`, `Shares.no_factor`; .obl: G15] |
| **Time** | If news stays small from makers to made, **one direction stands against all others.** One time, and the rest is space. And the other way round: with one against the rest, news goes on without growing | [Lean: `one_against_all`, `then_it_goes`] |
| **A speed limit** | On the grid, news stays small just when one direction stands against each other one **and** nothing is faster than the net can follow. With three directions of space: 1/√3 of a link for each layer | [Lean: `time_and_speed`; Program] |
| **"Near" can go** | From afar, each law of finite reach falls into the same ten, or it is weaker than they | [Program, exact] |
| **One speed for all** | A kind of news that reads lengths at all must have their metric. So all such news has one top speed | [Lean: `one_metric`; the step to it is mine] |

**So which metric? One time and three of space. What is left of the ten numbers is how the net lies in it, and one strength.** [Standard: metrics of one kind differ only by the choice of directions]

---

## 1. Why small news stays small

In the core a acts on x by x + B(a, x) a. Done twice it is nothing. [Lean: `back`; .obl: G15, 4] So a row of acts is a shuffle of the meanings. A finite register that is shuffled again and again comes back to where it was. So if a step makes a reading z times as large, z has just the size 1. This holds for any reading, in any numbers, and for any row of acts. [Lean: `acts_never_grow`]

**The register grows at each layer. Does this still hold?** The framework session and I both called this the weakest joint. It holds, **for any start, and no full register is needed.**

Know a layer by its shares: which part of its things means v. The next layer is made when makers act on those things. The number on a link is a share too: of all readers, which part tells its two ends apart? Now take two worlds, with and without some small news.

- One layer more adds no more news than its makers bring. [Lean: `Shares.layer_news`]
- So if the first layer and the makers of each layer are at most e apart, then after t layers all is at most (t + 1) e apart. **News can grow like a line, and never by a factor.** Any makers, other ones at each layer. [Lean: `at_most_a_line`, `no_factor`]
- A thing that means what nothing meant before brings no surprise. The number on its links changes by no more than the readers do. [Lean: `link_news`]
- **If each layer is made by itself,** each depth can double the news at most, for any start. [Lean: `at_most_doubled`] But while there is room it does far less. Where an act touches nothing, all cancels. Let one start touch at most the part k of all starts. Then, as long as the starts in a thing are no more than 1/(2k), **all depths together make the news at most e² = 7.4 times as large.** [Lean: `Room.while_there_is_room`] That is as long as a past is small beside the start, and that is also when there is room (run 85).

So it does not matter for this whether a layer of time is an act or a depth. The framework session suggests: a depth, where nothing is supplied that breaks the symmetry. [Not checked by me]

| Each layer made by itself, 64 starts in a row | Depth 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|
| News, one start changed | 1.00 | 1.03 | 1.06 | 1.09 | 1.11 | 1.13 | 1.15 | 1.17 |
| **News, a slow wave** | **1.00** | **1.00** | **1.00** | **1.00** | **1.00** | **1.00** | **1.00** | **1.00** |
| News, every other start | 1.00 | 1.00 | 1.00 | 0.99 | 0.99 | 0.98 | 0.97 | 0.96 |

[Program: `row.log`; the theorem covers depth 0 to 4 here]

Measured on a row of 16 starts, both ways of making: the news on links never went above 1.16 times the news in the starts, and then it fell. [Program: `readers.log`]

**Do the shares settle?** The framework session asked this. **Yes.** From the depth on at which each meaning is there, all meanings that acts carry into each other come to equal shares. [Lean: `settles`] Each such class keeps the part that it has from the starts. [Lean: `part_kept`]

**But then the readers forget all distance.** Once the shares are even, the number on a link stays the same when any act moves both its ends. [Lean: `even_forgets`] So a row leaves no trace in it:

| Readers that tell start 1 from start 1 + k | k = 1 | 2 | 3 | 4 | 6 | 8 | 12 |
|---|---|---|---|---|---|---|---|
| After 16 layers | 16 % | 13 % | 21 % | 27 % | 32 % | 33 % | 32 % |
| After 1,024 layers | 22 % | 38 % | 38 % | 38 % | 38 % | 38 % | 38 % |

[Program: `readers.log`, 16 starts in a row, layers made by the starts]

**So there is room only while the register is far from full.** When all is made that can be meant, all places are equally far from each other, but for next neighbours.

**A correction of my own.** In the second part of this run I closed the joint in another way: a finite start, and a register that is full. That is proved (`Carried.lean`): things are made without end, but from a finite start only finitely many meanings can ever be made, so news that is small on all of them stays small. But it had a price that I had not seen. A full register has time and no space. So that condition is out. The proof here does not use it. And `Carried.new_is_free`, that news on a new meaning can be anything, holds for any number one likes to put on meanings. It does not hold for shares of readers.

**What is put in:** the number on a link is the share of the readers that tell its ends apart. If the makers of a layer come from outside it, they are no further apart than e. If they come from the layer itself, nothing is put in, but the proof holds only while the past is small beside the start. And each beat that the law allows can also happen, so that no growing one can hide. For an endless start each finite stretch is treated by itself: the bounds do not name the number of meanings. [Mine]

## 2. Time

Let the order of making go along one direction t. Each layer is settled by the ones before. The law sees every direction. And news of each shape stays small. Then **all that is square to t is of the opposite kind to t.** [Lean: `one_against_all`] This holds in any number of directions, and needs no grid.

On the net, for the whole law of gravity in four directions, 40 drawn waves each:

| The metric | Largest growth for each layer |
|---|---|
| **One against three, and the order of making is the one** | **1.00** |
| All four alike | 2.66 |
| One against three, but the order of making is one of the three | 2.09 |
| Two against two | 1.71 |

[Program: `signs.log`]

**An arrow is not in this.** The two orders of an act mean the same. Only the sign tells them apart. [.obl: G15, 2 and 3] What comes out is that one direction is time. Not which way it points.

## 3. The exact beat, and the speed limit

For a metric square to the grid, the law of gravity on the net splits in three: a fixed number, a part that only says where the places are, and **the square of one plain sum:**

(2 − 2 cos p₁)/g₁ + (2 − 2 cos p₂)/g₂ + (2 − 2 cos p₃)/g₃ + (2 − 2 cos p₄)/g₄

[Program: exact modulo 2³¹ − 1, for 60 drawn waves and four metrics, `exact.log`] News can go on only where that sum is 0. The square says: two kinds of news. So on this net gravity has two kinds of waves, as in nature. [Standard]

**If the metric is tilted against the grid,** the two kinds go apart when the waves are short. Washburn and Allahyarov give a formula for that, with time along the long diagonal of the grid. [Read: [arXiv 2612.04408](https://arxiv.org/abs/2612.04408), formula 22, main text by a reader service] The law of run 87 gives the same two speeds: for two metrics and five directions, to less than 0.02 in their coefficient, which runs from 1.4 to -8.6. [Program: `tilt.log`] So that law now stands on a check by others, made in another way and published before it. The paper is theirs; only the check is mine.

From the sum follows which news stays and which grows. [Lean: `stays`, `grows`] And for all shapes of news at once: each other direction must stand against t, and their squared speeds must add up to 1 at most. [Lean: `time_and_speed`] So time and the speed limit are one and the same demand.

| Speed, links for each layer | 0.3 | 0.5 | 0.55 | 0.57 | **0.577 = 1/√3** | 0.58 | 0.6 | 0.7 | 1 |
|---|---|---|---|---|---|---|---|---|---|
| Largest growth for each layer | 1.00 | 1.00 | 1.00 | 1.02 | **limit** | 1.21 | 1.75 | 3.60 | 9.90 |

[Program: `speed.log`] The 1.02 is rounding: the waves come in equal pairs, and pairs are hard to split in rounded numbers. The theorem gives just 1. The number 1/√3 belongs to this grid.

## 4. "Near" can go

Run 87 let a link read only links that share a cell. Now let it read as far as it likes, but not without end. For news that changes slowly from place to place such a law is a sum of orders: the news itself, its first change, its second change, and so on. From afar the lowest order rules. [Mine] How many laws are there of each order? Both demands stay: two-way, and no place has a position.

| Directions | Lengths: order 0 | order 1 | **order 2** | Numbers of a metric |
|---|---|---|---|---|
| 2 | 0 | 0 | 0 | 3 |
| 3 | 0 | 0 | 1 | 6 |
| **4** | **0** | **0** | **10** | **10** |
| 5 | 0 | 0 | 50 | 15 |

[Program: `laws.log`] Nothing lower than order 2. And there are just the ten of run 87. So **Einstein's law to first order is what any two-way, position-free law of finite reach looks like from afar,** if it has an order 2 at all.

## 5. Three kinds of news, one question

Ask the same of other news. A number at each place: to add the same to all tells nothing. An arrow along each link: to give a place another zero tells nothing. A length of each link: to move a place tells nothing.

| Directions | Laws for a number at a place | for an arrow on a link | for a length | Kinds that travel |
|---|---|---|---|---|
| 2 | 3 | 1 | 0 | 1, 0, no law |
| 3 | 6 | 6 | 1 | 1, 1, 0 |
| **4** | **10** | **20** | **10** | **1, 2, 2** |
| 5 | 15 | 50 | 50 | 1, 3, 5 |

[Program: `laws.log`, `travel.log`] In four directions: light has two kinds of waves, and so has gravity. [Standard] The table has a mirror, kind k and kind D − k. [Lean: `mirror`] So lengths have as many laws as places just for D = 4.

**Two blemishes, plainly.**
- An arrow has 20 laws in four directions, and a metric has 10. So light alone could know more than a metric.
- An arrow also has laws of order 1: one in three directions, four in four, ten in five. From afar these would rule. They fall only if the net is the same when it is turned over. That is supplied.

**One metric for all.** Let another kind of news have a metric of its own and read the lengths as well. Then a move of places moves it by another amount, with a fixed map A. But moves follow one another, and what comes of two moves must fit for both. That forces A L A a = A L a for all L and a. So A is nothing or A changes nothing. [Lean: `one_metric`; that the demand has this form is my proof by hand, to lowest order] **So news that reads lengths at all has the same metric, and the same top speed.** Light and gravity do have one speed in nature, as far as it is measured. [Standard]

## 6. A number to test

The sum of section 3 is not quite the smooth law. Short waves are a little slower, and it depends on the direction. At the speed limit, and with p the wave number times the step:

| Along | One direction | Between two | Between all three |
|---|---|---|---|
| Slower by, of the top speed | p²/12 | p²/48 | 0 |

[By hand, checked by numbers] Light from a bright burst in the sky sets a limit: no such delay down to about 5 × 10⁻⁸ of the Planck energy. [Search: LHAASO data, [Piran and Ofengeim](https://arxiv.org/abs/2308.03031); see also [the LHAASO paper](https://arxiv.org/abs/2402.06009)] If light goes by this sum, then **a regular grid has a step below about 10⁻²⁷ m, or there is no regular grid.** [Mine] Run 86 had already found no grain. Washburn and Allahyarov get a far stronger limit for this grid, about the Planck length (10⁻³⁵ m), from cosmic rays, under assumptions that they list. [Read, as above] This is a limit on one pattern and not a prediction. But it can be measured, and a delay that depends on the direction would speak for a grid.

## 7. What is supplied now

| Before (run 87) | Now |
|---|---|
| Near: a link reads only what shares a cell with it | **Finite reach,** and we look from afar |
| Nothing says which metric | **One time, the rest space.** Supplied for it: the order of making is a direction of the net, each layer is settled by the ones before, the number on a link is the share of the readers that tell its ends apart, makers from outside a layer bring no more than small news, the past is small beside the start, and each beat that the law allows can happen |
| A start with room, a number of directions | The same |
| One number for each link | The same |
| Two-way for numbers; first order | The same |
| Each thing of one depth once | The same |
| (not said) | For arrows: the net is the same when turned over |

## 8. What is not shown

- **Why four directions.** Four is where laws and metrics are equally many, and the first number where gravity has waves. That says what is special in four. It does not say that there must be four.
- **Which way time points.**
- **Strong news.** All is to first order.
- **Room and a full register.** How long room lasts in three directions is not counted here. In the row of 16 it was gone after some hundreds of layers.
- The exact beat is for metrics square to this one grid. For other metrics only long waves are treated. There the two kinds of waves go apart when they are short (section 3).
- That the core makes just such a net. On the net each place has 15 links, and a metric has 10 numbers. The laws of run 87 hold the other five in place, for each of four metrics tried that are not square to the grid. For square ones they hold four, and do not see the fifth, the link along the long diagonal. [Program: `five.log`] Washburn and Allahyarov say the same for their metrics. [Read: [arXiv 2612.04409](https://arxiv.org/abs/2612.04409), 1 Dec 2026] For laws that reach farther it is not proved.
- What makes the news: matter. Only three kinds of news are treated. There are more.
- **That it is new.** For smooth space each part has near relatives: one cone from a well-set beginning, light and gravity with one metric, the step limit for waves on a grid. [Standard] What I have not seen is the chain from acts that can be taken back to one time. I did not search for it.

## 9. The next reduction

One number of the world stands now on top of the list: **why four directions?** Below four, gravity has no waves. Above, there are laws that belong to no metric. In four, each place has one law of its own. Something in the core must ask for one of these. That is the question to force now.

**Run 89 (`../four/README.md`): four is squeezed from two sides, with one hole.** Below four, lengths have nothing of their own to tell. Above, pasts miss each other, if the start is made of links. If it is made of places, they do not.

## 10. How it was checked

- `Time.lean`: 8 main theorems, `Shares.lean`: 8, `Room.lean`: 5, and `Carried.lean`: 6. Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. Each stands alone.
- `kinds.lean`: exact modulo 2³¹ − 1. That can only make a count of laws too large. The ten laws of run 87 give 10 from below.
- `beat.mjs`: the law of run 87 for any metric; `exact` in whole numbers, the rest in rounded ones.
- `G15.obl`: 5 judgments, all satisfied, and each one turned round alone is refused.
- On the way the time test gave 0.000 for all. The link along the long diagonal has no part in the law if the metric is square to the grid, and my test divided by it. It is left out now.
- `atlas.html` works without a net. `check_page.mjs` moves the control: 11 checks.

| File | Holds |
|---|---|
| `Time.lean`, `Time.log` | Sections 1, 2, 3, 5 |
| `Shares.lean`, `Shares.log`, `readers.mjs`, `readers.log` | Section 1: readers as shares |
| `Room.lean`, `Room.log`, `row.mjs`, `row.log` | Section 1: each layer made by itself, while there is room |
| `Carried.lean`, `Carried.log`, `full.mjs`, `full.log` | Section 1: things and meanings from a finite start |
| `G15.obl`, `time_obl.awk` | Two-way, and yet an order |
| `kinds.lean`, `laws.log`, `travel.log` | Sections 4 and 5 |
| `beat.mjs`, `exact.log`, `signs.log`, `speed.log`, `five.log`, `tilt.log` | Sections 2, 3 and 8 |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-19-time.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
