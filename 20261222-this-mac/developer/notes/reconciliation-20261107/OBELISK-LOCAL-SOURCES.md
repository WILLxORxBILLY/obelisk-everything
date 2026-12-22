Agent-written 2026-11-07 by a Sonnet 5.5 subagent of the reconciliation session, read-only over four local files; copied here unchanged below this note. Spot-checked by the coordinating session against the dossier (zip member resume-cv-20261028/sources/profiles/projects/obelisk.md): the S13, S15, S27, S28 owner quotes, the 45-degree quote, "negative scaffolding", the height definition (dossier line 418), the expression and agent definitions (lines 394, 404), the content ray (line 453) and the HULL/SHADOW code all match. Line numbers in the report are approximate; the S13 record is at dossier lines ~101-115.

# Obelisk: local descriptions of the model (read-only crosswalk report)

Abbreviations:
- HTML = /Users/wrm/Developer/billy/blob/raw-billy/Obelisk 3D Model.html (file mtime 2026-10-30). It is a Claude-Design bundle. The real page is the JSON string in `<script type="__bundler/template">`. "tpl@N" is a character offset into that decoded string. It is a Three.js 0.184 viewer, with an About panel and an `ABOUT` text table.
- DOSSIER = the zip member resume-cv-20261028/sources/profiles/projects/obelisk.md (2026-10-18). "dl N" is a line in that member. It quotes THEORY.md and others verbatim.
- PROFILE = zip member .../sources/profiles/OBELISK.md (2026-10-18, 73 lines).
- BRIEF = /Users/wrm/Developer/job-hunt-system/analysis/anthropic-fellowship-20261027-obelisk.md (2026-10-27). It is job-hunt framing wrapped around a summary of the theory.

## 0. Versions and dates
- 2026-09-30: origin record of the geometry, a Discord #ideate thread with the geometry principles (DOSSIER dl 152-310). Billy is "Will" there.
- 2026-10-09 to 2026-10-11: owner rulings S13, S15, S27, S28 (DOSSIER dl 65-150).
- THEORY.md (undated, "current theory", DOSSIER dl 317-760) and the Oct 17-18 status (DOSSIER dl 13-63).
- HTML is the latest and implements the THEORY.md vocabulary. It has L1/L2/L3, V, the shadow rule, the dual interior and "invocation". It has no tent, sector (other than a 16-sector residual readout), sweep or fin objects. Those words (and "cell" as a geometry primitive) do not appear in it. Its "cells" are literal biological cells in one demo only.
- The 2026-09-30 origin record differs from THEORY.md. It uses "scaffold/scaffolding", "ideal", "floor", "four corners" and the "cylinder". THEORY.md and S28 item 5 replace this with "expression", "reference cone" and "axiom A". The record was written before the owner banned human-context language (DOSSIER dl 142-143).
- The three-axis structure is the same in all sources. The cone is the same: unit, 45 degrees, apex = A.
- No source is dated for the HTML beyond its file mtime. Its own text says "Illustrative runs. Laws are the sources' unselected examples, not selected model laws" (tpl@~8900, footer).

## 1. Axes (three primitive pairs)
- DOSSIER dl 411-423 (THEORY section 4) lists the pairs: "material/constitutive; local/global; input/output."
  - Height follows the material/constitutive continuum, "0 at the material end to 1 at A, the constitutive end".
  - Direction around the vertical axis encodes the local/global and input/output mix.
  - Poles: global 0 degrees, output 90, local 180, input 270. Each is a quarter-turn apart.
  - "Height, direction, and departure are true scales... equal height steps represent equal amounts on the material/constitutive scale." Moments are ordered but are not a fourth geometric axis.
  - Pole placement does not establish independence.
- HTML builds the same axes (tpl@~12400):
  - `vertical_axis` from (0,0,0) to (0,S,0).
  - `axis_local_global` along x and `axis_input_output` along z.
  - `direction_rim` and poles named `pole_global/output/local/input` at 0/90/180/270 with ticks every 15 degrees.
  - Four `application_choice_corner_marker` spheres at 45/135/225/315 at r = 0.9S.
  - Angles run "clockwise seen from above (+x to +z), an application choice".
- Billy, verbatim (S15, 2026-10-09, DOSSIER dl 94): "yes. the primitive language is material/constitutive".
- Billy, verbatim (S13, 2026-10-09, DOSSIER dl 75-77): "Expression is the fundamental unit within the geometric space that is being filled outside of the theoretical cone." Also: "Quite literally in the formal model we are mapping the coordinates across three axes."
- 2026-09-30 origin record (DOSSIER dl 198-202): the base has "two clean axes". Billy says: "as for the four corners, it is because we have two clean axes for the base." Adjacent poles invoked equally are hardest to state efficiently, so the "four corners" are a prediction, not a construction. Height there is the is-ought or falsifiability position (DOSSIER dl 184, 244). THEORY.md itself calls "inverse falsifiability" an application reading, not the definition of height (DOSSIER dl ~707).
- The HTML "Corners" mode tests this hypothesis (tpl ABOUT.corners). Departure is f = 0.06 + 0.9(1 - |2w - 1|)(0.45-1 random). Residual is measured in 16 sectors, with the diagonals in sectors 2, 6, 10, 14.

## 2. Apex, axiom A, cone
- A is the fixed local axiom and reference. It sits at the apex (DOSSIER dl 359-360, 384-399).
  - "An axiom defines its local space." It is not a fitted parameter. The model never infers, selects or computes A. The local axiom is distinct from mathematical axioms and implies no universal truth.
  - One invocation is one use on one local space over ordered moments, naming one fixed axiom or none.
  - L1 = 1 if A is operative, 0 otherwise. "When no axiom is fixed, the State Law reports Absent, not a measured zero."
- Cone, apex UP, apex = A (DOSSIER dl 432-441):
  - C = {(x,h): 0 <= h <= 1, ||x|| <= 1 - h}. Base radius 1, height 1, sides 45 degrees, apex (0,0,1) = A, volume pi/3.
  - Also recorded: right angle at the apex and slant length sqrt(2) (DOSSIER dl 1860).
  - Departure d(p) = ||x|| - (1 - h) >= 0. d = 0 is on the lateral surface. The apex is reserved for A and no expression may occupy it.
  - Compatibility is full at zero departure and strictly decreasing with departure. No formula is selected. "Compatibility is not entailment."
- HTML: `ConeGeometry(S,S,128)` with S = 2 ("unit cone scaled to 2 m: height = base radius, 45 deg"). `apex_point` is a sphere at (0,S,0). `shared_floor` is a thin cylinder disc at y = 0. The ideal cone is semi-transparent grey with opacity 0.2904. A DoubleSide mesh is used.
- Origin record, Billy verbatim (DOSSIER dl 176, 180):
  - "so the cone shape's importance is only how it maps relative to the scaffolding. and the scaffolding is relative to the cone edges. so that is just a primitive of the model, not right or wrong."
  - "okay what i had in my head is that it is a perfect right cone, where the two acute angles are each 45 degrees".
  - On heights: "well of course they do all have the same 'height'. this is a localized model. if we were to in theory compare one local axiom to another with the exogenous entire context of the world, then in theory the heights of the apexs would vary relative to one another." (dl 188)
  - On the apex: "there is always a 'more' universal ought than the operative one... literally just a normative claim about the existence of normative claims... how could the apex possibly sit below? that would imply negative scaffolding" (dl 220).
  - On the floor: "the floor is theoretically the most atomic units of meaning. like maximally context-light and descriptive-heavy. the most fundamental 'is' claims/arguments." (dl 230)
- In the origin record the apex is an "ought" (maximally normative, unfalsifiable). The floor is the shared "is" claims. This is not in THEORY.md or the HTML.

## 3. Points ("cells") / expressions
- Definitions (DOSSIER dl 380-399):
  - Content occupies the local space through its expressions. No smallest unit of content is prescribed.
  - An expression is "how content manifests relative to A at a moment". It lies on or beyond the lateral surface (d >= 0), never at the apex.
  - Expression "is not restricted to language".
  - A state is the SET of expressions present at a moment. Agents, L1 and L2 are not members of it.
  - An instance, record or snapshot is a point-in-time observation of state. A reading is over a window and needs two records.
  - An agent is a cluster of content whose expressions form a pattern with a reference state as attractor. It returns to that state when disturbed. Agents can nest. There is no automatic detector.
  - Identity over time: "Content fixes a ray: its height and angular direction relative to A. That ray remains the same across moments." Expressions of the same content differ only in departure. The ray starts on the vertical axis at the content's height, not at the apex. Each application declares how it tracks content identity across records. Whether an agent persists is empirical.
- Interior is NOT populated by points. Points are only on or outside the cone. Inside the cone is "impossible because the surface is optimal"; Billy rejected "negative scaffolding" (DOSSIER dl 246). The "dual interior" (section 5) is derived from expressions, not an independent set of contents.
- HTML expression coordinates (tpl@~14000, ~19000):
  - Point is (th, ph, rho). Height ph, direction th, radius rho = (1 - ph) + f*ph, with departure d = f*ph and f in (0,1) "inside the cylinder candidate; no departure at the base".
  - Spheres of radius 0.045 or 0.03.
  - Latent state is a logit y with f = 1/(1+e^-y), "H10 logit coordinate: never reaches 0".
  - Unexpressed content (activation a <= 0.04) is "stateless: it is NOT in the state".
- In the HTML, "cells" appear only in the Cell lifecycle demo: 42 biological cells, 3 fates at 30/150/270 degrees, 14 per fate, height 0.1-0.9. States are plastic (f -> 0.72, FP), committed (f -> 0.12, FC) and senescent. Wear is 0.03/s + neighbour damage. Morphogen M = min(1, t/18), felt as M*exp(-3(1-h)). Thresholds are 0.5/0.35/0.2, with commit after 1.5 s. Clearance is 0.1*exp(-t/30) and regrowth 0.5*exp(-t/35). Senescent cells raise neighbours' departure (SASP) with kernel exp(-d^2/0.1). Cells can be cleared (leave the state).

## 4. Drawing rule, gap and regions (the "drawings")
- DOSSIER dl 457-482 (THEORY section 4):
  - A "drawing rule" maps expressions to a state space S(sigma). S must contain the cone and all expression points, lie between heights 0 and 1, and have finite volume.
  - Exterior residual R = S \ C. Gap g = vol(S) - vol(C) = vol(R) >= 0, with vol(C) = pi/3.
  - "A gap is not a measure of required effort." No rule is selected in general. Candidates are:
    - HULL: the convex hull of the cone and the expression points.
    - SHADOW: the union of the cone and each expression's own convex hull with the cone.
  - Under either candidate, g = 0 iff IRV = 0 iff every expression has zero departure (dl 664-669).
- HTML implements SHADOW as the declared rule (tpl@~13000). Comment: "SHADOW = C union conv(C + e)".
  - Radial envelope: R(phi,h) = max( c(h), max_e max_beta [ beta*rho*cos(D) + sqrt((c(h) - beta*(1-ph))^2 - beta^2 rho^2 sin^2 D) ] ), with D = phi - th, 0 <= beta <= min(h/ph, (1-h)/(1-ph)). Here c(h) = 1 - h.
  - Gap: g = vol(S) - pi/3 = integral integral (R^2 - c^2)/2 dphi dh.
  - Grid: NA = 64, NH = 16, HT = 0.95, K = 14.
  - The envelope mesh is `drawing_candidate_shadow_envelope`, coloured by departure (0 grey to 0.35 pink).
  - Materials also exist for `cylinder_candidate` (opacity 0.1) and `application_choice_zone_ring` (a torus; ring at r = 0.5 floor reference, or the "commitment front", or the "elite capacity level"). These are application markers, not model regions.
- Origin record (DOSSIER dl 210-216, 254) had "two outer envelopes":
  1. Same apex and axis, free opening angle, minimal volume not breached. Billy: "same apex, minimal volume for which the outer cone is not breached by scaffolding, right cone. that's all you need to know."
  2. Free apex, same axis. Billy: "there IS potentially another shape that could be informative: minimal-volume right-cone that is unbreached by the scaffolding but this cone is unanchored from the same apex. the delta here carries different information."
  - Cylinder: kept only as a bolt-on. Billy: "it was a mistake to put words to this geometric dimension of the model... the cylinder isn't completely out of the question now" (dl 224-226).
  - These two envelopes do not appear in THEORY.md. The HTML's `twoCones` option (CONE2 = `second_invocation_A_prime`) is a second invocation under A', not the free-apex envelope.
- Interior construction ("dual interior", DOSSIER dl 585-640; HTML interiorShare at tpl@~13300):
  - Pairing: B(q,p) = <x_q,x_p> + (1-h_q)(1-h_p), the dot product of vectors measured from A. An expression at p opposes cone point q if B(q,p) < 0.
  - Dual interior I(sigma) = {q in C: B(q,place(e)) >= 0 for all e}. IRV = vol(C \ I). iota = IRV/(pi/3), in [0,1].
  - Facts: IRV = 0 iff all expressions have zero departure. One expression opposes at most half the cone. Moving outward on the same ray cannot un-oppose. For a finite state with fixed rays only the outermost expression per content matters.
  - Direction-containment certificate: if every expression direction of sigma lies in D(tau) then IRV(sigma) <= IRV(tau).
  - It uses the self-duality of the FULL 45-degree cone. The bounded truncation is not itself self-dual.
  - "iota is never a reading." It is not compatibility and does not enter L3, V or the State Law.
  - HTML: Monte Carlo grid (24 x 6 x 10 cells) and the readout "iota = ...". Opposed pairs are drawn as red lines ("negative dot product from A"). The app text says expressions "more than a right angle apart, seen from A, oppose each other".
  - A proposed "circle-segment formula" is outside the adopted theory (dl ~756).
- No tent, sector-wedge, sweep, fin or exterior-wedge drawing exists in these sources. The only "sector" is the 16-angle residual-by-angle readout, "mean R/c - 1 over heights" (HTML corners mode). "Sweep" appears once, as a "commitment front sweeps downward" in a cell demo.

## 5. Activation, change, dynamics, work, time
- Time is not an axis. Windows are W = (t', t], t' < t, within one invocation, cut at every change of L1 (DOSSIER dl 534-540, 452-455).
- L1 = operativity (0/1).
- L2 = activation: "the expression of the state of the content filling the space". Scalar per window, 0 <= L2 <= 1, and 0 < L2 <= 1 if A is operative. It is supplied by the application, never computed by the theory. Content not expressed is stateless.
- L3 = n(g_start - g_end), where n is strictly increasing, maps 0 to 0, and returns values in [-1,1]. It is a signed normalised change. A shrinking gap gives positive L3. It is not a time derivative and does not divide by elapsed time.
- Billy, verbatim (S27, 2026-10-11, DOSSIER dl 111): "L3 is the normalized signed change in residual volume (S26). The governing dynamics are a separate object: the law that drives that change."
- V = L2 x L3, in [-1,1]. A reading exists iff all four hold: A fixed; L1 = 1 throughout; L2 known and positive; L3 readable.
  - Other outcomes: Absent (no A), Inoperative (L1 = 0 somewhere in the window), Unsigned (missing or unreadable evidence). L1 = 1 with a known L2 = 0, or L1 = 0 with a known L2 > 0, is a contradictory window with no verdict.
- Billy, verbatim (S28, 2026-10-11; he states he drafted these with his Claude advisor and cosigns "every word", DOSSIER dl 128-143):
  - "State is the configuration at a time. An instance is a point-in-time observation of state... A reading requires time."
  - "Absence is not a reading, and absence has no number."
  - "L2 represents the expression of the state of the content filling the space. While A is operative, L2 > 0. L1 = 1 with a known L2 = 0 is an incompatible pairing: no reading."
  - "Theory language must extend to any system... It is a geometry, conditioned on math, about systems and dynamics. When a geometric term is optimal, use it; classical physics terms also work."
- Work and energy (DOSSIER dl 679-696): "The governing dynamics are the law that drives changes... No particular driving law is selected." The following remain distinct: activation L2, available capacity, supplied work, required work, energy, and change in residual volume. "Density describes the energy required to reduce a unit of residual space." No unit or evolution law is selected. There are no energy formulas, constants or conservation law.
- Open (dl 730-756): H1 "the reference surface is an asymptotic limit" (a hypothesis; only never-zero gap is derived). Also open: stigmergy; "proposed internal motion, directional circulation, and endogenous cycles"; the 45-degree interpretation; and the drawing-rule choice.
- HTML dynamics (these are illustrative laws, flagged as "my input"/"mine"):
  - Logit law: y' = -tau * a_i * u_k, with tau = 0.6, G0 = 0.1*CONE = 0.1*pi/3, window WIN = 4 steps, NAG = 4 agents x NPE = 14 expressions per agent = 56, and activation floor 0.04.
  - readLaws: `L1 = every window record has L2 > 0.005`; `L2w = mean L2 in window`; `dg = gap_start - gap_end`; **`L3 = tanh(dg / G0)`**; `V = L1 ? L2w * L3 : NaN`. So the HTML picks tanh(Δg/(0.1·π/3)) as the normalisation n. THEORY.md leaves n unselected.
  - Activation mode: u_k = 0.7 sin(0.2t + 1.3k) + 0.1.
  - H1 mode: u = 0.35, a = 0.8.
  - Zero-net mode: u = sin(0.5t), one 4π-second cycle in 50 windows.
  - Social cycle: cost = 0.12N + 0.0035N^2; returns 0.8/(1+(N/45)^2); ECAP = 8 slots above EH = 0.75; shedding when instability I > 1.
  - Agent anchors: AS = [20, 110, 200, 290] degrees, with "reference state"/"ghost" positions and "pull" lines to the ghost.
  - Many other demos (church 24 months, WSB, magnetic field, solar filament, geyser, river, AMOC, bees, locusts, gut, school board, Florence 1490-1530) are application mappings with Billy-fixed placeholders "A = A_[Will fixes]".
- Billy-quoted in the HTML text: only the demo captions, such as "yours to fix" and "Will fixes". No verbatim Billy prose is in the HTML.

## 6. Constants and formulas (verbatim list)
- C = {(x,h): 0 <= h <= 1, ||x|| <= 1-h}; vol(C) = pi/3.
- d(p) = ||x|| - (1-h).
- g = vol(S) - vol(C).
- Δg = g_start - g_end.
- L3 = n(Δg).
- V = L2 L3.
- B(q,p) = <x_q,x_p> + (1-h_q)(1-h_p).
- iota = IRV/(pi/3).
- HTML: L3 = tanh(Δg/G0), G0 = 0.1*(pi/3), TAU = 0.6, logit f = 1/(1+e^-y).
- Lean/BRIEF (not in HTML):
  - |gap1 - gap2| <= vol(S1 Δ S2).
  - The dual of a round cone of slope k has slope 1/k, self-dual only at k = 1.
  - Cylinder-minus-cone slices have the same areas as hemisphere slices, not the same shapes (BRIEF "Formal results" section).

## 7. Explicit absences
- Hyperbolic geometry: ABSENT in HTML, DOSSIER and PROFILE (grep 0). BRIEF: no hits either. The geometry is Euclidean throughout (the DOSSIER notes "Euclidean coordinates").
- Oikos / Polis / Hieron / Schole: ABSENT in all four sources (grep 0).
- "Facts", "contingent/necessary", "one/many": no such framework in any source.
  - The word "necessary" appears only in a mathematical sense ("necessary conditions" on appearance/cessation of expressions).
  - The nearest ideas are is/ought (origin record), local/global axis, and content/expression. The BRIEF mentions Hume and Tarski only as companion interpretation.
  - The origin record has "is" claims at the floor and an "ought" at the apex.
- "Three-axis cube": ABSENT. The three axes are height (material/constitutive), local/global and input/output, forming a cone, not a cube. The base axes are a circle (round cone), with the "four corners" only a hypothesis (origin record) or markers (HTML).
- PROFILE (73 lines) adds no geometry beyond a summary:
  - "a normalized reference cone; coordinates for material/constitutive height and local/global and input/output directions; state-space constructions and residual volume; a complementary dual-interior construction" (PROFILE lines 22-24).
  - "State Law... separating activation (L2) from normalized signed residual change (L3)" (lines 25-27).
  - Its source trail names oversight/obelisk/theory/{THEORY.md,APPROVALS.jsonl,proofs/CLAIM-MAP.md} and the Lean file Consequences.lean.
- BRIEF restates the theory (its "What the framework specifies" section) and adds job-hunt framing.
  - It records the 2026-10-11 gap items G18 and G07, quoting Billy: "the scale needs to carry meaning and be a true scale." G07 is his reframing of content as occupying space and expression as how it manifests relative to A.
  - It records TC016, "A for sure", in the Oct 17 status: configuration and trace are named non-exhaustive parts of state, and trace implications are unresolved.
  - It notes a drift between the Lean encoding and the latest owner position.
  - It cites E-013 (planted recovery, 120/120 signs recovered), E-014 (self-sorting arrays) and E-016 (invalid belief-network run).
  - Its unreached private paths are oversight/obelisk/theory/{CONNECTED-RESEARCH.md,REFERENCES.md,CLAIMS.jsonl} and exports/obelisk-formalization-20261011/GAPS.md.

## 8. Key differences between sources (for crosswalk)
1. Origin 2026-09-30 vs THEORY: "scaffold/ideal/floor/corners/envelopes/cylinder" vs "expression/reference cone/shadow-hull/dual interior". The origin record gives the apex/floor semantics (ought/is). THEORY and the HTML omit them.
2. HTML adds concrete choices not in THEORY: the shadow rule as default, L3 = tanh(Δg/G0), WIN = 4, floor/ring markers, 45-degree-equal `shared_floor`, logit-departure dynamics, and ghosts and pull lines as an agent reference state.
3. HTML uses "invocation" and "A'" (second cone, `second_invocation_A_prime`, offset OFF = 5 on x). THEORY has invocation too, but the HTML's second-cone visual is an application choice.
4. Pole angles are identical in THEORY and the HTML (global 0, output 90, local 180, input 270). The HTML sets clockwise from above (+x to +z) as an application choice.
5. Owner rulings after 2026-10-11 supersede earlier editorial wording (DOSSIER dl ~1-2 notes, "later owner rulings take precedence over stale editorial definitions", PROFILE line 64).
