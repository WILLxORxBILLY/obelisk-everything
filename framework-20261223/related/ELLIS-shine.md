**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`b2aadf5c…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_shine_2.pl`) were run here on `c57fb682…`; the result matches. Earlier: `ef552b7e…` by `fix_shine.pl`. It was written at Billy's "Force the shine". It is about the added formulation, as it says at its head. Fixes to three earlier pages came with it and were run here: `fix_loss_3.pl` (LOSS, to `aa468d18…`), `fix_price_9.pl` (PRICE, to `6648c757…`), `fix_short_41.pl` (SHORT, to `4851bfb8…`); each result matches.
- Lean: `checks/EllisShine.lean` (the report's `Shine.lean`; Mathlib v4.15.0, stands alone). It is the second version (`d7883717…`), made here from `16aefd83…` by `checks/ellis/computed/fix_shine_lean.pl` (read first), which adds `wedge_slope` and `weighed` (the weight formula, for a body weighed from far, with the demand for the tick as given). It matches the session's sha256 and compiles (exit 0, no `sorry`, 12 theorems, standard axioms only). `weight`, `area` and `pull` are definitions; `pull_at_edge` takes p' = g/(v l) at the edge as given (from `ticks` in `Shells.lean`).
- `.obl`: `checks/ellis/obl/fiftyseventh/` holds `W1_half.obl` and its generator `gen_w1.sh` (the report's `gen.sh`), which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 7 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Programs: `checks/ellis/computed/glow.lean` (read first) was compiled here with `leanc -O3` and run with the report's seven argument lists. It gives the report's numbers: falling places 0.1084, 0.1435, 0.1548 for k = 0.2, 0.1, 0.05 at pace 2 (Planck 0.161); 0.1435 after 200 ticks and 0.1436 after 500; pace 1 and 3: 0.531, 0.049, 0.055; places at rest 0.0153, 0.0121, 0.0056, 0.00084, 0.000021 after 0 to 300 ticks. (Also printed: 0.098 for a packet leaving 0 ticks after the hole was made, falling, k = 0.1.) `checks/ellis/computed/weigh.lean` gives C/(√3 w0 m) = 0.9995, 0.9994, 0.9993, 0.9987 at m = 0.001 for v = 3, 4, 5, 5.9. After the review, rerun here with the same build: `fall 50 20 1000` gives 0.1563 (Planck 0.1611), `fall 25 20 1500` gives 0.1599 (0.1610), `fall 100 20 1000` gives 0.1436, as the second version says; the gaps to Planck are 0.053, 0.017, 0.005, 0.001.
- Note from the framework session (taken in by `fix_shine.pl` and `weighed`): `first_law` is exact for the three definitions, and its content is their scaling: weight goes as l, area as l², pull as 1/l. Any family with those powers has change of weight = (constant) × pull × change of area, and the constant here is fixed by `weight` (by hand, the program to about 1 part in 1,000) and by `pull_at_edge` (p' from `ticks`). With the definitions, pull × area = weight / 2 on every shell net. So "exact on coarse shells" holds as far as `weight` does. This is the framework session's reading.

# Does the edge of a black hole shine, and what would that cost?

Agent-written, Dec 31, 2026. Fifty-seventh run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: sections 4, 5, 8 and 10.

The question left by `LOSS.md`: a hole stays for good, because nothing makes it shine. In nature, S. Hawking found in 1974 that it should shine, as a warm body does. Does it follow here? If not, what has to be added?

**This is about the added formulation (`PRICE.md`), and not about the bare register.** Whether to keep it is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **With the five lines of the price: no.** Empty cells are still, and what is still stays still, also round a hole. [Lean: `still_stays_still`]
2. **It costs three things:**
   - **One number: the size of one act.** Then empty cells are not still. Each swing has the same least share. [Lean: `same_share`]
   - **Line 3 holds only in the mean.** A hole that shines gets smaller, and so it takes in less than nothing. [Lean: `less_than_nothing`]
   - **The places must fall in.** On a net whose places rest outside the edge, the shine dies out. [Lean: `used_up`; Program]
3. **If you pay that, it shines, and as a warm body.** The warmth is not put in. It is the pull at the edge, times the size of an act, over a full turn. [Lean: `stretched_is_warm`; Program]
4. **And something exact comes out that needs no fine net.** On shells of any number of places: change of weight = pull × change of area. [Lean: `weighed`, `first_law`] So the edge counts **area × a full turn, over the size of an act**. [Lean: `count`]

---

## 1. Why not

News is made from the neighbours, less the old (`NEWS.md`). If all is still for two ticks, it is still for good. It does not matter how the net stretches meanwhile. So nothing comes out of the edge.

## 2. One number

Suppose that empty cells are not still. How much does each swing have? Who moves sees every pace changed by a factor. If no one can tell that he is at rest, the share, counted in acts, must be the same for each pace. [Lean: `same_share`] So there is just one number to give, h: the size of one act.

The register has a smallest act already: one. What it does not have is how much of the store one act is. That is the number.

(A net has a shortest link, and so it does tell who is at rest. So the argument holds for swings that are long beside a link.)

## 3. Why it is warm

Close to the edge, news on its way out gets away at a speed k × its distance. So the distance grows by e^(kt), and all swings are stretched by that. [Lean: `edge_stretch`] Here k is the pull at the edge, 2g / (v l w) on our shells. [Lean: `pull_at_edge`]

Take the empty cells, and read them through that stretch. What comes out is just what a warm body has, with the warmth h k / 2π. [Lean: `stretched_is_warm`; the count of quanta: `planck`]

## 4. The test on a net

The program has a row of places with a shortest link. A hole is made in it. Then a packet of waves far outside is followed back, to before the hole was made. What has the wrong sign there is the number of quanta in it. [Program]

**The places fall in:**

| Pull k, for one link | Pace, beside k / 2π | Quanta, by the program | By Planck |
|---|---|---|---|
| 0.2 | 2 | 0.108 | 0.161 |
| 0.1 | 2 | 0.144 | 0.161 |
| 0.05 | 2 | 0.1563 | 0.1611 |
| **0.025** | **2** | **0.1599** | **0.1610** |
| 0.1 | 1 | 0.531 | 0.585 |
| 0.1 | 3 | 0.049 | 0.057 |
| 0.05 | 3 | 0.055 | 0.057 |

The finer the net, the nearer to Planck: the gap is 0.053, 0.017, 0.005 and 0.001. In the end it falls to about a quarter for each halving of k. And it lasts: with k = 0.1 it is 0.1435 after 200 ticks, and 0.1436 after 500 and after 1,000. A packet that leaves just as the hole is made has less: 0.098. (A review asked for the row with 0.025. It showed that long packets must leave late. With 300 ticks part of the packet left before the hole was finished, and the count was too low.)

**The places rest outside, one link apart (k = 0.1, pace 2):**

| Ticks after the hole was made | 0 | 60 | 120 | 200 | 300 |
|---|---|---|---|---|---|
| Quanta (by Planck 0.161) | 0.015 | 0.012 | 0.006 | 0.0008 | 0.00002 |

**It dies out.** What comes out late was very close to the edge early. After log (size / link) / k ticks that is less than one link from it, and there is no place. [Lean: `used_up`] For a body like the sun with links of 10⁻³⁵ m that is about two thousandths of a second.

So the shells at rest of `SHELLS.md` cannot shine. S. Corley and T. Jacobson found in 1998 that a falling net does shine. They saw a problem too: the links get longer while the net falls in. They write that one should think of "a lattice in which points can be created". The bare register makes new items at every act. But here places are items of the start (`HEAVY.md`). That does not fit yet. (`VOID.md`: what two neighbouring places make is a place again. So the bare register can give new places, and it is this formulation that held them fixed. But not more than the start has items: `PLACES.md`.)

## 5. What the edge counts

This part holds for 4 places on a shell as for a million. The blocks are thin outward, and the weight is taken from far away. Let the edge have the triangles' length l, and let the weight, the area and the pull be as the shells give them. Then

**change of weight = pull × change of area.** [Lean: `first_law`]

With the warmth h k / 2π, a warm body has a count of what it hides: change of weight = warmth × change of the count. So **the count is 2π × area / h.** [Lean: `count`] That is area × a full turn, and area × gap is just what the store is made of. The gap at the end is a full turn as well (`EDGE.md`).

J. Bekenstein and S. Hawking found this for smooth space. By nature's numbers one unit of the count is an area of about 10⁻⁶⁹ m² [Standard]. I have not found the exact law for coarse shells in what I could read.

The weight is V × length × gap / (√3 w). Matter that is put on a shell makes the walls outside lean less, and far out that adds √3 w to length × gap for each unit, whatever is inside already. [Lean: `weighed`, with the demand for the tick as given] The program finds it from the store to one part in a thousand, with matter at a finite distance.

**What is exact and what is not.** With these three, the first law is a matter of their powers: weight goes as l, area as l², pull as 1 / l. The number before it is what the net gives, and it is just 1. The count needs the warmth as well, and that is from section 3, for smooth waves. So the count is as good as that.

## 6. One half of a shared record

Each swing at the edge has a half out here and a half inside. The two halves are silent to each other. Together they are one whole record, and both its questions can stand at once. But every question to the half out here is other to that record. So out here none of them has a standing answer. [.obl: W1] That is why the shine is mere warmth, and tells nothing about what fell in. It is the shared record of `JOINT.md`.

## 7. Beside Ellis and nature

- **Ellis (2013):** holes "may radiate but they do not evaporate". For him most of the light is made inside and falls into the end. In the program it gets out. But the hole there does not change by its shine, so this does not decide against him.
- **From a hole nobody has seen it.** One as heavy as the sun would have 6 × 10⁻⁸ degrees above nothing, and the sky has 2.7. So the holes that we know take in more than they give [Standard].
- **In a cold gas it was seen,** for sound: J. Muñoz de Nova and others, 2019. There the places are atoms, and they flow over the edge. **That fits:** the places fall in.
- **`LOSS.md` changes only here:** "the hole stays for good" holds with the five lines, and not with the sixth. That all of what fell in was made out here holds either way.

## 8. What is not shown

- That the shine makes the hole smaller, step by step on the net. The program keeps the hole as it is.
- What is left at the end, if a hole shines itself away.
- Waves in all directions. The program has one row, and a flow that I gave it.
- Where new places would come from.

## 9. The next reduction

If empty cells are not still, each swing in them holds something. There are very many swings. **So the question to force is: what do empty cells weigh then?** (`VOID.md`: like light if places stay, and then nature strikes it. Nothing that can be seen, if new places are made.) Nature has a very small number (`EMPTY.md`), and Ellis has written about just this.

## 10. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Shine.lean`: 12 theorems. No gaps in the proofs, only standard axioms.
- One `.obl` file, 7 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- `glow.lean`: ticks of 0.2. `weigh.lean`: 3 to 5.9 triangles at a place.
- Papers: S. Corley and T. Jacobson, "Lattice black holes", Phys. Rev. D 57, 6269 (1998), arXiv:hep-th/9709166, read in part. G. F. R. Ellis (2013), arXiv:1310.4771, read in part. J. R. Muñoz de Nova, K. Golubkov, V. I. Kolobov and J. Steinhauer, Nature 569, 688 (2019), by its record. J. D. Bekenstein, Phys. Rev. D 7, 2333 (1973), by its record.

| File | Holds |
|---|---|
| `Shine.lean` | Sections 1 to 5 |
| `W1_half.obl` | Section 6 |
| `glow.lean` | Section 4 |
| `weigh.lean` | What a body weighs, from the store |
| `gen.sh` | Writes W1 |
