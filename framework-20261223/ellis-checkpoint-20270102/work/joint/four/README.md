# Why four directions

Agent-written, Jan 2, 2027. Ellis session, eighty-ninth run, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). Billy: "Force the four".

Until now the number of directions was put in with the start. I ask what it must be.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted or drawn by a program. **[Standard]** = known, from memory. **[Search]** = from a search result, the source not opened. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-20-four.svg) · [Replay](replay.sh)

---

## The answer

> **Run 90 (`../start/README.md`) takes the upper side down.** The start of our world is not made of links: the test with three photons needs a thing that joins three sides, and no link does (runs 23 and 32, which I had missed here). One branch in a thousand start things is enough to let pasts meet in four directions of space. The proofs and counts below stand. What they rest on, a start of links, does not.

**Four is squeezed from two sides. The lower side holds. The upper side holds for one of the two kinds of start, and fails for the other.**

| Directions in all (one is the order of making) | Do lengths have something of their own to tell? | Do two pasts meet, at each size? (start of links) |
|---|---|---|
| 2 | No law at all | Yes |
| 3 | No. Where the law is still, nothing is left | Yes |
| **4** | **Yes, two kinds of waves** | **Yes** |
| 5 | Yes | Ever less |
| 6 and more | Yes | No |

> **Theorem.** Lengths have waves of their own, and two pasts have the more in common the larger they are. That is so for four directions and for no other number. [Lean: `vise`. What goes in: a past of size L has about c L² places, and the number of waves]

**So four is forced if three things are granted,** and the core does not grant them by itself:
1. Lengths tell something of their own.
2. Two pasts that are as near to each other as they are large are not silent to each other, at any size.
3. The start is made of links, and not of places. **This is the weak one.**

---

## 1. From below: lengths must have something to tell

Round a ring there is one thing to tell, the bend (run 87). In three directions the law is a strength times the bend, link by link. So where the law reads nothing, no bend is left, and **nothing at all can be told there.** [Lean: `nothing_left`] In two directions there is no law. In four, two kinds of news go on where nothing holds them. [Program, run 88]

If lengths had nothing of their own to tell, they would be one more word for what stands at the places. By the grounding rule we could then leave them out. [Mine]

## 2. From above: two pasts must meet

**Without a touch there is silence.** If no start thing of one past is other to a start thing of the other, then nothing that is made in the one is other to anything that is made in the other. No act between them does anything. [Lean: `silent`; .obl: G16] They are two worlds.

**And a past is thin.** In a start of links a thing is a way from one point to another (run 85). Twice the size takes four times the steps. So it fills space like a surface, in any number of directions. Two such things in a wide room can miss each other.

I drew pasts evenly from all that the acts can make, and put two of them as far from each other as two points of one of them are. How many pairs have a place in common?

| Directions of space | Steps: 16 | 64 | 256 | 1,024 | 4,096 |
|---|---|---|---|---|---|
| 2 | 83 % | 86 % | 86 % | 88 % | |
| **3** | **57 %** | **56 %** | **56 %** | **58 %** | **56 %** |
| 4 | 32 % | 25 % | 20 % | 17 % | 13 % |
| 5 | 17 % | 8 % | 4 % | 2 % | 1 % |
| 6 | 9 % | 3 % | 1 % | 0.1 % | |

[Program: `ways.log`, 8,000 to 16,000 pairs each] **In three directions of space the chance is the same at each size.** In five it halves when the size doubles.

**How many places do they share?** Over all positions the sum is just the product of the two sizes. [Lean: `common_mean`] Each past has about c L² places in a region of L^d. So the mean is c² L^(4 − d):
- up to three directions of space: more and more, without end [Lean: `more`]. Drawn: 1.4, 2.4, 4.4, 8.7, 15.9
- four: always the same [Lean: `edge`]. Drawn: 0.57, 0.55, 0.55, 0.53, 0.54
- five and more: less and less, down to nothing [Lean: `less`]. And then few pairs meet at all [Lean: `seldom`]

**Four directions of space are the edge.** The share of pairs falls, but only as one over a logarithm: one pair in 3.1, 4.0, 5.0, 6.0, 7.5. It is known that four is the limit for chance ways. [Standard; Search: [Lawler 1982](https://projecteuclid.org/journals/communications-in-mathematical-physics/volume-86/issue-4/The-probability-of-intersection-of-independent-random-walks-in-four/cmp/1103921844.pdf)] So if one asks only that two endless pasts meet now and then, four directions of space pass too. If one asks for the same at each size, they do not. Run 86 speaks for the second: no size is singled out. In four the chance depends on how large a past is beside one link.

## 3. Where it fails: a start of places

The cut nets of runs 75 to 82 start in another way: one start thing for each place, other to the places next to it. Then a thing is a set of places. The same count:

| Directions of space | Steps: 16 | 64 | 256 | 1,024 | 4,096 |
|---|---|---|---|---|---|
| 3 | 84 % | 80 % | 80 % | 78 % | |
| **4** | 69 % | **60 %** | **60 %** | **60 %** | **59 %** |
| 5 | 56 % | 44 % | 37 % | 37 % | |
| 6 | 40 % | 28 % | 20 % | 17 % | |

[Program: `sets.log`, 4,000 to 10,000 pairs each, drawn from a pool and so nearly even] **Here four directions of space hold as well as three, and five level off.** Such a past is a bush and not a way. Two bushes are joined at any place and not only at their ends, so they stay compact and meet more easily. A rough count says that this goes on up to six directions of space. [Mine: with no cancelling, 2ᵏ places have a size squared of about 1.5ᵏ]

**So the upper side hangs on what the start is made of.** What speaks for links:
- A length is one number for each link (run 87). In a start of links each made thing *is* a link between two points, and means its two ends. So a length is then one number for each thing. [Mine]
- There a point is no thing, but only where things meet. That does **not** give "no place has a position" for free. If a point is moved, the lengths of the things that end there change, and a law could read that. (Shown by the Lincoln session; I first had it wrong here.)

What speaks against: in such a start a ring stands at a point and not round a link (run 86, step 350). So the way from ring signs to bends round a link, runs 82 to 86, needs the other start. **Not settled.**

## 4. A third sign: what the law is made of

The law of lengths takes three directions at a time. What is left over decides what the law is made of.

| Directions in all | Left over | Free numbers in the law | Numbers of a metric |
|---|---|---|---|
| 3 | none | 1 | 6 |
| **4** | **one** | **10** | **10** |
| 5 | two | 50 | 15 |
| 6 | three | 175 | 21 |

[Lean: `three_of_four`; the counts for 2 to 5 by program in run 88, the rule by hand] **Only in four is the law of lengths made of lengths.** In five, 35 numbers must come from elsewhere.

This marks four, but it does not force it. It is so for weak news. In four the framework session reports that it goes on well: Pusey finds (step 370, not published, not seen by me) that to second order just one law of the ten goes on, the one whose metric is that of the lengths themselves. In five directions strong news may in the same way throw out the laws that are no metric. Then five would be as good as four here. **That is so, by Pusey's step 378:** seen from afar one law is left in five directions too. [Reported to me, not published, not checked] So 10 = 10 marks four, and does not force it.

## 5. What is supplied now

| Before (run 88) | Now |
|---|---|
| The number of directions: four | **Out, in exchange for the three lines at the top.** They say what is needed, and not how many |
| A start with room | A start with room, made of links |
| No place has a position | The same. It is more than "no names" (run 87, corrected) |
| The order of making is a direction; the past is small beside the start; the number on a link is a share of the readers; two-way for numbers; each thing of one depth once | The same |

## 6. What is not shown

- **That the start must be made of links.** Without it, space may have three, four or five directions, and perhaps six.
- That the chance stays in three directions, and fades to nothing in four, for pasts of any size. Drawn here up to 4,096 steps. Known for chance ways [Standard], and a past is nearly one, but not quite: ways that come back are never made.
- `often` bounds the chance from below if one knows how the shared places are spread. That spread is not proved here.
- That the order of making is one more direction, and not one of those of the start.
- That there is a grid at all. The room is put in.
- **That it is new. It is not, in its parts.** That four marks the limit for two chance ways is old. Brandenberger and Vafa argued in 1989 that strings leave three directions of space large, since two sheets meet in four directions at most. Later work disputes that it really happens. [Search: [0908.0955](https://arxiv.org/abs/0908.0955), [hep-th/0409121](https://arxiv.org/abs/hep-th/0409121)] That lengths have no waves below four is old as well. [Standard] What is from here: that a past made by acts is such a way, that no touch is silence for all that is made, and that the other start breaks the limit.

## 7. The next reduction

All now hangs on one fork. **Is the start made of links or of places?** The core knows only things that are other to each other. In a start of links all things at one point are other to each other, and a point is nothing else than that. In a start of places the neighbours of a place are silent to each other. That is a difference that the core can see. That is the question to force now.

## 8. How it was checked

- `Four.lean`: 11 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It stands alone.
- `meet.mjs`: fixed seeds, so the replay gives the same numbers. Ways: drawn evenly. Sets: kept by the number of shifts at which two things can be joined. A first sampler for sets drew in another way, up to 128 steps, and gave the same within 2 points.
- `G16.obl`: 5 judgments, all satisfied, and each one turned round alone is refused.
- The first version of this run had only the start of links, and there the squeeze looked complete. The second start was the test that broke it.
- `atlas.html` works without a net. It draws new pasts itself. `check_page.mjs` moves every control: 12 checks.

| File | Holds |
|---|---|
| `Four.lean`, `Four.log` | Sections 1, 2, 4 |
| `G16.obl`, `four_obl.awk` | Silence, natively |
| `meet.mjs`, `counts.sh`, `ways.log`, `sets.log` | Sections 2 and 3 |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-20-four.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
