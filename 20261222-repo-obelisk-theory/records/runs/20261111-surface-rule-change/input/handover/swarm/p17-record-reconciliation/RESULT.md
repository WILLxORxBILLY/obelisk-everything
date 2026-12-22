# p17-record-reconciliation: the inventory against the existing record

Agent-written (package p17, 2026-11-11). Read-only work. Nothing here is the owner's words except
where it is quoted and labelled `[OWNER]`. Nothing here proposes wording for the approved text: it
maps only.

**What was read.** `theory/CURRENT-POSITION.md` in full (293 lines, working tree). The last 20 rows
of `theory/APPROVALS.jsonl` (lines 121 to 140, W-075 to W-094). Every row of
`research/history/decisions.jsonl` with `event_date` 2026-11-09 to 2026-11-11 (lines 138 to 240 of
the working-tree file, which has 2 rows not yet committed: lines 239 and 240). The headers, the
declaration lists and the main statements of the Lean modules `ConeField`, `InsideToOutside`,
`InteriorDynamics`, `Interior` (header and section list only; 2137 lines), `PersuasionCoupling`,
`FactSaturation`, `DriftDiffusion`, `PixelNodes`, `PlaceLattice`, `LatticeDynamics`,
`TwoPartState`, `RightAngleLaw`, `WedgeLorentz`; and, because they bear on R11 and S8, the headers
of `FieldReadings` and `SignalNoise`. Extraction: `extract.py` (outputs `decisions_1109_1111.txt`,
`approvals_tail20.txt`, `unrecorded_words.txt`). Computations: `checks.py` (output
`checks_out.txt`). Both run with
`cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python [-I] <script>`.

**Labels.** As in the brief. One addition, stated so it is not mistaken for more than it is:
`[LEAN-READ]` means "a Lean declaration in the repository says this; I read its statement and
header; I did not build it" (rule 1 forbids `lake build`). Lean in these modules is candidate
encoding and "adopts nothing" by its own headers; a Lean result is never approved text.

**Status of the Lean modules.** In the build root (`Obelisk.lean`): `Interior` only, of the thirteen.
Committed but outside the build root: `ConeField`, `InsideToOutside`, `InteriorDynamics`,
`PersuasionCoupling`, `FactSaturation`, `PixelNodes`, `TwoPartState`, `RightAngleLaw`, `WedgeLorentz`.
Untracked (uncommitted work of the worker session e13cf057): `DriftDiffusion`,
`DriftDiffusionConvergence`, `PlaceLattice`, `LatticeDynamics`, `FieldReadings`. `[COMPUTED: git
ls-files and the git status snapshot; command in "Proofs and computations" C0]`

---

## Verdicts

The verdict is on the claim as it stands against the record: does it hold, with which conditions
the record forces, and what repair makes it hold. "Relation" says agrees / extends / conflicts.

| id | verdict | label | relation to the record, one line |
|---|---|---|---|
| S1 | HOLDS UNDER STATED CONDITIONS | INFERENCE | Extends (no surface rule exists); conflicts with existing Lean encodings whose interior field reaches every outside point through space, and in tension with the owner's earlier "the edges never really meet". |
| S2 | HOLDS UNDER STATED CONDITIONS | OWNER words + INFERENCE | Extends §5 (a new destination of work: the interior); agrees with the stigmergy conjecture (line 259); must not be attached to the density line (W-094) or to L3 (held). |
| S3 | FAILS AS STATED, REPAIRED | PROVED + COMPUTED | Both arms land only when r <= 1 (Lean `law_iff`); "a place gets back from exactly the strip it lights" fails under mirror reflection, which returns only at the two cast points. A statement, not a ruling (W-092 scope). Touches line 102's open 45° meaning. |
| S4 | HOLDS UNDER STATED CONDITIONS | PROVED + COMPUTED | The identity holds; its light-cone reading (arms light-like, surface not) is the opposite of S5 and of `WedgeLorentz` (surface light-like). One of the two must be named as the reading, or both kept as two different structures. |
| S5 | HOLDS UNDER STATED CONDITIONS | PROVED + COMPUTED | The algebra holds; the sum of two contributions lies in the drawn cone only if D1 + D2 <= 1. It gives meaning to measures from A that the owner said to keep without meaning (ledger line 202). |
| S6 | HOLDS UNDER STATED CONDITIONS | COMPUTED (other package) + INFERENCE | Two candidates with a test that separates them; by the owner's word of 11 Nov neither may be put to him as a pick (ledger line 240). Exp(-gamma d) gives the arm length a role, which W2 says no law yet gives. |
| S7 | HOLDS UNDER STATED CONDITIONS | COMPUTED | The linear threshold is the spectral one (checked on a 78-place grid); matches `InteriorDynamics.WeakLoop` (below) and `lock_in` (above, with a ceiling). The 276-cell numbers were not reproduced here. |
| S8 | FAILS AS STATED, REPAIRED | PROVED + COMPUTED | A static field gives an equilibrium that is not sameness (Lean `drift_settled_log_gradient`); away-from-equilibrium needs supply plus a sink, and S2's absorption is that sink. "Which is apathy" collides with W-082/W-055. |
| R1 | FAILS AS STATED, REPAIRED | COMPUTED | Conservation caps return per arrival but does not bound emission when gain x rho x lambda(M) > 1; bounded with a saturating response or gain x max rho x lambda < 1. |
| R2 | HOLDS UNDER STATED CONDITIONS | OWNER words (tentative) + INFERENCE | A pure-accretion update in the sense of `InteriorDynamics.Accretes`, which Lean proves is a ratchet; so it cannot also carry R6 without a release term (T1). |
| R3 | FAILS AS STATED, REPAIRED | COMPUTED + PROVED | Under S3 alone a far place at height h still lands at height h. What S3 does give: the region feeding a surface patch shrinks to nothing at A (and at the base rim). The "far out" half needs S6. |
| R4 | HOLDS UNDER STATED CONDITIONS | INFERENCE | Is the schema `ConeField.FollowsCoupled` with the door open (owner, ledger line 203); agrees with stigmergy (line 259). Calling it an agent collides with CP line 35. |
| R5 | NOT SETTLED | INFERENCE (memory physics) | Maps onto `TwoPartState` fast part / lasting part; no record text. |
| R6 | NOT SETTLED | OWNER image + MEMORY | Resembles the historical forms of line 199; line 197 says geometry alone establishes no such cause. Conflicts with pure accretion (R2) unless a release term is added. |
| R7 | FAILS AS STATED, REPAIRED | COMPUTED | The ratio 2*sqrt(2)/(1-h) holds; "dies as it climbs" needs an added loss law (line 197). |
| R8 | NOT SETTLED | INFERENCE | Close to `InteriorDynamics.stored_charge` (dormancy needs carried state). |
| R9 | HOLDS UNDER STATED CONDITIONS | INFERENCE | Holds under S6(a) (needed emission grows like exp(gamma d)); under S6(b) only sharpness falls; under S3 alone it does not hold. "Loudest" is effort, not activation (W-082). |
| R10 | NOT SETTLED | INFERENCE | Matches line 263 ("endogenous cycles ... unproved") and `InteriorDynamics` D1/D4 witnesses; untested. |
| R11 | NOT SETTLED | INFERENCE | Close to `FieldReadings.exists_hidden` and `mirror_reads_same`; the carry-over from wave scattering was not checked here. |
| R12 | HOLDS UNDER STATED CONDITIONS | INFERENCE | A procedure; it must declare that "before" is derivation order, not moments (line 33), and declare its mapping (§8, line 241). |
| R13 | HOLDS | PROVED (and LEAN-READ) | Already in Lean: `WedgeLorentz.place_sep_sq`. Algebra only; it gives neither quantity a meaning. |
| R14 | HOLDS UNDER STATED CONDITIONS | PROVED | Holds if every cast stays in its own upright half-plane. It asserts that places in different directions do not interact, a claim of independence the record declines to make (line 51). |

---

## Exact statements

Each entry: **Statement** (precise, with conditions) / **Record** (approved text, quoted, file and
line) / **Rulings** / **Lean to build on** / **Relation** / **Would touch** / **Collisions**
(brief rule 8 and other rulings). CP = `theory/CURRENT-POSITION.md`; ledger = 
`research/history/decisions.jsonl` (working tree line numbers); W-nnn = `theory/APPROVALS.jsonl`.

A finding that bears on every claim first. **Most of the owner's words this inventory rests on are
not yet in the record.** Of the phrases checked, W6 ("reflected projection"), W7, W8, W9, W11, W12,
W13, W17, W18, W19, W20 and W21 appear in neither the ledger, the approvals nor CP. W1, W2, W3, W4,
W5, W10, W14 are in the ledger (rows quoted below); W1 and W3 are also quoted inside W-092 and
W-093. `[COMPUTED: extract.py -> unrecorded_words.txt]` (W15 and W16 were not checked.) So S1, S2,
R2, R3, R6, R10 and R14 currently rest on words of the owner that no ledger row holds.

### S1. Two fields meet only at the surface

**Statement.** There are two fields, one defined inside the cone (r < 1 - h) and one outside
(r > 1 - h). Their only coupling is at the surface points (r = 1 - h, 0 <= h < 1): the outside's
dynamics depend on the inside only through values at surface points, and conversely. Condition the
record forces: what a place lying exactly on the surface is (CP line 27 allows it) must be said;
under S3 its cast has length 0 and both arms land on the place itself.

**Record.** `[APPROVED]` CP line 65: "The cone and its interior are theoretical reference geometry.
The observed aggregate expression is distinct from that reference." CP line 27: "expressions may sit
exactly on the surface, except at the apex, which is A itself and reserved for A." CP line 102: "A
remains the apex and is not computed from the expressions." No sentence of CP describes a field or a
surface rule.

**Rulings.** W-089 `[OWNER]` "nothing can be placed inside the cone ... was only ever supposed to be
a placeholder" (the interior is open). Ledger line 189 `[OWNER]` "the field it generates (as in
physics) is very much determined by its innards". Ledger line 188 `[OWNER]` "the cone could create
fields based on its shape and interior. that would influence the expressionspace dynamics and
state". Ledger line 157 (Gemini thread, statements) `[OWNER]` "i think that it can massively
influence the dynamics in a first order way. i just meant that the edges never really meet if that
makes sense". W19 (brief) is a question.

**Lean to build on.** `[LEAN-READ]` `ConeField.Innards`, `Generator`, `kernelGen` (a field from
weighted points inside the cone, defined at every point of space), `FollowsResponse`,
`response_local` (a place's state history is fixed by its start and the field at that place alone),
`FollowsCoupled` (back-action as a free `upd`). `TwoPartState.falloffGen` (kernel 1/(1+s^2), s the
straight-line separation through space). `FieldReadings.exists_hidden`.

**Relation.** Extends: the record has no surface rule. Conflicts, as an encoding, with the existing
candidate fields: `kernelGen` and `falloffGen` let the inside act on an outside place directly
through space, not through the surface. To encode S1 the generator must factor through surface
values (field at place x = a function of the surface values on the strip x lights). Tension, not
conflict, with the Gemini-thread sentence "the edges never really meet": `InsideToOutside` §5 notes
the reading of "edges" is the agent's, and "in context T6 may be about the outer space and the
cone's surface not touching at all"; under that reading S1 and the owner's earlier sentence pull
apart. Both are statements, neither a ruling.

**Would touch.** CP §2 line 65 (whether the interior is still "theoretical reference geometry" once
it carries a field and a state); line 27 (the status of a surface place).

**Collisions.** None with a ruling. Do not read S1 as settling "what is inside the cone" (W-089
leaves it open).

### S2. The surface rule: conservation

**Statement.** At each surface patch P and moment, arriving(P) = sent back(P) + taken in(P), all
three non-negative, and taken in(P) is the only way the interior's structure under P changes.
Candidate form (agent's, brief §3c): sent back = rho(P) * arriving, taken in = (1 - rho(P)) *
arriving, with rho(P) in [0, 1] a function of the structure under P.

**Record.** `[APPROVED]` CP §5 line 193: "L2, available capacity, supplied work, required work, and
change in residual volume are distinct quantities. The same change in residual volume can require
different work. A reduction in the work required does not, by itself, reduce the residual volume."
Line 195: "Density describes the energy required to reduce a unit of residual space." Line 259
(Stigmergy, open conjecture): "Work changes a shared object or environment, and that change affects
subsequent work. Its formal integration and proof remain open." Line 15: "If the axiom under
operative observation changes, so too does the interior space, definitionally."

**Rulings.** W-094 `[OWNER]` "you did nothing to convince me that they should be treated any
differently than currently are, so do nothing with them" (the residual space, the density line,
H1). Ledger line 183 `[OWNER]` "i think literally what i take L3 to be is a reading. ... some
reading of the relative positioning of charged expressionspace vs the cone surface. i don't want to
go further than that right now." Ledger line 203 `[OWNER]` "we should leave the door open to there
being at least some sort of feedback mechanism between interior and exterior dynamics". Ledger line
240 `[OWNER]` "your casual in passing attempt to try to just rule on a law of motion or energy
dynamics?".

**Lean to build on.** `[LEAN-READ]` `ConeField.Coupled` / `FollowsCoupled` (an update `upd` from
innards and outside state: S2 is a choice of `upd`); `InteriorDynamics.DoorShut`,
`doorOpen_field_moves`, `Accretes`, `accretion_total_monotone`, `decay_not_ratchet`;
`InteriorDynamics.A_untouched` (no step reaches A). `DriftDiffusion.total_flowStep` (any law in
which what leaves arrives elsewhere keeps the total: the bookkeeping S2 needs outside).

**Relation.** Extends §5: the record speaks of supplied and required work against residual volume;
S2 adds a second account (work taken in by the interior). Agrees with the stigmergy conjecture
(line 259): S2 + R4 is a geometric instance of "work changes a shared object ... and that change
affects subsequent work". Compatible with line 15 only under its one-direction reading (A changes
=> interior changes): `InteriorDynamics.one_direction_allows_motion` witnesses that this reading
lets the interior change while A is fixed; under an "if and only if" reading every interior change
would mean A changed, and S2 would be impossible while A is fixed.

**Would touch.** CP §5 (lines 193 to 199), the stigmergy paragraph (line 259), line 15's reading.

**Collisions.** (1) The density line (line 195) and the residual space (line 71) are to be left
exactly as they are (W-094; brief rule 8): S2's "energy taken in to change structure" must not be
offered as what density means. (2) L3 is on hold (ledger line 183): the split arriving / sent back
is a reading of expression against the surface, the very kind of thing the owner tentatively takes
L3 to be; it must not be named L3, a residual, or a reading. (3) The rho form must not be put to the
owner as a pick (ledger line 240); it needs a hypothesis and a test (W14, ledger line 208).

### S3. The cast geometry

**Statement (repaired).** Work in the upright half-plane of direction theta, coordinates (r, h).
For a place x = (r, h) with r >= 1 - h (on or outside the cone):
(a) the arm straight down meets the surface iff r <= 1 (and h >= 1 - r, automatic outside); it
lands at (r, 1 - r);
(b) the arm straight across (toward the axis) meets the surface iff h <= 1; it lands at (1 - h, h);
(c) when both land, both arms have length d = r + h - 1 (equal because the side is at 45° and height
and axis distance are in one unit);
(d) x lights the strip of surface heights [1 - r, h], in its own direction theta;
(e) a surface point at height t is lit by exactly the places with r >= 1 - t and h >= t (a
quarter-plane with corner at the point); if both arms must land, by the rectangle 1 - t <= r <= 1,
t <= h < 1;
(f) mirror reflection at the surface turns "down" into "out" and "across" into "up";
(g) **repair of "a place gets back from exactly the strip it lights"**: under mirror reflection what
reaches x after one reflection comes from exactly two surface points, its two cast points, and it is
other places' light: light that came down onto (1 - h, h) from the places directly above it, sent
out along height h; and light that came across onto (r, 1 - r) from the places farther out at
height 1 - r, sent up along axis distance r. A place's own light never comes back to it unless
d = 0. Whole-strip return holds only for a return that is not mirror reflection (straight back along
the arms, or diffuse, or smeared as in S6(b)).
Enumerated, not legislated (the owner's word, ledger line 201): r > 1 (down arm lands below the
base, on nothing; across arm lands); a place inside the cone (neither arm lands going inward; the
across arm lands only going outward); a place on the surface (d = 0, both arms land on itself);
h >= 1 is not a cell (W-020).

**Record.** `[APPROVED]` CP line 49: "Distance beyond the cone's surface is the cell's departure."
Line 61: "Departure is still measured from the surface at the cell's current height (d = r − (1 −
h))". Line 67: "the cone has unit height, base radius 1 and 45° sides, the same for every A." Line
81: "Measure height and horizontal distance in one unit." Line 102: "The meaning of the 45° angles
remains open."

**Rulings.** W-092 `[OWNER]` "No cylinder. No need for it"; its scope (session's wording) says "The
right-angle law stays his statement, not a ruling; no landing rule is imposed." Ledger line 195
`[OWNER]` "there is no cylinder. there is only the law that the points in expressionspace are cones
which must cast a 90 degree angle straight down and straight across to reach two points on the
cone". Ledger line 196 `[OWNER]` "what law is there explicitly on the lengths of the arms to the
cone setpoints?". Ledger line 201 `[OWNER]` "i don't yet want to impose any rule on whether the cast
from expressionspace onto the cone can't land on "nothing"". W-093 (a cell is one fixed spot).

**Lean to build on.** `[LEAN-READ]` `RightAngleLaw`: `Law` (a predicate only), `law_iff` (law iff in
the old cylinder and on or outside the cone), `downPt`, `acrossPt`, `downPt_unique`,
`acrossPt_unique`, `acrossPt_dir` (same height, same side), `arms_equal`, `arm_eq_departure`,
`law_bound` (arm length <= height), `not_law_of_one_lt`, `law_height_zero`, `law_on_axis`. Not in
Lean: (d) to (g); "the points in expressionspace are cones" is explicitly not encoded.
`PlaceLattice.sliceGrid` is the natural lattice for S3 (links along rows and columns; surface at
i + j = N).

**Relation.** (a)-(c) agree with and restate Lean. (d)-(g) extend. The brief's "A place gets back
from exactly the strip it lights", read together with its "mirror reflection", fails; (g) is the
repair.

**Would touch.** CP §2 lines 49 and 61 (the arm length equals departure; W2 forbids naming it so as
a ruling, `RightAngleLaw` states the equality "as a fact only"), line 81 (equal arms need the one
unit), line 102 (equal arms are one candidate meaning of the 45° sides, which the record keeps open
and which TC-036 lists "for his word").

**Collisions.** (1) The bound r <= 1 for both arms to land is the old cylinder's wall reappearing as
a consequence (`law_iff`): it must be stated as the condition of a landing, never as an edge of
expressionspace (W-092; ledger line 201). (2) W1 is a statement, not a ruling: S3 cannot be called
"the law" of the model without his word.

### S4. The cast rule is the wave equation's solution formula

**Statement.** In the half-plane, take u = r and v = h. A function phi(u, v) = f(u) + g(v) solves
phi_uv = 0; on the lattice u = i/N, v = j/N it satisfies phi(i+1, j+1) = phi(i+1, j) + phi(i, j+1)
- phi(i, j) exactly. The value at a place depends on data at its two cast points only (the down arm
is the line u = r, the across arm the line v = h). Condition: this is the reading in which the
light-like directions are "down" and "across", i.e. the metric ds^2 = dr dh. In that reading the
surface r + h = 1 is NOT light-like (its tangent has ds^2 = -1): it is a data curve, and d = r + h -
1 is the elapsed "time" since it, up to a factor.

**Record.** No CP sentence. CP line 33: "The general theory uses moments in order and nothing more
... Moments are not a fourth axis." Line 102 (45° open).

**Rulings.** As S3.

**Lean to build on.** `[LEAN-READ]` `PlaceLattice.sliceGrid`, `sliceGrid_onSurface_iff` (surface at
i + j = N), `sliceGrid_connected`. Nothing states the identity.

**Relation.** Extends. **Internal tension with S5 and with the existing Lean `WedgeLorentz`**: there
the form is lform = <v, v'> - D D' (ds^2 = dr^2 - dh^2), under which the surface is light-like and
the down arm is time-like, the across arm space-like. `[COMPUTED: checks.py, "S4 vs S5"]` S4 and S5
put opposite causal characters on the same arms. They are two different Lorentzian structures on
the half-plane, related by a 45° turn; neither is in the approved text.

**Would touch.** Line 102 (the 45° meaning), line 33 if the "time" of S4 is ever read as moments.

**Collisions.** None with a ruling. Do not call S4's time-like combination "moments" (line 33).

### S5. The energy reading of the cone

**Statement.** Read a point p = (v, h) as the vector from A (v, D) with D = 1 - h, E = D, momentum
v, light speed 1. Inside the cone (|v| < D) the vector is time-like with m^2 = D^2 - |v|^2 > 0; on
the surface it is light-like; outside it is space-like. Two surface vectors k_i = (v_i, D_i),
|v_i| = D_i, sum to K with m^2 = 2 D1 D2 (1 - cos phi), phi the angle between v1 and v2 around the
axis: phi = pi gives the most, phi = 0 gives none (the sum lies on the surface). **Condition**: the
sum point lies in the drawn cone (height >= 0) iff D1 + D2 <= 1; otherwise it lies below the base.
`[COMPUTED: checks.py, "S5"; PROVED below]`

**Record.** `[APPROVED]` CP line 65 (interior as reference geometry); line 229: "This origin does not
establish that a law from one discipline applies unchanged to every represented system." Line 197:
"Geometric residual and hypotheses about its forms remain distinct but linked."

**Rulings.** Ledger line 202 `[OWNER]` "what are the measures? are they just measures? nothing
binding? idk, leave them in the repo? just don't say that they mean anything or that they impose any
constraints?" (measures along lines from A). W-091 `[OWNER]` "the angle test from A has no meaning.
it does not belong in the theory." Ledger line 187 `[OWNER]` "what the coordinates fundamentally
represent is gradients of energy". W13 (brief; not in the ledger).

**Lean to build on.** `[LEAN-READ]` `WedgeLorentz.depthA`, `lform`, `sep`, `Precedes` (the causal
order deeper below A), `place_sep_sq`, `precedes_nested`. Header: "The Lorentz form and the causal
order transcribe the agent-written light-cone reading (UNIFIED premise P-L), which Obelisk has not
adopted". `lform_eq_neg_lpair` alone rests on the removed angle test (it goes through `fromA`).

**Relation.** The algebra agrees with `WedgeLorentz`. As a reading it extends. Not the removed
pairing: W-091 removed the Euclidean pairing <x_q, x_p> + (1 - h_q)(1 - h_p); S5 uses the
Lorentzian one, a different form. Tension with W3: S5 reads a coordinate as energy itself, W3 says
the coordinates represent gradients of energy. A reconciling reading `[MEMORY]`: in mechanics the
energy-momentum vector is itself a gradient (minus the gradient of the action or phase); under that
reading S5's (E, p) is a gradient, as W3 says.

**Would touch.** Line 65, line 102 (light speed 1 is a meaning for the 45° sides), §5, §7.

**Collisions.** (1) S5 gives meaning to depth below A and to the Lorentzian separation from A,
which the owner said to keep as quantities with no meaning (ledger line 202): this needs his word.
(2) "Opposite directions build the most" must not be revived as "opposes" (`Interior.Opp`, removed
by W-091).

### S6. The medium between a place and the surface

**Statement.** Candidate (a): what arrives from a place with cast length d is exp(-gamma d) times
what it sends. Candidate (b), the two-cast walk: amounts heading down and heading across, one cell
per step, switching direction with chance a; all of it arrives after exactly d steps, inside the
strip; a = 0 is S3 exactly. Test that separates them: under (a) the total arriving falls with d;
under (b) the total is kept and only sharpness falls. (Numbers in the brief are another package's;
not recomputed here.)

**Record.** `[APPROVED]` CP line 275: "The theory itself does not say how cells move." Line 61:
"Departure measures compatibility: zero departure is full, and greater departure is lower."

**Rulings.** Ledger line 141 `[OWNER]` "a law of motion can most ... certainly be part of obelisk"
(relayed; his wording has an expletive at the ellipsis). Ledger line 240 (no pick on a law of
dynamics). Ledger line 196 (no law on the arm lengths). Ledger line 190 `[OWNER]` "Wouldn’t the field
basically just determine the diffusion gradient?". W-090, W-093 (places fixed; expression sits).

**Lean to build on.** `[LEAN-READ]` `DriftDiffusion` readings (a), (b), (c) (passing between linked
places with symmetric links; settled states; `total_flowStep`); `PlaceLattice.sliceGrid` (its row
and column links are exactly the two-cast walk's moves); `LatticeDynamics.collect_run_tendsto`.
The two-cast walk is directed and absorbing at the surface, so it is not one of `DriftDiffusion`'s
readings (those are reversible): a new candidate on the same lattice.

**Relation.** Extends. Consistent with W-090/W-093: what moves is what sits, between fixed places.

**Would touch.** Line 275 (a law of how expression passes), line 61 (exp(-gamma * departure) would be
a quantitative compatibility).

**Collisions.** (1) Ledger line 240: S6(a) against S6(b) must reach the owner as two candidates with
their test, never as a choice with a pick. (2) W2: exp(-gamma d) is the first law to give the arm
length a role; under W14 it is admissible only with its hypothesis and test (it has one), and it must
not be named "distance" or "departure" as a ruling.

### S7. The loop and its threshold

**Statement.** For emissions e on places, e = g(rho M e + b), M_xy = overlap of the strips of x and
y (geometry only), rho the return fraction, g with slope k at 0. If g is linear, iterates stay
bounded iff k rho lambda_max(M) < 1; past that value a pattern (the top characteristic vector of M)
grows, and with a saturating g it settles at a ceiling. `[COMPUTED: checks.py, "R1"]`: on the
half-plane slice grid N = 12 (78 places, r <= 1) lambda_max(M) = 14.6739; k rho lambda = 0.5 settles
(max 8.9e-02), 0.8 settles (1.01), 2.0 diverges (5.6e+119 after 400 steps).

**Record.** `[APPROVED]` CP line 263 (Internal motion): "Internal motion, directional circulation,
and endogenous cycles appear as strong unproved implications in the source. Their mapping remains
unresolved." Line 35 (agent as attractor, "back to it when disturbed").

**Rulings.** Ledger line 240; W-055/W-082 (activation given from outside).

**Lean to build on.** `[LEAN-READ]` `InteriorDynamics.WeakLoop` (contraction: one settled state,
every run converges, a disturbance dies out: `weakLoop_unique_settled`, `weakLoop_converges`,
`weakLoop_perturb_return`) is the below-threshold side; `InteriorDynamics.lock_in` (gain 2 with a
ceiling: two settled states and hysteresis) is the above-threshold side with a ceiling.

**Relation.** Extends; the threshold is the boundary between two cases the Lean already has.

**Would touch.** Line 263.

**Collisions.** The loop gain, the switched-on pattern and its strength must not be called activation
(W-082: effort and resources are not activation by themselves; `PersuasionCoupling` header "Activity
is not activation"). A switched-on pattern that returns when disturbed resembles the agent
definition of line 35; it must not be identified with an agent without the owner's word.

### S8. The frame: held far from equilibrium

**Statement (repaired).** (i) With no field, a closed reversible network's equilibrium is uniform
("sameness"). (ii) With a static field, the equilibrium is NOT uniform: under `DriftDiffusion`
reading (a) it is proportional to exp(beta Phi), with zero net current on every link: it is still an
equilibrium. So "the cone's field holds expressionspace away from equilibrium" fails for any static
field; what a static field does is hold the equilibrium away from sameness. (iii) Away from
equilibrium needs a steady supply and a sink. S2's absorption at the surface is a sink: with supply
far out and absorption at the surface, the steady state carries a net current toward the surface on
every link. `[COMPUTED: checks.py, "S8": closed chain current 1.7e-16 with shares 0.045 to 0.256;
open chain current -1.0 on every link, absorbed 1.0 per step]`. (iv) The sentence "equilibrium ...
is apathy" is dropped from the statement (see collisions); it can only survive as a hypothesis
tested against an L2 supplied from outside. (v) "A regularity over n units wobbles by about
1/sqrt(n)" holds for sums of n independent units `[MEMORY]`; it says nothing about L2, which is a
degree independent of the number of cells (W-027).

**Record.** `[APPROVED]` CP line 108: "Will: "activation is what L2 is measuring." and "L2 is a
degree"". Line 120: "the theory receives L2 as one value per window, or missing, and never computes
it." Line 112: "Evidence of activation remains an empirical matter, declared by each application."
Line 35 (the agent definition). Line 229 (no unchanged transfer of laws).

**Rulings.** W-082 `[OWNER]` "low activation = something like apathy towards the A or not ever
considering it in within-system engagement". W-055 (given from outside). W-054 (the agent reading).
Ledger line 153 `[OWNER]` "i'm positive that its all gradients all the time. Deacon talks about this
extensively".

**Lean to build on.** `[LEAN-READ]` `DriftDiffusion.drift_settled`, `drift_settled_log_gradient`,
`ease_settled_even`, `settled_unique`, `weightedSq_flowStep_le` (the header: "a tool only, not an
energy in any sense of Will's"); `LatticeDynamics.collect_run_tendsto`, `pass_run_tendsto` (closed
lattices always settle: there is no away-from-equilibrium on a closed reversible lattice).

**Relation.** As stated, (ii) conflicts with the Lean results; repaired, it agrees and gives S2 a
second job (the sink).

**Would touch.** §3 (lines 108 to 122), §2 line 35, §7 line 229, line 263.

**Collisions.** (1) "Equilibrium ... which is apathy" reads activation off the state of expression.
Activation is settled (brief rule 8; W-082, W-083, W-055): given from outside, never computed (line
120). This must be removed or held strictly as an outside test. (2) "An agent is two linked processes
each supplying the other's conditions, with a target of its own" is a second definition of agent
beside line 35 (chosen by W-054); it may be offered only as a hypothesis about what realises an
agent. Note also that line 35's "moves cells" is itself in tension with W-090 (cells are fixed),
listed by the record as register item R-13.

### R1. A ceiling

**Statement (repaired).** S2 gives sent back <= arriving at every patch. That alone does not bound
the outside's emission: with return fraction rho = 1 and loop gain k with k lambda_max(M) > 1,
emission diverges (computed above). Emission is bounded if either (a) the response g saturates, or
(b) k * max rho * lambda_max(M) < 1. Conservation helps only through rho < 1: the computed case
k lambda = 2.0 with rho = 0.4 (effective 0.8) settles.

**Record.** No CP sentence (the "bargain" of brief §3 is not in the record).
**Lean.** `[LEAN-READ]` `InteriorDynamics.lock_in` (a ceiling by clipping), `scalarLoop_weak` (a
contraction for |a| <= 4/5). **Relation.** Extends. **Would touch.** §5 if an energy account enters.
**Collisions.** Ledger line 240 (no pick between bounded forms).

### R2. Soft surface, hard surface

**Statement.** Under S2, at a patch with small rho the outside must send more to get a given return
(return = rho * arriving), and taken in = (1 - rho) * arriving is large; if taken in raises rho (a
monotone update), soft patches harden. Condition: the update raises rho and never lowers it.

**Record.** `[APPROVED]` line 193 ("The same change in residual volume can require different work"
agrees in spirit); line 259 (stigmergy, agrees); line 195 (density; must not be attached).
**Rulings.** W17 and W20 (brief; not in the ledger), with the owner's own caution kept: "i really do
not know how and do not want to make leaps that are quacky". W-094 (do nothing with the density line).
**Lean.** `[LEAN-READ]` `InteriorDynamics.Accretes`: "Pure accretion is a ratchet: the total weight
never decreases along any coupled history" (`accretion_total_monotone`), and the field never
decreases at any point (`accretion_field_monotone`); `decay_not_ratchet`.
**Relation.** Extends; R2 as stated is an `Accretes` update, so it inherits the ratchet.
**Would touch.** §5, line 259, line 15's reading.
**Collisions.** Density line and residual space (W-094); L3 hold (the return at a patch is not a
reading); R6 (a burn lowers structure, which a pure ratchet forbids: T1).

### R3. The narrow constitutive end

**Statement (repaired).** Under S3 alone the claim "what is far out lands little work near A" fails:
a place at (r, h) with h near 1 lands its across arm at height h near A however large r is. What S3
does give `[COMPUTED: checks.py "feeding region"; PROVED below]`: the region feeding a surface point
at height t (with both arms landing) is the rectangle 1 - t <= r <= 1, t <= h < 1, of half-plane area
t(1 - t) and circumference-weighted area (1 - (1 - t)^2)(1 - t)/2, both 0 at A and at the base rim;
the weighted one is largest at t = 1 - 1/sqrt(3) = 0.4226. So patches near A receive little from
anything, near or far. The "far out" half of R3 needs S6 (attenuation or smearing with d).

**Record.** `[APPROVED]` line 57: "Height runs from material at the base toward constitutive at the
apex. A is the constitutive end." Line 61 (departure, compatibility). **Rulings.** W18 (brief; not
in the ledger). **Lean.** `[LEAN-READ]` `RightAngleLaw.law_bound` (arm length <= height: a place at
height h has d <= h). **Relation.** Extends. **Would touch.** Line 61. **Collisions.** None; brief T5
(concentration near A) is a separate claim of the other assistant and is not in the record.

### R4. The loop closes; the interior has a budget

**Statement.** Work taken in changes the innards (S2); the innards set the field (ledger line 189);
the field shapes the outside (a response law); the outside sends energy back. Condition: an update
`upd` that reads the outside state (door open).

**Record.** `[APPROVED]` line 259 (stigmergy), line 102 ("A ... is not computed from the
expressions"), line 15. **Rulings.** Ledger line 203 (door open), ledger line 189. **Lean.**
`[LEAN-READ]` `ConeField.FollowsCoupled`, `coupledRun`, `backAction_witness`;
`InteriorDynamics.coupledStep`, `doorShut_*`, `A_untouched`, `cone_untouched`;
`TwoPartState.backAction_parts_lookalikes`. **Relation.** Agrees: R4 is `FollowsCoupled` with a
particular `upd`. **Would touch.** Line 259, line 15. **Collisions.** "The shape of Deacon's linked
pair" makes the interior-outside loop agent-like; CP line 35 says the agent's reference
configuration "is distinct from the present configuration and from A", and an agent "is not one cell
and not a cluster of cells". The loop must not be named an agent without the owner's word.

### R5. Work versus stirring

**Statement.** Concentrated arrivals can rearrange structure; smeared arrivals only raise a fast,
non-lasting part. Not settled: no model given. **Record.** None. **Lean.** `[LEAN-READ]`
`TwoPartState.TwoPart` (fast part driven at once; lasting part changed only when a gate holds),
`excited_without_updating`, `PixelNodes.sum_hides_excitation`. **Relation.** Extends; maps onto the
two-part state with "concentration" as the gate. **Would touch.** §5. **Collisions.** None.

### R6. Combustion

**Statement.** If stored structure sits behind a barrier and, past a threshold, a shifted piece
releases more than it took to shift it, a front can run (an excitable medium) `[MEMORY]`. Not
settled for this model.
**Record.** `[APPROVED]` line 199: "The earlier blister, boyle, bruise, and bomb discussion proposes
forms associated with exhaustion near a boundary, inactivity and atrophy, shock, and cataclysm. These
remain historical hypotheses. They are not formal primitives or an exhaustive classification of
residual forms." Line 197: "The geometry alone does not establish exhaustion, inactivity, shock, or
another cause."
**Rulings.** W21 (brief; not in the ledger). W-089 (interior open).
**Lean.** `[LEAN-READ]` `InteriorDynamics.stored_charge` (response grows with quiet),
`recovery` (exhaustion then return), `lock_in`.
**Relation.** Extends; close to the historical "bomb"/"cataclysm" form of line 199.
**Would touch.** §5 line 199.
**Collisions.** With R2's ratchet (T1). The word "barrier" only (brief rule 8).

### R7. Where a burn can run

**Statement (repaired).** Lateral surface per unit height over volume per unit height of the slice at
height h is 2 sqrt(2) / (1 - h) `[COMPUTED: checks.py "R7"]`, unbounded toward A. That a burn "catches
at the material end and dies as it climbs" follows only with an added law in which release scales
with volume and loss with lateral surface; geometry alone does not give it (line 197).
**Record.** Line 197 (quoted under R6). **Lean.** None. **Relation.** Extends, conditionally.
**Would touch.** §5. **Collisions.** None with a ruling.

### R8. Preheating

**Statement.** Smeared energy lowers the barrier for a later concentrated push. Not settled.
**Lean.** `[LEAN-READ]` `InteriorDynamics.dormancy_needs_memory`, `stored_charge` (any such effect
needs a carried hidden part). **Relation.** Extends. **Collisions.** None.

### R9. Far out must emit harder to register

**Statement.** Under S6(a), to land an amount A at the surface a place with cast length d must send
A exp(gamma d): rising with d. Under S6(b) the total lands whatever d, so "harder" holds only for a
sharp landing. Under S3 alone it does not hold.
**Record.** `[APPROVED]` line 193 (required work is its own quantity); line 110: "High activation can
occur without work output and with negative L3." **Rulings.** Ledger lines 190, 153; W9 (brief; not
in the ledger). **Lean.** None direct. **Relation.** Extends. **Would touch.** §5, line 61.
**Collisions.** "Loudest" is effort; W-082 lists "effort or resources" among what is not activation
by itself.

### R10. Charge and discharge

**Statement.** Slow build of stored structure, release past a threshold, reset: a relaxation cycle.
Untested.
**Record.** `[APPROVED]` line 263 (endogenous cycles unproved); line 199. **Rulings.** W11 (brief;
not in the ledger). **Lean.** `[LEAN-READ]` `InteriorDynamics.stored_charge` (D1),
`recovery` (D4), `lock_in` (hysteresis). **Relation.** Extends. **Would touch.** Lines 199 and 263.
**Collisions.** None; the build half is a ratchet (R2) only until release is added.

### R11. The apex and the rim always show outside

**Statement.** From wave-scattering results (not opened here): corners and edges always scatter.
Carry-over to this model: not settled.
**Record.** `[APPROVED]` line 65 ("The observed aggregate expression is distinct from that
reference."). **Lean.** `[LEAN-READ]` `FieldReadings.exists_hidden` (m places cannot see more than m
numbers: a finite set of places always has a blind spot for signed weights), `mirror_reads_same`
(one upright plane of places cannot tell an inside from its mirror image), `reading_pos`;
`TwoPartState.outside_tells_apart`. `ConeField.expressionspace_cannot_tell` rests on the removed
pairing (W-091). **Relation.** Extends. **Would touch.** Line 65. **Collisions.** Results built on
the pairing from A may not be cited as support (W-091).

### R12. An order-only test on records

**Statement.** Given records with a direction (one derives from another), fit a Lorentzian embedding
from order alone and test for one time-like and two space-like directions against a random-order
baseline (procedure in `threadC.md`, lines 98 to 115). Conditions the record forces: (1) "before" is
derivation order and the time-like direction is height, not moments (CP line 33); (2) the mapping is
declared (§8); (3) cell identity across records is declared (line 102); (4) the time unit "set by the
longest path from A" is a measure from A (ledger line 202); (5) its "45° test" would give the 45°
sides an empirical meaning (line 102, open), admissible under W14 as a hypothesis with a test.
**Record.** `[APPROVED]` line 241: "Reliable extraction alone does not establish coordinates. A
constructed geometric example does not validate a method for assigning coordinates to
observations." Line 239: "Empirical work tests which phenomena the formal representation can
describe, under a declared mapping." **Lean.** `[LEAN-READ]` `WedgeLorentz.Precedes`,
`precedes_iff_reach`. **Relation.** Extends. **Would touch.** §8, line 33, line 102.
**Collisions.** Links or citations to records that state A are mentions, which W-082 says do not by
themselves establish activation.

### R13. The bridge

**Statement.** For 0 <= D <= r: s^2 = r^2 - D^2 = d (d + 2D), d = r - D = r + h - 1.
**Record.** Lines 61 (d) and 81. **Lean.** `[LEAN-READ]` `WedgeLorentz.sep_sq_eq_departure`,
`place_sep_sq` (exactly this identity, for places). **Relation.** Agrees; already proved.
**Would touch.** Nothing; it is algebra. **Collisions.** s is a measure from A (ledger line 202): the
identity may be stated, not read as meaning.

### R14. Sharing is overlap on the same strip

**Statement.** If every cast stays in its own upright half-plane (S3, or S6(b) without spread around
the axis), the strips of two places share a surface point only if they have the same direction theta
(two half-planes meet only on the axis, and the only surface point on the axis is A, reserved by line
27). So places in different directions never interact through the surface.
**Record.** `[APPROVED]` line 49: "direction around the axis gives the local/global and input/output
mix." Line 51: "The poles sit a quarter-turn apart ... This is a placement, not a claim of
independence." **Rulings.** W7 (brief; not in the ledger). **Lean.** None for strips;
`PersuasionCoupling` (reach w is arbitrary between any cells) and `TwoPartState.falloffGen` (acts
through space) do couple different directions. **Relation.** Extends; in tension with line 51.
**Would touch.** §2 lines 49 and 51. **Collisions.** The result asserts dynamical independence of
directions, which line 51 declines to claim; it would also make the global and local poles (180°
apart) unable to share anything. Its condition (no spread around the axis) has to be stated as a
condition, so the owner can see the consequence before anything is built on it.

---

## Proofs and computations

**C0 (module status).** `git -C /Users/will/Developer/obelisk ls-files theory/proofs/lean/Obelisk`
listed nine of the thirteen as committed; the import list of `theory/proofs/lean/Obelisk.lean`
contains `Obelisk.Interior` and not the others; the git status snapshot at the start of this
conversation lists `DriftDiffusion`, `DriftDiffusionConvergence`, `FieldReadings`,
`LatticeDynamics`, `PlaceLattice` as untracked. Read-only commands; no output file.

**P-S3 (proof).** Outside the cone, r >= 1 - h. Down arm: points (r, t), t <= h; the surface
r = 1 - t meets it at t = 1 - r, which is <= h (outside) and >= 0 iff r <= 1. Across arm toward the
axis: points (s, h), 0 <= s <= r; the surface meets it at s = 1 - h, which is <= r (outside) and >= 0
iff h <= 1. Lengths: h - (1 - r) and r - (1 - h), both r + h - 1. Strip: the surface points between
the two landings have heights from 1 - r to h. Feeding set: surface point at height t is lit by x iff
1 - r <= t <= h. Reflection: with unit normal n = (1, 1)/sqrt(2), v - 2(v.n)n sends (0, -1) to (1, 0)
and (-1, 0) to (0, 1). Mirror return (g): a reflected "out" ray leaves (a, 1 - a) along height 1 - a
and passes x iff h = 1 - a and r >= a, i.e. a = 1 - h (x's across point); a reflected "up" ray leaves
(a, 1 - a) along axis distance a and passes x iff a = r and h >= 1 - r (x's down point). The light
reflected out at (1 - h, h) arrived there travelling down, from places at axis distance 1 - h above
it; x itself sits at axis distance r, so this is x's own light only if r = 1 - h, i.e. d = 0. The
other case is the same. `[COMPUTED: checks.py, sections "S3" (max arm difference 0.0 over 49 721
places; landing cases) and "mirror reflection" (returns only at heights 1 - r and h)]`

**P-S4.** If phi = f(u) + g(v), phi(i+1, j+1) - phi(i+1, j) - phi(i, j+1) + phi(i, j) = f(i+1) +
g(j+1) - f(i+1) - g(j) - f(i) - g(j+1) + f(i) + g(j) = 0. Under ds^2 = dr dh (matrix [[0, 1/2], [1/2,
0]]) the surface tangent (1, -1) has ds^2 = -1, the arms 0; under ds^2 = dr^2 - dh^2 the tangent has
0, the down arm -1, the across arm +1. `[COMPUTED: checks.py "S4 vs S5"; lattice residual 4.4e-16]`

**P-S5.** (k1 + k2)^2 in the form E^2 - |p|^2: (D1 + D2)^2 - |v1 + v2|^2 = 2 D1 D2 - 2 <v1, v2> (using
|v_i| = D_i) = 2 D1 D2 (1 - cos phi). The sum has height 1 - (D1 + D2), >= 0 iff D1 + D2 <= 1; and
|v1 + v2| <= D1 + D2 with equality iff phi = 0, so it is inside or on the cone. `[COMPUTED: checks.py
"S5": 0.48, 0.24, 0.00 for phi = pi, pi/2, 0 with D = 0.3, 0.4; D = 0.6, 0.7 lands at height -0.30]`

**P-R13.** r^2 - D^2 = (r - D)(r + D) = d (d + 2D). Lean: `WedgeLorentz.place_sep_sq`. `[COMPUTED:
checks.py "R13", residual 3.6e-15]`

**P-R3.** The rectangle 1 - t <= r <= 1, t <= h <= 1 has area t (1 - t); weighting by r: integral of
r dr from 1 - t to 1 is (1 - (1 - t)^2)/2, times (1 - t). Derivative of (2t - t^2)(1 - t)/2 is
(2 - 6t + 3t^2)/2, zero at t = 1 - 1/sqrt(3). `[COMPUTED: checks.py "feeding region"]`

**P-R7.** Slice at height h: lateral area per unit height 2 pi (1 - h) sqrt(2), volume per unit
height pi (1 - h)^2; ratio 2 sqrt(2)/(1 - h). `[COMPUTED: checks.py "R7"]`

**P-S8.** Closed chain, rates exp(beta (Phi_j - Phi_i)/2): pi_i proportional to exp(beta Phi_i)
satisfies pi_i k_ij = pi_j k_ji (detailed balance), so the net current is zero on every link and the
state is an equilibrium; it is uniform iff Phi is constant (beta != 0). Open chain with supply s at
one end and absorption a at the other: in the steady state the total supplied per step equals the
total absorbed, so a net current s flows across every link toward the absorbing end. `[COMPUTED:
checks.py "S8": shares 0.0445 to 0.2558, current 1.7e-16; open chain current -1.0 on all seven links,
absorbed 1.0]`. Lean already has the closed-chain half (`drift_settled_log_gradient`,
`settled_unique`).

**P-R1 / S7.** Linear iteration e <- k (rho M e + b) with M symmetric and non-negative: bounded for
all b iff k rho lambda_max(M) < 1 (the iteration matrix k rho M has spectral radius k rho lambda_max).
`[COMPUTED: checks.py "R1": lambda_max = 14.6739 on 78 places; 0.5 and 0.8 settle, 2.0 diverges]`

---

## Testable hypotheses

1. **Removal against smearing (S6).** Measure the total arriving at the surface from a place as its
   cast length grows. Removal predicts a fall like exp(-gamma d); smearing predicts a constant total
   and a widening spread. Refuted by: a total that neither falls nor stays (either one). A synthetic
   world can test it (sliceGrid with the two-cast walk against a kernel).
2. **Mirror return (S3 g).** Under mirror reflection the return to a place concentrates at its two
   cast points and carries other places' light; its own light returns only when d = 0. Refuted by:
   a place's own pulse coming back to it with d > 0. Synthetic: yes.
3. **Threshold (S7).** Patterns switch on when k rho lambda_max(M) crosses 1. Refuted by: growth
   below that value, or none above it, in the linear case. Synthetic: yes (computed once here).
4. **Sink makes a current (S8, S2).** With a steady supply far out and absorption at the surface,
   the steady state has a net flow toward the surface; with absorption shut (closed lattice), the net
   flow is zero whatever the static field. Refuted by: a persistent net current on a closed lattice
   with a static field. Synthetic: yes.
5. **Hardening (R2).** If taken in raises rho, a patch's return fraction rises over repeated arrivals
   and never falls. Refuted by: any fall without a release event. Synthetic: yes; it is the
   `Accretes` ratchet.
6. **Build and release (R10).** Under R2 plus a release threshold, inter-release times lengthen with
   lower supply and the released amount is near the threshold store. Refuted by: release sizes
   unrelated to the stored amount. Synthetic: yes.
7. **Quench (R7).** Under release proportional to volume and loss proportional to lateral surface, a
   front started low runs and stalls at a height where 2 sqrt(2)/(1 - h) times the loss rate exceeds
   the release rate. Refuted by: fronts reaching A. Synthetic: yes, only with the added loss law.
8. **No cross-direction coupling (R14).** Under casts confined to their half-plane, a pulse at
   direction theta changes nothing at any other direction. Refuted by: any response at another
   direction. Synthetic: yes; on records it needs a declared mapping of direction (§8).
9. **Order-only signature (R12).** Derivation records show one clear negative and two clear positive
   characteristic values above a random-order baseline. Refuted by: no gap against the baseline. Not
   synthetic only: it needs records and a declared mapping.

---

## What rests on what

- S3 rests on W1 (ledger line 195; a statement, not a ruling, W-092 scope), CP lines 67 and 81, and
  the open landing question (ledger line 201). S4, R13, R14 rest on S3. R3's repaired half rests on
  S3; its "far out" half on S6.
- S5 rests on reading depth below A as energy, which needs the owner's word because of ledger line
  202; it rests on nothing else of S3. S4 and S5 cannot both be "the" light-cone reading of the
  half-plane.
- S2 rests on W20 (not in the ledger) and on the record's open interior (W-089) and door (ledger
  line 203). R1, R2, R4, R10 rest on S2; R6, R7, R8, R10 also on an added release law; R2 and R6 are
  joined only by R10 (T1).
- S6 rests on W-090/W-093 (what moves is what sits) and on the owner's word that a law of motion may
  be part of the model (ledger line 141); it must reach him as candidates (ledger line 240). R5, R9
  rest on S6.
- S7 rests on S3 (the overlap matrix) and S2 (rho). S8's repair rests on S2 (the sink).
- Every claim stays clear of: activation as settled (W-082, W-083, W-055, W-077); L3, V and the State
  Law as held (W-087, ledger line 183); the residual space, density line and H1 (W-094); no cylinder
  (W-092); the angle test out (W-091).

**Tensions T1 to T8, mapped where the record speaks.** T1: `InteriorDynamics.Accretes` (ratchet)
against `decaySys` (forgetting) is exactly R2 against R6; a release term is the join. T2: no record
result (`doorOpen_field_moves` is one witness, no threshold). T3, T4: the bargain and the pressure
balance are not in the record; S2 is the owner's (unrecorded) rule. T5: P-R3 shows S3 alone gives
small feeding regions at both ends, not concentration near A. T6: as S6. T7: `WeakLoop` (roll to
rest) and `lock_in` (two rests) are both settle-to-rest models; S8's repair (supply plus sink) is
the record-compatible away-from-rest case. T8: under S8's repair the lowest state of a closed lattice
with a field is the field-shaped equilibrium, not sameness; so W8's "within a shared cast" and "low
energy" can both hold if the cast is what shapes the settled profile; this is an inference.

---

## Not done

- No Lean was built (rule 1). Every `[LEAN-READ]` statement is the repository's, read, not checked.
  `Interior.lean` was read at header and section level only.
- The brief's numbers for S6 (73%/27%, ...) and S7 (276 cells, ratios 0.251 and 0.595) were not
  reproduced; S7's threshold was checked on a different, smaller grid.
- The papers behind R11 (Elschner and Hu; Blåsten) and the sources behind S8 (Schrödinger, Deacon)
  were not opened; nothing here rests on them.
- The owner's 10 Nov transcript with the other assistant was not read; W15 and W16 were not checked
  against the record.
- `theory/formalization/RULES.md`, `records/runs/20261110-reconciliation/REGISTER.md` and the TC
  files other than TC-036's open-items list were not read in full; a collision recorded only there
  would be missed.
- No wording for the approved text is proposed (by instruction).
