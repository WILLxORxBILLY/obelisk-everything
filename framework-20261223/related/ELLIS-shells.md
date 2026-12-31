**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`2417442a…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_shells_3.pl`) were run here on `9223009a…`; the result matches. First version `e5a93696…`, corrected by `fix_shells.pl`. `fix_shells_2.pl` (fifty-fifth run) withdraws the line that the rule cannot go on inside: shells at rest cannot, the rule can (`ELLIS-edge.md`). The fix keeps the two sizes apart in section 3, as noted below. It was written at Billy's "Force the heavy body". It is about a formulation, against decision 3, as it says at its head.
- Lean: `checks/EllisShells.lean` (the report's `Shells.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only). `length_gap` and `tick_is_slope` take the two demands (`ticks`, `edges`) as given, as the report says. Updated Dec 31: the file is now `560dcb60…`, made here from `419ed443…` by `checks/ellis/computed/fix_shells_lean.pl` (read first); it matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only); 10 theorems; `length_gap` and `tick_is_slope` now hold on any stretch (the first version asked the demands at all heights, which no body meets, since the shells end at the edge).
- `.obl`: `checks/ellis/obl/fiftyfourth/` holds `H1_shell_of_twelve.obl` and its generator `gen_h1.sh`, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 11 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/shells.lean` (read first) was run here with 200 steps: one block's angle from the corners equals the formula (1.103416); for v = 3, 4, 5, 5.9, 5.99, 5.999, b = −5.625, −1.524, −0.180, 0.446, 0.493, 0.497 (formula −5.5, −1.5, −0.174, 0.448, 0.495, 0.4995); length × gap and tick / slope stay to a few parts in a million, and the third demand holds. As the report's table says.
- Notes from the framework session: the program reads b by writing the tick as 1 − x − c x² with x taken against the areal size of the shell, and sets b = 1 − c. That is the change from the areal size to the size in which lengths stretch evenly (r = ρ + M to first order), which holds given γ = 1 at first order; the report's `tick_is_slope` gives that. With the two kinds of size kept apart, Schwarzschild's n² = 1 − C/l gives c = ½ and b = ½, as the report has. Mercury's turning in units of Einstein's is 3.5 − b. β is known to about 10⁻⁴ (Will 2014), so with b − ½ ≈ −(5/12)(link/distance)², the link must be below about 1/70 of the distance; the report's 1/65 is the same size. The papers of Williams and Ellis (1981, 1984) and Wong (1971) exist under those records; not read here.

# What does the full rule say near one heavy body?

Agent-written, Dec 30, 2026. Fifty-fourth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: sections 3 and 4.

The question left by `MOVE.md`: the orbit of Mercury and the fall of a neutron star hang on one number b. Near matter a tick is as long as 1 − F + bF². Nature has b = ½, to about one part in ten thousand. Does the full rule, area × gap, give ½? If not, the added formulation is struck.

**This is about that formulation, and not about the bare register.** Decision 3 ("only those two") shuts it out there. Whether to keep it is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Yes: b = ½, if the net round the body is fine.** [Lean: `fine`; Program] So the formulation is not struck. Mercury comes out right, and so does the neutron star, one step beyond weak pulls.
2. **On a coarse net it is far off,** and nature would strike it: with 12 places round the sun, b = −0.17, and Mercury's orbit would turn by 53 seconds in a century. Nature has 43.
3. **How fine:** at Mercury's distance the links must be shorter than about 1/65 of the distance to the sun. That is about 60,000 places round it, or more.
4. **Two exact laws came out, for shells of any number of places:**
   - **Length × gap is the same on every shell.** That number is what the body weighs. [Lean: `length_gap`]
   - **A tick is as long as the shells get wider outward,** beside its value far away. [Lean: `tick_is_slope`]
5. **There is a smallest shell. There a tick has no length.** [Lean: `edge`] In smooth space that is the edge of a black hole.

---

## 1. Shells

Put shells of equal triangles round the body, one outside the other. Three, four or five triangles meet at each place. Those shells have 4, 8 or 20 triangles. In the shell of 20 there are twelve places, and five triangles stand in a ring round each. [.obl: H1] Between two shells stand blocks, with a triangle below and a larger one above. All is at rest.

A block is flat inside, also with its ticks. So the store is: over each edge, the strip of its ticks × its length × its gap. (`TICK.md`: pace is an area.) There are three demands: a small change of a tick, of an edge from shell to shell, and of an edge of a triangle costs nothing.

## 2. Two exact laws

Let the walls between the blocks lean outward by an angle p. In flat space all lean by the same angle. Near matter they lean less: the shells get wider more slowly.

- **From the demand for the ticks:** the length of a triangle's edge, times the gap at the edges that go outward, does not change from shell to shell. [Lean: `length_gap`, `wedge_slope`]
- **From the demand for the outward edges:** the tick, beside its value far away, is just how much wider the shells get for each length outward, beside that in flat space. [Lean: `tick_is_slope`]
- The third demand then holds as well. [Program]

For a smooth sphere the gap goes as 1 − n², with n the tick beside its value far away. Then the first law says **n² = 1 − C / l.** [Lean: `fine_shells`] That is K. Schwarzschild's answer of 1916 to Einstein's law. I have not found the two laws for coarse shells in what I could read. That does not say that they are new.

(The two demands stand in the Lean file as given. I got them from the store by hand, for shells close to each other.)

## 3. The test

The program starts from the bare store, with all angles taken from the corners of the blocks. It goes outward shell by shell: the next shell from the demand for the tick, the next tick from the demand for the outward edge. The third demand is only tested. [Program, about 6,000 shells, from close by to 400 times as far]

| Triangles at a place | Places on a shell | b by the formula | b from the program |
|---|---|---|---|
| 3 | 4 | −5.50 | −5.62 |
| 4 | 6 | −1.50 | −1.52 |
| **5** | **12** | **−0.174** | **−0.180** |
| 5.9 | 120 | 0.448 | 0.446 |
| 5.99 | 1,200 | 0.4949 | 0.4929 |
| 5.999 | 12,000 | 0.4995 | 0.4975 |
| **smooth** | | **0.5** | 0.498 |

- Length × gap, and tick beside slope, stay the same to one part in a million, and the third demand holds as well as that.
- The program reads b at a place where F is 0.004. There the smooth law itself gives 0.498. That is the small difference between the columns.
- **Two sizes must be kept apart.** One is the size l of a shell itself, as its triangles have it. The other is the distance in which lengths stretch evenly in all directions, as `MOVE.md` has it. There F is one over that distance. The first is larger, by the weight of the body. The program reads the tick beside the size of the shell: 1 − x − cx². Smooth space has c = ½ there. Put into the other distance that is 1 − F + bF², with b = 1 − c. (That uses γ = 1, which the second law gives.) So smooth space has b = ½ as well, but who takes x for F gets −½.
- The formula: b = ½ − 3u / (4 − 3u) − u / (2 (1 − u)), with u a third of (link / distance)². [Mine: from the second power in the first law] For fine shells it is ½ − (5/12) (link / distance)².

**With more than five triangles at a place the count is a mean,** as in `EXPAND.md`. Real fine shells have twelve places with five and all others with six.

## 4. Beside nature

- **Mercury:** the turning of the orbit is 3 + (½ − b) parts, and nature has 3. So links shorter than 1/65 of the distance do. (That is for b right to one part in ten thousand. The error of the measurement is 8 × 10⁻⁵, and for that it is 1/72, or 75,000 places.) **Fits.**
- **Lengths near matter:** by the second law they stretch by just as much as ticks get shorter, on any shell. That is the γ = 1 of `RATIO.md`, now for all powers. **Fits.**
- **The neutron star:** the difference in its fall goes with b − ½ as well, one step beyond weak pulls. There it is nothing on a fine net. **Fits as far as this goes.** Such a star is more than one step beyond. For fine nets the rule is Einstein's law, where it comes out right [Standard].
- **It is still Einstein's law.** That b comes out as ½ says that the net and its rule are well made. It says nothing new about nature.

## 5. Beside Ellis

**He was here before.** R. M. Williams and G. F. R. Ellis took this same rule, area × gap, and followed "radial motion and circular orbits" near a heavy body, in 1981 and 1984. I know both papers by title and record only, and could not read them. C.-Y. Wong had done the shells at one moment in 1971. So sections 1 to 3 walk a known road, and only the two laws and the formula for b may be of use to them.

## 6. What is not shown

- Real fine shells, where not all places are alike.
- A net that is not laid in shells round the body. By the free cut that should not matter for the store, but here nothing shows it.
- A body that moves, or turns round itself.
- Two heavy bodies at once.

## 7. What it costs now

Nothing new in the law. The start must say that the net is fine: at least about 60,000 places round the sun at Mercury's distance. (`EXPAND.md` had asked for a million cells in all.)

## 8. The next reduction

Near enough to a heavy body there is a shell where a tick has no length. Shells at rest cannot go on inside. (This line first said that the rule cannot. It can: see `EDGE.md`.) Ellis, with S. Hawking, showed that by Einstein's law such places cannot be avoided, and that something must end there. On a net a gap cannot open without end (`EXPAND.md`). **So the question to force is: what is there, where a tick has no length?** (`EDGE.md`: nothing. Who falls passes it. The end comes later.)

## 9. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Shells.lean`: 10 theorems. No gaps in the proofs, only standard axioms. `length_gap` and `tick_is_slope` take the two demands as given, for shells close to each other. They first asked them at all heights. But the shells end at the edge, so `tick_is_slope` held for no body. Now both hold on any stretch. The formula for b is written down, and `fine` says how near to ½ it is.
- One `.obl` file, 11 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The program `shells.lean`: steps of 1/200 and 1/1000 of the size of a shell.
- Papers: R. M. Williams and G. F. R. Ellis, "Regge calculus and observations", I, Gen. Rel. Grav. 13, 361 (1981), and II, 16, 1003 (1984), by their records. C.-Y. Wong, J. Math. Phys. 12, 70 (1971), by its record. V. M. Khatsymovsky (2021), arXiv:2112.13823, read in part: another discrete black hole, on cubes, which has no singular place at the centre. C. M. Will (2014), arXiv:1403.7377, for Mercury.

| File | Holds |
|---|---|
| `Shells.lean` | Sections 2 and 3 |
| `H1_shell_of_twelve.obl` | Five triangles stand in a ring round each place |
| `shells.lean` | The program for section 3 |
| `gen.sh` | Writes H1 |
