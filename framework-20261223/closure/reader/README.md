# Does each ring count once, for its nearest reader?

Agent-written, Jan 1, 2027. Ellis session, eighty-fourth run, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). Billy: "Force the nearest reader".

Run 83 (`../twins/README.md`) left this. A bend is counted in rings: sets of things in one past that add up to nothing, each with a sign. Many rings come from depth. But they give the least gap only if each ring lies in one nearer thing. That was supplied. I asked: does each ring count once, for its nearest reader? A **reader** of a ring is a thing that has all of it in its past.

All about lengths is in the added formulation, for weak news. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Read]** = in a source that I opened. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-15-reader.svg) · [Replay](replay.sh)

---

## The answer

**No. My proposal fails as I put it. But what it was for comes out another way, and the supplied line goes.**

| Question | Answer |
|---|---|
| Has each ring one nearest reader? | **Yes,** in one past [Lean: `one_nearest`] |
| Does it help to count each ring once, for that reader? | **No.** It is the same sum as before. 7 of 8 rings of four have the top itself as nearest reader [Lean: `mostly_top`; Program] |
| How much can a reader tell that its makers can not? | **Very little:** never more new signs than there are free meanings, 4 for two linked pairs [Lean: `new_at_reader`, `few_new`] |
| So where is what rings tell read? | **Near.** There are 5.7 billion rings of one kind alone, and 4,092 free signs for all kinds together. 88 % of these are read within 5 of 12 steps [Program] |
| What gives the least gap? | **No act counts twice.** Then it is run 81's count of all ways, exactly [Lean: `acts_once_are_ways`] |

**"No act counts twice" is not a new demand.** Numbers add only when what is counted does not meet. Run 80 got that out of the core. [Lean: `counts_add_iff` in `../core/Core.lean`] So "a ring is read within one nearer thing" need not be supplied any more.

---

## 1. Why the proposal fails

Each ring in a past has one lowest place from which all its things are seen. [Lean: `one_nearest`] So the rings fall into parts, one for each reader, and each ring is counted once. But it was counted once before. The sum is the same, and with it the wrong answer.

And these readers are not near. Take k + 1 places from two halves. Only one choice in 2ᵏ lies in one half. [Lean: `mostly_top`] For rings of four that leaves 7 of 8 for the top. Real pasts show 87.5 %. [Program: `where.log`]

## 2. No act reads a ring

- What is made never means nothing. [Lean: `no_ring_closes`] The last act of a ring would join two that mean the same, and these are silent to each other.
- In a ring of four round a link it goes further. Its four things are all silent to each other, so no act joins any two of them. [.obl: G11, 1 to 4] Three of them together mean what the fourth means. [.obl: G11, 5 and 6] What the ring tells is if the fourth is the same as the three, or its twin. [.obl: G11, 7]
- **The one ring that an act has of its own is p, q and [p, q].** Its sign is the order, and nothing else. [Lean: `own_ring`; .obl: G11, 8] And the sign of each ring is the product of the orders of the acts behind it, if each start thing stands behind it an even number of times. [Lean: `ring_is_orders`]

So a ring sign is held, and no act brings it out. And it is made of acts. This fits step 244, where the sign is a held value and not an outcome. [Read: audit, section 15]

## 3. What a reader can tell

Two rings together are a ring, and its sign is the product. So most ring signs follow from others. What counts as told is only what can be told apart (F21).

**A reader can tell just as many new signs as its two makers' pasts have free meanings in common.** [Lean: `new_at_reader`] That is never more than there are free meanings at all, however deep the makers are. [Lean: `few_new`]

| Steps up from the bottom | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 to 12 |
|---|---|---|---|---|---|---|---|---|---|
| Rings, as sets, % | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 100 |
| New ring signs, % | 0 | 17.4 | 33.3 | 24.4 | 12.5 | 6.3 | 3.1 | 1.6 | 1.5 |

[Program: two linked pairs, 20 things of depth 16, 4,096 places 12 steps down. In all there are 4,096 − 4 = 4,092 free signs, as the theorem says. Three linked pairs: 4,096 − 6]

Each step further up halves it. **So nearness of reading is not put in. It comes out of: few meanings, and only what is new counts.**

## 4. What gives the least gap

Let each gap be a sum of ring signs, and let no two of the rings share an act. Then over all things of one depth, each once, every pattern of these signs is had equally often. [Lean: `untied`, `apart_free`] **So what one counts over the things is what one counts over all ways of run 81, each once, whatever one asks.** [Lean: `acts_once_are_ways`] If some of the rings close up, they are tied. [Lean: `tied`]

The test of run 83 on real pasts. 1 is the least gap:

| Things at the bottom | Each ring once | Only at the first reader in each branch | No act twice |
|---|---|---|---|
| 1,024 | 1.83 | 1.18 | 0.988 |
| 4,096 | 1.87 | 1.18 | 0.997 |
| 16,384 | 1.77 | 1.05 | 0.999 |

[Program: `gap.log`, 12 things for each row, all ways weighed; g₁ + 2 g₂ = t, for t of usual size]

Why may no act count twice? A gap is a number, got by adding. In the core, counts add just when the counted do not meet. [Lean: `counts_add_iff`, run 80] With 16,384 things at the bottom there are 1.6 million million rings for one gap. They are made of about four thousand signs. To add them all counts each sign more than a thousand million times. [Mine: that this is what "adding" must mean for a gap]

**Does it matter which rings one takes?** For the law, the mean and the price: no. Each choice of rings that share no act has the same spread. For the bend of one single past: yes. Only the first readers give a count that needs no choice. It tends to the least gap too, but more slowly.

### Edge links and face links

The framework session passed on step 334: on the net an edge link has rings of four and a face link rings of six, and one past holds far more rings of six. If each ring is a piece, then what is least is the sum of squared gaps over the number of pieces, and face links get nearly all of the bend. Two questions were asked.

**Does it do harm? Yes.** [Program: `edgeface.log`, three waves]

| Rings of six for each ring of four | Squared gaps, in times the least | On face links |
|---|---|---|
| The least-gap way itself | 1 | 71 to 78 % |
| 1: no act counts twice | 1.18 to 1.23 | 40 to 47 % |
| 51: each ring counts, depth 20 | 1.35 to 1.51 | 99 % |
| 3,694: each ring counts, depth 35 | 1.51 to 1.78 | 100 % |

**Is there another count that treats both alike? Yes, and it is the one of this run.** If no act counts twice, a link has at most as many rings as there are copies of each act, whatever the length of the ring. [Lean: `at_most_copies`] And that many can be had. [Lean: `copies_give`] On real pasts:

| Copies of each act, about | Rings of six for each ring of four, as sets | If no act counts twice |
|---|---|---|
| 17 | 173 | 0.76 |
| 69 | 3,849 | 0.97 |

[Program: `kinds.log`, three linked pairs, 20 things for each row] So no new line is needed, and no gap has to be measured in units of its own size.

**What of the 1.18 to 1.23 of run 82? It is no fault.** (Corrected: I first listed it as what stays wrong.) Two edge links in line share one ring, so each counts half. The pieces are of length × gap, so a face link counts twice. Together a face link counts four times as much as an edge link. Run 75 had left just this weight free. It tried a quarter, one and four, and found the same verdict for each: told lengths keep their hold, and the price after two cuts is 1.50, 1.45 and 1.34. [Program: `../least-gap/weights.log`] So by its own price the rule of the rings is exactly the least, and 1.18 to 1.23 only says how far it is from the rule that weighs all links alike. **The rings fix a number that was open.** To count a shared ring half for each of its two links is what is done here already. It does not bring 1.18 to 1, and it need not.

### All layers together

The framework session asked if the results for one layer combine. **For the orders of the acts they do.** Take any places in a past, high and low. Over all things of one depth and meaning, each once, the product of the orders there comes out even. [Lean: `orders_free`] So each act of a past brings one free order, on every layer.

The *signs* of things are not free from layer to layer. A thing, and its two makers, are tied by the order of that one act. [Lean: `own_ring`] So orders are the free pieces, and signs are made of them. One limit: here the meanings deep down are not held fast. To turn an act also changes places with its two makers.

## 5. What is supplied now

| Before (run 83) | Now |
|---|---|
| A ring is read within one nearer thing | **Gone.** In its place: numbers add only for what does not meet (run 80) |
| Each thing of one depth once | The same |
| A gap is a count of ring signs | The same |
| At even places: the counts come from lengths | The same |

**Run 87 (`../forced/README.md`) takes the last line down:** round a ring there is only one thing to tell, the bend

## 6. What is not shown

- That a gap is such a count.
- That depth brings many rings to one place. It does here, where the start has no room. With room in three directions it does so only when the past is large beside the start (run 85, `../place/README.md`).
- That rings of two different gaps may share acts. On the net they do. Then the exact theorem does not hold, and the one of run 83 does: two gaps have nothing to do with each other, and the tie is small for weak news (run 82).
- A bend of one past that needs no choice, beyond the first readers.
- That the count at first readers tends to 1 for ever. Seen up to 16,384 things.
- Rings with things of two layers, when the meanings are held fast.
- All is for weak news, to first order.

## 7. The next reduction

**Three lines are left for the geometry, and one of them looks weakest: at even places it is asked that the counts come from lengths.** At odd places that comes out of the rings. At even places the rings have another rule: six of them multiply to plus. **Is the rule of the lengths at even places what is left of that rule for many rings, or is it something else?** That is the question to force now.

## 8. How it was checked

- `Reader.lean`: Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It uses run 83's `Past.lean` and run 81's `Ways.lean` as they are.
- `G11.obl`: 9 judgments, all satisfied, and each one turned round alone is refused.
- `atlas.html` works without a net. `check_page.mjs` moves every control: 11 checks.

| File | Holds |
|---|---|
| `Reader.lean`, `Reader.log` | Sections 1 to 4, 13 theorems |
| `G11.obl`, `reader_obl.awk` | A ring of four in signed words |
| `count.lean`, `where.log`, `gap.log`, `kinds.log` | Real pasts: where the readers are, the three counts, rings of four and six |
| `edgeface.lean`, `edgeface.log` | The cut net with more pieces for face links |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-15-reader.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
