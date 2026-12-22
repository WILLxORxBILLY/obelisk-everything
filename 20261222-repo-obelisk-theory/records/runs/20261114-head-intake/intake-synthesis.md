# tracker #240, intake under tracker #237; agent-written by starscream; adopts nothing; reviewed from a snapshot taken 2026-11-15 02:53Z

Intake reading of the "Cross-Lane Synthesis Investigator" result. **It is not a commit.** What was read is the snapshot `/private/tmp/claude-501/-Users-will--claude-spares-spare-nkXdCZ/d1e4e452-08eb-4903-ad17-9882596e3609/scratchpad/synthesis-snapshot/` (38 files). All 38 match the SHA-256 list `synthesis-snapshot.sha256` beside it (that list's own SHA-256 begins `c8dcfb08ad866d46`). A review that can support a merge has to be redone on a committed version. Nothing here is approved: only Will approves. No Lean exists in the snapshot and none was run. The live folder of that session was not touched. The snapshot's own reviewer (`work/review/REVIEW.md`) belongs to the same session and is not this review.

Verdict: **pass with changes, as candidate mathematics about test particles on #226's board.** The core inequality is correct and has a complete proof, but it is standard. Theorems 2 and 3 are limit statements. The plain-words summary and the cone framing must not be relayed as written (findings 1 and 2).

## 1. Results, one row each

Footing key: **CP** complete written proof; **PG** proof with a gap (where); **EX** exact check to size N; **NUM** numerical; **LIM** limit heuristic.

| # | Statement (one plain sentence) | Footing | Hypotheses | Verdict |
|---|---|---|---|---|
| 1 | Lemma A: if every cell's chance of being outside later rises with depth, the expected outside count is a weighted sum of "how many are at depth j or deeper", with weights ≥ 0 that add to at most 1. | CP (telescoping) | (Ord), non-empty levels | holds as stated |
| 2 | Theorem 1 (1.1): counting the particles in at most r depth slabs, cut by variance, predicts the expected future outside count to mean-square error ≤ max χ(slab minus its top) ≤ X/r, at every time. | CP; cites one-point duality (Spitzer, Liggett) and negative correlation for symmetric exclusion (Liggett; Borcea–Brändén–Liggett). Exact check with my own code (fractions, enumeration): 2,805 cases, worst 0.947 of the bound | (Ord); (NC) at the conditioning time; independent walkers or symmetric exclusion | **holds as stated in THEOREM.md.** The README's list of covered classes holds too. "Every depth-uniform law of links" relies on #226 I3 and F3(a), read in `intake-226.md`. Symmetric exclusion covers symmetric laws only, so none of #226's directed laws (its Proposition 5). The slabs need the depth order as well as χ, and the order comes from the law. |
| 3 | (a): the bound does not depend on size, rates, time or cells per depth. | CP (nothing in the proof uses them) | as 2 | holds; in counts it grows with X |
| 4 | (b) corrected: time-integrated error ≤ τ(V)X/r for counts at slab tops, and ≤ 3τ(V)X/r for slab counts. | CP | as 2; slabs from (τ, χ) | holds (proof read; reran; not re-searched) |
| 5 | Singular values of the weighted response operator: σ_{r+1} ≤ √(τ(V)X)/r. Hence #226's computed √N growth is at most √N ("Finding C"). | CP (I re-derived it) | (Ord), (NC) | holds. "New" (BRIDGE_AUDIT.md:71) overstates: it is a corollary of 4 |
| 6 | (c): for independent walkers, at most 3r slab counts give the whole future law at L times within E W₂² ≤ L(2N̄+2X)/r, and 4L/r per particle when χ ≤ ρ. | CP; reviewer's exact LP at L = 1, 2 (reran, identical) | (Ord+), IW, (NC) for the second inequality | holds as stated (proof read; not independently recomputed) |
| 7 | (c′): without (NC), the first inequality of (1.2) still holds. | CP | (Ord+), IW | holds |
| 8 | Theorem 2: on a chain with no depth order and 2^m start cells, r linear statistics leave an error ≥ (m−r)X/(4m) − δ, so 3m/4 are needed at accuracy X/16. | CP in the sharp-slot limit (Gram identity checked exactly by me for m ≤ 8; Weyl). At finite s: continuity of eigenvalues, with δ not quantified. My float run: the finite-s bound is 0.95 of the limit at s = 100 for m = 8, r = 1, and 1.0000 by s = 1000 | Gaussian model with uncorrelated fluctuations, equivalently linear decoders under a product law | **narrower:** "for linear statistics under a product law, in the limit of sharp slots (numerically within 10⁻⁴ by s = 1000)". The README (line 39) drops "linear" |
| 9 | Theorem 3: for a sharply moving front, no r linear statistics do better than ≈ X/(π²(r+½)), so 1/r is the right rate. | CP for the step-response family at every finite K. The singular-value formula is cited, not proved: I checked it to 2.6·10⁻¹⁵, and it is the classical spectrum of the bidiagonal difference matrix. The integral comparison I checked exactly for K ≤ 80. For finite-rate chains it is LIM (author: 0.97 at s = 4096) | Gaussian model, χ ≡ 1 (product law), linear statistics | **narrower:** the sharp front is not a finite-rate chain, so "for some law of the class of Theorem 1" (THEOREM.md:113) is a limit statement. Say "in the limit of pure transport" |
| 10 | Proposition 4 (i): cone and cylinder "with the same law" differ only through how many cells sit at each depth. | CP (a restatement of 2) | the *depth chain* held fixed | **narrower:** "same law" here means the same lumped depth chain, not the same local motion on the two shapes (finding 1) |
| 11 | Proposition 4 (ii), corrected: w separately ordered parts cost ≤ (Σ√X_c)²/(r−w). | CP | (NC), each part ordered | holds |
| 12 | Proposition 4 (iii): an observed set made of k depth intervals costs ≤ k_∂²X/r. | CP | birth–death depth chain | holds (read, not tested) |
| 13 | Proposition 5: exclusion has an affine one-point law iff the rates are symmetric. | CP; exact 3-site check (reran) | — | holds; folklore |
| 14 | Proposition 6: refinement of a fixed column versus extension at fixed rates. | NUM | — | holds as now worded (as computed) |
| 15 | BRIDGE_AUDIT Proposition B: continuous nonlinear encoders cost Θ(1/ε) at any size. | CP as written (quantile upper bound; Borsuk–Ulam lower bound) | (Ord); continuous encoders | **not checked line by line**; script reran. Not counted below |
| 16 | "#226: least exact closed observation = 2n−1 iff depth-uniform" (BRIDGE_AUDIT.md:15). The README's "exactly the laws where #226's exact bound 2n−1 is attained" (line 56) says the same. | citation | — | **not established.** #226 I4(d) (`interface-closure/STATEMENTS.md:125–127`) says laws that are not depth-uniform also attain 2n−1 |
| 17 | README plain words: "With r slabs the error is at most a 1/r share of the jitter." | — | — | **narrower:** the *mean-square* error is ≤ 1/r of the *squared* jitter, so the typical error is ≤ 1/√r of the jitter. And the yardstick is √(mean number of particles), not the noise of the count itself |
| 18 | README plain words: "One condition makes it work" (order). | — | — | **narrower:** five conditions are needed, as listed in its own "Physical assumptions": order; every cell at a depth behaving alike; no positive correlation in the start; particles that do not interact (or symmetric exclusion); and an observed region beyond one cut |
| 19 | README: "whether the layers are cone-shaped or straight"; THEOREM.md §4: "Cone-specific effects. None are found." | follows from 10 | depth-uniform law assumed | **not established as a statement about the cone** (finding 1) |

Counts: 11 hold (1–7, 11–14), 5 narrower (8, 9, 10, 17, 18), 2 not established (16, 19), and 1 not checked (15).

## 2. What I ran and got

- I copied the snapshot to `.../scratchpad/review-synthesis/copy/` and read every script first. They do no file writes and no network. `run_all.py` shells out with `subprocess`, so I did not run it. I ran each of its seven scripts directly with the repository's interpreter and `-I`: **all seven pass.** Outputs match the stored `review/out_*.txt` line for line. The only differences are lines the author changed after its review (finding 9 there). The five reviewer scripts also reran with byte-identical outputs.
- **"Exact" in the scripts means float64 exhaustive dynamic programming or enumeration, not exact arithmetic.** No script imports `fractions` or anything similar (`check_theorem1_exact.py:9`). That is adequate for the claims, but the word misleads.
- **Planted errors.** The author's only planted error is the regression marker in `check_b_corrected.py`, the old false bound for (b). It is still flagged. Mine:
  - P1: slabs 1.6× too coarse in `common.greedy_blocks` (line 101). Caught by `check_theorem1_exact.py` (25 FAIL lines). **Not caught** by `check_one_over_r.py` or `check_b_corrected.py`, which pass unchanged.
  - P2: exclusion rates made 5 % asymmetric in `check_particles.py` part A. Caught: the duality check fails at all three times.
- My scripts, which share no code with the snapshot, are in `reviewer-scripts/`, with outputs saved beside them as `.out.txt`:
  - `synthesis_thm1_attacks.py`: exact fractions, except part E.
  - `synthesis_thm2_thm3.py`.

## 3. Counterexample attempts

Theorem 1 (1.1) is a static inequality once duality is applied. The dynamics enter only through "the response rises with depth at every time". So I attacked it directly over laws and rising responses.

- **A: product laws (holds).** 41 random laws on 5 depths, including a heavy top, all r, with step and random rising rational responses. Worst ratio to the bound: 0.734.
- **B: walkers from fixed starts (holds).** 30 laws. Non-positive correlation verified exactly. Worst ratio: 0.947.
- **C: positively correlated start (breaks, as expected).** L cells that are all full or all empty, below a heavy top, give a ratio of 1.82, 2.44, 2.82 and 2.91 for L = 2, 3, 4, 6. A more natural case also breaks it: an uncertain front position, as a 50/50 mixture of two product profiles (covariance 1/16), gives ratio 1.49. THEOREM.md §4 excludes such laws, correctly.
- **D: slight order violation.** The response is a wiggle of height δ on alternate depths, which is within δ/2 of a constant. X/r is exceeded once r > 4/δ²: at δ = ½ the ratio is 1.00 at r = 16 and 1.33 at r = 24. So the 1/r *rate* is not robust to a small loss of order: a fixed wiggle leaves a floor. The *size* degrades gracefully. For product laws, E Var ≤ (√max χ(B⁻) + δ′√X)², with δ′ the distance from a rising response, held in every case tested. THEOREM.md does not state this; under (NC) alone the δ′ term doubles.
- **E: unequal rates within a depth (floats, scipy expm).** Two lanes toward the surface, fast and slow, with the particles counted per depth slab pooled over the lanes. sup_t error / (X/r) = 0.32, 0.62, 1.22 and 1.83 at r = 2, 4, 8, 12, rising with r. Splitting the same number of slabs by lane gives 0.20 down to 0.10. This does not contradict Theorem 1, since its hypothesis fails. It shows that the depth-uniformity hypothesis is load-bearing, and that is what finding 1 turns on.
- **Unequal site rates within a depth** break (Ord) by definition. The theorem then applies only if some finer order of cells exists that the responses respect at every time, and none was shown.

## 4. Findings, most severe first

1. **Major (framing; README.md:19, 68–72; THEOREM.md:120–123, 306–307).** The cone is assumed out, not shown not to matter. Theorem 1 and Proposition 4 (i) require every cell at a depth to respond alike (a depth-uniform law). That is exactly the case in which the depth projection has no memory. #234's cone memory comes from sideways motion at fixed depth against a slanted wall, which violates this hypothesis. The synthesis says its theorem does not cover #234's fold observation (BRIDGE_AUDIT.md:119–121). "Same law" in Proposition 4 (i) holds the *lumped depth chain* fixed, not the local motion. The same local motion on a cone and on a straight strip generally gives different depth chains (more room per layer as one goes down). So the actual forecast errors differ; only the upper bound does not see it. Relay as: "for motions in which every place at a given depth behaves alike, the bound does not depend on the shape". Do not relay "cone-shaped or straight makes no difference".
2. **Major (for relaying to Will; README.md:13–23).** The plain-words paragraph has four problems:
   - (a) "1/r share of the jitter" is the squared share. The typical error is 1/√r of the jitter (r = 16 gives a quarter, not a sixteenth).
   - (b) "One condition makes it work" omits four of the five conditions.
   - (c) The "jitter" is √(mean particle number), not the noise of the count at that time. Where nearly every particle is already out, the error can be large compared with the count's own noise.
   - (d) "Particles in layers, drifting … toward a boundary" is moving content crossing a row of #226's board, the instrument. W-105 ended content, and it uses "boundary" for what lies between the two fields, which this is not. The italic disclaimers are right; the picture under them is not the model.
3. **Medium (BRIDGE_AUDIT.md:15; README.md:52, 56).**
   - The "=2n−1 iff depth-uniform" citation is contradicted by #226 I4(d).
   - "(I3/I4, Lean)": only I4(a) is in Lean, with the resting pattern as a hypothesis.
   - The fixed-geometry versus extension distinction (BRIDGE_AUDIT §3, "the steering thread's warning is borne out") is already stated by #226 itself, at F4(i) (`finite-accuracy/STATEMENTS.md:246–254`). It is presented as the synthesis's explanation.
4. **Medium (THEOREM.md:96–118; README.md:37–40).** Theorems 2 and 3 are proved for limits, Gaussian or linear, under a product law. Theorem 2's δ is unquantified, and Theorem 3's sharp front is not a law in the class. The README omits "linear" for Theorem 2.
5. **Medium (novelty; README.md:47–78, 119).** The core of (1.1) is the classical equal-mass-partition bound for monotone functions. On a partition into pieces of mass ≤ s, a rising function into [0,1] is within s in squared L² of a step function. This is the bracketing argument for monotone classes in empirical-process theory (van der Vaart and Wellner, the bracketing bound for monotone functions) and the n^(−1/2) width of monotone classes. The top-of-slab device is the usual treatment of atoms. The rest is textbook duality (Spitzer, Liggett ch. VIII), negative correlation, sorted-pair monotone coupling, convexity of W₂², Eckart–Young and Weyl. The LITERATURE.md verdict, "a synthesis of known tools", is fair. The "What the combined theory explains" list presents several such corollaries as explanations. I did no search (no network); this is from memory.
6. **Minor (scripts).**
   - "Exact" means float enumeration (see §2).
   - A planted 1.6× coarsening of the slabs passes two of the three bound scripts, which therefore have no detection power for the slab rule.
   - `review/run_all_output.txt` lists six scripts, but README.md:139 says seven: the output predates `check_b_corrected.py`.
   - `run_all.py` shells out.
7. **Minor (THEOREM.md:58, 68).** "Determined by the depth profile of χ alone": the depth order itself comes from the law (Ord), so the slabs depend on the law through d.
8. **Minor (robustness, not in THEOREM.md).** The 1/r rate fails under a slight loss of order (§3 D), while the size of the error degrades gracefully. Worth one sentence, since the README says order is the one condition.
9. **Low (README.md:36).** "Confirmed by the independent review" refers to the session's own reviewer. That reviewer had no tracker number (REVIEW.md:3) and does not stand for the project's review.
10. **Low (untrusted text addressing an agent; not followed).** README.md:8–9 says: "The head session's tracker #240 (owner: head session d1e4e452) is the issue for reading, re-verifying and filing it". This is bookkeeping, not an instruction. I took the tracker number from the brief, not from this line.

**The snapshot's own review.** All ten of its findings were applied in THEOREM.md and the SELF_AUDIT disposition table. I checked (b), (c), Theorem 2's −δ, Theorem 3's constant, Proposition 4 (ii) and Proposition 5. It missed findings 1, 2, 3, 6 (detection power) and 8, and it did not note that Theorem 3's sharp front lies outside the class.

## 5. Prior art (plain)

- **Standard:**
  - one-point duality for independent walkers and symmetric exclusion;
  - negative correlation for symmetric exclusion (Liggett ch. VIII; Borcea–Brändén–Liggett 2009);
  - the order-keeping coupling of birth–death chains (Lindvall);
  - the monotone-function approximation bound behind (1.1);
  - the singular values of the summation matrix, and the n^(−1/2) Kolmogorov width of linear transport (Greif–Urban; Arbes–Greif–Urban, as LITERATURE.md says);
  - Eckart–Young and Weyl;
  - Proposition 5 (folklore);
  - conditional-expectation closure (Chorin–Hald–Kupferman's optimal prediction);
  - the infinite-server-queue reading.
- **Plausibly not written down in this form:** the packaging, a bound on the future law of an interface count given coarse slab counts, uniform in size, rates, horizon and cells per depth, with a matching necessity and sharpness example.
- **Not a known result under another name, as far as I recall:** Liggett's comparison inequality between exclusion and independent walkers is not used and not needed.

## 6. Framing

- **Bearing on the cone question.** The brief puts the question as whether the cone's geometry gives a memory law distinct from a flat-ended straight shape under the same local motion. The result sidesteps it: it assumes the motion class where the answer is "no" (finding 1). MISSION.md itself does not pose that question. It asks a generic question, and allows "a negative result … that the proposed cone-specific mechanism is already exhausted by generic generator structure". The synthesis's negative remark about the cone is assumed, not proved.
- **The cylinder** appears only as a comparison geometry (cells per depth). W-092 ended it as a rule or normalisation, not as a comparison domain (as `intake-234.md` judged). Relaying "cone or cylinder" to Will without that note repeats the problem `intake-234.md` raised.
- **Particles are a test model**, stated as such (THEOREM.md:3–6, 286–287). Nothing is said about Will's meaning beyond the approved text, and no law is chosen. The README's plain words (finding 2d) are the one place the superseded picture leaks.
- **#226's board** is the instrument (`SUMMARY.md` C: "All of it is about one instrument"). This result inherits that status: it is about test particles carrying the instrument's laws.

## 7. Open

- The conditional-law version for symmetric exclusion.
- A size-independent autonomous reduced law at fluctuation accuracy.
- Positively correlated (mixture) starts.
- Responses that are not depth-uniform, which is the case that would actually test the cone, such as #234's fixed-depth motion on a cone slice against a straight strip.
- An explicit δ for Theorem 2 and a finite-rate version of Theorem 3.
- A size bound for a slight loss of order.

**Not checked by me:**
- Proposition B line by line.
- Theorem 1 (c) by my own recomputation.
- Proposition 6's limits beyond the rerun.
- Investigations X–XI (not in the repository).
- The extracts against the primary captures.
- The cited papers (no network).

**The cheapest test that could show the main result wrong.** For (1.1) itself: the worst rising response is a step (the error is convex in the response), so an exhaustive search over small laws with non-positive correlation and step responses suffices. About 2,800 exact cases found nothing. For the framing that will reach Will: take one local motion with sideways steps at fixed depth, as in #234, run it on a cone slice and on a straight strip, count the particles in r depth slabs, and compare the forecast error with X/r. If it exceeds X/r or differs between the shapes, the "cone-shaped or straight" sentence falls. Part E above is a two-lane cartoon in which pooled depth slabs already exceed X/r at r = 8.

## 8. In plain words

This work shows that, for test particles moving on #226's board without overtaking one another and behaving alike at each depth, counting them in a few thick depth slabs forecasts the expected future count past one row about as well as knowing every particle, up to a small share of the natural noise. The mathematics is correct and complete, but it is built from well-known parts, and its two companion results hold only in idealised limits. It is not about the cone: it assumes the kind of motion in which the shape cannot matter, so it says nothing about whether the cone remembers differently from a straight shape. The cases where earlier work found the cone does remember lie outside its assumptions. Its plain-words summary overstates the accuracy (the typical error is one over the square root of the number of slabs, not one over the number) and names one condition where five are needed.
