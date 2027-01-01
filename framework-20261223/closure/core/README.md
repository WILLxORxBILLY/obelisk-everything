# Which of the three demands does the core force?

Agent-written, Jan 1, 2027. Ellis session, eightieth run, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry).

The least gap rested on three demands and a bridge (runs 75 to 79): a cut brings as little as the law allows; news adds to news; **H-near,** far does not count; and, to ground H-near, new lengths are settled by acts. The framework session asked, after Billy's word there ("the math and core primitives answer all questions, forcibly"): which of them does the core force?

The core here: comparing and the turn (F2, F8, F18), what is made stays beside its makers (step 83), "only those two" (H3, P2), no names, and the grounding rule D7. All about lengths is in the added formulation. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Read]** = in a source that I opened. **[Standard]** = known, from memory. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-11-stretch.svg) · [Replay](replay.sh)

---

## The answer

| | What the core says |
|---|---|
| **News adds to news** | **Forced.** Whatever acts on it, two pieces of news come out as the sum of what comes out of each. [Lean: `news_adds`] Counted in numbers, that is so just when the two pieces do not meet. [Lean: `counts_add_iff`] |
| **H-near, by acts:** far does not count, since acts are slow | **Refuted,** if what was there before still acts. An old thing is the sum of all new things in its stretch. So two acts cross it, after any number of cuts. [Lean: `kept_is_a_stretch`, `two_acts_cross`] |
| **H-near, by price:** far does not count, since a price can not know a distance | **Forced, if "only those two" holds for prices too.** [Lean: `no_distance`, `far_by_total`] The least energy and the fewest acts are then out. |
| **As little as the law allows** | **Not forced.** [Lean: `two_rules`] The core forces a part of it: nothing comes from nothing. [Lean: `nothing_from_nothing`] |
| **The bridge:** lengths are settled by acts | **Not needed any more.** It was there to ground H-near by acts. |

**So three demands and a bridge become one demand and one reading:** a cut brings the least price, and "only those two" is said of prices as well.

---

## 1. News adds to news

A turn takes x to x + B(a, x) a. That is a sum in x. So any number of turns, by any actors, takes x + y to what it makes of x plus what it makes of y. Comparing is a sum in the same way (F8). [Lean: `news_adds`; .obl: G5, 1 and 2]

- **It is so for what is acted on, and not for what acts.** Turned by a + b is not the same as turned by a plus turned by b. [.obl: G5, 3] So this holds while the actors do not go by the news.
- **In numbers it is less.** The core adds in bits. Lengths are numbers. Count the things in two pieces of news: together they count as many as both apart just when they share none. [Lean: `counts_add_iff`] So for weak news, which hardly meets, news adds in numbers too. That is the case all runs on the cut were about (to first order).

From this the squares follow for weak news: what is taken goes in step with what is told just when the price is a sum of products of two readings. [Standard; run 76]

## 2. Far does not count: not by acts

After a cut by turns, what stood at a place is the three new things there together (run 78). Do that again and again. **What stood at a place first is the sum of 3ⁿ new things in a row, after n cuts.** [Lean: `kept_is_a_stretch`] By comparing, it is next to the new thing before its stretch and to the one after it. So:

| Cuts | New things in the stretch | How far apart two acts join |
|---|---|---|
| 1 | 3 | 4 |
| 2 | 9 | 10 |
| 3 | 27 | 28 |
| n | 3ⁿ | 3ⁿ + 1 |

[Lean, for every n: `two_acts_cross`; the same numbers came out of run 78's program] If each two get compared sooner or later (H-all), both acts are done. (**Corrected:** I first wrote "by the forced step". The framework session has withdrawn that all ready ones go is forced; it is H-all, and supplied.)

So the framework session's idea, that only what stands there now exists after the round, does not hold where makers stay. Run 76's ground for H-near is gone for good.

*By the way:* "an old length is the sum of its three thirds" was one of three ways to cut in run 71. In bits it is what a cut by turns gives. [Mine]

## 3. Far does not count: by price

A price is what a rule takes the least of. If news adds, it is a sum over pairs of readings: so much for each two gaps. [Standard]

**"Only those two," said of such a pair:** what two readings cost together goes only by what they are to each other. They are the same one, or other, or silent. So there are three numbers and no more: a, b and c. [Lean: `weight`]

- **Then it can not know how far apart they are.** [Lean: `no_distance`] Two silent gaps one link apart and two silent gaps a million links apart cost the same together. The least energy has about 1 / distance there. So it reads a third thing beside the two, and is out. So are the fewest acts.
- **And what is far counts only by its total.** [Lean: `far_by_total`] If the far part adds up to nothing, it does not count here at all.
- If silent ones cost nothing together, as they do nothing to each other [Lean: `silent_is_left`], then c = 0. [Mine] What is left is a × (sum of squares) + b × (pairs that are other).
- **The number b / a stays open, and it does little harm.** If it is small, the price lies between two fixed multiples of the sum of squares. [Lean: `like_squares`] So whether told lengths keep their hold through endless cuts (run 75) does not go by it. [Mine]

**So the sum of squared gaps is the price that "only those two" allows, up to b / a.** H-near is not a demand beside the others any more.

**Is it fair to say "only those two" of prices?** It is a reading, and I name it: **H3 for prices.** There is one like it. Asked if only the two things should affect the *odds* of what is compared next, Billy said "Yes, only those two." [Read: `CHAIN.md`, decision 3; reported by the Maldacena session] Odds are a weight on pairs too. Whether it holds for prices he was not asked.

**Why gaps, and not lengths?** What no reading shows is idle (run 76, free). Moving a place changes lengths and no reading. Of lengths, only the gaps can be read.

## 4. As little as the law allows: not forced

Two rules for four new numbers in two pairs of like ones, which must make up what is told. In both, news adds, nothing comes from nothing, like ones are treated alike, and no number can be left out. They differ, and neither has the least squares. [Lean: `two_rules`] So D7, no names and "news adds" do not pick one.

**Is it a form of "all of it" (H-all)?** No. It is nearly the opposite. H-all says that *all* that is ready goes sooner or later, and nothing is held back for good. It never comes to rest. "As little as the law allows" asks for a state in which no more is done than must be. [Mine] In the core there is no room for more or less: what an act adds is fixed by the two. An amount can be chosen only where lengths were added.

**What of it is forced:** where nothing is told, nothing is made. And with the least squares flat space stays flat under a cut. [Lean: `flat_stays_flat`] Run 79 needed that.

By D7 what is left is an added model assumption, and it goes with the lengths.

## 5. What the least gap rests on now

| Before | Now |
|---|---|
| As little as the law allows | **The one demand left:** a cut brings the least price |
| News adds to news | Forced, for weak news |
| H-near | From H3 for prices |
| New lengths are settled by acts | Not needed |
| (not said) | b / a, one open number |

## 6. What is not shown

- That "only those two" holds for prices. It is a reading of H3, not a result.
- What "other" means for two gaps in the net of lengths. The lengths are added, and so their links have no table of comparing. b / a goes with that.
- That all links count alike. Links along an edge and across a face are not alike. So their weights may differ, and that is one more open number of the same harmless sort. [Mine]
- The least price over all space at once is not near strictly. It falls about 4.4 times for each link (run 76). Run 79 found rules that are near strictly and cost up to 12 percent more.
- All is to first order, for weak news.
- The lengths themselves, and the law for them, are not derived.

## 7. The next reduction

**Taken up by run 81 (`../ways/README.md`): the first road holds.** The least squares are the mean of all ways, if a gap is a count of alike pieces. What follows is how the question stood here.

**Why a least price at all?** With "all of it" the register never rests and holds nothing back. A cut with the least price is a cut at rest. Two roads are open. Either the least price is what comes out when *all* ways of settling are done and all count alike, as the even measure came out of "all of it" (run 74). Or it stays the one thing supplied with the lengths. That is the question to force now.

## 8. How it was checked

- `Core.lean`: 11 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It uses run 15's `EllisSpeed.lean` as it is.
- `G5.obl`: 6 judgments, all satisfied, and each one turned round alone is refused.
- The table of section 2 agrees with run 78's program (`../links/past.log`: 4, 10, 28, 82 links for two acts, each one cut later there, since it counts from the two ends of one link).
- `atlas.html` works without a net. `check_page.mjs` moves every control: 9 checks.

| File | Holds |
|---|---|
| `Core.lean`, `Core.log` | Sections 1 to 4 |
| `G5.obl`, `core_obl.awk` | News adds; the stretch and its two acts |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-11-stretch.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
