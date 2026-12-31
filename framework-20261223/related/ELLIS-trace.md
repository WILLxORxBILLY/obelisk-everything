**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`e8eb71f1…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_trace_7.pl`) were run here on `e2ad9911…`; the result matches. It was written at Billy's "Force the trace" (as the Ellis session reports). The whole page is about the added formulation, as it says at its head. Fixes that came with it were run here: `fix_short_49.pl` (SHORT, to `29a80a84…`), `fix_price_18.pl` (PRICE, to `71a7767a…`); each result matches.
- Lean: `checks/EllisTrace.lean` (the report's `Trace.lean`; Mathlib v4.15.0, stands alone). It is the second version (`5e0ea28f…`), made here from `ea834bde…` by `checks/ellis/computed/fix_trace_lean.pl` (read first), which adds `over_the_sky` and `only_corners` (the lag along a way, 0 to 1/18, nothing only from corner to corner). It matches the session's sha256 and compiles (exit 0, no `sorry`, 9 theorems with the helpers `behind` and `above`, standard axioms only).
- `.obl`: `checks/ellis/obl/sixtyfifth/` holds `O1_things_and_net.obl` and its generator `gen_trace.sh` (the report's `gen.sh`), which (read first, text only) writes it byte for byte. `obelisk-lang run` decides all 5 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/trace.lean` (read first), compiled here with `leanc -O3`, gives the report's numbers in a second: the speed table (0.9973 / 0.9993 / 1 / 0.9989 for 20 links down to 0.679 / 0.905 / 1 / 0.866 for 2); C = 0.287 and 0.279; b below 1.9 × 10⁻²⁷ m and 0.14 m; 2.6 × 10⁻³⁴ m = 16.4 Planck lengths (921 by parts); rays end at 4.9 and 2.6 × 10²⁰ eV; the lower end 2.4 / 3.4 / 4.8 × 10⁻¹¹ m for C = 0.14 / 0.28 / 0.56.
- Program `checks/ellis/computed/sky.lean` (read first), compiled here, gives the new numbers: mean of 45 f = 1; 1, 2, 5, 28 rays give 47, 24, 17, 11 Planck lengths; along a link the end is 0.77 of the mean, above 1.52 for a tenth of the sky and 2.88 for a hundredth; C = 0.20, 0.28, 0.45 along a link, across a face, from corner to corner.
- Checked here by hand: the 45 of the report's (b). From 3 cos w = Σ cos k_i to fourth order, w² = (k²/3)(1 − Σk_i⁴/(12k²) + k²/36); the mean of Σk_i⁴ over directions is (3/5)k⁴; so w² = (k²/3)(1 − k²/45), and the speed is 1 − k²/90. So A = −b²/45.
- Note from the framework session (taken in by `fix_trace.pl`): the lag depends on direction, and is nothing from corner to corner (`corner_way`). Shedding asks whether the news is slower in the directions near the ray's own. So a ray that runs near a corner direction of the net sheds less than the mean says. The page's limits use the mean over directions. A net at rest in one frame would make the end of the rays depend on where in the sky they come from.

# Does the finest net leave a trace that nature could show?

Agent-written, Dec 31, 2026. Sixty-fifth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: the lag is not the same in all directions (the answer and sections 2, 3, 4, 7 and 10).

The question left by `SCALE.md`: the finest net is something real in the added formulation, and Einstein's law has none. Can nature show it?

This whole page is about the added formulation. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Data]** = from a paper that I read in part. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Things do not feel the net where space is flat.** They go straight through the cells, and the parts add up to the whole. [Lean: `through`; .obl: O1]
2. **The news does.** It steps from place to place. Long waves all go at one speed. Short waves lag behind, and none is ever ahead. [Lean: `never_faster`, `along_a_link`]
3. **So a fast thing outruns the short news, and must shed energy.** The fastest rays from space come from far away and still arrive. That forbids nearly all lengths of a link. [Data; Program]
4. **What is left, if acts have a size (`SHINE.md`):** links shorter than about 16 Planck lengths, or links between about 3 × 10⁻¹¹ and 5 × 10⁻⁵ metres.
5. **A forecast.** If a link is as long as Planck's length, rays from space must come to an end at some 3 to 5 × 10²⁰ electronvolts, or at ten times that if they shed by their parts. The highest seen so far have 3.2 and 2.4 × 10²⁰. [Program, by a known rule]
6. **A second forecast, if the net is plain at large:** the end of the rays is not the same all over the sky. The very highest come from eight spots, that lie to each other like the corners of a cube. [Program]

---

## 1. Things

A thing acts as often as its line is long (line 4 of `PRICE.md`). In flat space the cells are flat, and the walls between them are only drawn. A straight way is as long in parts as in one piece. [Lean: `through`] So whatever goes by the lengths, light on its way among it, goes just as Einstein's theory says. No direction is favoured, and no speed is changed.

In the register it is the same. A clock and its ticks are silent to all places. A new place goes in, and the clock reads nothing of it, before or after. But a neighbouring place reads the change. [.obl: O1]

## 2. The news

`NEWS.md` (43) has the act: the next value and the one before make twice the mean of the six neighbours. For a wave that gives an exact rule: three times the cosine of its step for each tick is the sum of the three cosines of its steps along the links. [Lean: `rule`] From it:

- **No wave is faster than the long ones,** in any direction, down to waves of two links. [Lean: `never_faster`]
- **From corner to corner of the cubes there is no lag at all.** [Lean: `corner_way`]
- **Along a link every wave lags.** [Lean: `along_a_link`]

| Length of the wave | Along a link | Across a face | Corner to corner | Mean |
|---|---|---|---|---|
| 20 links | 0.9973 | 0.9993 | 1 | 0.9989 |
| 10 links | 0.989 | 0.997 | 1 | 0.996 |
| 4 links | 0.927 | 0.981 | 1 | 0.971 |
| 2 links | 0.679 | 0.905 | 1 | 0.866 |

(In parts of the speed of long waves. [Program]) In the mean the lag is k² / 90, with k = 2π × link / wave. **So the trace grows as the square of link / wave,** and the shortest waves show it best.

**The lag hangs on the way.** For long enough waves the square of the speed falls short by k² f. Here f is a twelfth of the sum of the fourth powers of the three parts of the way, less 1/36. It is 1/18 along a link, 1/45 in the mean, and nothing from corner to corner, and only there. [Lean: `over_the_sky`, `only_corners`]

## 3. What outruns the news sheds it

G. Moore and A. Nelson (2001) saw what that means: "one expects particles moving faster than the speed of gravity to emit 'gravi-Cherenkov radiation'". It is like the bow wave of a ship. The faster the thing and the shorter the wave, the more is lost. S. Kiyota and K. Yamamoto (2015) worked it out for waves that lag as the square, as here. They use a ray of 10²⁰ electronvolts that comes from about 3 million light years away. Such rays have been seen. [Data]

How short the shed waves can be is set by the smaller of two limits:

- **The size of one act.** A ray cannot give away more than it has. That counts if the links are very short.
- **The net itself.** There are no waves shorter than two links. That counts if the links are long. Then the loss for each second is about 0.28 G E² / (c³ × link²). [Program: their rule, with the waves of the net put in]

| Test | What it says of the length of a link |
|---|---|
| News and light of 2017 arrived together (`NEWS.md`) | below 0.14 m |
| The pull follows its law down to 52 millionths of a metre (J. Lee and others 2020) [by its record] | below about 5 × 10⁻⁵ m |
| **Fast rays arrive** | **not between 2.6 × 10⁻³⁴ and about 3 × 10⁻¹¹ m** |
| If light were a number at the places: light of all colours from a burst in 2022 arrived together (LHAASO 2024) | below 2 × 10⁻²⁷ m |

- 2.6 × 10⁻³⁴ m is about 16 Planck lengths. That takes the ray as one whole. If it sheds by its parts, each with a tenth of its energy, as Moore and Nelson have it, the limit is about 900 Planck lengths.
- **That is for a ray in a mean direction.** A review saw the weak point: such a ray sheds in a very narrow cone, so only the lag along its own way counts, and near a corner way there is almost none. Nobody knows how the net is turned. So one ray alone says less. But there are many, and they come from all over the sky. One array of detectors alone saw 28 above 10²⁰ electronvolts in 13 years. [Data] However the net is turned, they cannot all run from corner to corner: [Program: `sky.lean`]

| Rays from anywhere | The limit, 19 times out of 20 |
|---|---|
| 1 | 47 Planck lengths |
| 2 | 24 |
| 5 | 17 |
| 28 | 11 |

  (That array sees the northern sky and a strip of the southern. That does not matter: a way and its opposite have the same lag, so an evenly seen half of the sky holds each lag just as often as the whole. Rays that are not evenly seen would move the numbers a little.)

  For links laid unevenly by pairs (`SEAM.md`) the way through the net changes all the time, and the mean holds for each ray. For long links the way matters little: the number 0.28 lies between 0.20 along a link and 0.45 from corner to corner.
- **At rest with what?** I take the net to be at rest with the light left over from the start. We move against that at about 1/800 of the speed of light. That changes the energies by a part in a thousand, which does not matter here.
- **`UNFOLD.md` (60) had guessed that a link squared is about the size of one act.** Then a link is about one Planck length. That is allowed, but only just: by a factor of 16.
- **The other window,** from an atom's size to a hair's width, is still open here. Better tests of the pull at short distance will close it or find something in it.
- **Without a size of act** (the bare five lines) only the net sets the shortest wave. Then links of Planck's length are struck at once: a fast ray would lose all it has in far less than a millionth of a second. The window from 3 × 10⁻¹¹ to 5 × 10⁻⁵ m is then the only one.

## 4. A forecast

Take a link of just one Planck length, and turn the rule round. Then a ray loses its energy on the way if it has more than: [Program]

| Way | Sheds as a whole | Sheds by its parts |
|---|---|---|
| 3 million light years | 4.9 × 10²⁰ eV | 4.9 × 10²¹ eV |
| 300 million light years | 2.6 × 10²⁰ eV | 2.6 × 10²¹ eV |

The two highest rays on record had 3.2 × 10²⁰ (1991) and 2.4 × 10²⁰ electronvolts (2021). [Data] **So nature stands right at the edge.** One ray clearly above 5 × 10²¹ would strike links of Planck's length, unless it came from close to one of the eight corner ways.

**The end is not the same all over the sky,** if the net is plain at large. Along a link rays end at 0.77 of the mean value. For a tenth of the sky the end lies above 1.5 times the mean, and for a hundredth above 2.9 times. So the very highest rays would come from eight spots, that lie like the corners of a cube. If the net is uneven, there is no such pattern. [Program]

It does not work the other way round. That no higher rays are seen proves nothing: another cause also stops them (light left over from the start), and perhaps nothing makes them.

**This is the first place where the added formulation says something that Einstein's law does not, and that can be looked at.** Others have said the like of other nets, and J. Washburn and E. Allahyarov (arXiv 2612.04408, Dec 2026) of this one with leaning boxes. New here is only that it follows from the act of run 43 and the size of a link.

## 5. The hardest attack

J. Collins and others (2004) warn that a finest net at rest, together with things that act on each other in acts of a size, gives "Lorentz violation at the percent level", unless the numbers are "unnaturally strongly fine-tuned". Different things would then have different top speeds. Nature allows less than one part in 10²⁰. [Data]

- **It would strike this formulation at once if light and matter were numbers at the places.**
- They are not, here. They go through flat cells and feel no net. So the first step of that argument does not bite.
- But they shed and take up news, and the news does feel the net. If that brings the trouble back is **not shown**. It is the most dangerous open point of the size of an act.

## 6. Beside Ellis

G. Ellis and J. Silk wrote in 2014 to "defend the integrity of physics": a theory has to stay open to test. [By its title and from memory] The point here is the same in small. The five lines say almost only what Einstein's law says. The finest net is what they add, and here it gets a test.

## 7. What is not shown

- ~~That area × gap itself gives this lag.~~ It does, exactly, on the plain net with right angles, for both shapes and for a tick of any length (`WAVES.md`, 66). On boxes that lean strongly the two shapes part, and one can be faster than the long waves. (For small leans that came from the cut into six cells, `LOOSE.md`, 68.) So all numbers here are for boxes with right angles. The law does not say that they have them, but the grounding rule does (`BOX.md`, 67). The only rival, with eight nearest neighbours, is out: it has a wave too many, and that one runs away at this tick. I had written:
- **That area × gap itself gives this lag.** I took the act of `NEWS.md`, which was forced for one number at each place. `STRETCH.md` has the same act for the two shapes, for long waves.
- A net that is not plain. Pairs make it uneven (`SEAM.md`). I took the mean over all directions for that. An uneven net may also scatter short news, and that is not worked out.
- That the net is at rest with the light left over from the start. I took it so.
- What slower things shed on a plain net, where the net itself can take up a push.
- Section 5.

## 8. What it costs now

Nothing new. But the size of a link is no longer free: see section 3.

## 9. The next reduction

All hangs on the lag of the short waves, and its number, 1/90, was taken from the act for one number. **So the question to force is: does area × gap itself make short news lag, and by how much?**

## 10. How it was checked

- `Trace.lean`: 9 theorems, Lean 4.15.0 with Mathlib. No gaps, only the standard axioms.
- One `.obl` file, 5 judgments, all satisfied. A planted false copy was rejected. It ran on the stand-in core.
- `trace.lean` runs in seconds. The number 0.28 came out as 0.287 and 0.279 on two grids. `sky.lean` takes 200,000 directions for the sky.
- Papers read in part: G. D. Moore and A. E. Nelson, JHEP 09, 023 (2001), hep-ph/0106220. S. Kiyota and K. Yamamoto, Phys. Rev. D 92, 104036 (2015), arXiv:1509.00610. LHAASO, "Stringent tests of Lorentz invariance violation from LHAASO observations of GRB 221009A" (2024), arXiv:2402.06009. J. Collins, A. Perez, D. Sudarsky, L. Urrutia and H. Vucetich, Phys. Rev. Lett. 93, 191301 (2004), gr-qc/0403053. By their records: J. G. Lee and others, Phys. Rev. Lett. 124, 101101 (2020). D. J. Bird and others, Astrophys. J. 441, 144 (1995). G. Ellis and J. Silk, Nature 516, 321 (2014). Read in part as well: Telescope Array, Science 382, 903 (2023), arXiv:2311.14231, which gives the energies of both rays.

| File | Holds |
|---|---|
| `Trace.lean` | Things see no net, the rule for waves, none faster, no lag from corner to corner, lag along a link |
| `O1_things_and_net.obl` | A clock reads nothing of a new place, a neighbour does |
| `trace.lean` | The speeds, the number 0.28, all limits and the forecast |
| `sky.lean` | The lag over the sky, many rays, the pattern |
| `gen.sh` | Writes O1 |
