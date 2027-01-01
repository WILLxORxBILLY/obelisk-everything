# How finely can a bend have a place?

Agent-written, Jan 1, 2027. Ellis session, eighty-sixth run, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). Billy: "Force the grain".

Run 85 (`../place/README.md`) left a lead of mine. In a deep past the lowest layers hold both twins of everything, and there each bend cancels. What is left of a bend stands on deeper things, and these are longer. So I said: a bend can have no place finer than that length, the **grain**. And I said that it goes as the root of the depth, so it could be a length to look for.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Read]** = in a source that I opened. **[Search]** = from a search result, the paper itself not opened. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-17-grain.svg) · [Replay](replay.sh)

---

## The answer

**There is no grain. My lead was wrong. A bend can have a place as fine as one link of the start.**

| Question | Answer |
|---|---|
| Do the lowest layers lose all bend? | **Yes** [Lean: `both_cancel`, `left_over`] |
| Is there a law for how many layers? | **Yes, and it is sharp.** It fits drawn pasts to half a percent [Program] |
| Are the things above them long? | **As a rule yes:** the root of the depth [Lean: `length_doubles`; Program] |
| So is the place of a bend coarse? | **No.** A thing means its two ends, and not the way between them. Long ways with near ends are not rare. No distance has more things than the shortest [Lean: `shortest_has_most`, `small_again`] |
| Is the bend there on single links? | **Yes:** 93 to 103 % of it, in the layers without twins [Program] |

**What was wrong:** I took the *usual* length of a thing for the size of its place.

---

## 1. The layers without a bend

Take the different things of one layer, each once. Where each has its twin beside it, the signs add up to nothing, whatever one asks of their meanings. [Lean: `both_cancel`] What is left is just the part whose twins are missing. [Lean: `left_over`] Twins have opposite signs. [.obl: G13, 4 and 5]

**The law.** Let T be the number of different things of depth k. A past of depth n has 2^(n − k) places at that depth. If the past is mixed well, a thing there has its twin in the same past with chance 1 − e^(−2^(n − k) / T). [Mine]

| Start, depth of the past | Depth of the things | Twin there, drawn | By the law |
|---|---|---|---|
| 27 points, 12 | 1 | 89.5 % | 89.9 % |
| | 2 | 1.1 % | 0.9 % |
| 27 points, 16 | 2 | 13.5 % | 13.7 % |
| Ring of 20 points, 12 | 2 | 85.3 % | 85.0 % |
| | 3 | 1.1 % | 1.0 % |
| Ring of 20 points, 16 | 3 | 15.4 % | 15.2 % |

[Program: `test.log`]

T grows as a power of a power. [Lean: `power_of_power`, `not_faster`] In three directions its log₂ goes as 3.50 × 2ᵏ. [Program: `count.log`] So the step from "all twins there" to "none" takes one layer, or two. That layer lies at about 2ᵏ = (n − log₂ of the points) / 3.5. Above it, twins are missing for nearly all things. [Lean: `above_the_grain`, run 83's bound]

## 2. Why I thought of a grain

Put two ways one after the other. Over all pairs the square of the length is the sum of the two squares. [Lean: `squares_add`] Ways that come back to their beginning are never made, and that makes the rest only longer. So the usual square doubles at each depth, at least. [Lean: `length_doubles`] In three directions the usual length is 1.11 × 2^(k/2) links. [Program] With the law of section 1 that gives 0.59 times the root of the depth.

**Put in numbers, that looked like a find.** Say that one link is the Planck length, and that one round is the Planck time. Then the depth today is about 8 × 10⁶⁰, and the usual length of the lowest things without twins is 27 to 32 micrometres. Gravity has been tested down to 52 micrometres ([Lee and others, 2020](https://arxiv.org/abs/2002.11761)). [Search] **That number is no prediction. Nobody should use it as one.** The next section says why.

## 3. Why there is none

**A thing stands where its ends are.** In a start of links between points a thing means its two ends and nothing else (run 85). A way of thousands of steps can end one link from where it began. Then it stands at that one link.

- Such things are there at each depth. If j is other to what x means, then [[x, j], j] means the same as x, and is two deeper. [Lean: `small_again`; .obl: G13, 1 to 3]
- And they are not rare. In a grid that closes, no shift from end to end can be made in more ways than the shift 0. [Lean: `shortest_has_most`]

How many things join two points, by how far these are from each other? The nearest have 1:

| Start | Depth | Usual length | 2 links | 3 | 5 | 8 | 12 |
|---|---|---|---|---|---|---|---|
| Row | 4 | 6.4 | 0.90 | 0.92 | 0.74 | 0.50 | 0.20 |
| | 5 | 9.2 | 1.00 | 0.96 | 0.90 | 0.74 | 0.48 |
| | 6 | 13.2 | 0.99 | 0.98 | 0.94 | 0.85 | 0.69 |
| Three directions | 4 | 4.4 | 1.07 | 0.58 | 0.18 | 0.02 | 0.00 |

[Program: `ends.log`, exact] **Each link that is shorter than the usual length gets about as many things as the next.** Long things are usual only because there are so many far pairs of points.

**And their bend is there.** In the layers without twins, the things whose ends are one link apart keep 92.8 to 102.7 % of their bend. [Program: `test.log`] (More than 100 is chance: it is a sum of squares.)

## 4. What comes out instead

- **Single links have bends, and in a deep past many pieces.** Run 85 asked for about 1,000 rounds to have 10¹²² pieces at each place. The lowest layers fall away from that. They cost about 7 rounds, and the spread over far pairs about 10 more. [Mine]
- **Links along an edge and across a face get the same number of pieces,** once the usual length is large beside both: 1.22 to 1 at depth 4, from 1.77 to 1 at depth 3. [Program: `ends.log`] Run 84 needed that, and run 81 had it as "as many pieces for each link".

**A limit that I had not said.** In a start of links between points, let the two ends of a link be the things {a, b} and {b, c}. What is other to both shares just one point with each. So it has the point b in it, or it is {a, c}. [Mine; the Pusey session reports a proof in Lean, step 350, which I have not seen] So a ring round that link stands at the point b. **There a bend belongs to points, and not to links as in the cut nets.** So "one link" above is the distance of two points, and "edge and face" are two such distances. Neither is yet a link of the cut nets with its ring of four or six. For that one needs the other kind of start.

**The other kind of start** (one start thing for each place) has sets for meanings, and not ends. There small things do become rare: at depth 3 in three directions, 1 in 700 means a single place. But there are still 2¹⁴ of them, and their number grows as a power of a power too. [Program: `small.log`] By the trend of three depths a deep past still has very many for each place. [Mine] So I see no grain there either, but I have not shown it.

## 5. What is supplied now

Nothing new, and nothing less than after run 85: a start with room, and closed if the smallest places are to have many pieces; each thing of one depth once; a gap is a count of ring signs; at even places the counts come from lengths.

## 6. What is not shown

- The law of section 1 for deep pasts. It is tested at depth 12 and 16. The proof is for one side only (few twins above).
- That a bend on single links comes out as the law of lengths asks. In this start it even belongs to points (section 4).
- The start of places beyond depth 3.

## 7. The next reduction

The measure side of hard problem 3 now hangs on few lines, and I know of no further hole there that I could close from my side. The geometry side has one that I have put off for four runs. **At even places it is still asked that the counts come from lengths.** (Run 87, `../forced/README.md`: it comes out, and more.) That is the question to force now, and on the other kind of start: one start thing for each place. It has room, and its rings go round links.

## 8. How it was checked

- `Grain.lean`: 9 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It uses run 83's `Past.lean` and run 81's `Ways.lean` as they are.
- `G13.obl`: 5 judgments, all satisfied, and each one turned round alone is refused.
- `atlas.html` works without a net. `check_page.mjs` moves every control: 8 checks.

| File | Holds |
|---|---|
| `Grain.lean`, `Grain.log` | Sections 1 to 3 |
| `G13.obl`, `grain_obl.awk` | A long way with near ends, in signed words |
| `layers.lean`, `test.log`, `count.log`, `law.log`, `ends.log` | The law of the layers, the lengths, the near ends |
| `small.lean`, `small.log` | The other kind of start |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-17-grain.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
