# Intake of the Stokes cone and fold lane

tracker #225, intake under tracker #237; agent-written by starscream; adopts nothing.

Reviewed: branch `claude/stokes-hermitian-cone-c382c2` at commit `72fb6aa9` (base `c0ac4efc`), read from the clean copy `.claude/worktrees/verify-225-d1e4e452`. Nothing was written there. I did not run Lean. This intake covers what the Lean statements *say*. Whether they build is the head's `reproduce.sh` run.

**Verdict: pass with changes.** The mathematics holds as far as I could test it. Almost all of it is known mathematics under other names, and the lane says so itself. The problems are in the framing given to Will: one provenance claim the ledger does not support; a mapping of "the two L3 sentences on your page" onto quantities that are neither of them; an activation reading that the approved text excludes, labelled only "not approved"; the instrument picture and an unfiled scratch run used without a label; and two continuation notes built wholly on the cylinder.

---

## 1. Headline statements

Footing labels: **Lean** = the named theorem in the named file (compiled standalone by the worker; build pending). **Exact** = exact-arithmetic check. **Num** = floating-point check. **Hand** = prose proof only.

| # | Statement (plain) | Footing | Rests on | Verdict |
|---|---|---|---|---|
| 1 | A two-by-two table with total S0 and arrow s has no negative value exactly when \|s\| ≤ S0. It is strictly positive exactly when \|s\| < S0. Its values are (S0 ± \|s\|)/2. | Lean, `StokesCone.lean`: `stokesJ_posSemidef_iff`, `stokesJ_posDef_iff`, `stokesQ_isLeast/isGreatest`, `stokesJ_eigenvalue`; no hypotheses | the encoding `stokesJ` (Stokes/Bloch parametrisation) | Holds as stated. Known (Stokes cone, Bloch ball) |
| 2 | Five regions, exactly one holding for S0 ≥ 0. The side is exactly the rank-one tables v v*. | Lean: `regions_exhaustive` (hyp. `0 ≤ S0`), `boundary_iff_rankOne`, `apex_iff`, `axis_iff`, `interior_iff`, `exterior_iff` | same | Holds as stated |
| 3 | With S0 = 1 − h and \|s\| = distance from the centre line, the least value is −departure/2 | Lean: `place_isLeast_complex` (hyp. `rad S1 S2 S3 = P.axisDist`), `place_outside_least_nonpos` (hyp. `P.Outside`) | last week's encoding of a place as a table | Holds as stated, inside that encoding |
| 4 | "The old picture is one flat slice of the new one" | Lean: `stokesJ_real_slice`, `stokesQ_real_slice` (about `blockM`/`blockQ` only) | — | Narrower: "ConeStateSpace's block matrix and its form are the S2 = 0 real slice". Last week's three-outcome states are not, and RESULTS l.17 itself says their side held mixed states |
| 5 | Two different 45°s: the angle between components doubles in the arrow, so the 45° pair has its arrow at 90° to the third axis | Lean: `jones_linear`, `jones_diag`, `jones_on_cone`, `jones_perp`, `two_angles` (one clause is plain arithmetic, as disclosed) | Jones/Stokes map | Holds as stated. Known (angle doubling on the Poincaré sphere) |
| 6 | Entropy seen on an axis ≥ own entropy; the gap is 0 exactly when the arrow lies along the axis or is zero, and 1 bit exactly for a full-length arrow at right angles to the axis | Lean: `shadow_entropy`, `shadow_gap_zero_iff`, `shadow_gap_one_iff` (hyps `‖n‖ = 1`, `‖s‖ ≤ 1`), `gap_strictMono_transverse` (hyp. `\|c\| < 1`). The gap as a relative entropy: Num only | the two entropies are the coin entropy of two proved numbers; matrix entropy is not formalised (disclosed) | Narrower: "the coin entropies g(c) and g(\|s\|) obey …". That they are the measured and von Neumann entropies is by hand. Known (relative entropy of coherence) |
| 7 | Reading length as L2 and cosine as L3 gives three zeros of V | Hand | the mission's reading of L2 and L3 | Narrower: true arithmetic about a quantity the approved text excludes (L2 is given from outside and never computed: W-055, S44). Not a statement about V |
| 8 | Arms, mirror, absolute value: the down arm is J + N·1, the across arm is J − N n·σ, the half-sum is ((r + D)/2)P_n, and the mirror is \|J\| | Lean: `down_eq`, `across_eq`, `half_arms_eq`, `mirror_eq`, `mirror_sq_eq`, `mirror_eq_abs` (hyps unit n, 0 ≤ D ≤ r), `mirror_trace`, `departure_eq_trace_diff`. "Nearest valid table": Num. "J with its negative value removed": Hand | encoding | Holds as stated. Labels are correct |
| 9 | A wave-level boundary law (T C T* − (KJ + JK*) + Lindblad terms, coefficients any continuous functions of t and J) keeps the inside valid for as long as the solution exists | Hand + Num (6 runs). Lean covers `step_posSemidef` and `tangent_inward` only; the latter reduces to v*TCT*v ≥ 0 once Jv = 0 and has no B terms | candidate wave picture | Holds as stated, on prose footing. Standard (Kraus/GKSL positivity). My adversarial run: section 2 |
| 10 | Law on amounts: the cone is kept exactly under the cross-positivity / S-lemma condition. Keeping the cone is weaker than complete positivity (triangle rule on rates) | Hand + Num (60 random laws; S2-10) | none | Holds. Known (Schneider–Vidyasagar, Stern–Wolkowicz, GKS) |
| 11 | An outside place's own table drives the inside out of the cone; its two cast landings never do | Num, closed form (S2-14) | joins the table and wave pictures (disclosed) | Holds as arithmetic. "The cast is what makes it takeable" is the author's reading (labelled) |
| 12 | Three exact rules tie a flux contrast to a one-moment lean; "the two sentences on your page" are not one statement | Num (S2-11 to S2-15) | candidate wave law | Arithmetic holds. Narrower: the two quantities are a flux or total-change ratio and a cosine lean. Neither is the approved L3 (a change in the room between the state space and the cone) nor Will's 13 November sentence (departure from the cone surface). Finding 2 |
| 13 | The fold conserves the amount; the mission's hemisphere density is right; one laying sends level to level (density 1/6) | Hand + Num (S3-01 to S3-04); Lean `push_total` (finite only) | candidate density picture | Holds as stated |
| 14 | The fold forgets depth (its kernel is zero column totals); a two-to-one fold loses at most 1 bit | Lean (finite): `push_eq_zero_iff`, `push_fst`, `pushL_surjective` (hyp. f surjective); rest Hand | — | Holds |
| 15 | Push-and-spread column: fold coordinate coth(P/2) − 2/P < 1 at every finite push; stored work grows without bound; fold from rest at slope 6; sudden fold at 13.24, λ = 0.64 | Hand + Num (S3-07 to S3-10); I recomputed 0.31/0.67/0.83/0.95, 13.237/0.641 and the onset coefficient 5/3 | a chosen candidate law (barometric/Langevin/Curie–Weiss) | Narrower: "inside the push-and-spread law", which is chosen here. C6's reading of W-095 is not established (finding 8) |
| 16 | Closure: a view has a law of its own exactly when the law keeps the kernel | Lean, `FoldClosure.lean`: `closure_iff` (hyp. P surjective), `closure_unique`, `closure_pow`, `family_closure_iff`, `projectable_iff`; e^{tL} by hand | — | Holds as stated (lumpability) |
| 17 | Three instances: the lattice (one pace for all), the fold (carrying independent of depth), the reading axis (turning about the axis) | Exact (S4-02 to S4-04); Lean one direction for the fold (`depth_independent_closes`, `shear_no_closure`) | the lattice instance is the records' instrument (stores, arrivals at bands) and leans on an unfiled scratch run | Narrower: the lattice row is about the instrument only (W-105 scope). Finding 4 |
| 18 | Leak: Gaussian conditional information; d²/(8 ln 2); 0.311 bits at a quarter turn; Taylor–Aris 1/120; (1 − λ)⁴ | Hand + Num (S4-05 to S4-11); I recomputed 0.311 and 1/120 | noisy reading; column law; linear shear | Holds inside the stated laws. D5 ("the stages join") is narrower: only for that column law with linear shear |
| 19 | No canonical bridge from the fold of a density to two-by-two tables: a reading is a table field (thm 1); it factors through the fold iff constant on fibres (thm 2); symmetry leaves k and two or three functions free (thm 3); amounts give no off-diagonal part (thm 4) | thm 2 Lean `reading_factors_iff` (hyp. f surjective); thm 4 Lean `no_coherence` (hyps linear, positive, diagonal = density); thms 1 and 3 Hand + Num | the four constructions kept apart | Holds as stated under the listed assumptions |
| 20 | Where the bit is: at most 1 bit for the two sheets, 0.979 for a level 45° surface; no bit for the solid cone or for the hemisphere | Hand + Num (BR-30 to BR-32); I recomputed 0.9787 | — | Holds |
| 21 | Fold-shaped maps on tables: an idempotent positive map is one of four kinds; the disc kind is the transpose-average, which is not 2-positive; 2-positive diagonal maps obey \|l1 ± l2\| ≤ 1 ± l3; any CP map that loses a direction is measure-and-prepare | Lean, `FoldBridge.lean`: `transposeAvg_*`, `transposeAvg_not_twoPositive`, `blochDiag_bounds`, `blur_bound` (necessity only). 6a, 6e, sufficiency: Hand/Num | the definitions `TwoPositive`, `blochDiag` (checked: correct) | Holds. I re-derived 6a and 6e. Known (Fujiwara–Algoet/King–Ruskai; Horodecki–Shor–Ruskai) |
| 22 | The one relationship of shape: the closed surface over the hemisphere is a sphere over a mirror's disc, and the sheet swap is the transpose up to a basis | Hand (BR-45, BR-46) | premise: K lays the closed surface continuously and one-to-one on pure tables | Holds under that premise |
| 23 | Last week's encoding: the fold is not rescaling; folding onto the base commutes; onto the hemisphere it leaves the valid tables | Num (BR-02, BR-03, BR-50 to BR-52) | last week's encoding | Holds |
| 24 | Cylinder: Archimedes' map and the hemisphere fold cannot be glued along the interface; the closed outside is not a ball; three ways to crush; A″ gives a continuous common construction; the joint state closes under two conditions | Hand + Num (CY-01 to CY-07); 3a uniqueness by hand, untested | **the cylinder** (W-092: not part of the model) | Narrower: "for a cone inside a cylinder, which the model does not have". Statements 3 to 6 need the cylinder itself (the report says so in its section 5) |
| 25 | Exchange law: a conservative exchange exists with both maps unchanged | Hand; Num in a one-ring model | cylinder; one-ring model (an assumption) | Narrower: conservation is bookkeeping (both maps preserve amounts, so any exchange written in the cylinder carries over). Finding 6 |
| 26 | Exchange law: axial symmetry suffices for a linear angle-invariant law; an angle-varying rate gives a memory kernel 8k1²e^{−(D+2k0)τ}; a two-cell column gives a depth kernel | Hand + Num (EX-01 to EX-04) | one-ring model; k0 ≥ 2\|k1\|; a start with no other patterns; two cells | Statement 3 holds generally. The kernels hold inside the model. Narrower wording is needed in the plain words and the table (finding 7) |

**Count: 16 hold as stated** (rows 1, 2, 3, 5, 8, 9, 10, 11, 13, 14, 16, 19, 20, 21, 22, 23; 19, 22 and 23 carry their own stated conditions). **10 need narrower wording** (rows 4, 6, 7, 12, 15, 17, 18, 24, 25, 26). **0 not established** among the headline statements. One reading inside row 15, C6's reading of W-095, is not established; it is a candidate closure.

## 2. What I ran

All runs were made from copies under `/private/tmp/claude-501/-Users-will--claude-spares-spare-nkXdCZ/d1e4e452-08eb-4903-ad17-9882596e3609/scratchpad/review-225/`.

- `verify_breakthrough.py`: **66/66 checks pass, 69/69 planted errors caught**, exit 0, 35 s. Run from a copy that mirrors `records/runs/…` and `theory/proofs/lean/Obelisk/`: `vb_pins.py` counts the theorems in the Lean files by relative path and crashes when the run folder is copied alone.
- `verify_bridge.py`: 35/35 pass, 46/46 caught, exit 0. `verify_cylinder.py`: 7/7 pass, 16/16 caught, exit 0. `verify_exchange.py`: 4/4 pass, 6/6 caught, exit 0.
- **My own planted errors** (`mine.py`; an unmutated control run fails no check):
  - the sheet share 1/(1 + cos φ) in place of 1/(1 + sin φ), which is identical at 45°: caught (BR-30, by its 30° and 60° cases);
  - the fold coordinate + 2·10⁻⁴: caught (S3-07, S3-10);
  - the fold threshold 6.05: caught (S3-10);
  - the least value with 1 + h: caught (S1-06);
  - the level density 1/6.1: caught (S3-03, S3-04);
  - the blur bound loosened to 1.01: caught (BR-42).

  6 of 6 caught.
- **Independent recomputation:** 0.881/0.469/0.412 bits; 0.311 bits; 4/π² = 0.405; λ at P = 6, 12, 40; I = 13.237 with λ = 0.6405; 0.9787 bits; the exit time 1.466; the onset coefficient 5/3; 1/120; the A″ volume equation 3z − z³ = 2(1 − r³). All agree.
- **Adversarial test of B3** (`b3s.py`).
  - Setup: 12 runs with T, K and two Lindblad operators all depending on J (one grows with the trace), started on the cone's side (rank one), with a rank-one arrival, integrated by LSODA.
  - 8 runs blow up in finite time and stop there, as B3's "for as long as the solution exists" allows.
  - Over every run the least eigenvalue over the trace is never below −9.5·10⁻¹⁷ (rounding). B3 survived this test.
  - A first version with 40 runs and a fixed small step did not finish and was stopped.
- **Lean source checks:**
  - No `sorry`, `admit`, `axiom`, `native_decide` or `extern` in the three modules or the three report files.
  - Theorem counts are 90/15/15, as the reports say. The report files list 97/20/22 names (theorems plus defs), matching the sources.
  - `claim-map.json`, `check_proofs.py` and `reproduce.sh` only add entries; no existing entry or statement is changed.

## 3. Report versus Lean

1. `FOLD-INFORMATION-MAP.md` l.131 (thm 6c): "gives one with least value −1/2. Lean: … `transposeAvg_not_twoPositive`". The Lean (`FoldBridge.lean` l.281) proves only `¬ TwoPositive transposeAvg`, via `blur_bound`. The value −1/2 is BR-40 (Num).
2. `FOLD-INFORMATION-MAP.md` l.181 (thm 10c) cites `shear_breaks_closure` and `shear_no_closure` "for the fold itself". The Lean `shear` (`FoldClosure.lean` l.210) swaps the two columns at one depth. The prose example carries the top layer from A to B at rate 1. They are analogous examples, not the same law.
3. `FOLD-INFORMATION-MAP.md` l.177 (thm 10a) cites `closure_iff` for a continuous-time Φ_t and for keeping positivity. `closure_iff` (`FoldClosure.lean` l.80) is about one linear map with a surjective P. Neither time nor positivity is in Lean.
4. `RESULTS.md` l.158 (B3): "at a matrix with a zero value the law points inward (`tangent_inward`)". `StokesCone.lean` l.1044 has no B terms. With Jv = 0 both K terms vanish at v, so the statement is v*TCT*v ≥ 0. That is true and almost empty. B3 rests on the prose proof.
5. `RESULTS.md` l.15: "The old picture is one flat slice of the new one". `stokesJ_real_slice` (l.524) ties only `blockM`/`blockQ`. ConeStateSpace's three-outcome states have `mixed_on_surface`, which RESULTS l.17 itself notes.
6. `FoldBridge.lean` l.224, docstring of `omega_form`: "at a real vector". The statement is for every complex x. It is stronger than its docstring, which is harmless.

I found no vacuous hypothesis, no definition that makes a theorem trivial beyond those named above, and no Lean statement weaker than the prose that cites it except items 1 to 4.

## 4. Ended pictures, and readings of Will beyond the approved text

1. **Provenance.** `EXCHANGE-LAW.md` l.5 says "on your typed request of today". Ledger row `dec-20261114-fa4dbc12-msg-2640` records it as "a drafted research instruction… The transcript does not show whether he typed it… recorded as his message and not as his wording". The exchange refuter also flagged this (exchange-review l.104); the note kept "typed".
2. **The two L3 sentences** (`RESULTS.md` §6 l.45–57, B8; the brief's item 2). The lane treats the flux contrast, or (in − out)/throughput, as "the form of the approved L3". It treats the cosine lean as the one-moment sentence, and concludes "the flow does not make the two sentences on your page one statement". The approved L3 is the change in the room between the state space and the cone (CURRENT-POSITION; current.md item 14). Will's sentence is the state's departure from the cone surface. Neither is the lane's quantity. The identification comes from the pasted mission and should be labelled so.
3. **Activation computed from a state** (ended picture: W-055, S44). `RESULTS.md` §4 l.33, §10 l.84, table l.236 and l.269 read L2 as the arrow's relative length and call this "a candidate, not approved". Under the approved text L2 is never computed. The reading is excluded, not merely unapproved.
4. **A storing surface as the model** (scoped by W-105). `RESULTS.md` §9 l.75 and D2 l.209 use "surface place of a band", "arrivals at the bands" and "Last night's result was that one pace is enough". That is the records' instrument, and "last night's result" is `records/runs/20261114-foundations-onslaught/` (unfiled scratch: "no tracker issue was opened"). It is not labelled as instrument-only.
5. **The cylinder** (ended by W-092). The whole of `CYLINDER-AND-FOLD.md` and `EXCHANGE-LAW.md` takes the exterior to be cylinder minus cone, D < r ≤ 1, with a wall. Both state that W-092 is unchanged, and the exchange note says it is about "the cylinder setup the request refers to". The plain-words headlines ("Yes, a conservative exchange law exists…"; "Three ways to make the choice…") read as statements about the model. `FOLD-INFORMATION-MAP.md` construction 4 is properly fenced.
6. **Content that fills** (W-105: "there is no more content"). The density picture (RESULTS §7–8, C; FOLD map) speaks of a conserved "amount" spread through the inside, "stored work", and a field that "gathers itself at the boundary". It is labelled as a candidate "density picture", but to Will it will read as content filling the cone. Say "a candidate density field" every time.
7. **W-095.** RESULTS C6, "how this reads W-095", reads his sentence as an energy law: absorbed power charges stored work. The approved text: "his intended meaning of absorption, work done on the interior, and not a stipulated law". It is labelled a candidate closure, but the heading reads his words.
8. **His qubit sentence.** RESULTS l.96 quotes "the cone enclosed in a cylinder perfectly folds down…" without the question frame "are we considering that". FOLD map l.39 keeps the frame. It is a question, not a statement.
9. **Wording clash.** "Cells" is used for grid cells: FOLD map l.25 and l.229 ("four cells"), EXCHANGE statement 7 ("two cells"). In the theory a cell is a fixed place outside the cone.
10. **Application leakage:** none found. No Canonicle or social material.

## 5. Prior art versus new

Known mathematics, under other names; the lane disclaims novelty in RESULTS "Known law" and FOLD map §9:

- the Stokes/Bloch cone, its five regions, rank-one boundary and angle doubling (Poincaré sphere);
- the measured-minus-von-Neumann entropy gap (relative entropy of coherence);
- the Jordan decomposition, \|J\| and the nearest PSD matrix;
- Kraus/GKSL positivity;
- cross-positivity / S-lemma and the GKS triangle rule;
- the barometric profile, the Langevin function, the Curie–Weiss onset and isothermal work;
- Taylor–Aris dispersion;
- lumpability (Kemeny–Snell);
- Gaussian conditional information;
- Holevo's bound;
- the Fujiwara–Algoet / King–Ruskai bounds;
- PPT = separable for 2×2 and entanglement-breaking = measure-and-prepare;
- Mori–Zwanzig memory kernels;
- Archimedes and Cavalieri.

What appears new is the assembly on Obelisk's objects, plus a few explicit computations I did not find stated elsewhere (not searched; no source was opened):

- the unique level-to-level laying (σ = Rρ̄/6);
- the 0.979-bit loss for a level 45° closed cone surface;
- the classification of fold-shaped maps on the Bloch ball with the "fold proper" conclusion (6a with 7b);
- the A″ column-to-spoke map and the "outside is pinched at the apex" obstruction.

None of this is a breakthrough in the mathematical sense. The run folder's name ("breakthrough") should not be carried into what Will is told.

## 6. Open, and the cheapest test that could show it wrong

**Open, by the lane's own lists:**
- the Lean build (in progress);
- the matrix entropy in Lean;
- B3 to B5, C4 to C6 and D3 to D5 beyond the finite pieces;
- the continuous versions of theorems 1, 3b′ and 4;
- uniqueness in cylinder statement 3a;
- a continuous map for the level-to-level laying (cylinder 6c);
- non-linear exchange laws;
- the kernel for a continuous column;
- the post-review edits to CYLINDER-AND-FOLD and EXCHANGE-LAW, never rechecked.

**The main result most exposed is a by-hand one.** The stage-1 results are Lean and textbook; only a statement mismatch could break them, and I found none. The weakest load-bearing results are by hand: B3 (positivity under state-dependent coefficients) and FOLD thms 6e and 7b (the "no CP fold proper" summary). The cheapest refuting tests:

- **For B3:** integrate the full law with state-dependent T, K and B from a rank-one start and watch the least eigenvalue over trace. I did this (section 2) and it held to rounding.
- **For 6e:** sample CPTP maps whose Choi matrix is invariant under the partial transpose composed with a basis change, and look for one that is not separable. The bridge refuter's 200,000-sample search found none.

## 7. Were the earlier reviews' findings applied?

- **First review (16, rechecked at `e44e7fbb`).** I spot-checked findings 1, 2, 8, 9, 13 and 14 in the current text; all applied. **The four closing recheck remarks, all applied:**
  - "relative arrow" (RESULTS l.55, "taken relative to its total… the arrival's relative arrow");
  - D1's heading, now "D1 (closure)" with no "Lean";
  - the label on section 9, "worked out by hand and checked in exact arithmetic";
  - the start inside the cone in section 5, "from a start strictly inside the cone, after a finite time". This also fixes the reviewer's nit about a start on the surface.
- **Bridge review (11 + N1).** I checked 1, 2, 3, 4, 8 and N1 (plain words l.19 and §7 l.241 both say "apart from doing nothing and replacing the table outright"); all applied.
- **Cylinder review (10).** I checked 1 (continuity in 3a), 2 (6c "torn… not settled"), 3 (the turn symmetry in the plain words), 4 (the headline), 6 (3d "only if"), 7 and 9; all applied. The picture was not checked. Not rechecked by anyone; the report says so.
- **Exchange review: all ten checked against `EXCHANGE-LAW.md` at `72fb6aa9`.**

| # | Applied? | Note |
|---|---|---|
| 1 | Yes | plain words and table row 1 restricted to laws that treat every angle alike |
| 2 | Yes | item 2, statement 7, last table row; the three-cell example is quoted |
| 3 | Partly | the one-ring model is marked as an assumption, and the robust statement (angle-averaged fields) is added in the preamble. But the plain words ("one value per depth on each side is all there is") and table row 1 still give the toy-model answer. The refuter's point was that in the cone these are averaged fields over (r, D) and column profiles |
| 4 | Yes | "the natural reading, not the only possible one" |
| 5 | Partly | attributed to the model and to the refuter's proof; the two-line proof is not added |
| 6 | Partly | k0 ≥ 2\|k1\| and "a start with no other patterns" are in statements 5 and 6, but not in the plain-words kernel sentence or the table, which the finding named |
| 7 | Yes | start (1, 0.2) given |
| 8 | Yes | 1.732 and 1.731 both quoted |
| 9 | Logged only | "stand as limits of the checks". Statement 1 still says "Checked on the model: EX-02", which is a toy antisymmetry check (9d) |
| 10 | Yes | the sink singularity and the cylinder setup are stated |

---

## Findings, ranked

1. **Major.** Provenance: EXCHANGE-LAW l.5 "your typed request"; the ledger says "recorded as his message and not as his wording". (§4.1)
2. **Major.** "The two L3 sentences on your page" are mapped onto a flux or total-change ratio and a cosine lean. Neither is the approved L3 nor his 13 November sentence. The mapping is the mission's. (§4.2; table row 12)
3. **Major.** Reading L2 as the arrow's relative length is called "a candidate, not approved". The approved text excludes computing L2 at all. (§4.3; row 7)
4. **Moderate.** RESULTS §9 and D2: the lattice instance is the records' instrument and cites an unfiled scratch run as "last night's result", without either label. (§4.4; row 17)
5. **Moderate.** CYLINDER-AND-FOLD and EXCHANGE-LAW rest on the cylinder (W-092). Their plain-words headlines read as statements about the model. Both were edited after review with no recheck. (§4.5; rows 24 to 26)
6. **Moderate.** The exchange note's headline "a conservative exchange law exists" is bookkeeping and should be worded so. (row 25)
7. **Minor.** Exchange-review findings 3, 5, 6 and 9 are only partly applied. (§7)
8. **Minor.** RESULTS C6 reads W-095 as an energy law. (§4.7)
9. **Minor.** Report-versus-Lean items 1 to 5 of §3: −1/2 is not Lean; the shear is a different example; closure_iff carries no time or positivity; `tangent_inward` is near-trivial; the slice is for blockM only.
10. **Minor.** Plain-words hazards for Will: "breakthrough", "cells" for grid cells, "amount/stored work" (content), and the dropped question frame on his qubit sentence. (§4.6, 4.8, 4.9; §5)

## What I did not check

- The Lean build and axiom reports (the head's run).
- `pic-*.svg`.
- `LEAN-BRIEF.md` against the modules, line by line.
- The cylinder statements 2 and 3a uniqueness, beyond reading the arguments.
- FOLD map theorem 10(b)(ii) and 10(d) beyond the checks.
- The vb_* code line by line. I relied on the harness, my planted errors and my own recomputations.
- Every number in the bridge and cylinder reports. I recomputed only the ones listed in §2.
- The repository checks (`make check`, `check_proofs.py` and others).
- `research/handoffs/external-math-passes-20261113/`: the lane does not cite it.

REVIEW: pass with changes (10 findings)
