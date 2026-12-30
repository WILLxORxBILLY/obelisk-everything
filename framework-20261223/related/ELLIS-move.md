**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`71c3d55a…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_move_2.pl`) were run here on `7676f106…`; the result matches. First version `8ed21f1c…`, corrected by `fix_move.pl`. It was written at Billy's "Force the motion". It is about a formulation, against decision 3, as it says at its head.
- Lean: `checks/EllisMove.lean` (the report's `Move.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/fiftythird/` holds `M1_ends_only.obl` and its generator `gen_m1.sh`, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 5 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/orbit.lean` (the session's program after `fix_orbit.pl`, read first; `75d86205…` to `dfecc413…`, matched) was run here with steps of 20 ticks: with a tick 1 − F + bF², b = ½ gives 2.9955 and 2.9985, as the report says; and 3.5018 and 3.5006 (lengths stretch by F) and 1.5017 and 1.5006 (they do not), for nearest distances 1000 and 3000; a small change costs at most 0.000000; let go at rest at 1000, at 500 after 28,800 ticks (Newton 28,742). As the report says.
- Notes from the framework session: with ticks (1 − F) and lengths (1 + F), the time part is −(1 − F)² = −1 + 2F − F², which in the usual words is γ = 1 and β = 1/2; the turning of the orbit goes as (2 + 2γ − β)/3, which gives 3.5/3 of Einstein's value, 50 seconds against 43. The program agrees with that formula. β is measured to within about 10⁻⁴ (Will 2014, as the report cites), so this is a sharp test of the next power of F. "Open" is fair only because the report's F is fixed to its first power; any full rule must give β = 1. That `straight` holds also when the tick of the middle place is moved is the usual fact that a straight line is stationary for all small changes; it is not proved in the file.

# Does the one store say where a thing goes next?

Agent-written, Dec 30, 2026. Fifty-third run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: sections 2, 5, 8 and 10.

The question left by `BOUND.md`: the price of the added formulation has a line "where each thing is, from tick to tick". No comparing can say that (`HEAVY.md`). But a thing's store is the length of its line. If a small change of the way costs nothing, does that fix the way?

**This is about that formulation, and not about the bare register.** Decision 3 ("only those two") shuts it out there. Whether to keep it is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Yes.** Where a thing is at two ticks fixes where it is at every later one. [Lean: `straight`, `one_next`] So only the start must say where things are, and how fast they go.
2. **Far from matter it goes straight on. Near matter it falls,** toward where ticks are shorter, and what it weighs is not in it. [Lean: `falls`] That is Newton's law of motion and of the pull, both from one demand.
3. **The demand need not even be asked of the thing.** The rule for the lengths alone forces it. [Lean: `by_the_lengths`]
4. **It needs the free cut.** If a thing can stand only at the places of the net, the store says nothing. [Lean: `tie`]
5. **Mercury shows where the formulation is still open.** If F is taken as it stands, its orbit turns by 50 seconds of arc in a century. Nature has 43. [Program] The next power of F decides that, and I do not have it. (`SHELLS.md` has it: on a fine net it is 43.)

---

## 1. Why the register cannot say it

Take a square of places p, q, r, s, and go from p to r, by q or by s. The two ways read the same at every place: the places see only the ends. Both ways together are a ring, and no place sees it. [.obl: M1] So no comparing tells by which way a thing went. The lengths do not either, if all four links are alike. [Lean: `tie`]

And on a net where a thing stands only at the places, there is no small change of the way. So the demand has nothing to say.

## 2. The free cut makes small changes

A new place may be put anywhere into a cell, and it costs nothing (`EMPTY.md`). To move it costs nothing either. So a thing may be anywhere in a cell: one puts a place there. **Then its way can be changed by a little.** (On the net F is known only at the places. Between them I take it as smooth.)

A thing goes from x₀ to x₁ in T ticks, and on to x₂ in S ticks. Its line is √(T² − |x₁ − x₀|²) + √(S² − |x₂ − x₁|²) long, for ticks count with the opposite sign. Let a small move of x₁ cost nothing. Then

**x₂ − x₁ = (S / T) (x₁ − x₀).** [Lean: `straight`, for any count of directions]

It goes on in the same direction and as fast as before. There is just one next place. [Lean: `one_next`] To move the tick of x₁ as well gives nothing new. That is standard, and not proved here.

## 3. Near matter

There ticks are shorter, by the part F (`FALL.md`). For a slow thing the demand gives

**x₂ − 2x₁ + x₀ = T² × the slope of F.** [Lean: `falls`]

So it speeds up toward where F is larger, that is toward matter. In three directions F goes as one over the distance, and so the pull goes as one over its square. A thing that is let go at rest at the distance 1,000 is at 500 after 28,800 ticks. By Newton it is 28,742. [Program; the program counts in steps of 20 ticks, and has all powers of F and of the speed that the lengths have]

What the thing weighs is a factor before the whole line, and drops out (`falls_alike` in `HEAVY.md`).

## 4. The lengths alone force it

If all places are moved a little, the store of the lengths does not feel it (`STRETCH.md`). So if the lengths obey their rule, matter cannot feel it either. But to move the place where a thing is does change the length of its line, unless the way is just the one above. [Lean: `by_the_lengths`, for weak pulls]

**So the motion of matter is no law of its own.** This is known for Einstein's law: A. Einstein, L. Infeld and B. Hoffmann worked it out in 1938.

## 5. Mercury

I let a thing go round a heavy body, step by step, by that one demand, and measured how far the nearest point moves on in each round. [Program; 2πg/p is the unit; p is half the width of the orbit, taken through the heavy body]

| Lengths near matter | Moves on by | Beside Mercury |
|---|---|---|
| stretch by just F (run 45) | 3.50 | 50 seconds in a century |
| do not stretch | 1.50 | 21 seconds |
| **Einstein's law, and nature** | **3** | **43 seconds** |

So with F as it stands, nature strikes it. **But F as it stands is good only to its first power.** The turning of the orbit asks for the second power of F in the ticks. My sums do not have that. It is the same hole as in `BOUND.md`, section 6: there it was the neutron star.

**It comes down to one number.** I took a tick as long as 1 − F. Let it be 1 − F + bF². With b = 0 the orbit turns by 3.5 parts, and with b = ½ by 3, as in Einstein's law. [Program: 3.50 and 3.00; and by the usual formula: (2 + 2γ − β), with γ = 1 and β = b + ½] Nature has b = ½ to about one part in ten thousand. The same number is in the test with the neutron star: with b = 0 it would fall differently by about a fifth, and nature allows 2 parts in a million.

**So two tests hang on one number, and the full rule, area × gap, must give b = ½.** For smooth space it is Einstein's law, which does. On the net it is not shown.

## 6. Beside Ellis

- Ellis (2014) says that "things happen along timelike worldlines", and that what matters is the time a clock shows along them. Here too the line of a thing is the first thing, and its length is what its clock counts.
- In the law that he and others argue for (2011), that matter keeps its amount is "a separate assumption". There the lengths alone do not force the motion. So section 4 is about the law with the full store, and not about the third way of `EMPTY.md`. The thing's own line gives the motion in both.

## 7. What it costs now

| | |
|---|---|
| Where each thing is, **from tick to tick** | **follows** |
| Where each thing is, and how fast it goes, at the start | the start |
| That things are at places at all | supplied. The register has no such reading (`HEAVY.md`) |
| Lengths, one store, news that is never less than nothing, things that go by the lengths | supplied (`PRICE.md`) |

**The list still has five lines.** But the first has become much shorter: it is a kind of thing to be told once, and no longer a thing to be told at every tick.

## 8. What is not shown

- That b = ½, and so Mercury and the neutron star.
- What two things do that come to the same place. The store lets them pass through each other.
- `falls` is for slow things and one direction at a time.
- `by_the_lengths` is for weak pulls.

## 9. The next reduction

Two tests hang on the next power of F. For one round body at rest the full rule can be worked out: shells of cells, with area × gap at each edge. **So the question to force is: what does the full rule say near one heavy body?** (`SHELLS.md`: b = ½ on a fine net. Both tests are passed, one step beyond weak pulls.) If it gives 3 for the orbit, both tests are likely passed. If not, the formulation is struck.

## 10. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Move.lean`: 6 theorems, one of them a helping one. No gaps in the proofs, only standard axioms. `by_the_lengths` is the same step as `matter_unseen` in `Price.lean`, read for one place.
- One `.obl` file, 5 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The program `orbit.lean`: steps of 5 and of 20 ticks, two sizes of orbit; both steps give the same to four digits. The runs with b = ½ have steps of 20. A small change of a place cost nothing to six digits after the point.
- Papers, read in part: C. M. Will, "The confrontation between general relativity and experiment" (2014), arXiv:1403.7377, section 4.2: 42.98 seconds × (2 + 2γ − β)/3, and β − 1 = (−4.1 ± 7.8) × 10⁻⁵. G. F. R. Ellis (2014), arXiv:1407.7243. G. F. R. Ellis and others (2011), arXiv:1008.1196. By its record: A. Einstein, L. Infeld and B. Hoffmann, Annals of Mathematics 39, 65 (1938).

| File | Holds |
|---|---|
| `Move.lean` | Sections 1 to 4 |
| `M1_ends_only.obl` | The places see only the ends of a way |
| `orbit.lean` | The program for sections 3 and 5 |
| `gen.sh` | Writes M1 |
