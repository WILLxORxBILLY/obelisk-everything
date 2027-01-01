# Does "charge only for what can be read" follow?

Agent-written, Jan 1, 2027. Ellis session, seventy-sixth run, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry).

Run 75 (`../least-gap/README.md`) put the least gap on two demands: a cut brings as little as the law allows, and **H-read: charge only for what can be read.** The framework session asked: does H-read follow from the register's own law of testing? Lincoln's `a_test_only_forbids` says that a testable rule says which records may not be, and no more (`../../checks/Happen.lean`).

All about lengths is in the added formulation. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Standard]** = known, from memory. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-5-reach.svg) · [Replay](replay.sh)

---

## The answer

1. **H-read is two claims in one.** "Only for what can be *read*", and "place by *place*".
2. **The first is free. It is no demand at all.** What a charge asks for the unseen never shows in any record. Two charges with the same seen part allow the same records. [Lean: `only_the_seen_part`, `unseen_is_idle`]
3. **But the first does not pick the least gap.** The least energy and the fewest acts are charges for readings too, for all gaps of space together. And a record can test each such rule. [Lean: `each_rule_can_be_tested`] So "charge only by testable rules" leaves them all in. **That way to ground H-read fails.**
4. **All the work is done by the second: place by place.** It says: what is settled here does not go by what is told far away. I call it **H-near**. A record can test that as well.
5. **H-near has a ground in the register:** one act brings news over one link at most. [Lean: `by_acts`, run 15] If a cut is settled by acts, then far places can not count.
6. **On the net of lengths the energy fails this test and the squared gaps nearly pass it.** With the energy the reach of a told length falls as a power of the distance. With the squared gaps it falls about 4.4 times for each link. [Program]
7. **Nearly is not fully.** Strictly, no rule that takes the least over all space at once is near. So the least gap is what near acts can come close to, and not what one act gives.

---

## 1. The unseen part of a charge is idle

A rule takes, of all that fits what was told, the one with the least charge. A record holds what can be read of it.

Give each reading the least charge of all that reads so. Call that the seen part. **The readings that the rule allows are just those that the seen part alone would take.** [Lean: `only_the_seen_part`; what was told must be readable itself]

The register says the same in small: add to a thing what is silent to all. Then every port reads it as before, also after a turn and after a making. [.obl: G1]

**Is this the class of "it goes on"?** The framework session asked that. Not quite. That it goes on can not be found wrong either, but it makes a difference: a next act, or none. A charge for the unseen makes no difference to anything that can be read. So it is less than untestable. It is idle. [Mine]

## 2. A charge that a record can test, though no place shows it

Take two waves that carry a told value together. The rule with power n of the beat gives them fixed shares, and no two powers give the same shares. [Lean: `what_is_taken`, `each_rule_can_be_tested`] So one record can find the rule of least energy wrong, or the rule of fewest acts, or the least gap.

And the energy is no charge for the unseen. Put in gaps it is: for each two gaps, however far apart, their product times about 1 / distance. [Standard, by hand] One who reads all gaps of space knows it. **No one place shows it.** This is the charge that was asked for: a record tests it, and no reading at a place gives it.

## 3. What "place by place" is worth

- If the charge of two parts is the sum of their charges, then what is taken here does not go by what is told there. [Lean: `apart`]
- For squares it is so *only* then. Let x be free here and y told there, with the charge a x² + 2 b x y + c y². What is taken is −b y / a. It is the same for all y just when b = 0. [Lean: `apart_iff`]

So "place by place" can be found wrong by a record: tell something far away, and look if the new cells here change.

**The test on the net of lengths.** Space is cut once. One old length is told anew, all others stay as told. The new lengths are taken with the least charge, and each charge is made of gaps only. How great are the gaps that this makes in the new cells D links away, beside those at the told link? [Program: `reach.lean`, 48 × 24 × 24 places]

| Charge | 2 links | 4 | 6 | 8 | 10 | 12 | How it falls |
|---|---|---|---|---|---|---|---|
| as the fewest acts | 0.55 | 0.032 | 0.0042 | 0.0011 | 0.00041 | 0.00019 | as about 1 / D⁴ |
| as the least energy | 0.47 | 0.015 | 0.00085 | 0.00011 | 0.000027 | 0.0000095 | as about 1 / D⁵ |
| between (beat²) | 0.35 | 0.0070 | 0.00016 | 0.0000074 | 0.0000014 | 0.00000047 | as 1 / D⁵ to 1 / D⁶ |
| **the squared gaps** | 0.21 | 0.0056 | 0.00028 | 0.000013 | 0.00000069 | 0.000000038 | **about 4.4 times for each link** |

By hand the powers 4, 5 and 6 are to be expected: each of the three charges has a corner at the longest waves, and the squared gaps have none. [Mine]

**Be fair:** within about four links the rules hardly differ. They part further out, and for good.

## 4. The ground for near

**Withdrawn in this form by run 78 (`../links/README.md`).** **And run 80 (`../core/README.md`) gives H-near another ground: a price that reads only the two can not know a distance.** What follows holds only if what stood at a place before a cut acts no more. If it still acts, five acts cross any distance. And "a link of lengths is a link of the start" is not what is needed: each comparing link must be short in lengths.

`../../related/ELLIS-speed.md` has, for every start of the bare register: one act brings news over one link at most, and news never jumps a gap. [Lean: `by_acts`, `no_jump`] Say that the new lengths are settled by acts too. Then after k acts nothing more than k links away can count.

- **The least energy over all space at once breaks this by a power.** It is no near rule in any number of acts that is fixed beforehand.
- **The least gap over all space at once breaks it too,** but by a share that gets 4.4 times less for each link. So a handful of acts come as close to it as one likes. [Standard: a charge that only looks at neighbours has such a reach]
- **There is a rule that is near strictly:** each old cell stays flat inside. Then no new place has a gap, and the whole bend stays at the old links. But run 71 found that the law can not be met so, when something moves (`../../related/ELLIS-moment.md`, "told").

## 5. What the least gap rests on now

| Before (run 75) | Now |
|---|---|
| A cut brings as little as the law allows | The same |
| H-read: only for what can be read | **Free.** Proved |
| H-read: place by place | **H-near.** It follows from the register's speed limit, if new lengths are settled by acts. The least gap meets it nearly, and not strictly |
| (not said) | **Squares.** See below |

**A mistake in run 75, mended there:** I wrote that a charge made of readings is, at its least order, a sum of squared gaps. Plain sizes of gaps are of a lower order, and never negative too. What squares give is this: what is taken goes in step with what is told, so news adds to news. Without squares the choice can stay open. [Lean: `without_squares_open`] So "news adds" is a third demand. For weak news it is what the law of lengths does already. [Standard]

## 6. What is not shown

- That new lengths *are* settled by acts of the register. It is the one link between H-near and `by_acts`.
- That a link in the net of lengths is a link of the start's net. I use them as one. The framework session names this as a fourth premise, beside H-near: `by_acts` is about links of the start, and the net of lengths is added.
- The reach is for lengths at one moment, without the law of the cut. With it the open numbers are fewer.
- The three other charges are made of gaps and a smooth weight for the distance. For long waves they go as the acts and the energy, for short ones only about.
- No next act, no source and no chance is derived.

## 7. The next reduction

**Is there a rule that is near strictly and meets the law?** **Yes: run 77, `../near-rule/README.md`.** What follows is how the question stood here. The law leaves 104 numbers open at a cut. If some choice of them has a finite reach, then the least gap is not needed at all. If none has, then a cut needs more than near acts. That is the question to force now.

## 8. How it was checked

- `Near.lean`: 7 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms.
- `G1.obl`: 5 judgments, all satisfied, and each one turned round alone is refused.
- `reach.lean`: run at two sizes. Below about 10⁻⁹ the numbers are only rounding, so the table ends at 12 links.
- `atlas.html` works without a net. `check_page.mjs` moves every control: 8 checks.

| File | Holds |
|---|---|
| `Near.lean`, `Near.log` | Sections 1 to 3, and the squares |
| `G1.obl`, `idle_obl.awk` | What is silent to all changes no reading |
| `reach.lean`, `reach.awk`, `reach.log`, `runs/` | How far a told length reaches |
| `page.mjs`, `data.json`, `atlas.src.html`, `atlas.html`, `PLATE-5-reach.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
