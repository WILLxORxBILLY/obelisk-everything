# The records' trunk rebuilt with both landings, and the surface round trip

Checked numbers show the arithmetic is right; they do not show that any model here is Will's theory. Everything here is candidate mathematics; nothing is adopted.

Agent-written scratch of 2026-11-14, unfiled (no tracker issue, by design of this job), outside the repository, revised after independent review (an arithmetic review with a blind rebuild and planted errors, and a premise review against Will's own sentences).

**Standing of what follows.** This is a rebuild of the records' trunk (record C-080, with the reply of C-079), plus candidate Shadow landings added to it. The facts below are facts about the records' rules and about candidate encodings added to them, not facts about the world and not Will's theory. In the trunk the surface bands keep stores. That is the records' encoding. W-098 records his acceptance, in the session's wording, of "stores that respond to arrivals per unit of surface". A surface that stores is also a picture he has objected to as a picture of his theory. This piece studies it deliberately, as the records' instrument, and decides nothing about it. The store law, the answer law and the shared-out reply are the records' encodings, not his choices.

**Shadow.** "Shadow" is the agents' reading of a what-if of Will's (2026-11-10: "what if we consider each cell itself to actually be a cone unto itself? ... and the region of the surface that its shadow casts to be the boundaries of its interpretation"). The agents read it as a landing of a place's sending over the stretch of surface between its two cast points. It is not a ruling. It departs from W-100's approved sentence, which has the points "cast a 90 degree angle straight down and straight across to reach two points on the cone", and from W-098's even split between the two arms. The Two-points landing encodes those two. Nothing here decides between the landings. Each Shadow profile below is a free choice that neither the geometry nor anything Will has said fixes. The three are reported side by side.

**His words used here.** W-097 is "Yes, it adds them" (the surface adds up what arrives by the two arms; the label of a reply button). W-098 carries the trunk choices for the formal records: the count all the way round the centre line, stores that respond to arrivals per unit of surface, and an even split between the two arms. These are the session's words, which he accepted ("Ok I accept your objections."). W-099's sentence on the surface and the top point is quoted, as pasted, in the section on arrivals per unit of surface and W-099.

**Names used across the pieces.**

| name here | what a place does with its sending | conserving |
|---|---|---|
| Two points | half lands where the arm straight down meets the surface, half where the arm straight across meets it (the records' landing, W-097 with W-098's even split) | yes |
| length-even (Shadow) | spread over the stretch between the two cast points, evenly per unit of slant length | yes |
| area-even (Shadow) | spread over the stretch, evenly per unit of surface area | yes |
| angle-even (Shadow) | spread over the stretch as rays spread evenly in planar angle between the two arms, inside one meridian slice | yes |
| flat profile | every band the stretch meets receives the whole sending (T1's "flat Shadow"); for the round-trip analysis only | no |

A lattice place stands for a small cell of continuum places. How its stretch is shared among the bands is a further convention. Three are compared: **cell average** (the module's: the row is the average landing over the cell), **cell centre** (the stretch of the cell's centre point, overlapped exactly with the bands) and **inclusive bands** (every band from the across band to the down band, weighted equally or by band area).

## In plain words

**What holds.** Built only from the Lean definitions, the rebuild gives back the records' own numbers. Two independent rebuilds agree with it, the reviewer's blind rebuild and the orchestrator's small rebuild, and so does the records' own run log, which has the same least gain (the smallest gain at which something can rest lit rather than silent) on four bands to six decimals. With Two points, at uptake 1 and loss 0.75, the least gain on 6, 12, 24, 48 and 72 bands is the first sequence the brief reports. It keeps falling as the surface is cut finer, toward 2. It is proved never to exceed a bound that itself falls to 2. The reason is plain. The band next to the top point A is fed by a whole column of places but is very thin, so per unit of its surface it is landed on more and more thickly. A faint lit state can then live on that one band alone, at a smaller and smaller gain. The store of 0.89 on that band, which the brief reports, is the value on 48 bands at the threshold.

Under every Shadow profile the least gain settles as the surface is cut finer: near 2.941 for length-even, 2.982 for area-even and 2.919 for angle-even. At the brief's two-decimal precision all three lie in its range "between 2.92 and 3.06". The angle-even value sits at the lower end, about a thousandth below 2.92 at four decimals. No profile comes near 3.06. Where the lit state's stores crest depends on the profile: at one and a half times the least gain on 48 bands, about a sixth of the way down for length-even, a third for angle-even, and close to halfway for area-even. Under length-even the stores are nearly level from A down to a fifth of the way, while under area-even the band next to A empties as the cut is refined. The round trip that the trunk itself uses balances its books exactly under every landing that keeps the total sent: it amplifies nothing. The threshold is not set by any round-trip value, because at silence a store holds nothing and sends nothing back. The lit state appears suddenly, at a finite size.

**What failed.**
- The brief's second reported sequence (2.86 on 12 bands, 2.53 on 48) is not reproduced.
- The brief's report that under Shadow arrivals per unit of surface fall to nothing toward A holds only for area-even. Length-even and angle-even arrive at A with finite, nonzero thickness.
- Three conjectures of the orchestrating session about the round trip hold only in part.
  - That the two-point round trip has no limiting largest value is true all the way round the axis, but false in a flat slice, where the value is exactly one half on every cut.
  - The picture of "a multiplier plus a rank-one part" holds only in the flat slice.
  - That every Shadow top pattern is zero at A and peaks halfway holds only in the flat slice.
- My own first statement that the least gain heads for 2 was too broad. It holds at uptake 1 and loss 0.75. When the loss is small against the uptake the least gain stays well below 2 on every cut, as the reviewer showed.
- My first statement that Shadow settles "at second order in the cut" belongs to the cell-average convention, not to Shadow. Another convention settles at first order and gives lattice values that differ by up to 0.04 on 12 bands. Every convention tried heads for the same limits.
- My first claim that the lattice band feeds equal the continuum ones was too strong. They differ by a small fixed amount per band, which comes from the records' weight for the half places on the diagonal. That amount is visible near A: 3% on the band next to A under area-even on 24 bands, 2.4% on 96.
- My first reading of the brief's range as refuted by the angle-even value was over-read, and is withdrawn.

**What is open.** It is not proved that the two-point least gain tends to exactly 2 at uptake 1 and loss 0.75, or what it tends to in general. It is not proved that the Shadow least gains converge; that rests on numbers up to 96 bands. Which Shadow profile and which convention, if any, is right is open. Nothing Will has said fixes them, and near A the answers differ. What "L1" denotes in W-099 is his and open. Two readings of that sentence are set out below without choosing.

## Claims

| id | statement | status | picture | checks |
|---|---|---|---|---|
| R0 | The rebuild reproduces the run record's nine least gains (four decimals, `records/runs/20261113-reply-conservation/RESULTS.md` line 86; C-079 gives them to two), C-079 item 2's feed and factor closed forms, C-080 T7's 1:6:3 count, and `lit_shape.log` | checked | P1 | A1-A6, A4b |
| R0b | Independent confirmations: the reviewer's blind rebuild; the orchestrator's mini rebuild; the module's two-point least gain on 4 bands at uptake 1, loss 1 is 3.340895, as in `least_gain.log` line 5 | checked | P1 | A7, B1b, X2 |
| R1 | Two points, uptake 1, loss 0.75: least gain on 6..72 bands = the brief's first reported sequence; the second is not reproduced | checked | P1 | B1, B1-NEG |
| R2 | Two points: least gain ≤ 2 + 4√(λ/(κn)) on every lattice (gathered sub-solution); informative (below the proved upper end) from 6 bands on at κ = 1, λ = 0.75 | proved and checked | P1 | B3, B4, B4b |
| R3 | Two points, κ = 1, λ = 0.75: the least gain falls toward 2 (checked to 96 bands). In general its limit, if it exists, is at most min(2, 1 + 2√(2λ/κ)); "heads for 2 at all parameters" is false | upper bound proved; limit open; the general claim refuted | P1 | B3, B5, B5-NEG |
| R4 | For any conserving landing with every band fed, with the shared-out reply: 1 + 2√(λ/(κ max c)) ≤ g* ≤ 1 + 2√(λ/(κ min c)), c_k = feed_k/area_k; the gains with a lit rest contain every gain above g*; every lit rest has max sending ≥ λ/(κ max c (γ−1)) | proved | P1 | B2, C2-* |
| R5 | Shadow least gain settles as the cut is refined, to 2.9412 (length-even), 2.9819 (area-even), 2.9188 (angle-even), ±1e-4, by Richardson extrapolation assuming second order, which is pinned by the estimated order 1.93-1.98 and by Aitken's limit | checked (convergence itself not proved) | P2 | C1-*, C5-* |
| R5b | The overlap convention changes the lattice values (by up to 0.040 on 12 bands) and the order (cell average and cell centre second, inclusive bands first), not the limits (within 1e-4 and 5e-4) | checked | P2 | X1, X2 |
| R6 | The brief's "Shadow settles between 2.92 and 3.06": holds for all three profiles at its two-decimal precision; angle-even is 0.0012 below 2.92 at four decimals; no profile comes near 3.06 | checked | P2 | C3, C3b, C4 |
| R7 | Two points: lit state gathered on the band next to A; store there at the fold ≈ 1/(1+√(λ/(κn))) (0.889 on 48 bands, the brief's "0.89") | checked | P1 | D1, D2 |
| R8 | Shadow, cell average, 1.5 g*, 48 bands: stores, arrivals per unit of surface and sending crest near where level sending is counted most thickly (0.17 / 0.45 / 0.32 of the way); largest store 0.822 / 0.804 / 0.817 | checked | P2 | D3, D4 |
| R8b | Length-even: store nearly level from A to 0.2 of the way (0.812 on the band next to A against a crest of 0.822; 0.814 under cell centre); area-even: the band next to A empties as the cut is refined (0.579, 0.450, 0.316, 0.200 on 12..96 bands); under inclusive bands the length-even crest moves onto the band next to A | checked | P2 | D5, D6, D7 |
| R9 | Per unit of surface, level sending gives c(ρ): two points (1+ρ²)/(4ρ); length-even ρ∫_ρ^1 −ln(1−t)/t³ dt → 1; area-even (1+ρ)ln(1+ρ) − (1−ρ)ln(1−ρ) − 2ρ ln 2ρ → 0; angle-even → 2/π; flat profile (1−ρ²)/2 | proved (closed forms, limits) and checked | P2 | E9c, E10, E10b |
| R9b | Lattice band feeds under cell average equal the continuum band integrals when the diagonal half places carry their exact weight; with the records' weight they are smaller by exactly 1/(12n³) per band | proved (algebra) and checked | P2 | E9 |
| R10 | The brief's "under Shadow arrivals per unit of surface fall to zero toward A" | refuted for length-even and angle-even; true for area-even | P2 | E10 |
| R11 | Flat slice, two points: surface round trip = ¼I + (1/(4n))J, largest value exactly ½ on every lattice | proved and checked | P3 | E1, E1-NEG |
| R12 | Round the axis, two points: diagonal = c_k/2 + 1/(4n); largest value ≥ (n²+1)/(4n) → ∞; not "multiplier plus rank one" | proved and checked | P3 | E2, E2b |
| R13 | Flat slice, flat profile: kernel min(ρ,ρ′)(1−max(ρ,ρ′)), values 1/(mπ)², patterns sin(mπρ) | proved and checked | P3 | E3, E4 |
| R14 | Round the axis, flat profile: Green's function of −(2ρ²/(1+ρ²) u′)′ = μρu, top value 1/μ₁ = 0.19553, top pattern peaks at A | proved (kernel, equation, peak) and checked (value) | P3 | E5 |
| R15 | Round the axis, length-even: kernel (m/ρ) ln((1−m)/(M−m)); Hilbert-Schmidt; top pattern nonzero at A | kernel and HS proved; value and peak checked | P3 | E6, E7, E7-NEG |
| R16 | Every conserving Shadow round trip (both weightings) is Hilbert-Schmidt, hence compact | proved; convergence of the top value checked | P3 | E6 |
| R17 | "Every Shadow top pattern is zero at A, peaks halfway" | true in the flat slice (area-even peaks at 0.565); refuted round the axis for flat, length-even and angle-even | P3 | E7, E7-NEG |
| R18 | For every conserving landing, the trunk's own shared-out round trip on amounts has column sums one and largest value 1; it fails for the non-conserving flat profile; the linear part at silence is zero | proved and checked | P1 | E8, E12 |
| R19 | W-099 under each landing, on two readings that are not his | proved and checked | P1, P2 | E10, E11 |
| R20 | run(): the continuous-time law agrees with an independent integrator under unequal place rates; top run ends at the greatest rest, silence stays silent, order kept, below g* ends silent | checked | P1 | G1-G7 |
| M1 | `trunk_model.py` (unchanged): places, landing (five kinds), resting map, greatest_rest, least_gain, run, surface_round_trip | rebuild of the records (Two points); candidate definition (Shadow kinds, cell-average convention) | P1, P2 | all |

**Pictures.**
- **P1 (the trunk with Two points).** What is spread over the space is amounts: each place outside the cone sends an amount. Nothing moves between places. A place's sending lands on the surface, half at each of its two cast points. Each surface band keeps a store that reads how thickly it is landed on per unit of its surface. The band sends back a share, divided among the places that fed it, and each place answers what it hears, relaxing in time toward its answer. The cone receives, stores and replies. A itself is the cone's top point.
- **P2 (the trunk with Shadow).** P1 with a single change: a place's sending is spread over the whole stretch of surface between its two cast points, by one of the three profiles.
- **P3 (the surface round trip).** A pattern on the surface, read per unit of surface, goes to the places that land on each band. The places send it back by the same landing, and the result is read per unit of surface again. This is a surface-to-places-to-surface operator in the amounts picture, without stores and without the answer law. Its patterns are patterns over the surface bands. It is studied in a flat slice (places even in area within one meridian half-plane) and round the axis (the trunk's weights).

## Results

### M1, the rebuild

**Plain picture.** P1 and P2. Only the landing changes between Two points and Shadow.

**Statement (Lean governs; module `trunk_model.py` in this folder, unchanged).**
- *Places and weights.* The places are `ConeSwitch.Place n`, the pairs (i, j) with j ≤ i: i is the down cell and j the across cell. Weights come from `RoundTheAxis.vol`/`volP`: a = tri(i,j)·mid(i)/n². The band area is `RoundTheAxis.area`, mid(k)/n. Here tri is 1 below the diagonal and ½ on it, and mid(k) = (k+½)/n.
- *Landing and system.* The two-point table is `ConeSwitch.castK` at p = ½. The system is `ReplyConservation.countSys` with M = K, a = volP, ω = area (`Trunk.trunk` = `densSys n (1/2)`).
- *The laws.*
  - store reading: I_k = Σ_x a_x K_xk e_x / area_k;
  - resting share: σ_k = κI_k/(κI_k+λ);
  - reply: shared out, b_x = Σ_k K_xk σ_k A_k / feed_k, with A_k = area_k I_k and feed_k = Σ_x a_x K_xk;
  - answer: γb/(1+b).
- *Continuous time* (`WholeSystemFlow.field`): de_x/dt = τ_x(γφ(b + f) − e_x), and dσ_k/dt = κ(1 − clamp01 σ_k)I_k − λσ_k.
- *General landing.* For a general K this is C-079's general medium, "A reply R k sent back by cell k reaches place x as K x k · w k · R k", with the shared-out weight w k = 1/feed k.

**Cell-average convention (candidate).** A lattice place is a cell of continuum points (r, D). Its row of K is the average of the exact continuum landing over that cell, weighted as places are weighted (by r round the axis). Applied to Two points it gives castK exactly. The module's tables agree with an independently written cell average to 4·10⁻⁷ (C0d). Every conserving row sums to one (C0).

**greatest_rest and least_gain** are described in the module's docstring. The monotone iteration runs from the top with Newton polishing, and the dark certificate is R4's bound. Bisection runs inside R4's proved bracket. No test was undecided. The module's docstring still describes the angle-even profile as even in angle "inside the place's 90 degree cone". That is the first version's wording and is superseded here: the profile is even in planar angle between the place's two arms, in one meridian half-plane, and it is a free choice. The module file is left byte for byte as the blind rebuild confirmed it.

### R0 and R0b, calibration and three independent confirmations

**Plain picture.** Before anything new, the rebuild must give back the records' own numbers, and other people's rebuilds must agree with it.

**Checked.**
- *The run record.* At uptake 1, loss 1, even split, on 1, 2, 3, 4, 6, 8, 12, 16 and 24 rings the rebuild gives 3.82843, 3.44584, 3.36640, 3.34090, 3.32494, 3.31946, 3.13334, 2.98887 and 2.81194. The four-decimal list in `records/runs/20261113-reply-conservation/RESULTS.md` line 86 has 3.8284, 3.4458, 3.3664, 3.3409, 3.3249, 3.3195, 3.1333, 2.9889 and 2.8119, a largest difference of 4.4·10⁻⁵ (A4). These round to C-079's two-decimal list (A4b). One ring gives 1 + 2√2 (A5).
- *Exact closed forms.* In exact fractions, the feed equals C-079 item 2's closed form on every band for n ≤ 12 (A2). The counting factor is n/2 at A and ½ at the rim (A3).
- *Place count and run log.* The 1:6:3 count holds (A1). The records' `lit_shape.log` values are reproduced (A6).

**Three independent confirmations.**
1. *The reviewer's blind rebuild* (`checks/f0_blind_trunk.py`, written before the module was read). It calibrates on the nine values, and its Two-points values 3.02361, 2.97828, 2.70249 and 2.49895 on 6 to 48 bands agree with the module's to 5·10⁻⁶ (B1b). Its Shadow values under the cell-centre and inclusive conventions agree to 6·10⁻⁶ (X2).
2. *The orchestrator's mini rebuild* (`work/orchestrator/orch_trunk_check.py`, cell-centre stretches, bisection to 2·10⁻⁴; the values are printed when it runs, about 3 s, and no log of them is kept). It gives 3.0236, 2.9784 and 2.7026 for Two points on 6, 12 and 24 bands. It gives 2.9495, 2.9434 and 2.9418 for length-even and 2.9934, 2.9850 and 2.9828 for area-even on 12, 24 and 48 bands. These agree with the module, and with the cell-centre tables built here, to 1.8·10⁻⁴, inside its bisection width (B1b, X2).
3. *The records' own run log.* At uptake 1 and loss 1 the module's two-point least gain on 4 bands is 3.34089497. `records/runs/20261113-reply-conservation/least_gain.log` line 5 records "least gain 3.340895" (A7).

C-080 states no float least gains. Its own numbers concern the ring diffusion, which the trunk does not use, and apart from the 1:6:3 count they were not rebuilt.

### R1 to R3, Two points at uptake 1, loss 0.75

**Plain picture.** Cut the surface finer, and the band next to A gets thinner while still being fed by a whole column of places. Per unit of its surface it is landed on more and more thickly, so its store fills easily. A faint lit state can then live on that one band alone, at a smaller gain, and the finer the cut the fainter and cheaper it is.

**Numbers (checked, B1, B5).**

| bands | 6 | 12 | 24 | 48 | 72 | 96 |
|---|---|---|---|---|---|---|
| least gain | 3.02362 | 2.97828 | 2.70249 | 2.49895 | 2.40780 | 2.35331 |
| brief, first report | 3.02 | 2.98 | 2.70 | 2.50 | 2.41 | |
| brief, second report | 3.02 | 2.86 | 2.70 | 2.53 | 2.41 | |
| gathered bound 2 + 4√(λ/(κn)) | 3.41421 | 3.00000 | 2.70711 | 2.50000 | 2.40825 | 2.35355 |

**R2 (proved).**
1. Send q on every place whose across cell is band 0 (the column, with the diagonal place), and nothing elsewhere. The feeders of band 0 are exactly these places, so A₀ = q·feed₀, and σ₀ = κc₀q/(κc₀q+λ) with c₀ = n/2.
2. A column place hears at least ½σ₀q, and the diagonal place hears σ₀q. So the column sending is a sub-solution once γ ≥ 2 + q + 2λ/(κc₀q).
3. Minimising over q gives 2 + 4√(λ/(κn)). A lit rest exists there by Knaster–Tarski on the order interval. ∎

B4 checks the sub-solution directly. The bound is informative only from 6 bands on at these parameters: for n ≤ 5 it lies above the proved upper end 3.4495 (B4b). At 96 bands the least gain lies 1.0·10⁻⁴ of U below U, and 0.07% of U − 2 below it (B3).

**R3.** At uptake 1 and loss 0.75 the least gain falls on every cut tried, and its slack below U, as a share of U − 2, falls from 0.0065 to 0.0007 between 24 and 96 bands. So numerically it falls toward 2. That the limit is exactly 2 is open: no matching lower bound is proved.

In general, two upper bounds are proved: U(n) → 2 for all parameters, and the upper end 1 + 2√(2λ/κ) on every lattice (C-079 item 4). So the limit, if it exists, is at most min(2, 1 + 2√(2λ/κ)). The claim that it heads for 2 whatever the uptake and loss is **false** (B5-NEG). The reviewer's counterexamples were verified:
- uptake 1, loss 0.1: 1.7596, 1.7565 and 1.7563 on 6, 24 and 96 bands, under the upper end 1.8944;
- uptake 8, loss 0.09: 1.2585, 1.2576 and 1.2575, under the upper end 1.3000.

**R4 (proved).** Let K ≥ 0 have rows summing to one, and let every band be fed (feed_k > 0; checked for every landing used, C2-*). Take a resting state with largest sending E.
1. A_k/feed_k ≤ E and I_k ≤ E·M, with M = max c. So b ≤ E·κME/(κME+λ), and the answer gives E ≤ γ·H/(1+H) with H that bound.
2. Rearranged: λ ≤ κME(γ − 1 − E). This gives both the dark certificate E ≥ λ/(κM(γ−1)) and γ ≥ 1 + 2√(λ/(κM)).
3. For the upper end, the level q = √(λ/(κ min c)) is a sub-solution once γ ≥ 1 + 2q. A fixed point in [q, γ] then follows by Knaster–Tarski.
4. A lit rest at γ₁ is a sub-solution at every γ₂ > γ₁, so the gains with a lit rest contain every gain above g*. Whether g* itself has a lit rest is not argued, and bisection does not need it. ∎

### R5, R5b and R6, Shadow least gains

**Plain picture.** Under Shadow a place far from A lands part of its sending near A, but only a slice of a long stretch. Per unit of surface the band next to A is no longer landed on more thickly as the cut is refined. Nothing on the surface grows with the cut, so the least gain stops moving.

**Numbers (checked; uptake 1, loss 0.75).**

| profile, convention | 12 | 24 | 48 | 96 | difference ratios | limit |
|---|---|---|---|---|---|---|
| length-even, cell average | 2.949365 | 2.943289 | 2.941723 | 2.941325 | 3.88, 3.94 | 2.94119 |
| area-even, cell average | 2.992147 | 2.984574 | 2.982584 | 2.982076 | 3.81, 3.91 | 2.98191 |
| angle-even, cell average | 2.927613 | 2.921087 | 2.919405 | 2.918979 | 3.88, 3.96 | 2.91884 |
| length-even, cell centre | 2.94932 | 2.94332 | 2.94174 | 2.94133 | 3.79, 3.90 | 2.94119 |
| area-even, cell centre | 2.99329 | 2.98496 | 2.98269 | 2.98210 | 3.68, 3.84 | 2.98191 |
| angle-even, cell centre | 2.92657 | 2.92082 | 2.91934 | 2.91896 | 3.87, 3.96 | 2.91884 |
| length-even, inclusive bands | 2.97359 | 2.95827 | 2.95004 | 2.94571 | 1.86, 1.90 | 2.94139 (first order) |
| area-even, inclusive bands | 3.03183 | 3.00854 | 2.99569 | 2.98893 | 1.81, 1.90 | 2.98216 (first order) |

**R5 (checked).**
- *The limits.* They are Richardson extrapolations from 48 and 96 bands assuming second order: 2.9412, 2.9819 and 2.9188, each ±1·10⁻⁴.
- *The order is pinned* (C5-*). The estimated order is 1.93 to 1.98. The same extrapolation from 12, 24 and 48 bands agrees to 1·10⁻⁵, and Aitken's limit, which assumes no order, agrees to 1·10⁻⁵.
- *All three lie inside R4's proved bracket* (C2-*).
- *Existence is not proved.* That the least gains converge rests on these numbers.

**R5b (checked, X1).** The convention for how a stretch overlaps the bands changes the lattice values and the order of convergence, not the limits, as far as checked. Cell average and cell centre agree to 1.2·10⁻³ (largest at 12 bands, area-even) and to 4·10⁻⁵ at 96 bands, and both settle at second order. Inclusive bands differ by up to 0.040 at 12 bands and settle at first order. Its first-order extrapolations land within 2.5·10⁻⁴ of the cell-average limits.

**R6 (checked).** The brief's range "between 2.92 and 3.06" is given to two decimals. At that precision all three limits lie in it: 2.94, 2.98 and 2.92 (C3). The angle-even limit, 2.9188, rounds to 2.92. At four decimals it is 0.0012 below 2.92. Its values on 12 and 24 bands, 2.9276 and 2.9211, are above 2.92 (C3b). A margin finer than the claim's own precision is not a refutation, and none is claimed. No profile comes near 3.06: the largest limit, 2.9819, is 0.078 below it (C4). Which profile, if any, produced the brief's 3.06 is not known.

### R7, R8 and R8b, where the lit state sits

**Plain picture.** Under Two points, the lit state at the threshold is a faint ring at A. The stores elsewhere are near zero and the sendings are small. Under Shadow it is a broad swell. Its crest sits roughly where a level sending would land most thickly per unit of surface, and where that is depends on the profile.

**Two points (checked, D1, D2).** On 48 and 96 bands, at the fold, at 1.01 g* and at 1.5 g*, the store, the arrivals per unit of surface and the largest sending all peak on the band next to A or at the diagonal place there. At the fold that band's store is 0.8890 on 48 bands and 0.9188 on 96. The gathered formula 1/(1+√(λ/(κn))) gives 0.8889 and 0.9188. The brief's "0.89 at the apex band" is the fold value on 48 bands; at 1.01 g* it is 0.916.

**Shadow, per profile and per quantity (cell average, 48 bands, checked).**

| profile | gain | store crest (where, value) | store on band next to A | arrivals per unit of surface: crest, band next to A as share of crest | largest sending (place) |
|---|---|---|---|---|---|
| length-even | fold | 0.135, 0.618 | 0.603 | 0.135, 0.94 | 1.20 at r = D = 0.094 |
| length-even | 1.5 g* | 0.177, 0.822 | 0.812 | 0.177, 0.93 | 3.19 at r = D = 0.156 |
| area-even | fold | 0.427, 0.575 | 0.099 | 0.427, 0.08 | 1.13 at r = D = 0.385 |
| area-even | 1.5 g* | 0.448, 0.804 | 0.316 | 0.448, 0.11 | 3.22 at r = D = 0.427 |
| angle-even | fold | 0.281, 0.603 | 0.496 | 0.281, 0.65 | 1.14 at r = D = 0.240 |
| angle-even | 1.5 g* | 0.323, 0.817 | 0.743 | 0.323, 0.65 | 3.15 at r = D = 0.302 |

- *The crests.* At 1.5 g* the store crests lie within one band of where level sending is counted most thickly per unit of surface: 0.172, 0.448 and 0.320 (D3). This holds exactly only for a level sending, and the lit state is not level, so the match is checked, not proved. In each profile the largest sending is at a place on the diagonal, close to the crest.
- *Length-even (D5).* The store is nearly level from A down to 0.2 of the way. At 1.5 g* on 48 bands it is 0.812 on the band next to A against a crest of 0.822, a spread of 0.0105 over that stretch. Under the cell-centre convention the band next to A holds 0.814 (D7). Area-even, by contrast, spreads by 0.447 over the same stretch.
- *Area-even (D6).* The band next to A empties as the surface is cut finer: 0.579, 0.450, 0.316 and 0.200 on 12, 24, 48 and 96 bands at 1.5 g*, while the crest stays at 0.804.
- *Near A the convention matters (D7).* Under inclusive bands the length-even crest moves onto the band next to A. That band is then counted nearly twice as thickly as the continuum gives (1.90 on 48 bands, D7; 1.94 and 1.97 on 96 and 192 bands in an exploratory run; the continuum gives 1). So the convention can change the shape of the lit state near A even where it barely changes the least gain.
- *Against the brief.* Its "one third to halfway down, 0.82" fits angle-even (a third) and area-even (close to halfway), with crests of 0.80 to 0.82. Length-even crests about a sixth of the way down. The three are reported side by side; none is preferred.

### R9, R9b, R10 and R19, arrivals per unit of surface from a level sending, and W-099

**Plain picture.** Send the same amount from every place, and measure how thickly it lands per unit of surface along the cone, from A to the rim.

**Statement (proved; checked E9c, E10, E10b).** In the continuum, with constants dropped as in the records (places weighted by r dr dD, bands by ρ dρ): c(ρ) = (1/ρ)∫∫_{0≤D≤ρ≤r≤1} r·k(ρ; r, D) dD dr, where k is the landing density in ρ. The inner integrals give the following.
- *Two points:* (1 + ρ²)/(4ρ), which is C-079's (q²+n²−¼)/(4nq) at ρ = q/n. It is unbounded toward A.
- *Length-even:* k = 1/(r−D), so c = (1/ρ)∫_ρ^1 r ln(r/(r−ρ)) dr = ρ∫_ρ^1 −ln(1−t)/t³ dt → **1**.
- *Area-even:* k = 2ρ/(r²−D²), so c = ∫_ρ^1 ln((r+ρ)/(r−ρ)) dr = (1+ρ)ln(1+ρ) − (1−ρ)ln(1−ρ) − 2ρ ln 2ρ → **0**, like 2ρ ln(1/ρ).
- *Angle-even:* the leading term gives **2/π**.
- *Flat profile:* (1 − ρ²)/2 → ½.

The closed forms agree with a direct nested integration of the landing density to 2·10⁻¹³ at ρ = 0.05, 0.2, 0.5 and 0.8 (E9c). The maxima are 1.098 at 0.172 (length-even), 0.962 at 0.448 (area-even) and 1.075 at 0.320 (angle-even).

**R9b (proved and checked, E9).** Under the cell-average convention, a band's lattice feed equals the continuum integral of c(ρ)ρ over the band (to 1.1·10⁻⁷, the module's cell quadrature, on every band of 24 and 96) once the half places on the diagonal carry their exact weight (i + ⅔)/(2n³). The records' weight, tri·mid(i)/n², gives them (i + ½)/(2n³). Those half places land wholly on their own band, so with the records' weights every band's feed is smaller by exactly 1/(12n³). Relative to the band's feed this is largest next to A: 0.7% for length-even, 3% for area-even and 0.9% for angle-even on 24 bands. My first statement, that feeds equal the continuum integrals, was checked on one band only and was too strong.

**R10.** The brief's "under Shadow arrivals per unit of surface fall to zero toward A" is **refuted** for length-even (tends to 1) and angle-even (tends to 2/π). It is true for area-even.

**R19, W-099.** Will's pasted words: "The receiving surface runs all the way up to A as a punctured cone (L1 > 0 approaching 0 with no arbitrary cutoff distance), while the top point A itself (L1 = 0) remains the strict vacuum state that nothing lands on or moves into." What "L1" denotes there is left open by that row's record and is his. Reading 1 takes "L1 > 0 approaching 0" as distance to A along the surface. Reading 2 takes it as how thickly the surface is landed on per unit of surface near A. Both are the agents' readings, and neither is his.
1. *Nothing lands on the point A.* This holds under every landing here by itself. The amount landing within distance ε of A tends to 0. At ε = 10⁻³ it is 2.5·10⁻⁴ under Two points and below 10⁻⁶ under Shadow (E11).
2. *Per unit of surface, the landing fades to nothing approaching A.* This holds only for area-even. Two points diverges. Length-even tends to 1 and angle-even to 2/π. If this reading held, the two-point landing with per-unit-of-surface counting would conflict with it. The fall of the two-point least gain (R2, R3) comes from exactly the band next to A, whose thickness per unit of surface grows without bound.

The surface running up to A with no cutoff is built into every landing here, because the bands reach all the way to A.

### R11 to R17, the surface round trip

**Plain picture.** P3. Put a pattern on the surface, let it reach the places that land on each band, let them send it back, and see what pattern comes back per unit of surface. A pattern that keeps its shape is a top pattern. How much it grows on each trip is the largest value.

**Matrix.** S = diag(1/area)·Kᵀ diag(a) K (`surface_round_trip(per_area=True)`; for Two points, `RoundTheAxis.latA3` round the axis and `ConeSwitch.latA` in the slice). Eigenvalues come from the symmetric form. For the flat profile the values are divided by n².

**R11, flat slice, Two points (proved; E1).** `latA_eq` at p = ½ gives S = ¼I + (1/(4n))J. The eigenvalues are ½ (the level pattern) and ¼ (n − 1 times), on every lattice. So the orchestrating session's "the largest value is not a number that converges" is **false in the slice** (E1-NEG). In the continuum the operator is ¼I plus a rank-one part: not compact, but its largest value converges.

**R12, round the axis, Two points (proved; E2, E2b).** The diagonal is S_kk = c_k/2 + 1/(4n) exactly. So S_00 = (n²+1)/(4n), and the largest value is at least that, growing like n/4 (0.25001·n at n = 192). In the continuum (`contM3_form`) this is the unbounded multiplier c(ρ)/2 plus the integral operator ¼(∫₀^ρ φ + (1/ρ)∫_ρ^1 xφ). Its kernel max(ρ,x)/ρ has infinite rank. So "a multiplier plus a rank-one part" holds **only in the slice**. Round the axis the operator is unbounded and its largest value diverges, as conjectured.

**R13, flat slice, flat profile (proved; E3, E4).** The Gram kernel is min(ρ,ρ′)(1 − max(ρ,ρ′)), the Green's function of −u″ with u = 0 at both ends. Its values are 1/(mπ)² and its patterns sin(mπρ). The lattice value 0.102915 at n = 192 approaches 1/π² = 0.101321 at first order.

**R14, round the axis, flat profile (proved; E5).**
1. *The kernel.* It is min(ρ,ρ′)(1 − max(ρ,ρ′)²)/(2ρ).
2. *Its equation.* In L²(ρ dρ), u = Sf solves −(Pu′)′ = ρf with P = 2ρ²/(1+ρ²), u bounded at A and u(1) = 0.
3. *Its top pattern.* The pattern is positive, and Pu′ < 0, so it is decreasing: it peaks **at A** and is nonzero there.
4. *Its top value.* Shooting gives 1/μ₁ = 0.195532, and the lattice approaches it at first order.

**R15, round the axis, length-even.** The kernel is (m/ρ) ln((1−m)/(M−m)), with m = min and M = max. It is square integrable after symmetrising (proved). Toward A the kernel tends to ln(1/ρ′), so the top pattern does **not** vanish at A. On the lattice it is 0.933 of its peak on the band next to A, the peak is near 0.107, and the top value is 0.90447 (checked, E6, E7). Smoothness of this pattern is open.

**R16 (proved; E6).** In both weightings, every conserving Shadow round trip is Hilbert–Schmidt, because the angle-even density is at most 4/π times the length-even one and the area-even density at most 2 times it. All are compact. Their top values converge, as checked.

**R17 (E7, E7-NEG).** In the flat slice every Shadow top pattern vanishes at both ends. Length-even and angle-even peak at ½ by symmetry; area-even peaks at 0.565. Round the axis, area-even vanishes at A (peak 0.41), and angle-even (0.57 of its peak at A, peak 0.26), length-even and the flat profile do not. So the orchestrating session's "zero at A, peak halfway" is a flat-slice fact.

**R18, and which model "the switch" belongs to (proved and checked; E8, E12).**
1. *The trunk's own round trip.* The round trip the trunk uses (shared out, on amounts) is Q = Kᵀ diag(a) K diag(1/feed). Its column sums are Σ_l Σ_x a K_xl K_xk / feed_k = Σ_x a K_xk (Σ_l K_xl)/feed_k, which is 1 exactly when every row of K sums to one. So for **every conserving landing** the largest value is 1 (Q is similar to a symmetric matrix with nonnegative entries). The reply amplifies nothing. This was checked for the four module landings and two other conventions. For the non-conserving flat profile the column sums are 6.7 to 8.5, so the hypothesis is needed.
2. *The threshold in this model.* In the C-080 trunk with its store law the linear part at silence is zero, because a store at zero sends nothing back: σA = κA²/(κA + λ·area) is quadratic. So the lit state appears at a fold, at finite size, and no eigenvalue of any round trip sets the threshold.
3. *A different model.* That differs from C-044's linear loop e ↦ g(Te + f), studied in the T1 piece, where the top value of the round trip does set the switch. The two statements are about different models and do not conflict.
4. *What depends on the cut* is how thickly a band counts what arrives, c_k = feed_k/area_k (W-098's per-unit-of-surface counting). Its maximum sets R4's lower end and the gathered bound R2. Under Two points max c = n/2 grows without limit, the same blow-up as S's diagonal, so the least gain falls with the cut. Under Shadow c stays bounded, the bracket freezes and the least gain settles, as checked. That this is the cause of the settling is not proved.

### R20, runs

**Plain picture.** P1 in time: each place relaxes toward its answer at its own rate, and each store fills and drains by the store law.

**Checked.**
- *The run against an independent integrator* (G7). With unequal place rates between 0.3 and 2.5, `run()` agrees with an independent fixed-step RK4 of the records' law. The integrator is written separately, from the reply matrix. The agreement is to 3·10⁻¹¹ (Two points, n = 6) and 1·10⁻¹¹ (length-even, n = 8), and to 3·10⁻⁹ when the stores start above one, where the clamp at one is a kink.
- *The run from the top* ends at the greatest resting state (G1, G6).
- *Silence stays silent* (G2).
- *Ordered starts stay ordered* (G3).
- *Below the least gain* the run from the top ends silent (G4).
- *Noisy runs are reproducible by seed* (G5).

These agree with C-080 T4 and T5. They are not new proofs.

## What this does not establish

- That any of this is Will's theory. The store law, the answer law, the shared-out reply, the three Shadow profiles and the three conventions are candidates or the records' encodings. Only the count, the per-unit-of-surface counting and the even split (W-098, the session's wording, which he accepted) and the adding of arrivals (W-097) are his accepted choices. Shadow departs from W-100's two points and W-098's even split.
- That the two-point least gain tends to exactly 2 at uptake 1 and loss 0.75, or what it tends to at other parameters. Only the upper bounds are proved.
- That the Shadow least gains converge. The limits rest on numbers up to 96 bands and on extrapolation with a pinned order.
- Which Shadow profile or convention, if any, is right. Nothing Will has said fixes one. The answers differ: settling near 2.92 to 2.98, crest from a sixth to nearly halfway down, whether arrivals fade at A, and, under one convention, whether the crest sits on the band next to A.
- What "L1" denotes in W-099. That is his.
- Stability, uniqueness or attraction of the lit states beyond what the runs showed. Smoothness of the length-even top pattern.
- Anything about the world. There is no empirical content.
- What the brief's earlier run did. Its first two-point sequence, its "0.89" and its "0.82" are reproduced; its 3.06 is not matched by any profile tried.

## Hypotheses and tests

Nothing here is proposed as a rule or measure of the theory.
- *The Shadow profiles* (length-even, area-even, angle-even in the meridian slice). Each is a free choice. None is fixed by the geometry or by anything Will has said, and none has a test. They are plain alternatives reported side by side. The earlier "hypothesis" for the angle-even profile is withdrawn. Its claim that the ray geometry fixes it "with no extra choice" was not true: even in planar angle is itself a choice, and round the axis a place's rays would land on a patch, not on one stretch.
- *The overlap conventions* (cell average, cell centre, inclusive bands). These are plain choices of discretisation, outside the model. They are compared, and the limits agree (X1). Near A the lit state's shape differs (D7).
- c(ρ), the round-trip values and the Hilbert–Schmidt norms are plain quantities outside the model, used for analysis.

## Review log

**Arithmetic review (`reviews/f0_review.md`; verdict: pass with changes).**

| finding | severity | action | covered by |
|---|---|---|---|
| F1: the range "2.92 to 3.06" called refuted on a margin of 0.0012, below the claim's two-decimal precision | major | Fixed. Stated as holding for all three profiles at two decimals, with angle-even 0.0012 below 2.92 at four decimals and no profile near 3.06. The NEG check is removed and replaced by a check of the actual statement | C3, C3b, C4 |
| F2: "heading for 2" stated without parameters; false when λ/κ < 1/8 | major | Fixed. Restricted to uptake 1, loss 0.75. The general bound min(2, 1 + 2√(2λ/κ)) is stated, and the reviewer's counterexamples (1.7596, 1.7565, 1.7563; 1.2585, 1.2576, 1.2575) are verified to 6·10⁻⁵ | B5, B5-NEG |
| F3: second order belongs to the convention | minor | Fixed. Three conventions are compared: cell average and cell centre second order, inclusive bands first order, limits the same | X1, X2, C5-* |
| F4: no check fails if run() ignores the place rates | minor | Fixed. An independent RK4 with unequal rates is added; planted error 2 now fails | G7 |
| F5: E9 tolerance 80 times looser than achieved | minor | Fixed, and more found. E9 now covers every band at 1·10⁻⁶ with exact half-place weights, and the records' weights differ by exactly 1/(12n³). The claim "feeds equal the continuum" is reworded (R9b). E9c pins the closed forms to 1·10⁻⁹ against a direct double integral. C0d checks the tables against an independent cell average | E9, E9c, C0d |
| F6: extrapolation order not pinned; C4's window copied from the output | minor | Fixed. The order is estimated, and the stated limit is compared with the coarser-triple and Aitken limits to 1·10⁻⁴. The limits carry ±1·10⁻⁴. C4 now states a gap from 3.06 (0.078) rather than a copied window | C5-*, C4 |
| F7: the four-decimal values are not in C-079 | minor | Fixed. Attributed to `RESULTS.md` line 86, with C-079's two decimals checked separately | A4, A4b |
| F8: "within 0.07%" ambiguous | minor | Fixed. Both measures are stated: 1.0·10⁻⁴ of U, and 0.07% of U − 2 | B3 |
| F9: R18 needs conserving rows | minor | Fixed. "Every conserving landing", with the non-conserving flat profile shown to fail | E8 |
| F10: R2 vacuous for n ≤ 5 | minor | Fixed. Stated, and checked to be exactly n ≤ 5 | B4b |
| F11: R4 needs every band fed; g* itself not argued | minor | Fixed. The hypothesis is stated and the minimum feed checked; the statement is reworded to "contain every gain above g*" | C2-*, R4 text |

**Premise review (`reviews/premise_A_review.md`, the parts about F0).**

| finding | severity | action |
|---|---|---|
| 2: "the switch" and "the round trip" read as contradicting T1 | major | Fixed. R18 now says the fold belongs to the C-080 trunk with its store law, and that C-044's linear loop (T1), where a top value does set the switch, is a different model |
| 5: the angle-even hypothesis leans toward one candidate, rests on a false "no extra choice", and has no test | major | Fixed. The hypothesis is withdrawn. The three profiles are free choices side by side. C0c is now described as a check of a formula, in planar angle between the two arms |
| 8: Shadow's reading of the what-if, and its departure from W-100 and W-098, not stated | major | Fixed. Stated at the top, quoting the what-if |
| 9: a two-decimal range called refuted by a fourth decimal | minor | Fixed (as F1) |
| 10: W-099 read with L1 as distance; consequence for Two points not stated | minor | Fixed. L1's meaning is named as open and his, the readings are marked as the agents', and the conditional consequence for the two-point mechanism is stated |
| 13: names differ between pieces | minor | Fixed. A names table is given, with T1's "flat Shadow" identified as the flat profile |
| 14: pictures missing for R0 and R11-R17 | minor | Fixed. Pictures P1-P3 are given, and every claim names one |
| 15: standing statements slightly off | minor | Fixed. "Records' rules and candidate encodings added to them", and "the session's wording, which he accepted" |
| 17: lead uses symbols and labels he did not coin | minor | Fixed. "In plain words" has no symbols or record labels |

**Orchestrator's directives.**
- *Range wording:* done (C3, C3b, C4).
- *"Heading for 2":* restricted, with counterexamples verified (B5-NEG).
- *Convention dependence:* checked with three conventions, including the orchestrator's cell-centre values (X1, X2).
- *Three independent confirmations:* recorded, with 3.340895 at `least_gain.log` line 5 (A7, B1b, X2).
- *Lit state per profile and quantity:* checked (D-table, D5 to D7). The 0.814 against 0.822 is the cell-centre value; the module's cell average gives 0.812.
- *Profiles side by side:* done.
- *Added checks:* unequal rates against an independent integrator (G7), tight closed forms (E9c, E9), pinned order (C5-*).

**New finding of my own:** the records' diagonal half-place weight makes lattice feeds differ from the continuum by 1/(12n³) per band (R9b, E9).

**Planted errors.** Each was re-planted in a scratch copy of this folder under `OUT/work/final/trunk/mut_k/` and run against the final script. Every one now makes the script exit 1:

| # | planted change | before (reviewer) | now |
|---|---|---|---|
| 1 | Richardson step d/3 → d/1 | NOT CAUGHT | caught: C5-len, C5-area, C5-angle, X1 (62/66, exit 1) |
| 2 | run() drops the place rates τ | NOT CAUGHT | caught: G7 (65/66, exit 1) |
| 3 | dark_bound × 10 | caught | caught: A4, A4b, A5, A7, C1-area, C1-angle, C5-area, C5-angle, C3, C3b, C4, X1, X2, D5, D7 (51/66, exit 1) |
| 4 | length-even CDF s → s + 0.01s(1−s) | caught narrowly (E9 only) | caught: C0d, E9, X1 (63/66, exit 1) |
| 5 | R2 constant 4 → 4.01 | caught | caught: B3, B4 (64/66, exit 1) |
| 6 | c_len integrand × (1 + 0.001t) | NOT CAUGHT | caught: E9, E9c (64/66, exit 1) |
| 7 | two points: diagonal places land only half | caught | caught: A2-A7, A4b, B1, B1b, B4, E1, E1-NEG, E2b, E8 (51/66, exit 1) |

## Sources read

- *Will's words.* Will's words as the task gives them. In `REPO/theory/APPROVALS.jsonl`, rows W-097 to W-100 (lines 143-146, first 1,500 characters each). The W-100 sentence is quoted as the premise review and the task give it.
- *Records.* `REPO/records/runs/20261113-reply-conservation/RESULTS.md` lines 80-92 and `least_gain.log` (grep for 3.3409). The earlier F0 stage also read C-080 lines 1-76, C-079 lines 1-58, the Lean files listed in `work/f0/F0_TRUNK_REBUILD.md` and `lit_shape.log`; they were not reread here.
- *This job's files.*
  - originals: `OUT/work/f0/F0_TRUNK_REBUILD.md`, `OUT/work/f0/f0_verify.py`, `FIN/trunk_model.py` (all read in full);
  - reviews: `FIN/reviews/f0_review.md` (in full) and `FIN/reviews/premise_A_review.md` (in full; the F0 findings acted on);
  - the reviewer's checks: `OUT/checks/f0_blind_trunk.py`, `f0_blind_trunk.log`, `f0_blind_trunk_96.log`, `f0_independent.log` (and part of `f0_independent.py`), `f0_adversarial.py` and `.log`, `f0_run_compare.py` and `.log`, `make_mutants.py`;
  - the orchestrator's `OUT/work/orchestrator/orch_trunk_check.py`.

## Recheck log

After the review log above was written, a fresh reviewer rechecked only what had changed since the first reviews (report: `reviews/recheck_trunk.md`). Its verdict: sound in substance, residual fixes needed. The orchestrating session applied the residual fixes below on 2026-11-14 and re-ran the script. These last edits were not themselves independently reviewed.

| # | severity | where | what the recheck found | what was done |
|---|---|---|---|---|
| 1 | minor | 06_TRUNK_REBUILD_BOTH_LANDINGS.md, 'His words used here' | W-099 is said to be quoted in full but only one sentence is quoted (its opening 'On #2 (The top point): Do NOT truncate the cone into a frustum with a gap.' and closing 'Record that exact distinction.' are omitted); no section is… | applied as proposed |
| 2 | minor | 06_TRUNK_REBUILD_BOTH_LANDINGS.md, R19 | Reading 2 (landing fades per unit of surface) does not take L1 as distance, contrary to the sentence introducing both readings | applied as proposed |
| 3 | minor | 06_TRUNK_REBUILD_BOTH_LANDINGS.md, In plain words, What failed | The 3% depends on the cut and is stated without it (3.3% on 24 bands, 2.4% on 96) | applied as proposed |
| 4 | minor | 06_TRUNK_REBUILD_BOTH_LANDINGS.md, In plain words, What holds | 'least gain' is used in the lead without definition, and a run log is counted as a rebuild | applied as proposed |
| 5 | minor | 06_TRUNK_REBUILD_BOTH_LANDINGS.md, In plain words, second paragraph | Crest positions are given without the gain level; at the fold they are 0.135, 0.281, 0.427 | applied as proposed |
| 6 | minor | trunk_rebuild_verify.py, checks D6 and E9 | Numbers stated in the document (0.579, 0.450, 0.316, 0.200; 0.7%/3%/0.9%) are printed but not pinned; planted mutants 4 and 5 pass | applied: check D6 now pins the four values and check E9 pins the 24-band shortfall on the band next to A and that it is the largest over bands. Both planted errors that had still passed were planted again in the patched script (`work/orchestrator/recheck_apply/trunk_mutant_4.py`, `trunk_mutant_5.py`): each now fails one check (D6; E9), exit code 1. |
| 7 | minor | trunk_model.py docstring, shadow_angle | Keeps the withdrawn reading of W-100's 90 degrees as a cone of rays (premise finding 5) | not applied to the module file, which is left byte for byte as the blind rebuild confirmed it; the superseding wording is stated in the section on the rebuild (M1) |
| 8 | minor | 06_TRUNK_REBUILD_BOTH_LANDINGS.md, R0b confirmation 2 | The orchestrator's values are held in no file; they are printed when the script runs | applied as proposed |

Planted errors that still passed at the recheck, and what happened when they were planted again after the fixes:

- D6 at 1.3 g* instead of 1.5 g* (band0 becomes 0.517..0.154)
- records' feed offset by half of 1/(12n^3) before the relative sizes are printed (3.3e-02 -> 1.6e-02)

Both planted errors that had still passed were planted again in the patched script (`work/orchestrator/recheck_apply/trunk_mutant_4.py`, `trunk_mutant_5.py`): each now fails one check (D6; E9), exit code 1.

## Script output

`PY -B /tmp/obelisk-foundations-onslaught-20261114/session-22fdf85b/trunk_rebuild_verify.py`, run from `/tmp` (exit code 0, runtime 177 s):

Re-run by the orchestrating session after the recheck fixes (2026-11-14), from `/tmp`: exit code 0. The output below is that run; any run line above it is the finaliser's earlier run.

```text
[A1] trunk place weights on 2 bands are in ratio 1:6:3 (C-080 T7 volP_two), exact and float: PASS (exact [Fraction(1, 1), Fraction(6, 1), Fraction(3, 1)], float 6.000000000000000:3.000000000000000, tol=1e-14)
[A2] feed of every band = C-079 item 2 closed form (exact Fractions, n<=12) and model float: PASS (exact True, worst float rel err 2.3e-16, tol=1e-13)
[A3] per-unit-surface factor is exactly n/2 at the band next to A and 1/2 at the rim (C-079 surf_hearing_A/_rim): PASS (closed form exact True; n=96: c0=48.000000000000, rim=0.500000000000, tol=1e-12)
[A4] the run record's nine least gains (kappa=lambda=1, two points; RESULTS.md line 86, four decimals) reproduced: PASS (n=1:3.82843; n=2:3.44584; n=3:3.36640; n=4:3.34090; n=6:3.32494; n=8:3.31946; n=12:3.13334; n=16:2.98887; n=24:2.81194; max dev 4.4e-05, tol=5e-5)
[A4b] the same nine values round to C-079's two-decimal list: PASS (all nine equal at two decimals)
[A5] n=1: least gain is exactly 1+2sqrt(2 lam/kappa) (C-079 dens_one_sharp): PASS (3.8284271257 vs 3.8284271247, tol=2e-9)
[A6] records' run log lit_shape.log n=8 gamma=3.33: max 1.9291, min 0.9258, band-0 share 0.8644: PASS (1.9291, 0.9258, 0.8644, tol=6e-5)
[A7] independent confirmation: two-point least gain on 4 bands, uptake 1, loss 1, to six decimals = 3.340895 (least_gain.log line 5): PASS (module 3.34089497 vs recorded 3.340895, tol=5e-7)
[B1] two-point least gain on 6,12,24,48,72 bands rounds to the first reported sequence 3.02,2.98,2.70,2.50,2.41: PASS (n=6:3.02362; n=12:2.97828; n=24:2.70249; n=48:2.49895; n=72:2.40780; n=96:2.35331, tol=exact at 2 decimals)
[B1-NEG] the claim 'the least gain is 2.86 on 12 bands and 2.53 on 48 bands (second report)' is false; counterexample rebuild gives 2.9783 and 2.4990: CONFIRMED
[B1b] independent confirmations of the two-point values: reviewer's blind rebuild (to 2e-5) and orchestrator's mini rebuild (to 3e-4): PASS (max dev blind 5.3e-06, orchestrator 1.2e-04)
[B2] every two-point least gain lies in the proved bracket [1+2sqrt(2lam/(kappa n)), 1+2sqrt(2lam/kappa)]: PASS (bracket at 96: [1.2500, 3.4495])
[B3] proved gathered bound g* <= 2+4sqrt(lam/(kappa n)) holds; slack relative to U-2 falls with n; slack relative to U at 96 bands: PASS (U: 6:3.41421, 12:3.00000, 24:2.70711, 48:2.50000, 72:2.40825, 96:2.35355; (U-g*)/(U-2) 24..96: 0.00653, 0.00209, 0.00109, 0.00070; (U-g*)/U at 96: 1.0e-04)
[B4] the column sending q=sqrt(2lam/(kappa c0)) on places casting across onto band 0 is a sub-solution at gamma=U(n): PASS (min margin on column n=24,96: 1.83e-05, 7.11e-08, tol=1e-15)
[B4b] the gathered bound is informative (below the proved upper end 3.4495) exactly from 6 bands on at these parameters: PASS (vacuous for n in [1, 2, 3, 4, 5]; U(5)=3.5492, U(6)=3.4142)
[B5] two-point least gain keeps falling as the surface is cut finer (6..96), uptake 1, loss 0.75: PASS (n=96: 2.35331)
[B5-NEG] the claim 'the two-point least gain heads for 2 as the cut is refined, whatever the uptake and loss' is false; counterexample uptake 1, loss 0.1: 1.7596, 1.7565, 1.7563 on 6,24,96 bands (proved upper end 1.8944 < 2); uptake 8, loss 0.09: 1.2585, 1.2576, 1.2575 (upper end 1.3000): CONFIRMED
[C0] Shadow landing tables: non-negative, every place's weights sum to one; cell quadrature nq=10 vs 20 agree: PASS (max |K10-K20| = 3.7e-07, tol=2e-4)
[C0b] cell quadrature converges under refinement (nq 20 vs 40 closer than 10 vs 20): PASS (|K20-K40|=6.5e-09)
[C0d] the module's Shadow tables equal an independently written cell average (own profile formulas, 20x20 points), n=12: PASS (len 3.7e-07, area 1.8e-07, angle 2.5e-07, tol=2e-6)
[C0c] angle-even profile formula: rays spread evenly in planar angle between the two arms, in the meridian half-plane, land with CDF (2/pi)(atan(2s-1)+pi/4): PASS (max dev 2.1e-06, tol=2e-5 (midpoint rule in angle))
[C1-len] shadow_len least gain settles under the cell-average convention: differences shrink by about 4 per halving: PASS (g*: 2.949365, 2.943289, 2.941723, 2.941325; ratios 3.88,3.94; Richardson limit 2.94119, tol=ratio in (3.3,4.6))
[C5-len] shadow_len: extrapolation order pinned: estimated order within 0.25 of 2, and the stated limit agrees with the coarser-triple limit and Aitken's limit: PASS (orders 1.955, 1.980; limit 2.94119, coarser 2.94120, Aitken 2.94119, tol=1e-4)
[C2-len] shadow_len: least gain in the proved bracket for any conserving landing (every band fed): PASS ([2.6531, 10.7425] contains 2.94133; min feed 5.5e-05)
[C1-area] shadow_area least gain settles under the cell-average convention: differences shrink by about 4 per halving: PASS (g*: 2.992147, 2.984574, 2.982584, 2.982076; ratios 3.81,3.91; Richardson limit 2.98191, tol=ratio in (3.3,4.6))
[C5-area] shadow_area: extrapolation order pinned: estimated order within 0.25 of 2, and the stated limit agrees with the coarser-triple limit and Aitken's limit: PASS (orders 1.929, 1.968; limit 2.98191, coarser 2.98192, Aitken 2.98190, tol=1e-4)
[C2-area] shadow_area: least gain in the proved bracket for any conserving landing (every band fed): PASS ([2.7656, 10.2445] contains 2.98208; min feed 3.8e-06)
[C1-angle] shadow_angle least gain settles under the cell-average convention: differences shrink by about 4 per halving: PASS (g*: 2.927613, 2.921087, 2.919405, 2.918979; ratios 3.88,3.96; Richardson limit 2.91884, tol=ratio in (3.3,4.6))
[C5-angle] shadow_angle: extrapolation order pinned: estimated order within 0.25 of 2, and the stated limit agrees with the coarser-triple limit and Aitken's limit: PASS (orders 1.956, 1.984; limit 2.91884, coarser 2.91884, Aitken 2.91884, tol=1e-4)
[C2-angle] shadow_angle: least gain in the proved bracket for any conserving landing (every band fed): PASS ([2.6709, 11.8866] contains 2.91898; min feed 3.6e-05)
[C3] at the reported range's two-decimal precision all three limits lie in [2.92, 3.06] (len, area, angle): PASS (len 2.94119 -> 2.94, area 2.98191 -> 2.98, angle 2.91884 -> 2.92)
[C3b] at four decimals the angle-even limit is 0.0012 below 2.92 (a margin finer than the reported precision; not a refutation); its values on 12 and 24 bands are above 2.92: PASS (2.92 - limit = 0.00116; n=12,24: 2.92761, 2.92109)
[C4] no profile tried comes near 3.06: the largest limit is more than 0.05 below it: PASS (len 2.9412, area 2.9819, angle 2.9188; gap 0.0781)
--- convention table: least gain on 12, 24, 48, 96 bands; difference ratios; extrapolated limit
    centre    angle 2.92657 2.92082 2.91934 2.91896 | ratios 3.87,3.96 | limit (2nd order) 2.91884 | cell-average limit 2.91884
    centre    area  2.99329 2.98496 2.98269 2.98210 | ratios 3.68,3.84 | limit (2nd order) 2.98191 | cell-average limit 2.98191
    centre    len   2.94932 2.94332 2.94174 2.94133 | ratios 3.79,3.90 | limit (2nd order) 2.94119 | cell-average limit 2.94119
    inclusive area  3.03183 3.00854 2.99569 2.98893 | ratios 1.81,1.90 | limit (1st order) 2.98216 | cell-average limit 2.98191
    inclusive len   2.97359 2.95827 2.95004 2.94571 | ratios 1.86,1.90 | limit (1st order) 2.94139 | cell-average limit 2.94119
[X1] the convention changes lattice values and convergence order, not the limit: cell centre second order, inclusive bands first order, limits within 1e-4 and 5e-4 of the cell-average limits: PASS (largest lattice difference at 12 bands 0.0397, tol=1e-4 (centre), 5e-4 (inclusive, 1st-order extrapolation))
[X2] independent confirmations of the Shadow values: reviewer's blind conventions A and B (to 2e-5) and the orchestrator's cell-centre rebuild (to 3e-4): PASS (max dev blind A 5.3e-06, blind B 5.5e-06, orchestrator 1.8e-04)
--- D table: kind, n, gamma/g*, store argmax (fraction A->rim), max store, store band0, store rim, I argmax, I band0/I max, place of max sending (r,D)
    two          n= 48 x1.0   store peak 0.010 max 0.889 band0 0.889 rim 0.003 | I peak 0.010 I0/Imax 1.000 | max sending 0.455 at r=0.010,D=0.010 [lit]
    two          n= 48 x1.01  store peak 0.010 max 0.916 band0 0.916 rim 0.005 | I peak 0.010 I0/Imax 1.000 | max sending 0.603 at r=0.010,D=0.010 [lit]
    two          n= 48 x1.5   store peak 0.010 max 0.988 band0 0.988 rim 0.597 | I peak 0.010 I0/Imax 1.000 | max sending 2.659 at r=0.010,D=0.010 [lit]
    two          n= 96 x1.0   store peak 0.005 max 0.919 band0 0.919 rim 0.001 | I peak 0.005 I0/Imax 1.000 | max sending 0.329 at r=0.005,D=0.005 [lit]
    two          n= 96 x1.01  store peak 0.005 max 0.942 band0 0.942 rim 0.002 | I peak 0.005 I0/Imax 1.000 | max sending 0.459 at r=0.005,D=0.005 [lit]
    two          n= 96 x1.5   store peak 0.005 max 0.993 band0 0.993 rim 0.563 | I peak 0.005 I0/Imax 1.000 | max sending 2.429 at r=0.005,D=0.005 [lit]
    shadow_len   n= 48 x1.0   store peak 0.135 max 0.618 band0 0.603 rim 0.015 | I peak 0.135 I0/Imax 0.942 | max sending 1.196 at r=0.094,D=0.094 [lit]
    shadow_len   n= 48 x1.01  store peak 0.135 max 0.651 band0 0.636 rim 0.022 | I peak 0.135 I0/Imax 0.939 | max sending 1.348 at r=0.115,D=0.115 [lit]
    shadow_len   n= 48 x1.5   store peak 0.177 max 0.822 band0 0.812 rim 0.132 | I peak 0.177 I0/Imax 0.932 | max sending 3.187 at r=0.156,D=0.156 [lit]
    shadow_area  n= 48 x1.0   store peak 0.427 max 0.575 band0 0.099 rim 0.027 | I peak 0.427 I0/Imax 0.081 | max sending 1.128 at r=0.385,D=0.385 [lit]
    shadow_area  n= 48 x1.01  store peak 0.427 max 0.613 band0 0.119 rim 0.036 | I peak 0.427 I0/Imax 0.085 | max sending 1.301 at r=0.406,D=0.406 [lit]
    shadow_area  n= 48 x1.5   store peak 0.448 max 0.804 band0 0.316 rim 0.163 | I peak 0.448 I0/Imax 0.113 | max sending 3.219 at r=0.427,D=0.427 [lit]
    shadow_angle n= 48 x1.0   store peak 0.281 max 0.603 band0 0.496 rim 0.009 | I peak 0.281 I0/Imax 0.650 | max sending 1.144 at r=0.240,D=0.240 [lit]
    shadow_angle n= 48 x1.01  store peak 0.281 max 0.638 band0 0.533 rim 0.013 | I peak 0.281 I0/Imax 0.647 | max sending 1.303 at r=0.240,D=0.240 [lit]
    shadow_angle n= 48 x1.5   store peak 0.323 max 0.817 band0 0.743 rim 0.093 | I peak 0.323 I0/Imax 0.647 | max sending 3.146 at r=0.302,D=0.302 [lit]
[D1] two points: the lit state's store and arrivals peak on the band next to A at every level tried: PASS (n=48 store at band0 at the fold 0.889, x1.01 0.916, x1.5 0.988)
[D2] two points at the fold: band-0 store is near the gathered-state value 1/(1+sqrt(lam/(kappa n))) (0.889 at n=48): PASS (n=48 0.8890 vs 0.8889; n=96 0.9188 vs 0.9188, tol=0.01)
[D3] Shadow at 1.5 x g*: the store peaks where level sending is counted most thickly per unit of surface (argmax c), cell-average convention: PASS (len: store peak 0.177, argmax c 0.172; area: store peak 0.448, argmax c 0.448; angle: store peak 0.323, argmax c 0.320, tol=one band + 0.005)
[D4] Shadow (len, angle): the lit state is not gathered at A and the band next to A is not faint (store > 0.1); area-even: band next to A holds a small store: PASS (band0 store x1.01: len 0.636, area 0.119, angle 0.533)
[D5] length-even, 1.5 x g*, 48 bands: store share nearly level from A to 0.2 of the way (spread under 2% of the crest), unlike area-even (spread over 30%); band next to A against the crest: PASS (len band0 0.8117, crest 0.8222 at 0.177, spread on [0, 0.2] 0.0105; area spread on [0, 0.2] 0.4469 (crest 0.8037), tol=2% / 30% of the crest)
[D6] area-even, 1.5 x g*: the band next to A empties as the surface is cut finer while the crest stays: PASS (band0 on 12,24,48,96: 0.579, 0.450, 0.316, 0.200; crest 0.8038, 0.8037, 0.8037, 0.8037)
[D7] near A the lit state depends on the convention: length-even, 1.5 x g*, 48 bands: cell centre band0 0.814 (crest at 0.177); inclusive bands put the crest ON the band next to A (counting factor there near 2, not 1): PASS (centre band0 0.8137 crest 0.8222 at 0.177; inclusive band0 0.8896 crest at 0.010, c0 1.897)
--- E table: weights, landing, n, top value, second, top-pattern peak, pattern at band next to A, at rim, HS norm
    slice two          n= 12 top 0.500000 second 0.250000 peak 0.1250 v(A) 1.0000 v(rim) 1.0000 HS 0.96825
    slice two          n= 24 top 0.500000 second 0.250000 peak 0.1875 v(A) 1.0000 v(rim) 1.0000 HS 1.29904
    slice two          n= 48 top 0.500000 second 0.250000 peak 0.0312 v(A) 1.0000 v(rim) 1.0000 HS 1.78536
    slice two          n= 96 top 0.500000 second 0.250000 peak 0.0052 v(A) 1.0000 v(rim) 1.0000 HS 2.48747
    slice two          n=192 top 0.500000 second 0.250000 peak 0.0078 v(A) 1.0000 v(rim) 1.0000 HS 3.49106
    slice shadow_flat  n= 12 top 0.129160 second 0.032550 peak 0.5417 v(A) 0.2411 v(rim) 0.2411 HS 0.13455
    slice shadow_flat  n= 24 top 0.114636 second 0.028745 peak 0.4792 v(A) 0.1256 v(rim) 0.1256 HS 0.11932
    slice shadow_flat  n= 48 top 0.107819 second 0.026979 peak 0.4896 v(A) 0.0641 v(rim) 0.0641 HS 0.11219
    slice shadow_flat  n= 96 top 0.104529 second 0.026139 peak 0.4948 v(A) 0.0324 v(rim) 0.0324 HS 0.10875
    slice shadow_flat  n=192 top 0.102915 second 0.025730 peak 0.4974 v(A) 0.0163 v(rim) 0.0163 HS 0.10707
    slice shadow_len   n= 12 top 0.597009 second 0.352522 peak 0.5417 v(A) 0.0918 v(rim) 0.0918 HS 0.79070
    slice shadow_len   n= 24 top 0.600320 second 0.361364 peak 0.4792 v(A) 0.0408 v(rim) 0.0408 HS 0.83421
    slice shadow_len   n= 48 top 0.601176 second 0.363705 peak 0.5104 v(A) 0.0191 v(rim) 0.0191 HS 0.85946
    slice shadow_len   n= 96 top 0.601393 second 0.364304 peak 0.4948 v(A) 0.0092 v(rim) 0.0092 HS 0.87339
    slice shadow_len   n=192 top 0.601447 second 0.364455 peak 0.5026 v(A) 0.0045 v(rim) 0.0045 HS 0.88083
    slice shadow_area  n= 12 top 0.624894 second 0.366257 peak 0.5417 v(A) 0.0199 v(rim) 0.1199 HS 0.82206
    slice shadow_area  n= 24 top 0.628836 second 0.376224 peak 0.5625 v(A) 0.0047 v(rim) 0.0543 HS 0.86746
    slice shadow_area  n= 48 top 0.629861 second 0.378881 peak 0.5729 v(A) 0.0011 v(rim) 0.0256 HS 0.89328
    slice shadow_area  n= 96 top 0.630120 second 0.379561 peak 0.5677 v(A) 0.0003 v(rim) 0.0124 HS 0.90728
    slice shadow_area  n=192 top 0.630186 second 0.379733 peak 0.5651 v(A) 0.0001 v(rim) 0.0061 HS 0.91466
    slice shadow_angle n= 12 top 0.617643 second 0.374683 peak 0.5417 v(A) 0.0615 v(rim) 0.0615 HS 0.82756
    slice shadow_angle n= 24 top 0.621480 second 0.384894 peak 0.4792 v(A) 0.0246 v(rim) 0.0246 HS 0.87611
    slice shadow_angle n= 48 top 0.622470 second 0.387590 peak 0.5104 v(A) 0.0109 v(rim) 0.0109 HS 0.90367
    slice shadow_angle n= 96 top 0.622721 second 0.388277 peak 0.4948 v(A) 0.0051 v(rim) 0.0051 HS 0.91860
    slice shadow_angle n=192 top 0.622783 second 0.388450 peak 0.5026 v(A) 0.0025 v(rim) 0.0025 HS 0.92645
    axis  two          n= 12 top 3.046600 second 1.072135 peak 0.0417 v(A) 1.0000 v(rim) 0.0082 HS 3.44527
    axis  two          n= 24 top 6.022063 second 2.032087 peak 0.0208 v(A) 1.0000 v(rim) 0.0019 HS 6.74664
    axis  two          n= 48 top 12.010718 second 4.014892 peak 0.0104 v(A) 1.0000 v(rim) 0.0005 HS 13.39192
    axis  two          n= 96 top 24.005283 second 8.007181 peak 0.0052 v(A) 1.0000 v(rim) 0.0001 HS 26.70934
    axis  two          n=192 top 48.002623 second 16.003529 peak 0.0026 v(A) 1.0000 v(rim) 0.0000 HS 53.36019
    axis  shadow_flat  n= 12 top 0.267663 second 0.076403 peak 0.0417 v(A) 1.0000 v(rim) 0.0302 HS 0.28148
    axis  shadow_flat  n= 24 top 0.230026 second 0.064975 peak 0.0208 v(A) 1.0000 v(rim) 0.0147 HS 0.24225
    axis  shadow_flat  n= 48 top 0.212058 second 0.057477 peak 0.0104 v(A) 1.0000 v(rim) 0.0075 HS 0.22269
    axis  shadow_flat  n= 96 top 0.203546 second 0.053647 peak 0.0052 v(A) 1.0000 v(rim) 0.0038 HS 0.21316
    axis  shadow_flat  n=192 top 0.199462 second 0.051865 peak 0.0026 v(A) 1.0000 v(rim) 0.0019 HS 0.20855
    axis  shadow_len   n= 12 top 0.897845 second 0.488563 peak 0.1250 v(A) 0.9780 v(rim) 0.0283 HS 1.12751
    axis  shadow_len   n= 24 top 0.902811 second 0.502224 peak 0.1042 v(A) 0.9609 v(rim) 0.0126 HS 1.17854
    axis  shadow_len   n= 48 top 0.904074 second 0.505812 peak 0.1146 v(A) 0.9484 v(rim) 0.0059 HS 1.20542
    axis  shadow_len   n= 96 top 0.904391 second 0.506725 peak 0.1094 v(A) 0.9392 v(rim) 0.0029 HS 1.21902
    axis  shadow_len   n=192 top 0.904471 second 0.506955 peak 0.1068 v(A) 0.9334 v(rim) 0.0014 HS 1.22575
    axis  shadow_area  n= 12 top 0.819569 second 0.450755 peak 0.3750 v(A) 0.2408 v(rim) 0.0662 HS 1.03661
    axis  shadow_area  n= 24 top 0.824521 second 0.462898 peak 0.3958 v(A) 0.1187 v(rim) 0.0299 HS 1.08487
    axis  shadow_area  n= 48 top 0.825796 second 0.466090 peak 0.4062 v(A) 0.0588 v(rim) 0.0141 HS 1.11052
    axis  shadow_area  n= 96 top 0.826118 second 0.466904 peak 0.4115 v(A) 0.0292 v(rim) 0.0068 HS 1.12370
    axis  shadow_area  n=192 top 0.826199 second 0.467109 peak 0.4089 v(A) 0.0146 v(rim) 0.0034 HS 1.13035
    axis  shadow_angle n= 12 top 0.908677 second 0.509151 peak 0.2917 v(A) 0.7427 v(rim) 0.0227 HS 1.15435
    axis  shadow_angle n= 24 top 0.913855 second 0.523191 peak 0.2708 v(A) 0.6563 v(rim) 0.0093 HS 1.20813
    axis  shadow_angle n= 48 top 0.915173 second 0.526824 peak 0.2604 v(A) 0.6090 v(rim) 0.0042 HS 1.23585
    axis  shadow_angle n= 96 top 0.915505 second 0.527744 peak 0.2656 v(A) 0.5832 v(rim) 0.0020 HS 1.24970
    axis  shadow_angle n=192 top 0.915588 second 0.527975 peak 0.2630 v(A) 0.5692 v(rim) 0.0010 HS 1.25651
[E1] flat slice, two points: largest value is exactly 1/2 and the next 1/4 on every lattice (latA_eq: (1/4)I + (1/(4n))J): PASS (n=192: 0.499999999999999, 0.250000000000000, tol=1e-12)
[E1-NEG] the claim 'the two-point round trip's largest value is not a number that converges as the cut is refined' is false; counterexample in the flat slice it is 1/2 on every lattice (it converges); the claim holds only round the axis: CONFIRMED
[E2] round the axis, two points: largest value grows like n/4 (unbounded multiplier toward A), pattern on band 0: PASS (top/n: 0.25388, 0.25092, 0.25022, 0.25006, 0.25001, tol=0.01)
[E2b] round the axis, two points: diagonal of the round trip = c_k/2 + 1/(4n) exactly; top value >= (n^2+1)/(4n): PASS (n=192 top 48.002623 >= 48.001302, tol=1e-12)
[E3] flat slice, flat profile: top value -> 1/pi^2 at O(1/n), second/top -> 1/4, top pattern -> sin(pi rho), peak -> 1/2: PASS (top 0.102915 vs 0.101321, err ratio 2.01, 1-corr with sin(pi rho) n=96,192: 5.6e-05, 1.4e-05, tol=O(1/n) value, 1-corr shrinking >3x per halving)
[E4] flat slice, flat profile: lattice round trip -> kernel min(rho,rho')(1-max(rho,rho')) at O(1/n): PASS (max dev n=96 5.18e-03, n=192 2.60e-03, tol=1/n)
[E5] round the axis, flat profile: top value -> 1/mu1 of the derived Sturm-Liouville problem (O(1/n)); pattern peaks AT A: PASS (1/mu1 = 0.195532; lattice n=192 0.199462; err ratio 2.04, tol=O(1/n))
[E6] every conserving Shadow round trip: Hilbert-Schmidt norm and top value converge under refinement: PASS (slice/len HS 0.8808 (step ratio 0.53), top 0.601447; slice/area HS 0.9147 (step ratio 0.53), top 0.630186; slice/angle HS 0.9265 (step ratio 0.53), top 0.622783; axis/len HS 1.2258 (step ratio 0.49), top 0.904471; axis/area HS 1.1304 (step ratio 0.50), top 0.826199; axis/angle HS 1.2565 (step ratio 0.49), top 0.915588)
[E7] round the axis, top pattern at A: len and angle stay well above zero; area-even goes to zero (halves per halving): PASS (len v(A) 0.933 peak 0.107; area v(A) 0.015 peak 0.409; angle v(A) 0.569 peak 0.263)
[E7-NEG] the claim 'every Shadow top pattern is zero at A (true in the flat slice for every profile)' is false; counterexample round the axis the length-even pattern is 0.933 of its peak on the band next to A, flat profile 1.000: CONFIRMED
[E8] every conserving landing (rows sum to one): the trunk's shared-out round trip on amounts has column sums one and largest value 1; the non-conserving flat profile does not: PASS (n=12,48, four module landings and two other conventions; flat profile column sums 6.65..8.51, tol=1e-10)
[E9] every band, 24 and 96 bands: lattice feed with the exact weight of the diagonal half cells = continuum integral of c(rho) rho over the band; the records' weights differ from it by exactly 1/(12 n^3) per band: PASS (len exact-weight rel 4.5e-08, records-weight rel up to 6.7e-03; area exact-weight rel 1.1e-07, records-weight rel up to 3.3e-02; angle exact-weight rel 4.1e-08, records-weight rel up to 9.3e-03; on 24 bands the shortfall is largest on the band next to A: 0.0067 / 0.0327 / 0.0094 of the feed (len / area / angle), pinned to 5e-4, tol=1e-6 (exact weights; the module's cell quadrature); 1e-9 relative on the 1/(12 n^3) term)
[E9c] closed forms for arrivals per unit of surface equal the direct double integral of the landing density, rho = 0.05, 0.2, 0.5, 0.8: PASS (len rel 1.9e-13, area rel 1.4e-15, angle rel 9.6e-16, tol=1e-9)
[E10] per unit of surface near A (level sending): len -> 1, angle -> 2/pi, area -> 0 like 2 rho ln(1/rho), flat -> 1/2; two points -> infinity: PASS (len c(1e-5)=1.000055 vs 1.000000; angle c(1e-5)=0.636687 vs 0.636620; area c/(2 rho ln(1/rho)) at 1e-5,1e-6: 1.0267, 1.0222; area c(1e-5)=2.36e-04; two c(1e-5)=25000, tol=2e-4 (len, angle: correction ~ (rho/2)ln(1/rho)); 0.12 (area ratio, correction ~ 1/ln(1/rho)))
[E10b] the band next to A on the lattice approaches those limits (len, angle bounded; area falls; two points = n/2), cell-average convention: PASS (len 1.0346->1.0135; area 0.2052->0.0705; angle 0.7402->0.6719)
[E11] W-099 reading 1 (L1 read as distance to A): what lands within radius 1e-3 of A is tiny for every landing (A itself receives nothing): PASS (shadow_len: 5.01e-07, shadow_area: 5.03e-09, shadow_angle: 3.21e-07, two: 2.50e-04)
[E12] at silence the trunk's linear part is zero (store at zero sends nothing back): J(0)=0, T(eps) = O(eps^2): PASS (ratio should be 10; T(eps)/eps at 1e-4,1e-5: 2.398e-03, 2.400e-04)
[G1] run from the top (all sending gamma, stores full) ends at the greatest resting state (C-080 T5): PASS (|e(400)-greatest| = 3.8e-14; rtol 1e-8 vs 1e-10 diff 3.2e-14, tol=1e-5)
[G2] run from silence stays silent: PASS (max 0.0e+00)
[G3] runs keep order (per-place rates 0.5..2, starts ordered): PASS (min gap e 2.3e-09, stores 2.2e-10, tol=1e-9)
[G4] below the least gain the run from the top ends silent: PASS (max e(3000) -9.1e-34, tol=1e-3)
[G5] run with gain varying in time, drive and fixed-seed noise is reproducible and seed-dependent: PASS (seed 3 twice identical; seed 4 differs by 2.4e-02)
[G6] Shadow (len): run from the top ends at the greatest resting state: PASS (2.0e-13, tol=1e-5)
[G7] run() with unequal place rates (0.3..2.5) agrees with an independent fixed-step RK4 of the records' law (two points n=6, length-even n=8, stores inside and above one): PASS (worst |difference| per case: 2.7e-11, 7.0e-10, 1.2e-11, 2.5e-09, tol=1e-8)
runtime 139.1 s
SUMMARY trunk: 66/66 checks passed
```
