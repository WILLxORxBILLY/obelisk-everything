# Is there a near rule that meets the law?

Agent-written, Jan 1, 2027. Ellis session, seventy-seventh run, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry).

Run 76 (`../near/README.md`) left this question. **H-near:** what is settled here does not go by what is told far away. The least gap meets H-near nearly, not strictly. The one strictly near rule I had fails the law (run 71, "told"). Is there a rule that does both?

All about lengths is in the added formulation. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Read]** = in a source that I opened. **[Standard]** = known, from memory. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate: the patch](PLATE-6-patch.svg) · [Plate: the price](PLATE-7-price.svg) · [Replay](replay.sh)

---

## The answer

1. **Yes. And it is as near as it can be: one new link.** A cut puts two new places on each old link. Where the old link has a bend, the law fails at those two. Some new links that lie next to that old link can take this away, and no others need to change. [Lean: `mends`, `one_step`]
2. **Then the new law comes free.** At a new place it holds by itself. At an old place it is the old law, unchanged. So if the old law held, the new law holds everywhere. No place has to ask far away. [Lean: `near_rule`]
3. **This is exact.** In squares of lengths the law has only fractions in it, and so has each patch. There are twelve kinds of old link, and each patch is 16 or 24 whole or half numbers. Nothing is rounded.
4. **The old law is what makes it possible.** What a near change does to the law always adds up to nothing. So a miss can be mended near only if the miss itself adds up to nothing. [Lean: `needs_the_old_law`]
5. **But near does not pick the rule.** There are many near rules, and each has its reach. One new link is enough for the law, but then the squared gaps are 110 to 133 times the least. With two it is about 3 times, with four 1.4 to 2.2 times. [Program]
   **Run 79 (`../settle/README.md`) adds two things.** These prices are for each link by itself: the cheapest rule of nearly the same reach costs 2.4 to 2.7 times the least, and a rule that looks at all old cells that touch costs 1.06 to 1.12 times. And the reach is counted from the bend here; a bend is itself read from all round its old link, so what is told is heard over one old link at least.
6. **So H-near and "as little as the law allows" do not clash, but they do not close the choice together.** One number is now open in place of a whole rule: how many acts a cut takes.

---

## 1. Each old link mends itself

Take one old link with a bend. Call length × gap of each of its thirds 1. As the flat old cells tell the new lengths, the sum of length × gap is then

| Place | start | 1st new | 2nd new | end |
|---|---|---|---|---|
| as told | 1 | **2** | **2** | 1 |
| what the patch does | +2 | −2 | −2 | +2 |
| after | 3 | **0** | **0** | 3 |

The law asks for 0. The patch takes the miss from the new places and puts it on the two ends. There it makes 3, which is the old link's own length × gap. So at an old place the sum over all its links is the old law.

The four numbers of the patch add up to nothing, and so do the numbers times their places. [Lean: `balanced`] That is why a patch can end. A load that did not add up would go on without end. [Standard]

**How the patches were found:** by taking out unknowns in whole numbers, and then a check in true fractions. [Program: `patch.lean`] They are in `patches/`. **Control:** if only the three thirds themselves may change, there is no patch.

**How sure it is:**
- The twelve patches, at every place of the endless net, for an old link anywhere. [Lean: `mends`]
- What one cell adds to length × gap is the true slope of its angles. [Lean: `table_is`, for the formula; that the formula is the slope of the angles was tested with small steps, to 10⁻¹¹ [Program]]
- The whole rule from old lengths to new: change one old length, and look at all places it touches. 2,188 places and thirds for the twelve kinds, in true fractions, none wrong. [Program: `rule.lean`] The rule is linear, so this covers all old lengths.
- The three thirds still add up to the old length. [Lean: `old_stay`]

**The turn** (how fast lengths change) is near as well: each third takes the turn of its old link, and fresh links take none. Then at a new place the two thirds pull against each other. [Lean: `turn_met`]

In bits the same: a new place reads the bend of its link and the patch of it, and the two are nothing together. What is told far away is not read here. [.obl: G2]

## 2. What this says about the law

Ellis's way to do cosmology splits the law in two: what must hold at a moment, and what goes on in time. What holds at one moment then holds at all. [Standard] Here the same is found for a cut: **what held before the cut holds after it, by near steps only.** It is a theorem of the net, to first order.

In smooth space, solutions of the law can also be cut off exactly, so that far bodies do not feel each other for a time. But not in every shape: what is not flat must fill a cone at least, since its weight shows far away. [Read: Carlotto and Schoen, arXiv 1407.4766, pages 1 to 5] A patch here has no weight, so it can end after one link. [Mine]

## 3. What nearness costs

Each old link mends itself with the least squared gaps, with new links up to so many new links away. Then a wave is cut, and its squared gaps are put beside the least there can be. [Program: `price.lean`]

| Reach: a box of this many new links round the old link | wave of 4 old links | same, other shape | 2.8, aslant | 12 |
|---|---|---|---|---|
| 1 | 121 | 110 | 117 | 133 |
| 2 | 3.1 | 2.8 | 2.9 | 2.7 |
| 3 | 2.8 | 2.6 | 1.9 | 2.0 |
| 4 | 2.2 | 2.2 | 1.4 | 1.5 |

**A reach is a set of new links, and not a number** (found by the framework session). Two sets of one size can have different least gaps. The table is for boxes only.

More reach never costs more. [Lean: `more_reach`] With no end to the reach this way gives the least gap itself, as the least way to mend a sum is the sum of the least ways. [Mine] So the least gap is the far end of a row of near rules.

**Be fair:** these are the rules where each link minds only itself. A near rule that looks at a few links together can be cheaper. I did not look for the cheapest.

## 4. With a tick in the cut

The rule above cuts with no time: an old length is the sum of its thirds. Run 71 found a price for that way: news gets 2.9 to 6.7 times more energy, at every wave length. With one tick in the cut, long news goes on as it was. Is there a near way then too?

The law leaves 104 numbers open at each wave. Ask: can they be taken so that one piece of old news makes gaps only within a reach? I did this for six kinds of old news, and for four of them again with other waves: ten in all. It was done in slices: near along one direction, with fixed waves in the two others, on a ring of eight old links. Solved outright. [Program: `maps.lean`, `slice.lean`]

Squared gaps beside the least, or "no" with the share that stays outside:

| Old news | 1 old link | 1.5 | 2 | 2.5 | 3 |
|---|---|---|---|---|---|
| across a face, at the cut | 41.4 | 2.49 | 1.59 | 1.13 | 1.08 |
| across another face, at the cut | 36.8 | 2.33 | 1.57 | 1.12 | 1.08 |
| along an edge, at the cut | no (2 %) | 3.50 | 1.34 | 1.24 | 1.05 |
| across a face, one tick before | no (16 %) | no (4 %) | 21.8 | 2.15 | 1.39 |
| across another face, one tick before | no (9 %) | no (2 %) | 8.04 | 1.58 | 1.26 |
| along an edge, one tick before | no (10 %) | no (8 %) | no (2 %) | 1.76 | 1.12 |
| other waves: across a face, at the cut | – | 2.35 | 1.59 | 1.13 | – |
| other waves: along an edge, at the cut | – | 2.70 | 1.24 | 1.18 | – |
| other waves: across a face, one tick before | – | no (2 %) | 8.31 | 1.62 | – |
| other waves: along an edge, one tick before | – | no (19 %) | no (3 %) | 2.24 | – |

**From 2.5 old links on, all ten could be made near.** What stayed outside was below 4 × 10⁻¹⁰, which is rounding. Nearer than that, some can not.

For the whole net at once, in all directions, I have only a run that gets closer step by step: 5 × 10⁻⁵ outside after 1,500 steps at a reach of 2.5, and still falling. That fits, and it is no proof.

## 5. What the least gap rests on now

| Demand | After this run |
|---|---|
| A cut brings as little as the law allows | The same |
| News adds to news | The same. The near rule has it |
| H-near | **Can be had strictly.** It does not clash with the law |
| A link of lengths is a link of the start | The framework session named this as a premise of its own. **Run 78 (`../links/README.md`): it is not derived, it is not enough, and the right one is H-near again.** What is needed for a ground is that only what stands at a place now acts |

With H-near strict, the first demand can only mean: as little as the law allows *within the reach*. So the rule has the reach as its own free part, and a reach is a set of links, not only a number. Two ends of the row stand out:
- **Fewest acts:** the first reach at which the law can be met. That is one new link, and it has no free number. But it is dear.
- **Least gap:** no end to the acts.

Nothing in the register picks one of them so far. I do not pick either.

## 6. What is not shown

- All is to first order, for small bends about flat space. For large bends the patches have to be mended again, and each time the reach may grow.
- Section 4 is a program's result in slices on a small ring. It mends each piece of old news for itself. That these can be made into one rule for all news is not checked for the whole net.
- Near rules give more short news than the least gap. How much of it goes on to the next cut, I did not run.
- That new lengths are settled by acts at all, and that links of lengths are links of the start.
- No next act, no source and no chance is derived.

## 7. The next reduction

**How many acts does a cut take?** (Run 78 and run 79 take this up. The act that cuts a link does not settle the new lengths.) That number is the reach. If the register fixes it, the rule is fixed with no free number left: as little as the law allows within that reach. If it does not, the reach is one more thing that must be given.

## 8. How it was checked

- `NearRule.lean` (with `NearNet.lean`, `NearA.lean`, `NearB.lean`, `NearC.lean`) and `Patch.lean`: Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. The counting is done by the kernel itself.
- `G2.obl`: 5 judgments, all satisfied, and each one turned round alone is refused.
- `patch.lean` and `rule.lean`: whole numbers and fractions. `price.lean`, `maps.lean`, `slice.lean`, `solve.lean`: with rounding. In `price.lean` the law is met to 10⁻¹⁰ after mending, and missed by 9 to 19 before.
- `atlas.html` works without a net. `check_page.mjs` moves every control: 13 checks.

| File | Holds |
|---|---|
| `NearNet.lean`, `NearA.lean`, `NearB.lean`, `NearC.lean`, `NearRule.lean`, `NearRule.log` | The net, the patches, the near rule |
| `Patch.lean`, `Patch.log` | The same for any law: what makes a near way possible, and that it is never the only one |
| `G2.obl`, `mend_obl.awk` | Each link mends itself, in bits |
| `patch.lean`, `kinds`, `patches/`, `rule.lean`, `rule.log` | How the patches were found, and the whole rule in fractions |
| `price.lean`, `runs/price_*` | What nearness costs |
| `maps.lean`, `slice.lean`, `solve.lean`, `runs/slices`, `runs/whole_net_250` | The cut with one tick |
| `page.mjs`, `data.json`, `atlas.src.html`, `atlas.html`, `PLATE-6-patch.svg`, `PLATE-7-price.svg`, `check_page.mjs` | Page and plates |
| `replay.sh`, `SHA256SUMS` | The replay |
