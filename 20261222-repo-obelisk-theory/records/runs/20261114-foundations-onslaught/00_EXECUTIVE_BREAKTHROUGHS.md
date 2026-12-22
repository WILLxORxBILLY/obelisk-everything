# Executive synthesis: five tracks and a rebuild of the trunk

Checked numbers show the arithmetic is right; they do not show that any model here is Will's theory. Everything here is candidate mathematics; nothing is adopted.

Agent-written scratch of 2026-11-14 (Claude Code session `22fdf85b`, orchestrating; subagents on Opus). Unfiled: no tracker issue was opened and none was written to. Nothing in `/Users/will/Developer/obelisk` or under `~/.claude` was created, edited, staged or committed. Everything this session wrote is under `/tmp/obelisk-foundations-onslaught-20261114/`, and its deliverables are in the subfolder `session-22fdf85b/`, because a different run of the same brief had already written files with the deliverable names at the top of that folder (section 11). `/tmp` does not survive a restart; copy the subfolder if it is to be kept. Its scripts find their helpers in their own folder and run from anywhere.

What kind of thing each result is, so that none is mistaken for more:

- **Bare arithmetic on the records' lattice** (which patterns a landing cannot see; the fold). True whatever is spread over the space.
- **Facts about the records' trunk** (the model of record C-080: amounts sent by places, landing on bands, stores per unit of surface, a reply shared out). The trunk rests on choices Will accepted for the formal records (W-097, W-098) plus encodings that are not his. A surface that stores is a picture he has objected to as a picture of his theory; it is studied here as the records' instrument.
- **Theorems about candidate models** in pictures nobody has established as his: a wave through a graded layer; a field with a self-attraction; an absorbing body that turns; values on fixed places sliding downhill; a published density law.

Nothing here is empirical. Nothing here chooses a landing, a law of motion, a reading of activation or a meaning for any word of his.

## 1. The strongest results, in plain words

1. **What the Shadow landing cannot see is now known exactly.** Lay each place along the surface as an arrow, from where its arm across lands to where its arm down lands. If every band under the arrow receives the place's sending (the flat profile), the surface is blind to exactly the patterns that circulate: at every point between two bands as much arrives as leaves. It reads the downhill part of a pattern and none of its swirl. This is proved for every number of bands, and the identity behind it compiles in Lean with only the standard axioms. Under Two points a different set is invisible. The patterns invisible to both are exactly the records' (+,−,−,+) squares, no more and no fewer. If instead a place's sending is conserved over its stretch, the plain squares become visible and what hides is the same swirl measured per unit of stretch.

2. **Will's question of 12 November has an answer in the records' own terms.** A round trip out to the surface and back forgets, after one trip, everything the surface could not see, and never recovers it; the resting states depend only on what lands. The count of surviving against killed directions is the same for every landing of this kind and does not set the switch. Hidden patterns come back only if something moves sending among the places between trips, and then it depends on that medium: with the records' symmetric medium and Two points they stay hidden for ever; with unequal rates, whole cells, the flat Shadow or a turning walk they are all visible again within as many ticks as there are bands.

3. **The reported Shadow threshold is real and rebuilt three times.** On the records' trunk at uptake 1 and loss 0.75, the least gain that lights the cone settles as the surface is cut finer: 2.941 if a place spreads its sending evenly along its stretch, 2.982 if evenly by surface area, 2.919 if evenly in angle. A reviewer rebuilt the trunk blind from the records and got the same numbers; so did a small rebuild by the orchestrating session with a different way of cutting the stretches. Under Two points the least gain keeps falling (3.02, 2.98, 2.70, 2.50, 2.41, 2.35 on 6 to 96 bands), and the reason is now plain: the band next to A is fed by a whole column of places but is very thin, so per unit of its surface it is landed on without limit as the cut is refined.

4. **The threshold is not where a round trip starts to amplify.** In the trunk a store at zero sends nothing back, so silence is a resting state at every gain and is stable. The lit state appears suddenly, at a finite size. The trunk's own round trip balances its books exactly under every landing that keeps the total sent. Turning the gain up slowly never lights a dark cone; only a drive, or strong shaking, does.

5. **Two lists of numbers per band are enough.** If every place settles toward its answer at the same pace, then what arrives at each band and what each band's store holds decide everything about future arrivals and stores, whatever the places are doing in ways the surface cannot feel. That is proved for the trunk, including under the records' kind of noise. It fails, by a measured amount, when places settle at different paces.

6. **The exact share a graded surface reflects is confirmed, and the sign of its feedback is not a fact of wave physics.** A smooth surface between an outside wave and an inside wave reflects a share given by one closed formula; it rises with the contrast between the sides and falls fast as the surface thickens. Whether taking in energy makes the surface reflect more or less depends entirely on how the inside is assumed to answer, and W-095 does not say.

7. **Throttling gives one state, not two.** With a steady light and a surface that reflects more as the inside builds, there is exactly one resting state and no cap is needed; but a brighter light still builds a larger inside, more slowly. Two lasting states and a memory of the past need something else: the outside answering what comes back to it, or an inside that opens as it fills.

8. **Winding empties the centre line; the cone's shape does not empty its top point.** A field that turns round the axis must vanish along the whole axis, A included. Without turning, and without a wall through A that holds the field at zero, the lowest standing wave is level and largest at A. So "nothing lands on A" (W-099) is something these wave models can be made to satisfy, not something they derive.

9. **A turning absorber amplifies, exactly as the textbook says, and that is not shown to be the switch.** A body that soaks up waves in its own turning frame sends back more than it receives for every wave that winds round it more slowly than it turns; the spin pays. The records' trunk has no direction round the axis and no rotation in it, so nothing connects this to the threshold near 2.95.

10. **Disagreement between coarse forecasts is not the early warning the brief hoped for.** In the tests run, the largest disagreement does sit close to the threshold, in gain, for the lit-to-dark switch under Shadow. But it rises beforehand, the way a warning must, far less often than the plain spread of the total sending does; its timing changes from setting to setting; and once the fast sweeps are set aside, where its largest value is only a start-up effect, it comes before the jump in half the settings and after it in the other half.

## 2. What the brief took as given, rebuilt

Document: `06_TRUNK_REBUILD_BOTH_LANDINGS.md`. Script: `trunk_rebuild_verify.py` (66 checks). Module: `trunk_model.py`.

The trunk's rules, as the Lean definitions give them (records' encodings, not his choices, except where W-097 and W-098 are named): a place x with weight a_x sends e_x; a landing table K sends it to bands; band k reads I_k = Σ_x a_x K_xk e_x / area_k per unit of its surface; its resting share is σ_k = κ I_k / (κ I_k + λ); it sends back σ_k times what arrived, shared out among the places that fed it, b_x = Σ_k K_xk σ_k A_k / feed_k; each place answers e_x = γ b_x / (1 + b_x).

| What the brief reports | What the rebuild finds |
|---|---|
| Two points drifts 3.02, 2.86, 2.70, 2.53, 2.41 on 6 to 72 bands | 3.0236, 2.9783, 2.7025, 2.4990, 2.4078 (and 2.3533 on 96). The values 2.86 and 2.53 are not reproduced; the other session's own note has 2.98 and 2.50, which are. |
| It is heading for 2 | Proved: never above 2 + 4√(λ/(κn)), which falls to 2. That it tends to exactly 2 is checked to 96 bands, not proved, and holds only near these parameters: at loss 0.1 it settles at 1.756. |
| Shadow locks onto one number, 2.92 to 3.06 | Each profile settles on its own number: 2.9412 (length-even), 2.9819 (area-even), 2.9188 (angle-even), each ±0.0001. The spread is across profiles, not across cuts. At two decimals the lower end of the reported range is met; nothing comes near 3.06. |
| The lit state moves away from A, to a third or halfway down (0.82) | Depends on the profile. Stores crest about 0.45 of the way down for area-even, 0.32 for angle-even, 0.17 for length-even; largest store 0.80 to 0.82. Under length-even the stores are nearly level from A down to a fifth of the way (0.812 next to A against 0.822 at the crest). Under area-even the band next to A empties as the cut is refined. |
| Under Two points the lit state gathers at A (0.89) | Yes: 0.889 on the band next to A at the threshold on 48 bands, matching 1/(1+√(λ/(κn))). |
| Under Two points arrivals per unit of surface grow like 1/ρ toward A | Yes: level sending is counted at (1+ρ²)/(4ρ). |
| Under Shadow they fall to zero toward A | Only for area-even. Length-even tends to 1 and angle-even to 2/π. |

Three further facts from the rebuild.

- **Why one landing drifts and the other does not.** For any landing that keeps the total sent, the least gain lies between 1 + 2√(λ/(κ·max c)) and 1 + 2√(λ/(κ·min c)), where c is how thickly level sending is counted per unit of surface on each band (proved). Under Two points max c grows without limit toward A as the cut is refined; under every Shadow profile it stays bounded. The Shadow lit state crests near where c is largest.
- **How a stretch is shared among the bands is a convention, and it matters on the lattice but not in the limit.** Three conventions were compared. Lattice values differ by up to 0.04 on 12 bands, and one convention settles at first order instead of second, but all head for the same limits. Near A the convention can still move where the lit state crests.
- **W-099 under each landing.** No landing puts anything on the point A itself. What differs is how thickly the surface next to A is landed on: without limit (Two points), at a finite thickness (length-even, angle-even), or not at all (area-even). What "L1" denotes in the parenthesis of W-099 is his and open; the document sets out two readings and chooses neither.

Each Shadow profile is a free choice that neither the geometry nor anything Will has said fixes.

## 3. Track 1: what a landing cannot see, and whether it comes back

Document: `01_DEC_HODGE_SHADOW_KERNEL.md`. Script: `track1_verify.py` (44 checks, exact rational arithmetic). Lean: `ShadowKernel.lean`.

**Picture.** The surface is cut into n bands, with n+1 cut points between and at the ends of them. A place whose arm across lands in band j and whose arm down lands in band i is the arrow from cut point j to cut point i+1. The places are then exactly the arrows between pairs of cut points.

**Exact statements (all for the records' lattice, one flat slice; proved for every n unless marked).**

- *Flat Shadow.* The arrival at band k is the running total, from A out to cut point k, of what leaves each cut point minus what arrives at it. So a pattern is invisible exactly when it is a circulation. The invisible patterns have dimension n(n−1)/2 and are spanned by triangle relations: two stretches that abut cannot be told from the one stretch that is their union. (Lean: the running-total identity, for whole-number patterns, and the vanishing total; `propext`, `Classical.choice`, `Quot.sound` only.)
- *Two points.* Also n(n−1)/2 invisible dimensions, a different set.
- *Both.* The two invisible sets meet in exactly the span of the unit (+,−,−,+) squares, dimension (n−1)(n−2)/2. Each landing is blind to n−1 further patterns, all touching the surface. Two points sees exactly the fields a(i)+a(j); the flat Shadow sees exactly B(i+1)−B(j); together these are all the fields the records' lattice wave rule allows, and the squares are exactly what pairs to zero with every such field.
- *Sending conserved over the stretch* (weight c_k/N on band k). A pattern is invisible exactly when the pattern divided by N is a circulation. No plain square is hidden.
- *Any landing in which a surface place lands wholly on its own band* has the same count, n(n−1)/2. For the angle-even profile the overlaps with the other two invisible sets are (n−1)(n−2)/2 + 1 and (n−1)(n−2)/2 − 1: checked to 12 bands, proof open.
- *A d'Alembert formula on the lattice.* For a field obeying the records' lattice wave rule, with surface values u and step-off data p, φ(i,j) = (u_i + u_j)/2 + ½ Σ_{k=j}^{i−1} p_k. The first half is the even-split Two-points reading. The second half is a flat sum along the stretch, but over the cut points strictly inside it: one cell short of the flat Shadow, and equal to it only in the continuum. This is conditional on the wave reading, which the records name as a choice. It decides nothing about which landing the theory uses. The continuum form is already in another session's scratch.
- *The round trip.* In any step that depends on the sending only through what lands, a hidden pattern changes nothing after one round trip, and the resting states correspond one to one with the fixed points of a map on arrivals.
- *A medium between round trips.* Records' symmetric medium with Two points: hidden stays hidden for ever (proved, from record C-072). Unequal rates, whole cells, or the flat Shadow: every hidden pattern is visible within n ticks (computed exactly for 3 to 7 bands; general n open). For the linear loop of record C-044 the onset belongs to the combined operator and not to the starting pattern; one tick of medium between trips lets only the visible part act; two or more ticks add a route through hidden patterns that can move the onset (one worked instance with a small step of the medium, where the shift was small; its size and sign in general are not tested).

**What failed.** See section 8. In short: the second half of the lattice d'Alembert formula is not the flat Shadow; "mixing starts only at squares that touch the surface" holds when the surface records the down and across arrivals separately, but not for the flat Shadow in general; "gain times the round trip's top value above one" is the switch of the records' linear loop only, not of the trunk.

**A candidate number, kept outside the model.** For any landing K one can define the least generalised relative entropy from a pattern to the family of patterns a·exp(Kt). With Two points and half places on the surface it is record C-081's hidden information. Under Shadow it can rise under the very condition for which the approved text's proved item 6 shows C-081's number cannot. It is marked a plain quantity: no hypothesis, no test.

## 4. Track 2: the surface as a graded layer between two wave regimes

Document: `02_COUPLED_CONE_INTERFACE.md`. Script: `track2_verify.py` (97 checks; Part A analysis, Part B fixtures).

**Picture (candidate).** One wave. Outside the cone it has one wave number, inside another, and the surface is where one changes smoothly into the other over a thickness L. Nothing fills cells and no surface stores.

**Exact statements.**

- *Reflected share.* For k² = k_out² + (k_in² − k_out²)/(1 + e^(−2x/L)), R = sinh²(πL(k_in − k_out)/2) / sinh²(πL(k_in + k_out)/2), and what is not reflected goes in: T = 1 − R. Checked against three independent integrations (to 3·10⁻¹³ in the orchestrating session's own) and against a second exact form a reviewer wrote, which also covers an inside that uses up energy.
- *Monotone.* R rises with the contrast, falls with the thickness, and is zero when the two sides match (proved).
- *Conservation.* Reflected plus passed on is the whole; with an inside that uses up energy, reflected plus passed on plus used up is the whole.
- *The feedback sign.* dR/dE = (∂R/∂k_in)(dk_in/dE) + (∂R/∂L)(dL/dE). Wave physics fixes the two partial derivatives and nothing else. Three simple laws for the inside give a negative sign.
- *One candidate closure.* A structure field with two preferred levels forms the step φ0/(1 + e^(−2x/L)) with L = (2/φ0)√(2s/b). If the wave number squared rises in proportion to that field, the step is exactly such a layer, thinner and of higher contrast as φ0 grows, and R rises strictly from 0 (no structure, no contrast, no surface) toward 1. The energy, the coupling and the measure of stored structure are all chosen.
- *Throttling.* Under dE/dt = (1 − R(E))·I − λE with R rising, there is one resting state, reached from every start, and R stays below 1, so nothing needs a cap. Under the closure above E* grows like I^(2p/(2p+1)): a compression, not a ceiling.
- *Two states.* With R non-decreasing and a fixed drive there is exactly one. Two need R to fall fast enough with E somewhere, or the outside to answer what is reflected. In the records' picture of amounts, one place and one band with the share sent back equal to the store, the least gain with a lit state is 1 + 2√(λ/κ). The approved text's one-band bound has 2λ in place of λ because that one place is a surface place, counted as half, while the store counts per unit of surface.
- *The fold.* With η the mirror (swap radius and depth), F the fold of the whole square onto the outside and U the unfold, U F = 1 + η and F U = 2, and both need the records' half weight for surface places; without it both fail. N = (1+η)/√2 then satisfies N·N = 1 + η. **That identity holds for any operation that undoes itself, on any space. It says nothing about the cone.**
- *Fixtures (Part B).* The records' two-heading walk of amounts is a spreading law with memory, not a wave: the share of a pulse found back on its own side tends to √D_e/(√D_e + √D_i) with D = (1−a)/(2a), whatever the thickness. A walk that keeps the sum of squares obeys f″ + (ω² − m² ± m′)f = 0, not f″ + (ω² − m²)f = 0; with the extra term accounted for it reaches the exact reflected share at second order. A wave meeting a structure that grows from what it absorbs settles to one state under a fixed drive; a source whose answer levels off enough gives two states and a loop. That depends on freely chosen constants: the answer must saturate above a threshold, the gains at which the loop opens and closes move a lot with the damping and with where the measured system ends, and when everything not reflected feeds the inside the range of gains is narrow.

**What failed.** The brief's exact feedback sign; "saturation"; hysteresis "from wave reflection alone"; and "proving why the exterior field is a non-invertible projection of interior factspace", which is not supported in either encoding tried: in the fold the "inside" is only the mirror image of the outside, and the approved text says the mirror "gives the inside no meaning"; in the wave reading all that is shown is that one reflected share does not determine the surface.

**"Absorbs."** W-095 says the cone absorbs whatever it does not reflect. Part A reads that as everything not reflected. In Part B's first fixture about a fifth of what is not reflected passes through and feeds nothing, which departs from the sentence; a variant in which everything not reflected feeds the structure was added and gives the same kind of result. Track 3 Part B reads "absorbs" as heat made in the body's own frame. Which reading is meant is his.

## 5. Track 3: what holds a field together, what empties the top point, and rotation

Document: `03_VORTEX_VACUUM_SUPERRADIANCE.md`. Script: `track3_verify.py` (87 checks; Part A binding, Part B rotation).

**Part A, exact statements.**

- A free wave in open space cannot stay put (Rellich), and a still lump of a scalar field in two or more dimensions cannot keep its size (Derrick). Both cited as standard; the scaling checked.
- In the two-dimensional equation i ψ_t + Δψ + |ψ|²ψ − |ψ|⁴ψ = 0, self-bound states exist with winding 0, 1 and 2, with core like r^|m| and tail like K_m(√β r), and nothing is lost. What binds them is the conserved amount held below the band of free waves together with an attraction that saturates (an exact identity plus runs). Winding is not what binds them: the unwound state survives a disturbance that breaks up the wound state at β = 0.05; the wound state survives at β = 0.16; without the saturating term the wound state collapses. Every one of these verdicts survived the reviewer's reruns with other grids, boxes, time steps and disturbances. This is a result about this one equation; other models bind by other means.
- A single-valued continuous field that winds round the axis is zero on the whole axis. How fast it vanishes depends on its smoothness: once differentiable gives first order for winding one and only faster-than-first order for higher winding; the power equal to the winding needs that many derivatives or an equation. (Counterexample to the stronger wording: (x+iy)³/r.)
- At A, seen from A in spherical coordinates, the lowest standing wave behaves like R^ν. Tabulated for winding 0, 1, 2, zero value or zero slope on the surface, inside the cone and in the records' outside part with either condition on the plane through A. **A is empty exactly when the winding is not zero or some wall through A holds the field at zero.** With zero slope on every wall through A and no winding, the field is level and largest at A.
- Where the lowest wave peaks along the surface runs from A itself to about 0.7 of the way down, depending on winding, surface condition, the condition on the plane through A and how the cone is closed. On the records' regions 9 of 18 cases fall in the reported Shadow band with the records' closures, and 3 of 18 with a rounded base. That is an overlap between two different models, not a derivation.

**Part B, exact statements.**

- For a wave e^(i(mφ − ωt)) outside a round body of radius a that absorbs in its own frame, turning at rate Ω, the absorbing condition is U′(a) = −iβ(ω − mΩ)U(a), and the reflected share satisfies |R_m|² − 1 with the sign of mΩ − ω: more comes back than went in exactly when the wave winds round more slowly than the body turns; a wave with no winding is never amplified. Proved from the closed form; checked by three other methods including wave packets in time.
- The budget: dE/dt = Ω·dL/dt − Q, with Q ≥ 0 the heat made in the body's own frame. The spin pays for the extra wave.
- With a partial reflector round the body that returns enough, a winding pattern starts to grow at a definite rotation rate; more return lowers that rate. For the two less reflecting mirrors tried, that rate has the body's surface moving faster than the wave, outside the range where this slow-turning model is a fair reading. A body at rest never grows anything. In one run with a free rotor the rotor slowed below the onset and the wave died away; a driven rotation was not studied.
- **The trunk.** As encoded it has no direction round the axis, no phase and no rotation, so rotation cannot appear in it. Averaging a linear field round the axis keeps only its level part, on which the rotation drops out (proved); but totals round a ring of non-negative or nonlinear amounts collect every winding and would respond. So "rotation governs the threshold near 2.95" is not established, and it is not ruled out either: the records would first need a direction round the axis, a field with phase, a relative rotation with a law for absorption in the body's frame, and a law for the rotation itself.

**What failed.** "Winding stabilises a self-bound core" (false in the model studied); "the cone's shape forces the field to vanish at A, deriving W-099"; "matching the Shadow peak from first principles"; the sign of the absorbing condition in the task wording.

## 6. Track 4: agents, activation and memory that no place holds

Document: `04_SOCIOHYDRO_LEVIN_AGENTS_L2.md`. Script: `track4_verify.py` (93 checks; Part A agents, Part B memory).

**Part A. A candidate way to write an agent.** Fixed places each carry a value. On each link sits a rule for comparing a neighbour's value with one's own (a turn U_ij) and a strength J_ij; every place slides downhill on the total mismatch E = ½ Σ J_ij |ψ_i − U_ij ψ_j|². The agent is that pair on the links. It is a term in the law of change and not a value at any place, which is the precise sense in which it meets "is not itself a cell" in the approved text.

- If the turns add to nothing round every loop, the resting patterns are exactly one pattern up to an overall factor, and that pattern can be read from the links alone. No place stores it.
- With free sizes every start reaches it, and a disturbance dies at least as fast as the strength times the second-smallest value of the network's Laplacian. With sizes fixed at one that holds only near the pattern: twisted states are other attractors of the same law.
- The pattern and its exact reversal are held equally stiffly; as the strength goes to nothing the pattern drops out of every place's law of change.
- Whatever turn is left round loops is strain no arrangement removes. For a triangle with equal strengths and loop phase Φ the least strain is exactly 3J(1 − cos(Φ*/3)), and the chat archive's loop quantity is C = (1−u)(1+2u)² with u = 1 − E_min/(3J).
- A ring of identical places, with a shared twist wound up and back far enough, ends wound a different whole number of times. A tally of the places' own values sees the change from an unwound ring to a wound one, but cannot tell two wound states apart (winding 2 from winding −2); a reading round the ring can. Which winding it ends in varies from run to run.

**What this does not give.** It does not give a reading of activation. The first version said the strength "behaves the way W-082 asks"; that is withdrawn. The strength scales the pull toward the agent's own reference pattern, which is not A, and W-082 is about A. The project's record of W-082 lists effort and capacity among things that "are not activation by themselves", and a strength is capacity-like. Activation stays given from outside (W-055) and is computed nowhere here. Nor is the theory's L3 used for anything but what the approved text says it is: the brief's "alignment (L3 / gauge holonomy)" is wrong by definition, since L3 compares two records and the loop quantity belongs to the links alone.

**Part B. Someone else's models, studied for what they show about memory.** The density law moves amounts between places, which Will has objected to as a model of his theory; it is studied as the published model of Seara and co-authors (PNAS 2025), not as a model of the cone.

- The level state of the one-species law loses stability at κ = T/m + Γ(2π/L)² in a box of length L (the brief's condition is the long-wave limit).
- There is a genuine window of two stable resting states, κ between 4.7094 and 4.8603 at the settings used, computed at both ends without any sweep; every slow sweep loops round it. The memory is wholly in the arrangement: a shuffled copy with the same list of values goes to a different resting state.
- The memoryless hopping agents showed only lag at the sweep times tried. Whether they have two states is neither shown nor excluded here; the first version's "refuted" was withdrawn because the same test would have rejected the density law.
- Two species with couplings that are not mutual admit no energy of the usual kind, one whose downhill slope drives them (proved); on the lattice the strain round every loop of moves is an exact whole multiple of (κ_AB − κ_BA)/T, and zero when the couplings are mutual.
- A row of cells with a two-level membrane law and junctions between neighbours holds a pattern, regrows it after a small wipe, and can be rewritten by a passing intervention into a new pattern that then regrows itself, with its law unchanged, at weak coupling.

## 7. Track 5: what is enough to predict, and the early-warning claim

Document: `05_PREDICTIVE_SUFFICIENCY_DT.md`. Script: `track5_verify.py` (57 checks). All on the records' trunk.

**The map of the switch.** With nothing fed in, silence is a resting state at every gain and stable. Under Shadow there is one fold, at the least gain (2.9433 length-even, 2.9211 angle-even on 24 bands); the lit branch is stable above it. A drive of 0.01 turns this into an S with a down-fold near 2.895 and an up-fold near 4.927. Under Two points the lit branch snakes: 7 folds on 24 bands, 13 on 48. A slow sweep jumps later than the fold, by a gain that scales like the sweep rate to the power 2/3.

**The theorem.** In the continuous-time trunk with every place relaxing at the same rate τ, the pair Z = (arrivals at each band, store of each band) obeys a closed law: its next move depends on Z alone. Z is therefore predictively sufficient for every quantity built from future arrivals and stores, with 2n numbers standing in for n(n+1)/2 + n. The part of the sending the landing cannot see decays like e^(−τt) toward a quantity set by Z's path and never acts back. It holds with noise whose strength depends only on Z, the records' noise included. With m groups of rates the per-group arrivals close. With unequal rates it fails: the first separation is exactly −Kᵀ[(τ − c)∘(u₁ − u₂)], linear in the spread, and at the unstable middle state the hidden part alone decides lit or dark.

Z is not a state for the individual sendings, and no smaller summary was found, which is checked and not proved. Whether places settle at one pace, and what a state is in the theory, are his.

**The disagreement D(t).** Three coarse descriptions (arrivals per band; the hidden part of the sending; what each band takes in minus what it sends back), one family of forecasters fitted to each, D the weighted spread of their forecasts.

| Transition | Where D is largest | Does D rise beforehand | Does the plain variance |
|---|---|---|---|
| Lit to dark, Shadow, no drive (28 settings) | A median 0.040 in gain from the fold. Before the jump in 18, but 8 of those are fast sweeps where the largest value is a start-up effect; without them, 10 before and 10 after | Above twice its baseline four leads ahead in 2 of 28 | 16 of 28 |
| Faint to lit, Shadow, with drive (26 settings) | After the jump in 22 | 11 of 24 | 16 of 24 |
| Two points, spread lit state ends (14 settings) | Before the jump in 10 | 3 of 14 | 8 of 14 |

Pooled: D gives the warning in 23% of settings, the variance in 59%; with a new seed, 17% against 57%. At weak shaking much of the variance's rise is the bending of the slow path itself, not fluctuation. Timing is not the same across settings. And with equal rates the hidden description carries no information beyond Z, by the theorem, yet a fitted forecaster gains from it: so D here measures the forecasters' misfit. These are results about one family of forecasters and three descriptions.

## 8. Claims that did not survive

**From the pasted brief.**

| Claim | What holds instead | Where |
|---|---|---|
| Two points drifts through 2.86 and 2.53 | 2.98 and 2.50 | 06, R1 |
| Shadow locks onto one number, 2.92 to 3.06 across cuts | One number per profile, 2.919 to 2.982 across profiles; nothing near 3.06 | 06, R5, R6 |
| The Shadow lit state sits a third to halfway down | Only for two of three profiles; length-even is nearly level from A | 06, R8, R8b |
| Under Shadow arrivals per unit of surface fall to zero toward A | Only for area-even | 06, R10 |
| Hidden information is left open under Shadow, because its definition relied on two landing points | The records' number is defined from each place's two cells and stays defined whatever the landing (the other live session's note says the same). What Shadow changes is which patterns the surface cannot see, and that is now characterised | 01, S1, S6, S7 |
| The (+,−,−,+) squares are what Shadow destroys | True for the flat profile; false once a place's sending is conserved over its stretch | 01, S3a, S6a |
| A round-trip operator mixes hidden loops back in over several ticks | The round trip alone never does; a medium among the places may | 01, S8b to S8i |
| The ratio of surviving wave to killed loops governs the switch and the ladder | As a count it is the same for every landing and governs nothing; resting states depend on arrivals alone | 01, S8c |
| dR/dE_in > 0 is an exact feedback sign | The sign is set by how the inside answers; either is possible | 02, E4a |
| Self-throttling saturation | One state and no cap, but a compression, not a ceiling | 02, E5 |
| Multistability and hysteresis from wave reflection alone | One state; two need a return loop or an inside that opens as it fills | 02, E6 |
| D ⊗ D = 1 ⊕ η proves the exterior is a non-invertible projection of the interior | The identity holds for any mirror on any space; the sentence is supported by neither encoding | 02, E7a, E7d |
| Winding stabilises a self-bound core | False in the model studied; conserved amount and saturating attraction bind | 03, V2d |
| The centrifugal barrier plus the cone's geometry forces the field to vanish at A, deriving W-099 | Winding or a zero-value wall does; geometry alone does not | 03, V3c, V3e |
| The Shadow peak is matched from first principles | An overlap between different models | 03, V4c |
| Rotational superradiance governs the macroscopic switch | Not established; the trunk has nothing for rotation to act on | 03, Z5 |
| L3 is alignment, or loop holonomy | L3 compares two records; the loop quantity belongs to the links | 04, G3f |
| L2 as coupling scale, strictly orthogonal to alignment | Not a reading of activation; and only the loop quantity, not the least strain, is free of the strength | 04, G3g |
| Memoryless places store history purely in the boundary between phases and in loop holonomy | Held in two fixtures (the density law's window of two states, with the memory wholly in the arrangement; a ring's winding). Not shown for the hopping agents, which gave only lag at the sweep times tried | 04, Part A G5, Part B |
| D(t) spikes as an invariant early warning right at the threshold | Fails on invariance and on warning power | 05, T5-3 |
| Levin is Turn 24 of the archive | Turn 23 | archive |
| "I converged independently on the same architecture" | See section 12 | archive |

**From the orchestrating session** (conjectures it handed to the agents, or said in interim messages).

| Conjecture | What holds instead | Where |
|---|---|---|
| Every Shadow round trip's top pattern is zero at A and peaks halfway | True in one flat slice with the flat profile (sin πρ, value 1/π²); round the axis the flat pattern peaks at A | 06, R13, R14, R17 |
| The two-point round trip has no limiting largest value | False in a flat slice (exactly ½); true round the axis (grows like n/4) | 06, R11, R12 |
| It is a multiplier plus a rank-one part | Only in the flat slice | 06, R12 |
| An integrable kernel gives a compact operator | Needs square-integrability, which the Shadow kernels have | 06, R16 |
| The second half of the lattice d'Alembert formula is the flat Shadow | Off by one cell on the lattice | 01, S5b |
| The d'Alembert reading of the two landings is new | Already in another session's scratch | 01, S5c |
| The candidate number is the records' number under Two points | Only with half places on the surface | 01, S7b, S7c |
| Mixing starts only at squares that touch the surface | Not for the flat Shadow in general | 01, S8f, S8g |
| A walk that keeps the sum of squares obeys f″ + (ω² − m²)f = 0 | It obeys f″ + (ω² − m² ± m′)f = 0 | 02, B2, B4 |
| The absorbing condition has +i | It has −i for a wave e^(i(mφ − ωt)) outside the body | 03, Z1.1 |
| A once-differentiable field with winding vanishes like r^|m| | Only first order for winding one, faster than first for more | 03, V3a-sharp |
| Rotation is ruled out for the trunk | Not established either way | 03, Z5.1 |
| The reported range 2.92 to 3.06 is refuted by 2.9188 | It holds at two decimals at its lower end | 06, R6 |

## 9. Where the tracks touch, and where they do not

- **The same split, twice.** Splitting a pattern on links into a downhill part and a swirl is what the flat Shadow does to sendings (it reads the downhill part) and what an agent's links do to their turns (the downhill part is the target pattern; the swirl is strain nothing removes). This is one piece of linear algebra used in two unrelated places. Nothing is shown to connect them.
- **No mixing back and the closure theorem are the same fact at two levels.** Whatever depends on the sending only through what lands cannot be moved by what the landing cannot see.
- **The fold needs the half place.** The records' convention that a surface place counts as half is exactly what makes unfolding the mirror image of folding. The same half place is where the factor of two in the approved one-band bound comes from.
- **The top point, four ways.** No landing puts anything on A itself; how thickly the surface next to A is landed on depends on the landing. A wave that winds is empty along the whole axis. A wave that does not wind is empty at A only if a wall through A holds it at zero. The amplification by a turning body fades toward A like a power of the distance. None of these is a derivation of W-099.
- **Not a bridge.** The density law's two-level energy gives the same step shape that Track 2's candidate closure uses. One is amounts moving between places and the other a wave's medium; the shared formula does not join the pictures.

## 10. Points of meaning that are Will's

These are named because the mathematics runs into them. Nothing here decides any of them.

- Which landing a place has: two points, or its whole shadow; and if a shadow, how the sending is spread over it.
- What "absorbs" covers in W-095: everything not reflected, or only what does work on the inside.
- What "L1" denotes in the parenthesis of W-099.
- Which attractor of an agent's law is its reference configuration, when the law has several.
- What a state is when places need not settle at one pace.

## 11. The other run in the parent folder, and the other live session

Between 02:41 and 03:20 a different run of the same brief, not started by this session, wrote `00_EXECUTIVE_BREAKTHROUGHS.md`, `01_…` to `05_…`, `track1_verify.py` to `track5_verify.py`, `adversarial_track1.md` to `adversarial_track5.md` and some scratch at the top of `/tmp/obelisk-foundations-onslaught-20261114/`. This session did not edit, run or rely on them, and wrote its own deliverables here instead. Its five notes and executive note were read for comparison only; its scripts were not run.

- **Agreement.** The count of invisible directions, n(n−1)/2, and an overlap of 22 of 28 dimensions between Two points and its angular landing on 8 bands (this run's formula gives 22). The reflected-share formula, with its thickness defined as half of ours. That the feedback sign is a constitutive choice and that reflection alone gives one state. That the band image is a closed state when the place update depends on the sending only through the round trip. That activation must not be computed from cells. That disagreement was not shown to warn at 2.95.
- **A difference that is reconciled.** That run reports that an angular Shadow "does not lock between 2.92 and 3.06", with least gains near 3.2 to 3.3. It ran at uptake 1 and loss 1. At those values this run's module gives 3.2888, 3.2452, 3.2297, 3.2181, 3.2139, 3.2108 on 4 to 24 bands, inside every bracket that run reports; at loss 0.75, the brief's setting, the same model gives 2.92. At loss 1 this run's two-point values on 4, 6 and 8 bands (3.340895, 3.324939, 3.319459) match that run's and the repository's own log.
- **A difference that is not reconciled.** That run reports the Shadow lit state's sending peak on the band next to A up to 24 bands. This run finds the stores and the largest sending off that band from 6 bands on (about 0.3 of the way down on 24 bands at loss 1). The two use different band weights for the angular profile and possibly a different quantity; that run's code was not run here.
- **A different object.** That run notes that the landing's projection (apply, then remove the hidden part) is not a fusion rule, and that the cone surface is not shown to be a duality defect. This run looked at the fold instead, where the identity does hold, and found it holds for any mirror. Both conclude the same thing about the cone.
- **A caution taken from it.** That a coupling strength is capacity-like, which the record of W-082 sets aside as activation. It is now in Track 4.

**The other live session.** The brief's context came from another live session (`6594689d`). Its memory note, updated at 03:34 while this job ran, was read at the end (read only; nothing of that session's was run). It reports its own blind rebuild and agrees with this job at every point where the two overlap:

- Under Two points, a cone-wide lit state needing a gain of about 3.013 on every cut, and below it, on fine cuts, a thin state on the band next to A at about 2 + 4√(loss/(uptake × bands)). Here: the spread lit state ends at 3.0136 on 24 bands and 3.0131 on 48 (Track 5), and 2 + 4√(λ/(κn)) is the proved bound of section 2.
- Under Shadow, no thin state and a threshold of 2.92 to 2.98. Here: 2.919 to 2.982. So the upper figure of 3.06 in the brief had already been corrected there.
- That taking Shadow sets aside the even split and the adding of the two arms; and that the records' hidden information is defined from each place's two cells and is untouched by the landing.
- In a scratch test with a field inside the cone, a surface that sharpens as it absorbs gave one resting state from every start, and one that softens gave outcomes that depend on the start. That is the pattern Track 2 proves for its own model: reflection that does not fall as the inside fills gives one state; two states need it to fall.

## 12. The chat archive

The archive (`COMPLETE_CHAT_FOUNDING_ARCHIVE.zip`) was read as the brief asked: its README, intellectual history, the theoretical foundations, the synthesis, and the transcript turns relevant to each track. Three things its own notes say bear on how the brief describes it.

- The formula for a portable world unit, U = (T, M, σ, ∂M), is the assistant's, in Turn 16. The archive's lineage note says the user is the source of the composition (gauge, fluid, portable vacuum, non-invertible symmetry, axiom, ensembles, Wolfram, Levin, quantum) and the assistant the source of most of the citations and of the refusals that keep each import from being declared a law.
- The archive states a rule against carrying success across: a sound toy vacuum does not raise the probability of any social hypothesis. Its own list of limits includes "Ontology is not evidence".
- Its open question 6 is whether D(t) predicts beyond the stacked forecast. That was not tested here. What was tested, in one fixture, is whether D warns of a switch, and it did not.

Where this work meets the archive's formal objects: the Hodge split of Turn 13 (Track 1's dictionary, and Track 4's strain); the non-invertible symmetries of Turn 14 (the fold identity, which turns out to be empty); sociohydrodynamics, Turn 18 (Track 4 Part B; the paper's equations were looked up by the orchestrating session from arXiv 2312.17627, the one outside lookup made in this job); Levin, Turn 23; the disagreement D(t), Turns 19 and 20, and predictive sufficiency, Turn 25 (Track 5).

## 13. How this was made and checked

1. **Read.** The archive; `theory/CURRENT-POSITION.md`; approvals W-082 to W-104; the twelve ledger rows named in the brief; the Lean modules and candidate records each track needed. All read-only.
2. **Derive.** Nine agents, one bounded piece each, every claim proved or checked by a script: 359 checks. The orchestrating session re-ran all nine.
3. **Break.** Twelve independent reviewers. Nine wrote their own checks before reading the owners' scripts, planted 81 deliberate errors in copies of the scripts (58 were caught at first), and one rebuilt the trunk blind from the records. Three read the documents against Will's own sentences. Result: no blocking fault, 45 major and 91 minor findings.
4. **Repair.** Six finalisers acted on every finding and recorded each in a review log at the end of its document. Every planted error that had slipped through is now caught by a check. Final scripts at that point: 443 checks.
5. **Recheck.** Six fresh reviewers rechecked only what changed after review (see the note at the end of this section).
6. **The orchestrating session's own checks**, in `../work/orchestrator/`: the invisible-pattern counts in exact arithmetic for 3 to 8 bands; the d'Alembert identity; the fold algebra with and without the half place; the reflected-share formula against its own integration; a from-scratch rebuild of the trunk's thresholds; the round-trip spectra and the fine-cut two-point values the reviewer had not checked; the Lean file compiled.

Limits. No symbolic algebra system was available and none was installed: exact claims use rational arithmetic, the rest floating point with stated tolerances. Subagents ran on Opus, per Will's standing word. Lean was used for one identity only. Everything round the axis in Track 1 is open. The wave pictures of Tracks 2 and 3 are candidates; nothing ties them to the records' trunk except where a section says so.

**The recheck, and what was done after it.** Six fresh reviewers rechecked only what had changed after the first reviews. All six found the revisions sound in substance, and every new number they rebuilt was right. They asked for 56 residual fixes: 11 major, all of them sentences in the plain-words sections that said more than the evidence, and 45 minor. They planted 36 further errors, of which 29 failed a check.

The orchestrating session applied the residual fixes itself: 51 wording corrections across the six documents, and tighter or new assertions in the scripts so that numbers quoted in the text are pinned by a check (Track 3 gained one check and now has 87). One fix was deliberately not made: the trunk module is kept byte for byte as the blind rebuild confirmed it, and the superseding wording is stated in its document instead. The seven planted errors that had still passed were planted again, and all seven now fail; one of them only after a tolerance was tightened from 0.005 to 0.003, chosen knowing both numbers. All six scripts were then re-run: 444 of 444 checks pass.

These last edits by the orchestrating session were not themselves independently reviewed. Each document's recheck log lists every residual finding and what was done about it.

## 14. Files

In this folder (`session-22fdf85b/`):

| File | What it is |
|---|---|
| `00_EXECUTIVE_BREAKTHROUGHS.md` | this synthesis |
| `01_DEC_HODGE_SHADOW_KERNEL.md`, `track1_verify.py`, `ShadowKernel.lean`, `leanc.sh` | Track 1 |
| `02_COUPLED_CONE_INTERFACE.md`, `track2_verify.py` (runs `track2_partA_analysis.py`, `track2_partB_fixtures.py`) | Track 2 |
| `03_VORTEX_VACUUM_SUPERRADIANCE.md`, `track3_verify.py` (runs `track3_partA_binding.py`, `track3_partB_rotation.py`) | Track 3 |
| `04_SOCIOHYDRO_LEVIN_AGENTS_L2.md`, `track4_verify.py` (runs `track4_partA_agents.py`, `track4_partB_memory.py`) | Track 4 |
| `05_PREDICTIVE_SUFFICIENCY_DT.md`, `track5_verify.py` (with `track5_lib.py`, `track5_exp.py`, `track5_sweeps.py`) | Track 5 |
| `06_TRUNK_REBUILD_BOTH_LANDINGS.md`, `trunk_rebuild_verify.py`, `trunk_model.py` | the rebuilt trunk, used by Track 5 |
| `reviews/` | the twelve first-round reviews and the six rechecks |
| `README.md` | how to run |

To run a script: `/Users/will/Developer/obelisk/package/.venv/bin/python -B <script>` (numpy and scipy only; `-B` keeps Python from writing cache files into the repository's virtual environment). Each prints one line per check and a summary, and exits non-zero if any check fails. To recompile the Lean file: `sh leanc.sh ShadowKernel.lean` (plain `lean` against the repository's prebuilt library; it writes nothing there).

Elsewhere under the parent folder: `work/` (the first-round pieces, the finalisers' scratch, the orchestrating session's checks), `checks/` (the reviewers' own scripts and planted-error copies), `shared/` and `lean_scratch/` (originals of the module and the Lean file), `_archive_extracted/` (the archive's text).
