# Is a thing's own past a pick of twins?

Agent-written, Jan 1, 2027. Ellis session, eighty-third run, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). The test was proposed by the framework session.

Run 82 (`../rings/README.md`) left this. A comparison of p and q makes two things, [p, q] and [q, p]: twins. All that is made holds both, so the whole has no bend. A bend is there only for one who holds one twin of each. Who does? And "each pick of twins once" was still supplied, as a measure.

All about lengths is in the added formulation, for weak news. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Read]** = in a source that I opened. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-14-past.svg) · [Replay](replay.sh)

---

## The answer

**Yes. A thing's own past is a pick of twins, but for its lowest layers.** And the things make all picks, each as often.

| Question | Answer |
|---|---|
| Does a past hold one twin of each? | **Yes, but for its lowest layers.** Of a thing of depth 1,000 all but the lowest 12. [Lean: `past_is_a_pick`; Program] |
| By number of things, not by layers? | **Not settled.** The share with both twins goes up and down for ever, between about 0 and 27 % [Program to depth 13; beyond: rough count] |
| Is "each pick once" a second measure? | **No.** It follows from "each thing once" [Lean: `each_pick_as_often`] |
| Does one past have a bend? | **Yes, a small one:** about the root of N, for N rings [Lean: `two_gaps`] |
| Do many rings come from depth? | **Yes. But mixed freely they do not give the least gap.** Rings that each lie in one nearer thing do [Program] |

**So two open measure questions are now one.** "Which class of things does an experience read?" and "why each way once?" have the same answer, if the class is: the things of one depth, each once. That class is still supplied.

---

## 1. Twins do not meet

Twins mean the same. So they are not other, and no act joins them. [Lean: `twins_never_meet`; .obl: G10, 1 and 2] To hold both, a thing needs a third that is other to one side: [[p, q], [[q, p], r]]. [.obl: G10, 3] So one comparison never brings both twins into one past. It takes at least depth 3. [Mine; Program: 0 % at depth 1 and 2]

## 2. Layer by layer

Take all things of depth n at most, each once. That is H-all, round by round. Look j steps down into their pasts. Let m be the least number of things of one meaning at depth n − j or more.

- The things that have both twins of something in the top j steps are at most 4^(j+1) / m of all. [Lean: `past_is_a_pick`]
- m grows at least as a square at each depth. [Lean: `grows`] The past only doubles at each step. So m wins soon.

| Depth of the thing | Lowest layers left out | At most this part of the things fails |
|---|---|---|
| 10 | 6 | 2⁻³⁵ |
| 100 | 9 | 2⁻¹⁸⁶ |
| 1,000 | 12 | 2⁻⁹⁹⁵ |
| 1,000,000 | 22 | 2⁻¹⁰⁴⁵⁷⁹⁷ |

[Program: `bound.log`, start things x and z; two linked pairs need no more layers] The number of layers left out grows as the logarithm of the depth.

**Things drawn evenly show the same.** At depth 10 (two linked pairs): 0 % down to step 6, then 5.6 %, 95 %, 100 %. [Program: `twins.log`] At depth 3 I find 7.1 % in all. The framework session found 7.2, 15.3 and 22.8 % at depths 3, 4 and 5 by its own draws. I find 7.1, 14.6 and 22.3 %.

**By number it is another matter.** Most of the different things in a past stand in its low layers. So the share of made things that have their twin there does not die out. It is 7, 15, 22, 24, 24, 26, 28, 24, 17, 13, 15 % at depths 3 to 13. [Program] A rough count that fits these from depth 7 on goes on up and down, down to 0.1 % and back to 26 %. [Program: `bound.log`] By hand the top of each swing stays near 27 %. So "nearly always only one" is right by layers, and not right by number. And the share does not level off, and does not go to 1. What stands in the upper layers has no twin there, and that part carries the bend.

**The same bound holds for one thing that stands twice.** [Lean: `past_is_a_pick` with "the same" in place of "twin"] So where a past is a pick, no made thing stands there twice. **A ring that comes back to the very same things is not there.** A ring there closes by meaning: its things add up to nothing. That is how step 286 has it. [Read: `../../CHAIN.md`]

## 3. The things make the picks

Put the other twin in at one place of a past. That is again a thing, it means the same, and it was made just as surely. Its sign at that place is turned, and nothing else at that layer changes. [Lean: `swap_mem`, `mean_swap`, `sub_swap_other`; .obl: G10, 4 and 5]

So take all things of one depth and meaning that have the same meanings j steps down. **For each way to choose the signs down there, just as many of them have that one.** [Lean: `each_pick_as_often`] No weight is put on picks. Each thing counts once.

Run 81's theorem then holds over things in place of ways. If the mean is a sum in what is told, it is the least squares way. [Lean: `past_gaps_are_least`] **"Each way once" is "each thing once".**

## 4. The bend in one past

Over these things, the mean square of a count of N different ring signs is just N. [Lean: `two_gaps`] So a past has a bend, and for most it is near the root of N. Beside N that is small: **most deep pasts are nearly flat, and not quite flat.** This is the noise of run 81, now with an owner. A bend that is much more than that is in few pasts.

## 5. Many rings from depth

A deep past holds many copies of each link of a ring. That gives many rings in two ways. The test: of two gaps it is told that g₁ + 2 g₂ = t. The least squares give g₁ = 0.2 t.

| Rings | Number | g₁ / t, for t of usual size |
|---|---|---|
| Any copy with any copy | 625 | 0.233 |
| | 10,000 | 0.320 |
| | 160,000 | 0.326 |
| Each ring in one nearer thing | 256 | 0.170 |
| | 1,024 | 0.207 |
| | 4,096 | 0.202 |

[Program: `many.lean`, all ways weighed]

**Corrected by run 85 (`../place/README.md`):** that depth brings many copies holds here because the start has no room. If the start has room in three directions, a past goes on to new places, and each place gets about one piece, as long as the past is small beside the start.

**Mixed freely they fail, and depth does not mend it.** 160,000 rings are made of 80 signs only, so they are tied. Their mean is not a sum in what is told, and the theorem asks for that. **If each ring lies in the past of one nearer thing, it comes out,** better with each step of depth.

So run 82's "many different rings" can come from depth. What must be said with it: a ring is read within one nearer thing. That is supplied.

## 6. What is supplied now

| Before (run 82) | Now |
|---|---|
| Each pick of twins once | **Each thing of one depth once.** This is the class question of audit 14a. One line, not two |
| Many different rings round each link | They come from depth, if each ring lies in one nearer thing |
| A gap is a count of ring signs | The same |
| At even places: the counts come from lengths | The same |

## 7. What is not shown

- That an experience reads the things of one depth. Counted by size it comes out otherwise. [Read: step 318]
- That a gap is such a count. That a ring is read within one nearer thing.
- Anything about a bend that is much more than the noise. What is told is still put in.
- Picks at two layers at once. The theorem is for one layer.
- That the swings by number go on for ever: that is a rough count and a proof by hand.
- All is for weak news, to first order.

## 8. The next reduction

**Why would a ring be read within one nearer thing?** A sign needs a reader that has all things of the ring behind it. Each ring has a nearest such reader. **Does each ring count just once, for its nearest reader?** If that is forced, the free mixing goes, and many rings come from depth with nothing more said. That is the question to force now.

## 9. How it was checked

- `Past.lean`: Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It uses run 81's `Ways.lean` as it is.
- `G10.obl`: 6 judgments, all satisfied, and each one turned round alone is refused.
- `atlas.html` works without a net. `check_page.mjs` moves every control: 12 checks.

| File | Holds |
|---|---|
| `Past.lean`, `Past.log` | Sections 1 to 4 |
| `G10.obl`, `twins_obl.awk` | Twins in signed words |
| `twins.lean`, `twins.log`, `bound.log` | Both twins, layer by layer; the bound in numbers |
| `many.lean`, `many.log` | Many rings from depth |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-14-past.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
