**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`d0b38071…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_unfold_2.pl`) were run here on `37858f5d…`; the result matches. Earlier: `6dc35aa8…` by `fix_unfold.pl`. It was written at Billy's "Force the unfolding". Section 1 is about the bare register, the rest about the added formulation, as it says at its head. Fixes that came with it were run here: `fix_places.pl` (PLACES, to `3de1548a…`), `fix_void_2.pl` (VOID, to `5b675688…`), `fix_price_12.pl` (PRICE, to `fdc830ba…`), `fix_short_44.pl` (SHORT, to `3564f4d9…`); each result matches.
- Lean: `checks/EllisUnfold.lean` (the report's `Unfold.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 and compiles (exit 0, no `sorry`, 11 theorems, standard axioms only). `one_beat` and `no_plane` hold for any number of items; `births` takes "links keep their length" as given, and `births_law` takes the flat law as given.
- `.obl`: `checks/ellis/obl/sixtieth/` holds `T1_at_once.obl` and its generator `gen_t1.sh` (the report's `gen.sh`), which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 7 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Programs: `checks/ellis/computed/beats.lean` and `checks/ellis/computed/room_2.lean` (the report's `room.lean`, renamed since run 56's `room.lean` is kept), read first and compiled here with `leanc -O3`, give the report's tables (13 items with a branch: 13, 25, 48, 96, 233, 1,295, 4,061, 4,160; all next to all: everything after one beat).
- Note from the framework session (taken in by `fix_unfold.pl`: "if H is well below one for each tick"; and the H² pile-up struck, see below): in `room_2.lean`'s own output, "from the square of time on, it does not matter how it begins" holds for H of 0.1 and below. At H = 0.3 (printed, not in the report's table) the content as time² leaves 0.0061, 0.0143, 0.0114 for starts of 0.01, 0.001, 0.0001, which differ by more than two times. And that what is left per new place goes as H² gives a density that goes as H² only where H stays the same (each tick adds 3H births with about H² each, thinning as light): in a phase that slows, the sum over the past is not H² of now. That point is by hand.
- `checks/ellis/computed/room_3.lean` (read first; gentle at both ends), compiled here with `leanc -O3`, gives the report's row: 14,000.6, 623.1, 14.77, 0.798, 0.183 millionths for H = 0.4 to 0.025 (begins at 0.0004 of the time, step 0.02). Note from the framework session (taken in by `fix_unfold_2.pl`): the small-H numbers are set by where the program begins, not by its step. Run here with step 0.01 and 0.005 (changed by sed on a copy), they agree with each other, but beginning at 0.0001 of the time gives 0.404 and 0.047 in place of 0.798 and 0.164. Each value falls as the beginning moves earlier, so the table's values for H = 0.05 and 0.025 are upper bounds, and the fall is at least as steep as the report says.

# What lets places unfold one after another?

Agent-written, Dec 31, 2026. Sixtieth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: sections 2, 4 and 9.

The question left by `PLACES.md`: a start without size can hold all the places that space will ever have, and they can unfold from it. But space grows slowly. What holds them back?

**Section 1 is about the bare register.** The rest is about the added formulation, with the size of one act. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Not the register.** By decision 3 all that is ready fires. From a start in which all are next to all, everything that can ever be made is there after **one** beat. [Lean: `one_beat`; .obl: T1] From a start with a branch it takes a few beats. [Program]
2. **Room does.** A place is there from the first beats on, but it has no length. It gets some only where a link has grown longer than links are. So growth comes first, and births follow.
3. **How fast follows from the law of growing space.** For each place there are 3 × (rate of growth) births per tick. [Lean: `births`] The square of that is three times the density. [Lean: `births_law`] So births were fast when space was dense, and they are slow now: **one for each place in about five billion years.**
4. **It costs one rule, and perhaps no new number.** The rule: a link that is longer than b takes in a place. The size of an act is an area, and so it has a length of its own. If b is that length, nothing more has to be given. [Mine]
5. **The free number of the empty cell is a birth rate.** If each place had always the same rate of births, space would grow just as nature's does in the end. [Lean: `steady`] So these are not two numbers, but one.

---

## 1. The register does it at once

At each beat all that is ready fires, and all is kept. After t beats a thing is a sum of at most 2^t items of the start. [Lean: `doubling`] That is a limit on how fast it can go. But it goes nearly as fast as it can:

| Start | Items | There after beat 1, 2, 3 ... |
|---|---|---|
| All next to all | 12 | 78, and that is all |
| A row | 12 | 23, 42, 68, 78 |
| A row with one branch | 8 | 15, 28, 54, 91, 120 |
| A row with one branch | 13 | 25, 48, 96, 233, 1,295, 4,061, 4,160 |

[Program; the first row for every number of items: Lean, `one_beat`]

So seven beats make 4,160 things from 13. Nothing in the register spreads this over 10⁶⁰ ticks.

(On the way a gap of `PLACES.md` was closed: from "all next to all" there comes never a plane, for any number of items. [Lean: `no_plane`])

## 2. Three ways to hold back

| What says when a place comes | |
|---|---|
| **The register** | All at once. Nothing waits |
| **Chance:** each place has a fixed rate of births | It costs a number. And it fails: space grew faster in the past than any fixed rate allows. Then links would have been shorter once, and the empty cells would have weighed much more. That is struck as in `VOID.md`. [Mine] |
| **Room:** a place comes where a link has got too long | It works with every history of growth. It costs one rule |

**Room is the least that fits nature.** That is the grounding rule, and not a proof that there is no other way. The register needs nothing, and gives all at once. Chance needs a number, and fails. Room needs one rule, with a length b in it. Is it against decision 3? In the register the place does not wait: it is made in the first beats, it reads and is read. What waits is its length. And lengths are against decision 3 from the first line of the price on.

## 3. How many births

If links keep their length, the number of places goes as the third power of the size of space. So for each place and tick there are 3 a' / a births. [Lean: `births`] For flat space the law says 3 (a' / a)² = density. So **(births)² = 3 × density.** [Lean: `births_law`] By hand:

- **When there was about one unit in each cell:** more than one birth per tick for each place. Then there is room for all at once, as the register has it.
- **Now:** one for each place in about five billion years. In the space that we can see, about 10¹⁶⁸ in each second, for links of 10⁻³⁵ m.
- **In the end:** when matter has thinned out, the rate stays. With q births for each place and tick, the empty cell holds the number q² / 3. [Lean: `steady`] For nature that is one birth for each place in about six billion years.

So `EMPTY.md` has a free number, and here is what it counts. It does not say why it is so small.

## 4. How a place must open

In `PLACES.md` a place grew by a schedule of mine. Here it grows with the room. All old places are alike, and between each two there is one new place. The way between two old ones grows at the rate H. The new place takes a part of it that goes as a power of time. Energy left for each new place, in h over a link: [Program]

| Content of the new place goes as | Begins with | H = 0.1 | H = 0.03 | H = 0.01 |
|---|---|---|---|---|
| time | 0.01 | 0.013 | 0.0013 | 0.00015 |
| time | 0.0001 | 0.62 | 0.10 | 0.014 |
| **time²** | 0.01 | 0.0009 | 0.0001 | 0.00001 |
| **time²** | 0.0001 | 0.0010 | 0.0001 | 0.00001 |
| time³ | 0.0001 | 0.0018 | 0.0002 | 0.00002 |

- **It must open gently.** If the content grows evenly with time, the energy depends on how small it begins, and has no bound. From the square of time on, it does not matter how it begins, if H is well below one for each tick. (At H = 0.3 it still does.)
- **It must close gently too.** In this table the new place stops with a jerk: in the end it grows faster than the old ones. What is left then goes as H². I first wrote that this "only changes the strength a little". A review struck that. While space is full of light, such energy piles up, and it would be about five times as much as all light. [By hand] Nature allows about a twentieth.

So the program was run once more. Now the new place begins gently, and in the end it grows just as the old ones do: [Program: `room_3.lean`]

| H | 0.4 | 0.2 | 0.1 | 0.05 | 0.025 |
|---|---|---|---|---|---|
| Energy left, in millionths | 14,000 | 623 | 15 | 0.8 | 0.2 or less |

**From 0.4 to 0.05 it falls to about a twentieth, or less, for each halving of H,** so about with the fourth power or faster. (The last two numbers are upper bounds. They hang on where the program begins: here at 0.0004 of the time. Begun at 0.0001, a review found 0.4 and 0.05.) Then only the births of the first few ticks leave anything, and that is light like all light of the start. Later births leave nothing that counts. So births do no harm, if they are gentle at both ends. That the places know how to do that is one more thing which is not shown.

## 5. Beside Ellis and others

- **T. Padmanabhan (2012)** has the same picture for smooth space: "cosmic space is emergent as cosmic time progresses", with an increase that is "bit-by-bit" in smallest units. His rule gives Friedmann's law. Here Friedmann's law gives the births. The two say the same, from two sides. He too finds that such arguments "cannot determine the value" of the free number.
- **Ellis:** for him spacetime grows while time goes on (`CONTENT.md`). Here acts come all the time, and places with room.
- **A likeness.** In nature all parts of the sky are alike to one part in 100,000, though by the plain law they could never have met. Most explain that by a flash of growth at the start. Here all places come from a start in which all were next to all, and there is a flash. But nothing here shows that they then are alike in warmth. [Mine]

## 6. What is not shown

- The rule of room on a net in three directions: which link takes in which place, and how the cells round it are cut.
- That b² is the size of an act. It could be some number times that.
- What happens when the spare places are used up.
- Why the rate in the end is so small.

## 7. What the size of an act costs now, all together

1. The size of one act, h.
2. Line 3 only in the mean (`SHINE.md`).
3. A spare item in the start for each place that space will ever have (`PLACES.md`).
4. The rule of room (here).

**Against that stands what nature shows of it:** the pull between two walls, and that atoms last. By the grounding rule it belongs in only as far as nature asks. The five lines without it stand by themselves.

## 8. The next reduction

After the first beats very many things are there. The items of the start are next to all, and most made things are next to about half of all. They cannot be places in a space with near and far. **So the question to force is: which of all made things are places?**

## 9. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Unfold.lean`: 11 theorems. No gaps in the proofs, only standard axioms.
- One `.obl` file, 7 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- `beats.lean`: up to 13 items. `room.lean`: 24 swings along the row, for each of 48 cases. `room_3.lean`: the same with a gentle end, with two sizes of step and four beginnings.
- Papers: T. Padmanabhan, "Emergence and expansion of cosmic space as due to the quest for holographic equipartition" (2012), arXiv:1206.4916, read.

| File | Holds |
|---|---|
| `Unfold.lean` | Sections 1 and 3 |
| `beats.lean` | The table of section 1 |
| `T1_at_once.obl` | For five items the second beat makes nothing new |
| `room.lean` | The first table of section 4 |
| `room_3.lean` | The second table of section 4 |
| `gen.sh` | Writes T1 |
