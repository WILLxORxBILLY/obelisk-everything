# What the Shadow landing cannot see, the round trip, and whether hidden patterns come back

Checked numbers show the arithmetic is right; they do not show that any model here is Will's theory. Everything here is candidate mathematics; nothing is adopted.

Agent-written scratch of 2026-11-14 (track 1 of the five-track job), unfiled, outside the repository, revised after independent review (one arithmetic review, one premise review).

Files: this document; the script `/tmp/obelisk-foundations-onslaught-20261114/session-22fdf85b/track1_verify.py` (44 of 44 checks pass, about 4 seconds, exit code 0; it imports nothing from outside its own folder); the scratch Lean file `/tmp/obelisk-foundations-onslaught-20261114/session-22fdf85b/ShadowKernel.lean`, an unchanged copy of `OUT/lean_scratch/ShadowKernel.lean`, recompiled here with plain `lean` (never `lake`) by `sh FIN/leanc.sh FIN/ShadowKernel.lean`, exit 0, about 33 seconds.

**What the Lean file proves, exactly.** Two theorems, both depending only on the standard axioms `propext`, `Classical.choice`, `Quot.sound`, with no `sorry`. (1) `T1Scratch.shadow_running`: for any whole-number (integer-valued) pattern `e a b` on arrows between cut points `0 … N−1` that is zero unless `a < b`, and any band `k < N`, the flat-Shadow arrival at band `k` (the sum of `e a b` over arrows with `a ≤ k < b`) equals the running total, over cut points `0 … k`, of out-flow minus in-flow. (2) `T1Scratch.div_total`: the out-flow minus in-flow, summed over all cut points, is zero. That is all. The Lean file says nothing about the kernel's dimension, the triangle relations, the place lattice, Two points, or anything else below; those are proved by hand and checked by the script.

**What Shadow is here, and how it departs from the approved text.** "Shadow" is the agents' reading of a what-if of Will's (2026-11-10: "what if we consider each cell itself to actually be a cone unto itself? ... and the region of the surface that its shadow casts to be the boundaries of its interpretation"). The agents read "the boundaries of its interpretation" as a landing: each place's sending lands spread over the whole stretch of surface between its two cast points. That reading is the agents', not a ruling. It departs from two items of the approved text, which the Two-points landing encodes: W-100's sentence, Will's words of 2026-11-10, "there is only the law that the points in expressionspace are cones which must cast a 90 degree angle straight down and straight across to reach two points on the cone", and W-098's "an even split between the two arms" (the session's words, which he accepted with "Ok I accept your objections. What do you recommend doing?"). Separately, W-097 is "Yes, it adds them": the surface adds what arrives by the two arms. Together W-097, W-098 and W-100 are the records' Two-points landing. Nothing here decides between the two landings.

**Names used for the Shadow profiles** (one table across the pieces, as the premise review asked; the matching to F0's names is the premise reviewer's reading and holds in the flat slice):

| name here | what each band of a place's stretch receives | conserves the amount? | F0's name |
|---|---|---|---|
| flat Shadow | the whole sending, on every band of the stretch | no (a place is counted once per band) | flat profile |
| equal-share conserving Shadow | an equal share, 1/(number of bands in the stretch) | yes | length-even |
| area-conserving Shadow | a share in proportion to the band's ring area (2k+1) | yes | area-even |
| angle-even Shadow | a share even in the angle of the ray from the place, within one meridian slice | yes | angle-even |

## In plain words

What holds. Picture each place as an arrow laid along the surface, from the point its arm across reaches to the point just past where its arm down reaches. Under the flat Shadow a band receives every arrow passing over it, and the surface is blind exactly to the patterns that circulate: at every cut point between bands as much arrives as leaves. It sees the downhill part of a pattern and none of its swirl. Under the two-point landing a different set of patterns is blind, and the patterns both landings miss are exactly the records' little plus-minus-minus-plus squares. Each landing's blind set has the same size, and so does every landing in which a place on the surface lands wholly on its own band; without that condition the size changes. A round trip out to the surface and back forgets anything the surface could not see after one trip, and the resting states of any model whose step depends on the sending only through what lands are fixed by what lands.

What failed. Three claims of the pasted brief failed as worded. First, the second half of the lattice d'Alembert formula is not the flat Shadow on the stretch: it is off by one cell and gives a surface place nothing. Second, the two-point version of the candidate number is the records' hidden information only when a surface place counts as half a place. Third, the round trip's kernel is the landing's kernel only when every band sends something back. Several conjectures of the orchestrating session also failed or needed narrowing. Mixing does not, in general, start only at squares that touch the surface: that holds when the surface records the down and across arrivals separately (half of it proved, half checked up to seven bands); for the flat Shadow it holds when moving a cut point costs the same whichever end of a stretch moves, and it failed in the two media tested that break that condition. The candidate number under Shadow can rise under the very kind of spreading for which the approved text proves that the records' hidden information never rises. The switching gains first quoted for an "area-conserving" Shadow belonged to the equal-share one. And the statement that the switch is the gain times the round trip's top value above one belongs only to the records' loop in which each place's reply grows in proportion to what it receives. In the models with a store, where a store at zero sends nothing back, the switch comes at a finite size and no top value fixes it, and the round trip those models use has largest value one for every landing that conserves the amount. On Will's question: read as a count of directions, the ratio of surviving to killed is the same for every landing of this kind, and landings with the same count switch at different gains, so it does not govern the switch. Read as the hidden share of a given pattern, the round trip alone erases it after one trip. With a medium between trips, the starting pattern does not move the onset of the linear loop. The medium's route through hidden patterns can move it, but only when the medium acts more than once between trips; in one worked example, with a small step of the medium, the shift was small, and its size and sign in general are not tested.

What is open. Whether every square touching the surface leaks at the first tick for every size; whether every hidden pattern comes back under the unequal media for every size; the formulas for the angle-even intersections; whether the hidden share of a pattern matters to the onset in the store-law models with a medium; and anything round the axis.

## Table of claims

Status words: "proved" (a proof is written here or is a cited Lean theorem), "checked" (computed, no general proof), "refuted" (a claim shown false, with the correct statement), "OPEN". Pictures: "amounts" means amounts sent by fixed places, landed on bands of the cone's surface, with no motion between places unless a medium is named.

| id | statement (one line) | status | picture | checks |
|---|---|---|---|---|
| S1 | Flat Shadow arrival at band k = running total of the arrow pattern's divergence; kernel = cycle space of the complete graph whose vertices are the n+1 cut points and whose edges are the places, dimension n(n−1)/2, spanned by triangle relations; rank n | proved (item 1 also in Lean, for integer patterns) and checked | amounts; no motion; the cone's surface receives over the stretch | S1-a, S1-b; Lean `shadow_running`, `div_total` |
| S2 | Two points: rank n, kernel dimension n(n−1)/2 | proved (records' Lean `landing_finrank`) and checked | amounts; no motion; the surface receives at the two cast points | S2 |
| S3a | The two kernels meet exactly in the span of the unit squares, dimension (n−1)(n−2)/2 | proved and checked | amounts; no motion; both landings | S3-a |
| S3b | Explicit complements: surface triangles for Shadow; (m,m)+(m+1,m+1)−2(m+1,m) for Two points | proved and checked | same | S3-a |
| S3c | The kernels together span a hyperplane; the one field both landings see is (−1)^i+(−1)^j; in the continuum the visible sectors meet only in zero | proved and checked | same | S3-a, S3-b |
| S4 | Two points sees exactly a(i)+a(j); flat Shadow sees exactly B(i+1)−B(j); both are split fields; together all split fields; squares = annihilator of split fields | proved and checked (last part = records' `perp_ker_iff`) | fields a reply could paint back over the places | S4 |
| S5a | Lattice d'Alembert formula for split fields: φ(i,j) = (u_i+u_j)/2 + ½ Σ_{k=j}^{i−1} p_k; (u, p) ↔ split fields is a bijection | proved and checked; conditional on the wave reading, one flat slice | a field over the places under the wave reading (no amounts); the surface carries the data | S5-a, S5-b |
| S5b | The dual of the reconstruction map: one channel has Two points' matrix; the other is half the flat Shadow of the interior cut points, off by one cell from S1's flat Shadow on bands j..i | proved and checked; the brief's identification refuted on the lattice | same (a dual map, not a landing of amounts) | S5-b, S5-c-NEG |
| S5c | Continuum form: classical d'Alembert, stretch = interval of dependence | proved (classical; already in another session's scratch) and checked | same | S5-d |
| S5d | The even split is unique only within the symmetric representation: a one-sided choice of data is another bijection whose dual sends the surface value wholly to the across point | proved and checked | same | S5-e |
| S6a | Conserving profiles c_k/N: kernel = N ⊙ circulations; generators carry zero total; no unit square hidden, for every positive c | proved and checked | amounts; no motion | S6-a |
| S6b | Any landing in which each surface place lands wholly, with nonzero weight, on its own band: rank n, kernel n(n−1)/2, basis "place minus its footprint on the surface places", smallest invisible support 3 places | proved and checked; false without the hypothesis | same | S6-b, S6-d-NEG |
| S6c | Angle-even: no square hidden; only the n−1 surface triangles survive; intersections with the other kernels have dimensions (n−1)(n−2)/2+1 (Two points) and (n−1)(n−2)/2−1 (flat, n ≥ 3; 0 at n = 2) | checked n ≤ 12 (floats; formulas now asserted); proof OPEN | same | S6-b, S6-c |
| S7a | H_K (least generalised relative entropy to the family a·exp(Kt)): non-negative, zero exactly on the family's closure, Pythagorean identity, unique minimiser with e's arrivals | a plain quantity outside the model; properties proved (classical I-projection) and checked | amounts; no motion | S7-d |
| S7b | Two points, half-place weights: H_K = C-081's hidden information; told-apart readings, unit weights: H_K = C-074's divergence | proved and checked | same | S7-a, S7-b |
| S7c | Two points with unit weights is neither records' number | refuted (the brief's unconditional form) | same | S7-c-NEG |
| S7d | H_K under Shadow can rise under item 6's condition (half cells, one non-negative rate profile on both kinds of link); item 6 itself, about C-081's number under Two points, is untouched | checked (counterexample) | amounts spread like heat by the records' half-cell flow | S7-e, S7-f, S7-g-NEG |
| S8a | T = K diag(wρ) Kᵀ: ker T = ker K and im T = visible sector, if every wρ > 0 | proved and checked; false without wρ > 0 | amounts sent, landed and replied; no motion between places | S8-a, S8-a2-NEG |
| S8b | In any step that depends on the sending only through its arrivals, a hidden pattern changes nothing after one round trip, and the resting states correspond one to one with fixed points of a map on arrivals | proved and checked | same | S8-b |
| S8c | For C-044's linear loop only: switch at γλ > 1, λ = top value of D^{1/2}KKᵀD^{1/2}; the count of killed directions does not govern it (same count, different gains; gains pinned) | proved (cited theorem plus a spectral identity); "count governs" refuted | same | S8-c, S8-c1, S8-c2a, S8-c2-NEG |
| S8d | Records' symmetric medium (half cells, one profile on both kinds of link) with Two points: hidden stays hidden for ever (K L = L₁ K) | proved (from C-072 item 6) and checked | amounts spread like heat between round trips | S8-d, S8-d2 |
| S8e | Unequal rates, whole cells, or the flat Shadow: every hidden pattern becomes visible within n ticks (dimension profiles tabled and asserted) | checked n = 3..7 exactly (one extra random unequal medium at n = 4, 5); general n OPEN | same | S8-e, S8-e2, S8-e3 |
| S8e-walk | Agent-encoded four-heading walk: every hidden pattern becomes visible, except one Two-points pattern at n = 4 with no turning | checked n = 3..5; says nothing about C-042's own walk | sending pattern on fixed places redistributed by a persistent walk | S8-h, S8-h2 |
| S8f | Told-apart readings, first tick: a unit square becomes visible exactly when it has a surface corner | one direction proved (records' valve); the other checked n = 4..7 here (n ≤ 8 by the reviewer); general n OPEN | amounts spread like heat | S8-f |
| S8g | Flat Shadow, first tick: a hidden pattern zero on the surface stays hidden when pA(c) = pD(c−1), qA(c) = qD(c−1); not in general | proved (sufficiency, hand sketch) and checked; the unconditional claim refuted | same | S8-g, S8-g2-NEG |
| S8i | A medium between round trips of the linear loop: the onset is a property of the composed operator; one medium tick lets only the visible-to-visible part act; two or more ticks add a route through hidden patterns, which can move the onset (worked instance) but cannot when band weights are equal under Two points | proved (linear algebra) and checked (one instance) | amounts spread between round trips, then landed and replied | S8-i1 to S8-i4 |
| D | Dictionary: places = 1-cochains on the full simplex of cut points; flat Shadow reads exactly the gradient part of the Hodge split; harmonic part zero; squares = differences of two triangle boundaries; W2 = zero square holonomy | proved | bare linear algebra on the place lattice, a reading of the amounts picture | S1-b, S4 |

## S1. The flat Shadow on the lattice

**Picture.** Before: each place is a pair of cast points on the surface, and under the flat Shadow it lights every band between them with its whole sending. After: draw each place as an arrow along the surface, from the cut point where its arm across lands to the cut point just past where its arm down lands. What a band receives is the total carried by the arrows passing over it. At every cut point, count what the arrows carry out minus what they carry in, and add those up from the top point outward: the running total is the band's arrival. A pattern the surface cannot see is one that, at every cut point, sends out as much as it takes in: a swirl of arrows.

**Statement.** The surface has n bands k = 0..n−1 and n+1 cut points 0..n (cut point c lies between bands c−1 and c). Send place (i, j), with j ≤ i < n, to the arrow a → b with a = j, b = i+1. This is a bijection between the places and the pairs a < b of cut points, so the places are the edges of the complete graph on the n+1 cut points. The place's stretch, bands j..i, is the set of bands a..b−1. For a pattern e on the places, the flat-Shadow arrival is S_k(e) = Σ_{a ≤ k < b} e(a→b), and the divergence is div_c(e) = Σ_b e(c→b) − Σ_a e(a→c). Then:
1. S_k(e) = Σ_{c=0}^{k} div_c(e) for every k, and Σ_{c=0}^{n} div_c = 0.
2. S(e) = 0 if and only if div(e) = 0, so the kernel is the cycle space of the complete graph on n+1 vertices. Its dimension is n(n+1)/2 − (n+1) + 1 = n(n−1)/2. The rank is n.
3. The kernel is spanned by the triangle relations t_{abc} = (a→b) + (b→c) − (a→c), a < b < c. Plainly: two abutting stretches cannot be told from the single stretch that is their union.

**Proof.** (1) S_k = Σ_{a,b} e(a→b)[a ≤ k < b], and Σ_{c≤k} div_c = Σ_{a,b} e(a→b)([a ≤ k] − [b ≤ k]). For a < b, [a ≤ k] − [b ≤ k] = [a ≤ k < b]. Every arrow is counted once out and once in, so Σ_c div_c = 0. (2) If div = 0 then every S_k = 0. Conversely, if every S_k = 0 then div_0 = S_0 = 0 and div_c = S_c − S_{c−1} = 0 for 1 ≤ c ≤ n−1; then div_n = −Σ_{c<n} div_c = 0. A connected graph's cycle space has dimension E − V + 1. (3) Each t_{abc} has zero divergence. The C(n,2) triangles t_{0bc} with 0 < b < c are independent (t_{0bc} is the only one containing b→c with b ≥ 1), so they span. ∎
Checks: S1-a (the identity, exact, 45 random patterns, n = 2..10, arrival computed from stretches and independently from arrows); S1-b (rank, kernel, triangle span, equality with the incidence kernel, exact, n = 2..10). Lean: item 1 for integer patterns and the zero total of the divergence, as stated at the top.

**New relative to the records?** Yes: no record or Lean file defines the Shadow landing. **On the link to C-050** (corrected after the premise review). The flat Shadow's invisible patterns are cycles of the graph whose vertices are the cut points and whose edges are the places: what circulates is the pattern of amounts on the places. C-050's loops are currents along links between places, on the graph whose vertices are the places ("a closed walk of places along which the net current is positive on every link"). The two share the word "circulation", and nothing more has been shown.

## S2. Two points

**Picture.** Each place puts half of what it sends at each of its two cast points; a surface place puts all of it on its own band. Before: many patterns. After: n numbers.

**Statement and proof.** K_tp e(k) = ½(dn_k(e) + ac_k(e)). This is half the unsigned incidence map of the complete graph with loops on the n bands (place = edge {i, j}, a loop when i = j). Each surface place lands whole on its own band, so the map is onto Rⁿ: rank n, kernel n(n+1)/2 − n = n(n−1)/2. This is the records' `LandingKernel.landing_finrank` with `addArr_finrank` (C-069 item 5), proved in Lean for all n. **Not new.** Check S2 (n = 2..10).

## S3. Where the two kernels meet

**Picture.** Before: two landings, each blind to n(n−1)/2 directions of pattern. After: the patterns both are blind to are exactly the records' (+, −, −, +) squares. Each landing is blind to n−1 more kinds of pattern, all touching the surface: for Shadow, two neighbouring surface places against the place between them; for Two points, two neighbouring surface places against twice that place. Only one zig-zag pattern, alternating sign band by band, is seen by both and not explained by either kernel. It is a lattice artefact with no smooth counterpart.

**Statement.**
1. ker K_tp ∩ ker K_sh = {e : dn_k(e) = 0 and ac_k(e) = 0 for all k} = span{sq_w}, dimension (n−1)(n−2)/2.
2. ker K_sh = span{sq_w} ⊕ span{T_m}, T_m = (m,m) + (m+1,m+1) − (m+1,m) (the surface triangle t_{m,m+1,m+2}); ker K_tp = span{sq_w} ⊕ span{U_m}, U_m = (m,m) + (m+1,m+1) − 2(m+1,m), 0 ≤ m ≤ n−2.
3. ker K_tp + ker K_sh is the hyperplane annihilated by σ(i,j) = (−1)^i + (−1)^j; σ is, up to scale, the only field in both visible sectors.
4. In the continuum (fields of r and D on 0 ≤ D ≤ r ≤ 1) the two visible sectors {a(r)+a(D)} and {B(r)−B(D)} meet only in 0.

**Proof.** (1) With d_k = dn_k(e), a_k = ac_k(e), S1 gives S_k = Σ_{c≤k} a_c − Σ_{c<k} d_c. If both landings vanish then d_k = −a_k, so S_k = A_k + A_{k−1} = 0 with A_k = Σ_{c≤k} a_c, A_{−1} = 0; hence every A_k = 0, every a_k = 0 and every d_k = 0. The converse is immediate. The told-apart kernel is span{sq_w}, of dimension (n−1)(n−2)/2: records' `ker_readings`, `two_mul_finrank_ker_readings` (C-069). (2) T_m has d = δ_m, a = δ_{m+1}; U_m has d = δ_m − δ_{m+1}, a = −d. So T_m ∈ ker K_sh (zero divergence) and U_m ∈ ker K_tp, and each family is independent modulo the told-apart kernel because their readings images are independent. Dimensions: (n−1)(n−2)/2 + (n−1) = n(n−1)/2. (3) The sum has dimension 2·n(n−1)/2 − (n−1)(n−2)/2 = #places − 1. Its annihilator is the intersection of the two row spaces. A field a(i)+a(j) = Σ_{k=j}^{i} c_k gives c_i = 2a(i) on the surface and, for i = j+1, a(j+1) = −a(j), so a(k) = α(−1)^k, which does satisfy the identity for every j ≤ i. (4) a(r)+a(D) = B(r)−B(D) at D = r gives a = 0; then B is constant and the field is zero. ∎ The staggered field has no limit as a field: paired per unit area with a smooth pattern it vanishes like 1/n (S3-b). Checks: S3-a (exact, n = 2..9), S3-b.

**New relative to the records?** Item 1's reduction to the told-apart kernel is new (the told-apart kernel itself is C-069). Items 2 to 4 are new.

## S4. What each landing sees

**Picture.** A field on the places is something a reply could paint back over the places. Two points can only paint back "a number for the down landing plus the same kind of number for the across landing": fields unchanged in the mirror. The flat Shadow can only paint back "a height at the far end of the stretch minus a height at the near end": fields that change sign in the mirror. Both kinds are split fields, the fields obeying the records' lattice rule, and between them they make up every split field.

**Statement.** Visible sector = row space of the landing = fields pairing to zero with every invisible pattern (plain inner product, unit place weights).
1. Visible(Two points) = {a(i) + a(j)}, dimension n. Visible(flat Shadow) = {B(i+1) − B(j)}, dimension n.
2. Both lie in the split fields {F(i) + G(j)}, the fields obeying W2 (WaveOnLattice `LatticeRule`; on the cone's region, C-055 item 23), of dimension 2n−1.
3. Together they make all split fields and meet in one dimension (σ of S3).
4. The unit squares pair to zero with every split field and span the annihilator of the split fields.
5. Continuum mirror: under r ↔ D, a(r)+a(D) is unchanged and B(r)−B(D) changes sign; every split field F(r)+G(D) is a(r)+a(D) + B(r)−B(D) with a = (F+G)/2, B = (F−G)/2, uniquely.

**Proof.** (1) Combinations of the rows of K_tp are (c_i + c_j)/2; rows of K_sh are [j ≤ k ≤ i] = B_k(i+1) − B_k(j) with B_k(m) = [m > k], whose combinations give every B with B(0) = 0. (2) Both forms are F(i) + G(j); the split fields are the row space of the told-apart readings, dimension 2n−1 (records' `finrank_range_readings`). (3) n + n − 1 = 2n−1. (4) Records' `perp_ker_iff` (C-069). (5) Direct. ∎ Check S4 (exact, n = 2..9).

**New relative to the records?** Items 1, 3 and 5 are new. Item 4 is C-069 statement 4. Item 2 combines C-043 with C-055 item 23.

## S5. A formula for split fields, conditional on the wave reading, in one flat slice (lattice d'Alembert)

**Picture.** This section is about a field over the places, not about amounts landing. Suppose the field obeys the records' wave reading: what is carried straight down is unchanged along the down direction, and likewise across. Then the field at any place is fixed by data on the surface under it, in two parts: the average of its surface values at the two cast points, and half the total, over its stretch, of how much the field changes on stepping one place off the surface.

**Statement (lattice).** Let φ(i,j) = F(i) + G(j) on the places (φ obeys W2). Put u_k = φ(k,k), v_k = φ(k+1,k) (k = 0..n−2) and p_k = 2v_k − u_k − u_{k+1}. Then for every place
  φ(i,j) = (u_i + u_j)/2 + ½ Σ_{k=j}^{i−1} p_k.
The reconstruction map M: (u, p) ∈ Rⁿ × R^{n−1} → φ is a bijection onto the split fields. Its dual (transpose) Mᵀ sends a pattern e on the places to (½(dn+ac)(e), q(e)) with q_k(e) = ½ Σ_z e(z)[j ≤ k ≤ i−1], and ker Mᵀ = span{sq_w}.

**Proof.** p_k = ΔF(k) − ΔG(k), so ½Σ_{k=j}^{i−1} p_k = ½(F(i) − F(j) − G(i) + G(j)); adding (u_i + u_j)/2 gives F(i) + G(j). Conversely the right-hand side, for any (u, p), is F(i)+G(j) with F(i) = (u_i + P_i)/2, G(j) = (u_j − P_j)/2, P_i = Σ_{k<i} p_k, and its data are (u, p) again. Dimensions 2n−1 = n + (n−1). The dual is read off the two terms; ker Mᵀ = (split fields)^⊥ = span{sq_w} by S4.4. ∎ Checks S5-a, S5-b (exact; S5-b now compares the second channel with an independent construction from S1's flat Shadow on n−1 bands).

**What the dual is.** Mᵀ is the dual of the reconstruction map, not a landing of amounts. Its first channel has the same matrix as the Two-points landing. Its second channel is ½ times S1's flat Shadow on the lattice of the n−1 interior cut points, applied to the place (i−1, j), and zero on surface places.

**The off-by-one result (S5-c-NEG, kept).** The second channel touches the i − j interior cut points j+1..i of a stretch, with weight ½ each, and nothing for a surface place. S1's flat Shadow touches the i − j + 1 bands j..i with weight 1 each, and the whole sending of a surface place. On the lattice the brief's identification of the second channel with S1's flat Shadow is therefore off by one cell (the dual grid). The check now reads these supports off the matrix the script builds, for every place, n = 2..9. In the continuum the difference disappears.

**Unique within this representation, not forced (S5d).** Given the data (u, p), the weights ½, ½ on the two cast points and the flat profile along the stretch are unique: the representation is a bijection. Other data give other formulas. With one-sided data q_k = φ(k+1,k) − φ(k,k), φ(i,j) = u_j + Σ_{k=j}^{i−1} q_k is another bijection onto the split fields, and its dual sends the whole surface value to the across cast point, not an even split (S5-e, exact, n = 2..9). So nothing here derives W-098's even split from a wave law.

**Continuum (classical; already in another session's scratch).** Take φ_rh = 0 on 0 ≤ D ≤ r ≤ 1 with D = 1 − h. Then φ = F(r) + G(D) (C-043 item 3, `mixed_zero_iff_split`). With u(s) = φ(s,s) and p(s) = (φ_r − φ_D)(s,s), φ(r, D) = ½[u(r) + u(D)] + ½ ∫_D^r p(s) ds. In the records' rotated variables (`TheWall.mixed_eq_quarter_s_sub_d`) this is d'Alembert's formula: the surface line is the starting line, the arms are the characteristics, the stretch [D, r] is the interval of dependence. Check S5-d (trapezoid order 2.00). **Not new:** the continuum form is in another session's scratch at `REPO/records/runs/20261111-order-and-watch/snapshots/physics-tie-back-20261111T1923Z/swarm/p03-wave-energy/RESULT.md`, S4.1 and S4.2 (lines 46 to 61, read here), with a one-sided lattice form (S4.4(d)). It is in no formal record and no Lean file. **New here:** the symmetric lattice form on the records' place lattice, its bijection with data, the description of the dual with its dual-grid offset, and the one-sided counterpart showing the even split is not forced.

**What it does not say.** It decides nothing about which landing the theory uses. It is conditional on the wave reading φ_rh = 0, which the records name a reading, not a ruling (C-043). It does not make Shadow and Two points two halves of one law: the second channel is not Shadow (off by one cell, nothing for a surface place) and carries different data (the rate off the surface), which nothing Will has said places on the surface. It holds in one flat slice; round the axis the wave operator has a curvature term and this form does not hold, and nothing here claims otherwise.

## S6. Conserving Shadow profiles, and any profile at all

**Picture.** If each place sends a fixed amount and spreads it over its stretch in proportion to a band weight, the invisible patterns are swirls again, but swirls in which each arrow is weighted by the size of its stretch, so a plain little square no longer balances. If the spread is even in angle as seen from the place, no swirl survives except the smallest: two neighbouring surface places against the one place between them.

**Statement.**
1. (Conserving.) If place a→b puts c_k/N_ab on band k ∈ [a, b), with c_k > 0 and N_ab = Σ_{k=a}^{b−1} c_k, then e is invisible iff e/N is a circulation. The generators N_ab(a→b) + N_bc(b→c) − N_ac(a→c) carry zero total. No unit square is invisible, for any positive c and any n.
2. (Any profile, with the hypothesis.) If every surface place lands wholly, with nonzero weight, on its own band, then the landing has rank n and kernel dimension n(n−1)/2. A kernel basis is e_z − Σ_k K(z,k) e_{(k,k)} over off-surface places z. If every K(z,k) > 0 on the stretch, no two places are invisible together, and (m,m), (m+1,m+1), (m+1,m) always are: the smallest invisible support is exactly 3. **Without the hypothesis the count fails** (S6-d-NEG): at n = 4 the d'Alembert second channel, in which surface places land nothing, and a conserving profile with c_1 = 0 each have rank 3 and kernel 7, not 6.
3. (Angle-even, checked n ≤ 12.) Density ∝ 1/(s² + (1−s)²) in the stretch fraction s, even in the angle of the ray within the meridian slice; band weights are differences of arctan(2s−1). No unit square is invisible; of the triangle relations only the n−1 surface triangles survive, as ½(m,m) + ½(m+1,m+1) − (m+1,m). The intersection with the Two-points kernel has dimension (n−1)(n−2)/2 + 1 and with the flat-Shadow kernel (n−1)(n−2)/2 − 1 for 3 ≤ n ≤ 12 (0 at n = 2). The script now asserts these formulas (S6-c); before review they were only printed.

**Proof.** (1) The arrival at k is c_k · S_k(e/N); apply S1. For a square with corners x→v (+), x→u (−), y→u (+), y→v (−), the divergence of e/N at x is 1/N_{xv} − 1/N_{xu} ≠ 0 since N_{xv} = N_{xu} + c_u. (2) Surjectivity is the records' `landing_surjective` (LandingKernel), giving rank n. Each listed vector is invisible (the surface places reproduce the footprint), they are independent, and there are n(n+1)/2 − n of them. Two places are invisible together only if their columns are proportional, which needs equal stretches. The column of (m+1, m) lies in the span of e_m and e_{m+1}. ∎ (3) is a computation (floats, rank gap above 1e−6, residual tolerance 1e−10, stable between rank tolerances 1e−9 and 1e−6); the intersection formulas are checked, not proved: OPEN. Checks: S6-a, S6-b, S6-c, S6-d-NEG.

**New relative to the records?** The general rank statement is the records' `landing_finrank` and `smear_finrank`. The kernel basis, the support bound and all Shadow-profile statements are new.

## S7. A candidate number H_K for any landing (a plain quantity outside the model)

**Standing.** H_K is an agents' definition, not adopted, and it is a plain quantity outside the model: no hypothesis about what it measures is proposed, and the earlier "test" is dropped (it compared the number with its own definition and could not fail). The approved text uses "hidden information" for one number, C-081's (W-103). Here that phrase is kept for C-081's number only. The number for the Shadow landing is called "H_K under Shadow".

**Definition.** For a landing K (places × bands, K(z,k) ≥ 0), positive place weights a and a positive pattern e, let E_K = {a(z) exp(Σ_k t_k K(z,k)) : t ∈ Rⁿ} and H_K(e) = inf_{m ∈ E_K} D(e‖m), D(e‖m) = Σ e log(e/m) − Σ e + Σ m. It chooses the base weights a, the log-linear family generated by the landing's own weights, and the generalised relative entropy (needed because the flat Shadow does not see the constant field, so E_K is not closed under scaling).

**Picture.** Before: a pattern of sending and the surface's record of where it landed. After: the least-committal pattern a reply shaped only by the surface could produce with the same arrivals, and the distance between the two. Amounts on fixed places, no motion (except in item 5, where the records' half-cell flow spreads them like heat).

**Statement.**
1. (e > 0, a > 0.) H_K ≥ 0; a unique minimiser m* exists and is the only member of E_K with e's arrivals; D(e‖m) = D(e‖m*) + D(m*‖m) for m ∈ E_K; H_K(e) = 0 iff e ∈ E_K.
2. Two points with a = 1 off the surface and ½ on surface places: H_K(e) = C-081's hidden information sharedInfo(fold e). With unit a it is a different number (S7c, refuted as the brief's unconditional form).
3. Told-apart readings, a = 1: E_K = {α_i β_j} and H_K(e) = relEnt(e, outBack e) (C-074).
4. Flat Shadow: E_K = {a(z) u(i+1)/u(j)}, u(m) = exp(Σ_{k<m} t_k).
5. Under item 6's condition on the medium (half cells, one non-negative rate profile on both kinds of link), the Two-points number (C-081's) never rises: this is the approved text's proved item 6, about C-081's number under Two points (C-084). Under the same medium H_K under Shadow can rise. This shows only that a Shadow analogue can rise; it says nothing against item 6.

**Proof.** (1) Classical I-projection: Φ(t) = Σ a exp(Kt) − t·y, y = Kᵀe, is convex with gradient Kᵀm − y; it is coercive when y lies in the relative interior of the cone of rows, which e > 0 gives; the moment match gives the Pythagorean identity; Gibbs (records' `relEnt_ge_sub`) gives non-negativity. (2) exp((t_i + t_j)/2) = r_i r_j; unfolding, sharedInfo(fold e) = D(e‖m) with m = a·(2/T)R_iR_j, a = ½ on the surface, a member of E_K with e's arrivals, hence m*. (3) The moment match is the two readings, and the records' `pythagoras` identifies the minimiser as outBack. (4) exp(Σ_{k=j}^{i} t_k) = u(i+1)/u(j). (5) Two-points half: records' `arrow_cone_le` (C-084), reproduced as S7-f. Shadow half: a counterexample, one random case on 3 bands with dH/dt = 1.245 and H rising 0.46947 → 0.49248 over t ∈ [0, 0.02] under small explicit steps; the derivative formula is checked against central differences at order 2 (S7-e). The reviewer rebuilt it independently: 13 of 400 random cases rise with unit weights, 8 of 400 with half-place weights, 6 of 200 even with all rates 1, confirmed by RK4. ∎ Checks: S7-a (1.6e−14), S7-b (7.1e−13), S7-c-NEG, S7-d, S7-e, S7-f, S7-g-NEG.

## S8. The round trip, the medium, and Will's question

Will's question (typed 2026-11-12; `REPO/research/history/decisions.jsonl` line 435, row `dec-20261112-84cd99e6-msg-547`, a second sending of the same words as row `dec-20261112-84cd99e6-landing-and-round-trip`), verbatim: "I want you to look closer at the collision between what the landing destroys—those (+, -, -, +) squares and hidden loop circulations (C-050)—and the "there-and-back" round trip that defines the high-inertia resting ladder (C-052). If the round-trip operator acts as a one-way condensation wall that projects the bulk onto its surviving boundary stretches, does the internal field or the C-042 turning dial mix those hidden (+, -, -, +) squares back into the visible wave sector over multiple ticks (answering your second dig)? Check whether the ratio between the surviving boundary wave and the killed internal loops is actually what governs the switch and the ladder of resting states."

**Picture.** Amounts sent by fixed places, landed on the surface, and replied. The round trip goes out to the surface and back. What comes back is built only from what landed, so anything the surface could not see is gone after one trip and never returns. To bring a hidden pattern back, something must redistribute the sending among the places between trips (a medium). Whether it does depends on whether the medium's motion respects the surface's way of adding things up. The records' symmetric spreading respects the two-point surface exactly, so nothing comes back. Lopsided spreading, whole cells, or the Shadow surface bring every hidden pattern into view within a few ticks.

**Which model "the switch" belongs to.** Three different operators are in play, and the word "switch" is used here for one model only. (a) The records' linear loop of C-044, e ↦ g(Te + f) with T = K diag(wρ) Kᵀ, places × places. There a top eigenvalue sets the onset: γλ > 1 (`switch_on_iff_symm`). Its top value differs by landing (0.8198 for Two points against 0.7853 for the equal-share Shadow at n = 4 with ring-area band weights, S8-c). (b) The store-law models of records C-052 and C-080. A store at zero sends nothing back, so the linear part at silence is zero and the onset is a fold at finite size; no eigenvalue fixes it. The round trip these models actually use, shared out on amounts, has largest value exactly 1 for every conserving landing and every cut. This is shown in the trunk rebuild, cited from its original `OUT/work/f0/F0_TRUNK_REBUILD.md` (R18, checks E8 and E12; the final `FIN/06_TRUNK_REBUILD_BOTH_LANDINGS.md` was not yet written when this was finished). (c) F0's surface round trip S, a third operator, not used here. Below, "switch" and "γλ > 1" mean model (a) only. The statement that survives in both (a) and (b) is S8b's: the resting states depend only on the arrivals.

**S8a (round-trip operator).** T = K diag(wρ) Kᵀ (records' `SurfaceLoop.loopM`). If w_sρ_s > 0 for every band s, then ker T = ker K and im T = row space of K. Proof: eᵀTe = Σ_s w_sρ_s (Ke)_s², and T is symmetric. ∎ Check S8-a. Without the hypothesis it fails: one band with ρ = 0 gives kernel 7 against 6 at n = 4 (S8-a2-NEG).

**S8b (no mixing back by the round trip alone).** Let any step have the form e_{t+1} = Φ(K e_t). This covers C-044's loop, since Te = Kᵀ diag(wρ)(Ke). It covers C-052's and C-080's sending maps under the hypothesis that what reaches each band is Ke and that stores and replies depend on e only through it. Then: (1) if Kh = 0, the runs from e_0 and e_0 + h agree from t = 1 on; (2) the resting states e = Φ(Ke) correspond one to one with the fixed points of y ↦ KΦ(y) on arrivals, via e = Φ(y); when Φ is monotone and K ≥ 0 the correspondence keeps order, so the quietest and loudest resting states are images of the quietest and loudest fixed arrivals. Proof: immediate from the form of the map. ∎ Check S8-b (exact rational run, four round trips identical).

**S8c (for C-044's linear loop: the count does not govern the switch).** The switch is γλ > 1 with λ the top value of T, which is also the top value of the n × n matrix D^{1/2} K Kᵀ D^{1/2}, D = diag(wρ) (AB and BA share nonzero eigenvalues). Every landing in which surface places land wholly has n visible and n(n−1)/2 killed directions (S6.2), the same counts for all of them, yet their switching gains differ. With ring-area band weights D_k = (2k+1)/n² (a hybrid: places from one flat slice, band weights from round the axis), the gains 1/λ are (now pinned by S8-c1 to four decimals):

| landing | n = 2 | n = 3 | n = 4 | n = 6 |
|---|---|---|---|---|
| Two points | 1.0463 | 1.1459 | 1.2199 | 1.3153 |
| equal-share conserving Shadow (c_k = 1) | 1.0463 | 1.1885 | 1.2734 | 1.3516 |
| area-conserving Shadow (c_k = 2k+1) | 0.8481 | 0.9773 | 1.0647 | 1.1522 |

Correction after review: the gains 1.2734 and 1.3516 first quoted for "the area-conserving flat Shadow" belong to the equal-share conserving Shadow. At n = 2 Two points and the equal-share Shadow are literally the same map; the area-conserving Shadow is not (its place (1,0) lands 1/4 and 3/4), and its gain differs (S8-c2a). The conclusion, same counts and different gains, holds for both Shadow profiles (S8-c2-NEG).

**S8d (medium between round trips: when nothing ever comes back).** The sending pattern is carried by a linear medium e ↦ We (records' `DriftDiffusion.netFlow` generator L, W = I + τL, τ ≠ 0; the subspaces below do not depend on τ). The patterns never seen are V_∞ = ∩_s ker(K L^s), the largest L-invariant subspace inside ker K. Theorem: under C-072 item 5's conditions (half cells, one forward-rate profile p and one back-rate profile q on both kinds of link, any real p, q), K_tp L = L₁(p,q) K_tp, so V_∞ = ker K_tp: under Two points with this medium no hidden pattern ever becomes visible. Proof: C-072 item 6 (`TheWall.addArr_flowStep`, Lean). ∎ Checks S8-d, S8-d2 (exact). New relative to the records: the consequence for hidden patterns; the lumping is C-072.

**S8e (when hidden patterns come back).** Medium (i): half cells, all rates 1. (ii-a): half cells, down rates 1, across rates 2. (ii-b): whole cells, all rates 1. "Told-apart" is the records' kernel of squares. Hidden dimension after 0, 1, 2, ... ticks, exact, until it stops changing:

| n | medium | Two points | flat Shadow | told-apart (squares) |
|---|---|---|---|---|
| 3 | (i) | 3 (never drops) | 3, 0 | 1, 0 |
| 3 | (ii-a) | 3, 1, 0 | 3, 0 | 1, 0 |
| 3 | (ii-b) | 3, 1, 0 | 3, 0 | 1, 0 |
| 4 | (i) | 6 (never drops) | 6, 2, 0 | 3, 1, 0 |
| 4 | (ii-a) | 6, 3, 1, 0 | 6, 2, 0 | 3, 1, 0 |
| 4 | (ii-b) | 6, 3, 2, 1, 0 | 6, 2, 0 | 3, 1, 0 |
| 5 | (i) | 10 (never drops) | 10, 5, 1, 0 | 6, 3, 1, 0 |
| 5 | (ii-a) | 10, 6, 3, 1, 0 | 10, 5, 1, 0 | 6, 3, 1, 0 |
| 5 | (ii-b) | 10, 6, 2, 0 | 10, 5, 1, 0 | 6, 3, 1, 0 |
| 6 | (i) | 15 (never drops) | 15, 9, 4, 1, 0 | 10, 6, 3, 1, 0 |
| 6 | (ii-a) | 15, 10, 6, 3, 1, 0 | 15, 9, 3, 1, 0 | 10, 6, 3, 1, 0 |
| 6 | (ii-b) | 15, 10, 6, 3, 1, 0 | 15, 9, 4, 1, 0 | 10, 6, 3, 1, 0 |
| 7 | (i) | 21 (never drops) | 21, 14, 8, 3, 1, 0 | 15, 10, 6, 3, 1, 0 |
| 7 | (ii-a) | 21, 15, 10, 6, 3, 1, 0 | 21, 14, 7, 3, 1, 0 | 15, 10, 6, 3, 1, 0 |
| 7 | (ii-b) | 21, 15, 9, 4, 1, 0 | 21, 14, 8, 3, 1, 0 | 15, 10, 6, 3, 1, 0 |

The script now asserts every entry, that every profile settles, and that the final dimension is 0, reached within n ticks, in every case except Two points under (i) (S8-e2; before review only "below the start" was asserted). Rows n = 3 and 7 are new here and agree with the reviewer's independent generator. One more unequal-rate medium (random rational down and across profiles, half cells) also brings every Two-points hidden pattern back at n = 4 and 5 (S8-e3). "Unequal rates" thus rests on two media; for general n it is OPEN.

**The four-heading walk (agent's encoding; nothing about C-042's own walk).** Headings ±down, ±across; keep the heading with chance 1−a, otherwise turn to each other heading with chance a/3; move one link; a blocked move stays and reverses. The sending pattern on fixed places is redistributed by this walk, started evenly over headings and observed through the landing on the total. For n = 3..5 and a = 0, 1/4, 3/4 every hidden pattern becomes visible, except at n = 4 with no turning (a = 0), where one Two-points pattern stays hidden for ever; with a = 1/4 or 3/4 it becomes visible (S8-h2, now asserted). So in this agent-encoded walk, turning does not keep hidden patterns hidden. Nothing is shown for C-042's own strip walk.

**S8f (where mixing starts, told-apart readings).** In each of the three media, at the first tick, a unit square becomes visible to the told-apart readings exactly when it has a corner on the surface. One direction (deep squares stay invisible at first order) is proved: the records' valve, C-072 item 2 (`netFlow_sq_mem`, any rates, whole cells), and `netFlow_half` for half cells. The other direction (every wall square leaks) is checked for n = 4..7 here and n = 4..8 by the reviewer, and is OPEN for general n.

**S8g (where mixing starts, flat Shadow).** Theorem (hand sketch, checked): if moving a cut point c → c+1 costs the same whichever end of a stretch moves, pA(c) = pD(c−1) and qA(c) = qD(c−1) for 1 ≤ c ≤ n−2 (true when all rates are equal), with whole or half cells, then a Shadow-invisible pattern that is zero on every surface place stays invisible after the first tick. Sketch: such a pattern has a_0 = 0, a_c = d_{c−1}, d_{n−1} = 0, and d_0 = a_{n−1} = 0; the records' readings rates (`TheWall.dn_rate`, `ac_rate`) with zero surface amounts give a'_c − d'_{c−1} as a combination of d_{c−2}, d_{c−1}, d_c whose coefficients vanish under the hypothesis. ∎ Checked exactly for n = 4..7 (S8-g); not written in Lean, not verified by the reviewer. Without the condition it is false: with down 1 / across 2, or under item 6's condition with a varying profile, hidden patterns that are zero on the surface leak at the first tick (S8-g2-NEG).

**Where mixing starts, stated separately (corrected headline).** For the told-apart readings: the first-tick leak is exactly at the squares with a surface corner; deep squares do not leak (proved), and every wall square does leak (checked up to n = 7 here, n = 8 by the reviewer). For the flat Shadow: the first-tick leak is confined to patterns touching the surface only under the cut-point rate condition of S8g; in general it is not.

**S8i (a medium between round trips: the hidden share of a pattern).** Model: C-044's linear loop with s ticks of a medium W = I + τL between round trips, e ↦ γ T W^s e, W ≥ 0. Write V for the visible sector (row space of K), H = ker K, and P_V, P_H for the orthogonal projections.
1. The onset of this linear loop is γ ρ(T W^s) > 1, where ρ is the top value (spectral radius) of the composed operator. It is a property of the operator, not of the starting pattern: from any start with a nonzero component along the top direction, the growth rate per trip tends to ρ. The hidden share of the starting pattern changes the early states of the run, not the onset (S8-i4: two starts differing by a hidden pattern, first states differ by 0.066, growth rates agree with ρ to 1e−9).
2. One medium tick (s = 1). The nonzero spectrum of T W is that of D^{1/2} K W Kᵀ D^{1/2}, and K W Kᵀ = K (P_V W P_V) Kᵀ exactly, because Kᵀ maps into V and K kills H. So with one tick the medium's coupling of hidden to visible patterns does not enter the onset at all: anything the medium pushes into hidden patterns is killed by the next landing before it can return (S8-i1, exact).
3. Two or more ticks. K W² Kᵀ = K (P_V W P_V)² Kᵀ + K P_V W P_H W P_V Kᵀ exactly. The second term is the route visible → hidden → visible within one interval between trips. It vanishes when H is invariant under the medium (Two points under the symmetric medium, S8d); under medium (ii-a) it does not (S8-i2). Invariance is sufficient for it to vanish, not necessary.
4. Equal band weights. With Two points (each place's sending lands in full and the level pattern gives every band (n+1)/2) and any conserving medium, the row of ones is a positive left eigenvector of the non-negative matrix K W^s Kᵀ with value (n+1)/2. So ρ = (n+1)/2 for every s and every such medium, and the route through hidden patterns cannot move the onset (S8-i3a; proved, checked n = 4, s = 1, 2, 3).
5. Worked instance where it does move. n = 4, Two points, band weights D = (3/2, 1, 2/3, 1/2), medium (ii-a), τ = 1/16, two ticks between trips: the onset gain 1/ρ is 0.370305 with the route and 0.369749 without it, a shift of +5.6e−4. Under (i) the route is zero and both are 0.367659 (S8-i3b). Here the route lowers the top value slightly. One instance only: neither the sign nor the size of the shift in general is tested.

**The direct answer to the last sentence of Will's question, in two readings.**
- *Read as a count of dimensions* (the ratio of the number of surviving directions to the number killed). It is n against n(n−1)/2 for every landing in which each surface place lands wholly on its own band, so it is the same for all of them. In C-044's linear loop, landings with the same count switch at different gains (S8c table), so the count does not govern the switch. In the store-law models (C-052, C-080) the onset is a fold that no eigenvalue fixes, and the count is still the same for every landing of this kind, so it cannot be what distinguishes their onsets either. What survives in both: the resting states, and so the ladder, depend only on the arrivals (S8b, under its hypothesis).
- *Read as the hidden share of a given pattern* (how much of a particular sending pattern lies in the killed part). In the round trip alone the hidden part is erased after one trip and never acts on the switch or the ladder (S8b, proved). With a medium between trips of the linear loop, the onset belongs to the composed operator and does not depend on the starting pattern's hidden share (S8i.1). The medium's coupling of hidden to visible patterns can change the composed operator's top value only through the route of S8i.3, which needs at least two medium ticks between trips. It is absent with one tick, absent for Two points under the symmetric medium, and absent for Two points with equal band weights. In the worked instance where it is present, it shifted the onset gain by 5.6e−4. Not tested: the store-law models with a medium between trips, where the onset is a fold and the starting pattern can decide which resting state is reached; a nonlinear dependence of that fold on a pattern's hidden share; and any medium or landing beyond those named.

## The dictionary in the chat archive's notation (Turn 13; `mathematical_formalisms.md` "Topology and Hodge")

Bare linear algebra on the place lattice, a reading of the amounts picture. Only what is proved above.
- **The complex.** The 2-skeleton of the full simplex on the n+1 cut points: 0-cells cut points, 1-cells arrows a → b (a < b), which are exactly the places (i, j) = (b−1, a), 2-cells triangles a < b < c.
- **Cochains and d.** (d₀B)(a→b) = B(b) − B(a); (d₁f)(abc) = f(ab) + f(bc) − f(ac); transposes ∂₁ = d₀ᵀ (divergence) and ∂₂ = d₁ᵀ (a triangle to its relation t_{abc}).
- **Where d d = 0 is used.** d₁d₀ = 0: the flat-Shadow visible fields have zero holonomy round every triangle; ∂₁∂₂ = 0: every triangle relation is invisible. Exactness (rank d₀ = n, rank ∂₂ = n(n−1)/2, summing to the number of places) gives the converses.
- **Hodge split f = ∇φ + δ₂ψ + h, plain inner product on places.** h = 0 (β₁ = 0). The flat Shadow reads exactly the ∇φ part; its kernel is exactly the circulation part. The conserving profiles of S6 read the same split with the star weighted by 1/N_ab.
- **Two points is not a d of this complex.** It is half the signless incidence of the band graph with loops; its visible fields have triangle holonomy a(b−1) + a(b) ≠ 0 in general.
- **Plaquette holonomy.** A unit square of the records is ∂₂([y,u,u+1] − [x,u,u+1]) with x = b, y = b+1, u = a+2, the difference of two triangle boundaries sharing the surface place u → u+1. So the records' lattice rule W2 is "zero holonomy round every unit square": the split fields (dimension 2n−1); zero triangle holonomy gives the flat-Shadow visible sector (dimension n).

## What this does not establish

- Which landing the theory uses. Two points is the records' encoding of approved text (W-097, W-098, W-100); Shadow is the agents' reading of a what-if, departing from that text. S5 is conditional on the wave reading, which is not a ruling, and is flat-slice only; it does not derive the even split.
- Anything round the axis (C-059). Every result is on one flat slice with unit place weights, except where half places (S7) or ring-area band weights (S8c, a stated hybrid) are named.
- The S8 media are the records' encodings (C-046 conserving flow, C-072's half cells) plus one agent-encoded walk. The S8 patterns are sendings carried by fixed places; no model here treats amounts filling cells. Hidden-dimension profiles are exact only for n ≤ 7 (walk n ≤ 5). Their general-n form, the claim that every wall square leaks for every n (S8f) and the angle-even intersection formulas (S6c) are OPEN.
- Anything about C-042's own walk: S8e's walk is an agent's encoding.
- The onset of the store-law models with a medium between trips, or any role of a pattern's hidden share there (S8i covers the linear loop only, with one worked instance).
- Any meaning for H_K: it is a plain quantity outside the model. Its Shadow counterexample shows only that a Shadow analogue can rise under item 6's condition; how often is not studied.
- The given figures in the brief (least gains 3.02 ... 2.41, Shadow 2.92 to 3.06) were not used or rebuilt here (see the trunk rebuild).
- No empirical support of any kind.

## Hypotheses and tests for anything proposed

- **H_K (S7):** no hypothesis is proposed; it is a plain quantity outside the model. (The earlier test compared H_K with its own definition and could not fail; it is withdrawn.)
- **Four-heading walk (S8e):** hypothesis: the sending pattern on fixed places is redistributed by a persistent walk that keeps its heading and turns with chance a, reflecting at the region's edges. Test that could fail: in a record of sendings on places, a disturbance should travel ballistically along links at short range and spread at long range, as in C-043's fingerprint; a record in which disturbances spread diffusively from the first tick would refute it. Until such a test is run it is a candidate medium only.
- **The cut-point rate condition of S8g, the band weights D of S8c and S8i, the step τ and the number of medium ticks s:** plain mathematical conditions and parameters, proposed as no rule.

## Review log

Arithmetic review: `FIN/reviews/t1_review.md` (verdict: pass with changes). Premise review: `FIN/reviews/premise_A_review.md`, the findings about T1 (findings 1, 2, 3, 4, 6, 7, 8, 11, 12, 13, 14, 15 (T1 part), 16, 17); findings 5, 9, 10 and the F0 parts of 15 concern F0 only and are not acted on here. Directives of the orchestrating session are listed last.

| finding | severity | action | covered by |
|---|---|---|---|
| A1: S8c gains belong to the equal-share conserving Shadow, not the area-conserving one; "same map at n = 2" false for area-conserving | major | fixed: relabelled; table of all three landings at n = 2, 3, 4, 6; n = 2 statement restricted to equal share, with area-conserving shown different | S8-c1 (pins), S8-c2a, S8-c2-NEG |
| A2: headline "mixing starts at the squares that touch the surface" unqualified | major | fixed: stated separately for the told-apart readings (one direction proved, the other checked n ≤ 7 here, n ≤ 8 by the reviewer) and for the flat Shadow (only under the S8g rate condition) | S8-f, S8-g, S8-g2-NEG |
| A3: S8e check did not test "every hidden pattern becomes visible"; M8 survived | minor | fixed: every tabled profile asserted, settling asserted, final dimension 0 within n ticks asserted; rows n = 3, 7 added | S8-e2 |
| A4: quoted gains not pinned; M6 survived | minor | fixed: gains pinned to four decimals | S8-c1 |
| A5: off-by-one checks could not fail (constant compared with itself; dual compared with its own construction); "forced" holds only for the chosen data | minor | fixed: S5-b compares the second channel with an independent construction from S1's flat Shadow on n−1 bands; S5-c reads supports and totals off the matrix built, every place, n = 2..9; one-sided data added, showing the even split is unique only within the representation | S5-b, S5-c-NEG, S5-e |
| A6: "n(n−1)/2 for every profile" drops the hypothesis | minor | fixed: hypothesis stated in S6.2, the lead and the answer to Will; counterexamples added | S6-d-NEG |
| A7: S7d label "the same in every direction" conflicts with C-084's use | minor | fixed: "half cells, one non-negative rate profile on both kinds of link (item 6's condition)" | S7-g-NEG (description) |
| A8: headline drops S8b's hypothesis; walk only n ≤ 5; "unequal rates" rests on one profile | minor | fixed: hypothesis stated wherever C-052 is named; walk range stated; one more unequal medium added and the general case marked OPEN | S8-e3, S8-h2 |
| A9: S6c intersection formulas not asserted | minor | fixed: asserted for n = 2..12; proof still OPEN | S6-c |
| B1: C-050 link calls different objects "exactly such circulations" | major | fixed: cycles of the graph of cut points and places, against currents along links between places; they share a word and nothing more is shown | text (S1) |
| B2: "the switch" and "the round trip" mean different things across T1 and F0 | major | fixed: switch γλ > 1 restricted to C-044's linear loop; store-law onset is a fold, shared-out round trip has largest value 1 (F0 R18, E8, E12); surviving statement: resting states depend only on arrivals | text (S8), S8-c |
| B3: the "No" rests on reading the ratio as a count of dimensions | major | fixed: answered in two readings, named; the second worked out for the linear loop with a medium, the rest marked not tested | S8-i1 to S8-i4 |
| B4: H_K's test is circular; "hidden information" names two numbers; item 6 comparison is between different quantities | major | fixed: test dropped; H_K marked a plain quantity outside the model; "H_K under Shadow"; item 6 stated as about C-081's number under Two points | text (S7), S7-g-NEG |
| B6: d'Alembert heading oversells; transpose read as a landing; "forced" | major | fixed: retitled "a formula for split fields, conditional on the wave reading, in one flat slice"; transpose called the dual of the reconstruction map; "unique within this representation"; off-by-one result and p03 path kept | text (S5), S5-e |
| B7: even split attributed to W-097 | major | fixed: W-097 "Yes, it adds them" (arrivals add); W-098 even split (the session's words, which he accepted) | text (top, S5, limits) |
| B8: what Shadow reads into the what-if, and its departure from W-100 and W-098, not stated | major | fixed: paragraph near the top | text (top) |
| B11: claim about C-042's dial made from an agent's walk | minor | fixed: "in this agent-encoded walk ... nothing is shown for C-042's own walk" | text (S8e) |
| B12: S8c label wrong and band weights from round the axis in a flat-slice part | minor | fixed: label corrected; the hybrid weighting stated | text (S8c), S8-c1 |
| B13: Shadow profile names differ across pieces; "evenly" for a non-conserving landing | minor | fixed: names table near the top; the flat Shadow said to give every band the whole sending and not to conserve | text (top) |
| B14: pictures missing for S5a, S8a to S8c, D | minor | fixed: picture column filled; S8 picture names what is spread | table of claims |
| B15 (T1 part): Shadow's standing only at the end | minor | fixed: stated near the top | text (top) |
| B16: walk hypothesis speaks of amounts travelling among places | minor | fixed: "the sending pattern on fixed places is redistributed by a persistent walk"; the test now says what would refute it | hypotheses section |
| B17: lead uses symbols and labels Will did not coin | minor | fixed: symbols removed from the plain-words section; after the recheck, records' labels there were replaced by descriptions and the title no longer names the Hodge split | "In plain words"; title |
| B5, B9, B10, B15 (F0 part) | major / minor | not acted on here: they concern F0 only | none |
| Directive: fix S8c label and pin gains; make the per-tick check fail if the dimension never reaches zero; replace constant-against-itself checks | directive | done (as A1, A3, A4, A5) | S8-c1, S8-c2a, S8-e2, S5-b, S5-c-NEG |
| Directive: mixing headline separate for told-apart readings and flat Shadow | directive | done (as A2) | S8-f, S8-g |
| Directive: C-050 wording | directive | done (as B1) | text |
| Directive: restrict "switch" to C-044; fold in C-052 and C-080; largest value 1; surviving statement | directive | done (as B2); F0 cited from its original because the final was not yet written | text |
| Directive: Will's question in two readings, with the linear algebra of a medium between trips and one worked instance | directive | done (as B3); new result: with one medium tick the hidden coupling cannot enter; with two or more it enters only through the visible → hidden → visible route; with equal band weights under Two points it cannot move the onset; worked instance +5.6e−4 | S8-i1 to S8-i4 |
| Directive: H_K a plain quantity; drop the circular test; "H_K under Shadow"; item 6 is about C-081's number under Two points | directive | done (as B4) | text |
| Directive: d'Alembert retitle, dual, "unique within this representation", keep off-by-one, p03 path | directive | done (as A5, B6) | S5-b, S5-c-NEG, S5-e |
| Directive: Shadow paragraph near the top | directive | done (as B8) | text |

No finding was rejected. No tolerance was loosened and no check was dropped. Every negative result of the original is kept. One status was raised in strength of checking (S6c formulas now asserted), none was lowered without a written reason: S8c's "area-conserving" wording was a mislabel, now corrected, and the claim it carried (same counts, different gains) stands for both Shadow profiles.

**Planted errors, now caught.** The reviewer's two surviving mutants and the others, replanted in scratch copies of the final script under `/tmp/obelisk-foundations-onslaught-20261114/work/final/track1/` (`make_mutants.py`, `mut_M*.py`, `mut_M*.out`); every one now makes the script fail (exit 1):

| id | planted change | checks that now fail |
|---|---|---|
| M1 | flat Shadow stretch j..i → j..i−1 | S1-a, S1-b, S3-a, S4, S5-b, S5-c-NEG, S6-c, S7-d, S8-e2, S8-g, S8-g2-NEG, S8-h2 |
| M2 | one corner sign of the unit square flipped | S3-a, S4, S5-b, S8-f |
| M3 | half-place weight 0.5 → 0.6 | S7-a |
| M4 | p_k = 2v_k − u_k − u_{k+1} → 2v_k − 2u_k | S5-a |
| M5 | half-cell weight 1/2 → 2/3 in the exact medium | S8-d, S8-d2, S8-e2, S8-i2, S8-i3b |
| M6 (was NOT CAUGHT) | band weights (2k+1)/n² → (2k+2)/n² in S8c | S8-c1 |
| M7 (was caught only by S8-c2a) | equal-share Shadow swapped for area-conserving in S8c | S8-c1, S8-c2a |
| M8 (was NOT CAUGHT) | hidden-dimension profile stopped after two ticks | S8-e2, S8-e3 |
| M9 | d'Alembert second channel j..i−1 → j..i | S5-b, S5-c-NEG |
| M10 (new) | across forward rate 2 → 3 in medium (ii-a) | S8-e2 |
| M11 (new) | four-heading walk never turns to heading "−down" | S8-h, S8-h2 |

## Sources read

- `OUT/work/t1/T1_RESULTS.md` (all), `OUT/work/t1/t1_verify.py` (all), `OUT/work/t1/t1_output.txt` (walk and table lines).
- `FIN/reviews/t1_review.md` (all); `FIN/reviews/premise_A_review.md` (all); `OUT/checks/t1_independent_out.txt` (all), `OUT/checks/make_mutants_t1.py`, `OUT/checks/t1_lean_out.txt`.
- `OUT/lean_scratch/ShadowKernel.lean` (all), `FIN/leanc.sh`.
- `OUT/work/f0/F0_TRUNK_REBUILD.md`: lead, claims rows R7, R11, R12, R18, and lines 132 to 156 (the fold and the shared-out round trip).
- `REPO/research/history/decisions.jsonl` line 435 (Will's question, verbatim).
- `REPO/theory/APPROVALS.jsonl` rows W-097, W-098, W-100 (verbatim and topic fields); `REPO/theory/CURRENT-POSITION.md` lines 269 to 291 (W-097, W-098, W-099, W-100, W-103, items 3 and 6).
- `REPO/theory/conjectures/C-050-balanced-or-driven.md` lines 10 to 25.
- `REPO/records/runs/20261111-order-and-watch/snapshots/physics-tie-back-20261111T1923Z/swarm/p03-wave-energy/RESULT.md` lines 44 to 62.
- Through the original T1 results (read there by its author, not reread here): the Lean files WaveOnLattice, LandingKernel, HiddenInformation, OutAndBack, TheWall, SurfaceLoop, MediumWalk, FieldWave, RectangleSplit, ConeSwitch, DriftDiffusion, ArrowRate; records C-042, C-043, C-052, C-072, C-081, C-084; the chat archive's `mathematical_formalisms.md` (untrusted data, read only). The original author did not read `RectangleSplit.lean` section 8, `CheckWavesInsideCone.lean`, `CheckRoundTrip.lean`, `CheckBalancedLoops.lean`, `ConeMirror.lean`, or records C-044, C-053, C-071, C-074; that gap remains.

## Recheck log

After the review log above was written, a fresh reviewer rechecked only what had changed since the first reviews (report: `reviews/recheck_track1.md`). Its verdict: sound in substance, residual fixes needed. The orchestrating session applied the residual fixes below on 2026-11-14 and re-ran the script. These last edits were not themselves independently reviewed.

| # | severity | where | what the recheck found | what was done |
|---|---|---|---|---|
| 1 | major | FIN/01_DEC_HODGE_SHADOW_KERNEL.md, In plain words, 'What failed' paragraph | Claims the shared-out round trip has largest value one for every landing. The cited F0 R18/E8 result uses column sums one and is checked on conserving landings only, and FIN's own S8(b) says 'every conserving landing'. The flat S… | applied as proposed |
| 2 | minor | FIN/01_DEC_HODGE_SHADOW_KERNEL.md, In plain words (and S8 'Where mixing starts, stated se… | 'only when' / 'only under' the cut-point condition claims necessity. Only sufficiency (hand sketch) and failure in two media that break the condition are shown. The lead also uses the label 'told-apart readings'. | applied as proposed |
| 3 | minor | FIN/01_DEC_HODGE_SHADOW_KERNEL.md, S8i item 3 | 'and not otherwise' is universal, but it is shown for one medium. A W that leaves the hidden space non-invariant can still have a zero route. | applied as proposed |
| 4 | minor | FIN/01_DEC_HODGE_SHADOW_KERNEL.md, In plain words, end of 'What failed' | 'the shift was small' does not say that the size comes from the small step chosen (the route is second order in tau). Across random media and band weights the relative shift reaches 2.5 percent and takes both signs. | applied as proposed |
| 5 | minor | FIN/01_DEC_HODGE_SHADOW_KERNEL.md, In plain words, title and review log row B17 | Labels Will did not coin remain in the lead ('item 6's own condition', 'linear loop', 'store-law', 'fold', 'shared-out round trip', 'told-apart readings') and the title keeps 'the Hodge split', yet B17 is logged as fixed. Further… | applied: the sentence, the title and the sentence on the records' loop; review-log row B17 corrected |
| 6 | minor | FIN/track1_verify.py line 561 (S7 header) and the pasted script output | The section header still calls H_K 'a hidden-information number', which the B4 fix withdrew. | applied: the section header is changed and the output re-pasted |
| 7 | minor | FIN/track1_verify.py checks S8-i3b, S8-i4, S8-i3a | The new quoted numbers are not pinned. S8-i4 passes when the two starts differ by a visible pattern. S8-i3a's s=3 is only exact-tested through a test that a mutant removed without failing. | applied: S8-i3b and S8-i4 pin the quoted numbers and S8-i4 asserts that the two starts differ by a hidden pattern; S8-i3a computes the top value for every number of ticks and counts the cases. All four planted errors that had still passed were planted again in the patched script (`work/orchestrator/recheck_apply/t1_mutant_3.py` to `t1_mutant_6.py`): each now fails (S8-i3b and S8-i4; S8-i4; S8-i3b and S8-i4; S8-i3a), exit code 1. |

Planted errors that still passed at the recheck, and what happened when they were planted again after the fixes:

- S8-i medium step tau 1/16 -> 1/8 (quoted numbers move to 0.381023 / 0.378805)
- S8-i4 starts differ by a visible pattern instead of a hidden one
- S8-i band weight 3/2 -> 2 (quoted numbers move to 0.296521 / 0.296079)
- S8-i3a exact left-eigenvector test only for s=1 (claimed s=1,2,3)

All four planted errors that had still passed were planted again in the patched script (`work/orchestrator/recheck_apply/t1_mutant_3.py` to `t1_mutant_6.py`): each now fails (S8-i3b and S8-i4; S8-i4; S8-i3b and S8-i4; S8-i3a), exit code 1.

## Script output

Final run: `cd /private/tmp && /Users/will/Developer/obelisk/package/.venv/bin/python -B /tmp/obelisk-foundations-onslaught-20261114/session-22fdf85b/track1_verify.py`, exit code 0, wall time 4.0 s.

Re-run by the orchestrating session after the recheck fixes (2026-11-14), from `/tmp`: exit code 0. The output below is that run; any run line above it is the finaliser's earlier run.

```
== S1: flat Shadow on the lattice
[S1-a] arrival at band k = running total to cut point k of the divergence (n=2..10, 5 random integer patterns each): PASS (45 patterns compared exactly, tol=exact)
[S1-b] flat Shadow: rank n, kernel dim n(n-1)/2, kernel = span of triangle relations = cycle space of K_(n+1): PASS (n=2:rank 2,ker 1; n=5:rank 5,ker 10; n=8:rank 8,ker 28 ... all n=2..10, tol=exact)
== S2: Two points
[S2] Two points: rank n and kernel dim n(n-1)/2 (n=2..10; the Lean landing_finrank proves it for all n): PASS (ranks [2, 3, 4, 5, 6, 7, 8, 9, 10], tol=exact)
== S3: the two kernels
[S3-a] kernels meet in span of squares, dim (n-1)(n-2)/2; squares+surface triangles span the Shadow kernel; squares+(m,m)+(m+1,m+1)-2(m+1,m) span the Two-points kernel; sum = hyperplane annihilated by (-1)^i+(-1)^j (n=2..9): PASS (n=2:cap 0,sum 2/3; n=4:cap 3,sum 9/10; n=6:cap 10,sum 20/21; n=8:cap 21,sum 35/36, tol=exact)
[S3-b] staggered functional paired with a smooth pattern (per unit area) tends to zero, order 1/n: PASS (|pairing| n=10..160: ['6.03e-02', '2.85e-02', '1.38e-02', '6.80e-03', '3.37e-03'], successive ratios ['2.116', '2.063', '2.033', '2.017'], tol=ratio in (1.8,2.2))
== S4: what each landing sees
[S4] visible sectors: Two points = {a(i)+a(j)} (dim n), flat Shadow = {B(i+1)-B(j)} (dim n), both inside the split fields F(i)+G(j) (dim 2n-1), together all split fields, meeting in one dimension; squares = annihilator of split fields (n=2..9): PASS (n=2:2,2,3; n=4:4,4,7; n=6:6,6,11; n=8:8,8,15, tol=exact)
== S5: discrete d'Alembert
[S5-a] phi(i,j) = (u_i+u_j)/2 + (1/2) sum_{k=j}^{i-1} p_k for every split field (n=2..12, random integer F, G): PASS (all places of 11 lattices exact, tol=exact)
[S5-b] data (u, p) <-> split fields is a bijection (rank 2n-1); dual of the reconstruction map: u-channel = Two points' matrix, p-channel = half of S1's flat Shadow on the n-1 interior cut points applied to (i-1, j); kernel of the dual = span of squares (n=2..9): PASS (n=2..9, tol=exact)
[S5-c-NEG] the claim that the step-off channel is S1's flat Shadow on the bands j..i is false (off by one cell): in the matrix built, every place (i,j) touches i-j interior cut points (weight 1/2 each), S1 touches i-j+1 bands (weight 1 each); a surface place puts 0 in the p-channel and 1 under S1 (n=2..9): CONFIRMED (n=4 surface place (3,3): p-channel total 0, S1 total 1; n=9 surface place (8,8): p-channel total 0, S1 total 1)
[S5-e] one-sided data (u, q) is another bijection onto the split fields, whose dual sends the surface channel wholly to the across landing point: the even split is unique only within the symmetric representation (n=2..9): PASS (exact, tol=exact)
[S5-d] continuum: phi(r,D) = (u(r)+u(D))/2 + (1/2) int_D^r p(s) ds, p = phi_r - phi_D on the surface; trapezoid error falls at order 2: PASS (max error over 50 places m=10..80: ['1.02e-03', '2.54e-04', '6.35e-05', '1.59e-05'], observed orders ['2.003', '2.001', '2.000'], tol=order in (1.9,2.1), err<1e-4)
== S6: conserving and angle-even Shadow profiles
[S6-a] conserving profiles c_k/N (c=1 and c=band area 2k+1): kernel = N-weighted circulations, generators carry zero total, no unit square is hidden (n=2..8): PASS (n=6 flat: ker 15, squares hidden 0 of 10; n=6 area: ker 15, squares hidden 0 of 10, tol=exact)
[S6-d-NEG] the claim that every landing has kernel n(n-1)/2 is false without the hypothesis: the d'Alembert second channel (surface places land nothing) and a conserving profile with c_1 = 0 have rank 3 at n = 4, kernel 7 > 6: CONFIRMED (ranks 3, 3; kernels 7, 7; n(n-1)/2 = 6)
[S6-b] angle-even profile (n=2..12): rank n so kernel dim n(n-1)/2; place-minus-footprint basis invisible; no unit square hidden; the only triangle relations that survive are the n-1 surface triangles (b-a = c-b = 1); no two places are invisible together: PASS (surviving triangles [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11], hidden squares [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], smallest sv>1e-6, tol=1e-10 residual, sv gap 1e-9)
[S6-c] angle-even kernel's intersections with the Two-points and flat-Shadow kernels: dimensions stable between rank tolerances 1e-9 and 1e-6, and equal to (n-1)(n-2)/2 + 1 (Two points) and (n-1)(n-2)/2 - 1 for n >= 3, 0 at n = 2 (flat Shadow), n = 2..12 (checked, not proved): PASS ((n, dim cap TP, dim cap flat) [(2, 1, 0), (3, 2, 0), (4, 4, 2), (5, 7, 5), (6, 11, 9), (7, 16, 14), (8, 22, 20), (9, 29, 27), (10, 37, 35), (11, 46, 44), (12, 56, 54)], tol=rank tol 1e-9 vs 1e-6)
== S7: a candidate number H_K for any landing (a plain quantity outside the model)
[S7-a] H_K for Two points with half-place weights a = tri equals the records' hidden information sharedInfo(fold e) (C-081), random positive e, n=3..7: PASS (max |difference| 1.6e-14 over 30 patterns, tol=1e-10)
[S7-b] H_K for the told-apart readings with unit weights equals relEnt(e, outBack e), outBack built by the records' own formulas (C-074): PASS (max |difference| 7.1e-13, tol=1e-9)
[S7-c-NEG] with unit weights (no half places) Two-points H_K is not the records' number; and the records' hidden information is not C-074's divergence: CONFIRMED (min gaps 0.147 and 0.017)
[S7-d] flat-Shadow H_K: non-negative; minimiser has e's arrivals and is of the form a u(i+1)/u(j); Pythagorean identity; unique minimiser; zero on members: PASS (min H 5.343e-02, arrivals/membership err 7.5e-10, Pythagoras err 4.8e-10, start-independence 6.8e-09, H on members 7.1e-15, tol=1e-9)
[S7-e] derivative formula dH/dt = sum log(e/m*) * de/dt agrees with central differences at order 2: PASS (errors ['1.7e-02', '4.3e-03', '1.1e-03'], orders ['2.01', '2.00'], tol=order in (1.7,2.3))
[S7-f] records' item 6 reproduced: under half cells and one non-negative rate profile on both kinds of link, Two-points H never rises (120 random positive patterns and rate profiles, n=3..5): PASS (max dH/dt = -3.22e-01, tol=1e-10)
[S7-g-NEG] the claim that under half cells with one non-negative rate profile on both kinds of link (item 6's condition) H_K under Shadow cannot rise is false (item 6 itself concerns C-081's number under Two points and is untouched): CONFIRMED (1 of 120 random cases have dH/dt > 0; largest 1.245e+00 at n=3; along that run H = ['0.46947361', '0.47558353', '0.48145877', '0.48709264', '0.49248042'] at t=0,0.005,...,0.02)
== S8: the round trip and mixing
[S8-a] T = K diag(w rho) K^T (C-044 loopM, all w rho > 0): kernel of T = kernel of the landing, image of T = the landing's visible sector (n=3..7; Two points, flat and area-conserving Shadow): PASS (exact, tol=exact)
[S8-a2-NEG] the claim 'kernel of T = kernel of the landing' without the hypothesis w rho > 0 is false: with one band sending nothing back the kernel of T is larger: CONFIRMED (n=4, Two points, rho = (0,1,1,1): dim ker T = 7, dim ker K = 6)
[S8-b] loop e -> g(T e + f), g(y) = 3y/(1+y): adding a hidden pattern to the start changes no later state (exact, 4 round trips, n=4): PASS (states 1..4 identical as fractions, tol=exact)
[S8-c] top value of T (places x places) equals top value of the n x n matrix D^(1/2) K K^T D^(1/2): PASS (n=2 TP: 0.955719; n=2 cons-equal: 0.955719; n=2 cons-area: 1.179091; n=3 TP: 0.872647; n=3 cons-equal: 0.841413; n=3 cons-area: 1.023219; n=4 TP: 0.819772; n=4 cons-equal: 0.785273; n=4 cons-area: 0.939258; n=6 TP: 0.760285; n=6 cons-equal: 0.739857; n=6 cons-area: 0.867933, tol=1e-12)
[S8-c1] switching gains 1/lambda of C-044's linear loop pinned: Two points 1.0463, 1.1459, 1.2199, 1.3153; equal-share conserving Shadow 1.0463, 1.1885, 1.2734, 1.3516; area-conserving Shadow 0.8481, 0.9773, 1.0647, 1.1522 (n = 2, 3, 4, 6; band weights (2k+1)/n^2): PASS (n=2 TP: 1.0463; n=2 cons-equal: 1.0463; n=2 cons-area: 0.8481; n=3 TP: 1.1459; n=3 cons-equal: 1.1885; n=3 cons-area: 0.9773; n=4 TP: 1.2199; n=4 cons-equal: 1.2734; n=4 cons-area: 1.0647; n=6 TP: 1.3153; n=6 cons-equal: 1.3516; n=6 cons-area: 1.1522, tol=|diff| < 6e-5 (4 decimals))
[S8-c2a] at n=2 Two points and the equal-share conserving Shadow are the same map (place (1,0) lands 1/2, 1/2 in both), so their switches coincide; the area-conserving Shadow is a different map at n=2 (place (1,0) lands 1/4, 3/4): PASS (1/lam 1.0463 both; area-conserving 0.8481, tol=exact)
[S8-c2-NEG] the claim that the ratio of surviving to killed dimension counts governs the switch of C-044's linear loop is false: all three landings have rank n and kernel n(n-1)/2 at every n, yet for n = 3, 4, 6 their switching gains 1/lambda differ: CONFIRMED (n=3: 1/lam TP 1.1459, equal-share Shadow 1.1885, area Shadow 0.9773; n=4: 1/lam TP 1.2199, equal-share Shadow 1.2734, area Shadow 1.0647; n=6: 1/lam TP 1.3153, equal-share Shadow 1.3516, area Shadow 1.1522)
    hidden dims after 0,1,2,... ticks  n=3  (i) half cells, all rates 1          TP        : [3, 3]
    hidden dims after 0,1,2,... ticks  n=3  (i) half cells, all rates 1          Shadow    : [3, 0, 0]
    hidden dims after 0,1,2,... ticks  n=3  (i) half cells, all rates 1          told-apart: [1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=3  (ii-a) half cells, down 1 across 2   TP        : [3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=3  (ii-a) half cells, down 1 across 2   Shadow    : [3, 0, 0]
    hidden dims after 0,1,2,... ticks  n=3  (ii-a) half cells, down 1 across 2   told-apart: [1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=3  (ii-b) whole cells, all rates 1      TP        : [3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=3  (ii-b) whole cells, all rates 1      Shadow    : [3, 0, 0]
    hidden dims after 0,1,2,... ticks  n=3  (ii-b) whole cells, all rates 1      told-apart: [1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=4  (i) half cells, all rates 1          TP        : [6, 6]
    hidden dims after 0,1,2,... ticks  n=4  (i) half cells, all rates 1          Shadow    : [6, 2, 0, 0]
    hidden dims after 0,1,2,... ticks  n=4  (i) half cells, all rates 1          told-apart: [3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=4  (ii-a) half cells, down 1 across 2   TP        : [6, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=4  (ii-a) half cells, down 1 across 2   Shadow    : [6, 2, 0, 0]
    hidden dims after 0,1,2,... ticks  n=4  (ii-a) half cells, down 1 across 2   told-apart: [3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=4  (ii-b) whole cells, all rates 1      TP        : [6, 3, 2, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=4  (ii-b) whole cells, all rates 1      Shadow    : [6, 2, 0, 0]
    hidden dims after 0,1,2,... ticks  n=4  (ii-b) whole cells, all rates 1      told-apart: [3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=5  (i) half cells, all rates 1          TP        : [10, 10]
    hidden dims after 0,1,2,... ticks  n=5  (i) half cells, all rates 1          Shadow    : [10, 5, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=5  (i) half cells, all rates 1          told-apart: [6, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=5  (ii-a) half cells, down 1 across 2   TP        : [10, 6, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=5  (ii-a) half cells, down 1 across 2   Shadow    : [10, 5, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=5  (ii-a) half cells, down 1 across 2   told-apart: [6, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=5  (ii-b) whole cells, all rates 1      TP        : [10, 6, 2, 0, 0]
    hidden dims after 0,1,2,... ticks  n=5  (ii-b) whole cells, all rates 1      Shadow    : [10, 5, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=5  (ii-b) whole cells, all rates 1      told-apart: [6, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=6  (i) half cells, all rates 1          TP        : [15, 15]
    hidden dims after 0,1,2,... ticks  n=6  (i) half cells, all rates 1          Shadow    : [15, 9, 4, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=6  (i) half cells, all rates 1          told-apart: [10, 6, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=6  (ii-a) half cells, down 1 across 2   TP        : [15, 10, 6, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=6  (ii-a) half cells, down 1 across 2   Shadow    : [15, 9, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=6  (ii-a) half cells, down 1 across 2   told-apart: [10, 6, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=6  (ii-b) whole cells, all rates 1      TP        : [15, 10, 6, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=6  (ii-b) whole cells, all rates 1      Shadow    : [15, 9, 4, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=6  (ii-b) whole cells, all rates 1      told-apart: [10, 6, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=7  (i) half cells, all rates 1          TP        : [21, 21]
    hidden dims after 0,1,2,... ticks  n=7  (i) half cells, all rates 1          Shadow    : [21, 14, 8, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=7  (i) half cells, all rates 1          told-apart: [15, 10, 6, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=7  (ii-a) half cells, down 1 across 2   TP        : [21, 15, 10, 6, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=7  (ii-a) half cells, down 1 across 2   Shadow    : [21, 14, 7, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=7  (ii-a) half cells, down 1 across 2   told-apart: [15, 10, 6, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=7  (ii-b) whole cells, all rates 1      TP        : [21, 15, 9, 4, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=7  (ii-b) whole cells, all rates 1      Shadow    : [21, 14, 8, 3, 1, 0, 0]
    hidden dims after 0,1,2,... ticks  n=7  (ii-b) whole cells, all rates 1      told-apart: [15, 10, 6, 3, 1, 0, 0]
[S8-d] under medium (i) the Two-points arrivals obey the one-line law exactly (K L = L1 K), so nothing hidden ever becomes visible (n=3..7): PASS (hidden dims TP under (i): [[6, 6], [10, 10], [15, 15]], tol=exact)
[S8-d2] the same for random non-negative rate profiles p, q used on both kinds of link with half cells (C-072 item 6's conditions): K L = L1(p,q) K and the Two-points hidden dimension never drops (n=3..6): PASS (exact, tol=exact)
[S8-e] under medium (i) the flat Shadow's hidden patterns do mix back; under (ii-a) and (ii-b) the Two-points ones do: PASS (final hidden dims Shadow(i) [0, 0, 0], TP(ii-a) [0, 0, 0], TP(ii-b) [0, 0, 0], tol=exact)
[S8-e2] hidden-dimension profiles match the table exactly for n = 3..7 (three media, three readings), each settles, and every hidden pattern becomes visible (final dimension 0, within n ticks) except Two points under medium (i), which stays at n(n-1)/2: PASS (45 profiles compared; mismatches [], tol=exact)
[S8-e3] Two points under one more unequal-rate medium (random rational down and across profiles, half cells): every hidden pattern becomes visible (one draw each, n = 4, 5; supports, does not prove, the general statement): PASS (profiles [(4, [6, 3, 0, 0]), (5, [10, 6, 2, 0, 0])], tol=exact)
[S8-f] first tick: a unit square becomes visible to the told-apart readings exactly when it has a corner on the surface (all three media, n=4..7): PASS (n=6 leaving squares (i) h: [(0, 0), (1, 1), (2, 2), (3, 3)]; (ii-a: [(0, 0), (1, 1), (2, 2), (3, 3)]; (ii-b: [(0, 0), (1, 1), (2, 2), (3, 3)], tol=exact)
[S8-g] flat Shadow: when moving a cut point costs the same whichever end of the stretch moves (pA(c)=pD(c-1), qA(c)=qD(c-1); includes all rates equal), a hidden pattern that is zero on every surface place is still hidden after the first tick, while the whole hidden space leaks (n=4..7): PASS ((n, medium, dim hidden-and-zero-on-surface, rank leaked from it, rank leaked from whole kernel) [(4, '(i)', 2, 0, 4), (4, '(ii-b)', 2, 0, 4), (4, 'shifted half', 2, 0, 4), (4, 'shifted whole', 2, 0, 4), (7, '(i)', 14, 0, 7), (7, '(ii-b)', 14, 0, 7), (7, 'shifted half', 14, 0, 7), (7, 'shifted whole', 14, 0, 7)], tol=exact)
[S8-g2-NEG] the claim that, under every medium, flat-Shadow mixing starts only at surface places is false: CONFIRMED ((n, medium, rank leaked from hidden patterns zero on the surface) [(4, '(ii-a) down 1 across 2', 1), (4, "same profile, same index (item 6's condition)", 1), (5, '(ii-a) down 1 across 2', 2), (5, "same profile, same index (item 6's condition)", 2), (6, '(ii-a) down 1 across 2', 3), (6, "same profile, same index (item 6's condition)", 3)])
    four-heading walk, hidden dims after 0,1,2,... ticks: n=3 a=0 TP: [3, 1, 0, 0, 0, 0, 'full-state unobservable dim 13']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=3 a=0 Shadow: [3, 0, 0, 0, 0, 0, 0, 0, 'full-state unobservable dim 9']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=3 a=1/4 TP: [3, 1, 0, 0, 0, 0, 0, 0, 0, 'full-state unobservable dim 7']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=3 a=1/4 Shadow: [3, 0, 0, 0, 0, 0, 0, 0, 0, 'full-state unobservable dim 7']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=3 a=3/4 TP: [3, 1, 0, 0, 'full-state unobservable dim 18']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=3 a=3/4 Shadow: [3, 0, 0, 'full-state unobservable dim 18']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=4 a=0 TP: [6, 3, 2, 1, 1, 1, 1, 1, 'full-state unobservable dim 20']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=4 a=0 Shadow: [6, 2, 0, 0, 0, 0, 0, 0, 'full-state unobservable dim 12']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=4 a=1/4 TP: [6, 3, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'full-state unobservable dim 9']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=4 a=1/4 Shadow: [6, 2, 0, 0, 0, 0, 0, 0, 0, 'full-state unobservable dim 9']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=4 a=3/4 TP: [6, 3, 2, 1, 0, 0, 'full-state unobservable dim 30']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=4 a=3/4 Shadow: [6, 2, 0, 0, 'full-state unobservable dim 30']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=5 a=0 TP: [10, 6, 2, 0, 0, 0, 0, 0, 0, 0, 'full-state unobservable dim 23']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=5 a=0 Shadow: [10, 5, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'full-state unobservable dim 17']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=5 a=1/4 TP: [10, 6, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'full-state unobservable dim 11']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=5 a=1/4 Shadow: [10, 5, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'full-state unobservable dim 11']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=5 a=3/4 TP: [10, 6, 2, 0, 0, 'full-state unobservable dim 45']
    four-heading walk, hidden dims after 0,1,2,... ticks: n=5 a=3/4 Shadow: [10, 5, 1, 0, 0, 'full-state unobservable dim 45']
[S8-h] four-heading walk (candidate encoding) is conserving; hidden-dimension profiles computed for both landings and three turning chances: PASS (18 profiles, see lines above, tol=exact)
[S8-h2] four-heading walk profiles pinned (n = 3..5, a = 0, 1/4, 3/4): every hidden pattern becomes visible except one Two-points pattern at n = 4 with no turning (a = 0), which stays hidden; with a = 1/4 or 3/4 it becomes visible: PASS (compressed profiles [(3, '0', 'TP', [3, 1, 0]), (3, '0', 'Shadow', [3, 0]), (3, '1/4', 'TP', [3, 1, 0]), (3, '1/4', 'Shadow', [3, 0]), (3, '3/4', 'TP', [3, 1, 0]), (3, '3/4', 'Shadow', [3, 0]), (4, '0', 'TP', [6, 3, 2, 1]), (4, '0', 'Shadow', [6, 2, 0]), (4, '1/4', 'TP', [6, 3, 2, 1, 0]), (4, '1/4', 'Shadow', [6, 2, 0]), (4, '3/4', 'TP', [6, 3, 2, 1, 0]), (4, '3/4', 'Shadow', [6, 2, 0]), (5, '0', 'TP', [10, 6, 2, 0]), (5, '0', 'Shadow', [10, 5, 1, 0]), (5, '1/4', 'TP', [10, 6, 2, 0]), (5, '1/4', 'Shadow', [10, 5, 1, 0]), (5, '3/4', 'TP', [10, 6, 2, 0]), (5, '3/4', 'Shadow', [10, 5, 1, 0])], tol=exact)
== S8-i: a medium between round trips (Will's question read as the hidden share of a pattern)
[S8-i1] one medium tick between round trips: K W K^T = K (P_V W P_V) K^T exactly (only the visible-to-visible block of the medium enters), and T W has the nonzero spectrum of D^(1/2) K W K^T D^(1/2) (n=4, Two points, media (i) and (ii-a), tau = 1/16): PASS (W >= 0 checked; identity exact; spectra agree, tol=exact / 1e-10)
[S8-i2] two medium ticks: K W^2 K^T = K (P_V W P_V)^2 K^T + K P_V W P_H W P_V K^T exactly; the route through hidden patterns is zero for Two points under the symmetric medium (i) and nonzero under (ii-a): PASS (route nonzero: (i) False, (ii-a) True, tol=exact)
[S8-i3a] equal band weights: with Two points and any conserving medium, the top value of K W^s K^T is exactly (n+1)/2 for s = 1, 2, 3 (row of ones is a positive left eigenvector), so the hidden route cannot move the onset (n=4, media (i) and (ii-a)): PASS (top values with/without the route: (i) 2.500000000000/2.500000000000, (ii-a) 2.500000000000/2.500000000000; (n+1)/2 = 2.5, tol=identities exact; eigenvalues 1e-12)
[S8-i3b] worked instance (n=4, Two points, band weights D = (3/2, 1, 2/3, 1/2), medium (ii-a), tau = 1/16, two ticks between trips): the route through hidden patterns changes the onset gain of the linear loop; under (i) the route is zero and the two agree: PASS ((ii-a): onset gain 1/rho with the route 0.370305, without it 0.369749, difference +5.557e-04; (i): 0.367659 both, tol=difference > 1e-6; agreement < 1e-12)
[S8-i4] the starting pattern's hidden share does not change the growth rate of the linear loop with a medium between trips (two starts differing by a hidden pattern; first states differ, growth rates agree with the top value): PASS (first-step difference 6.592e-02; growth rates ['2.7004787183', '2.7004787183']; top value 2.7004787183, tol=1e-9)
runtime 4.3 s
SUMMARY T1: 44/44 checks passed
```
