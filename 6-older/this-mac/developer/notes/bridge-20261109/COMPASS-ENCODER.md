# Part 2. The two-anchor compass encoder

Agent-written 2026-11-09 (CST), on Billy's order of 13:34 (`ORDER.md`, part 2). Nothing here is trained by optimisation. No real record was opened. Every record is simulated by the theory track's own law.

## Status after his ruling of about 14:22 CST: checked against the law as it now stands

Agent-written 2026-11-09, about 14:30. Billy ruled that the theory session is the authority. Since this file was written, the law gained its own persuadability (LAW-AS-NETWORK §8, order of §8.6). Full comparison: `RECONCILIATION.md`.

- **What carries over unchanged:** E1, E3 to E7, E8 and E10. They rest on the ring looking the same from every cell, which still holds (checked, K5).
- **What changes: E2.** With persuadability moving, the strength of each link changes from moment to moment, so the law is no longer a special case of a model with one fixed coupling matrix. The likelihood route cannot come first. **The predictor route (E8) comes first; the exact likelihood is applied after the channels are placed,** using the theory track's own likelihood with persuadability (its E4).
- **Checked on the law** (`py/test_canon_sync.py`): the predictor route placed 144 of 144 shuffled channels and read the direction in 6 of 6 records (K3); a placed record scores exactly as the law's own under the theory track's likelihood, and the mirrored placement only with the chiral weight negated (K4).
- **Numbers on the law** (`runs/part2-canon.json`, same settings and seeds as §4's second table):

| β | 20 | 20 | 10 | 10 | 6 | 6 | 4 | 4 |
|---|---|---|---|---|---|---|---|---|
| Moments | 500 | 3,000 | 500 | 3,000 | 500 | 3,000 | 500 | 3,000 |
| Channels placed, slow closing | 86% | 100% | 94% | 100% | 39% | 92% | 26% | 72% |
| Channels placed, fast closing | 96% | 100% | 97% | 100% | 48% | 96% | 24% | 61% |
| Direction right of 6, slow / fast | 6 / 6 | 6 / 6 | 6 / 6 | 6 / 6 | 6 / 6 | 6 / 6 | 6 / 4 | 6 / 6 |

  At high noise the law with persuadability is harder to place than the law without it (88% at β = 4, 3,000 moments, before), and one short, noisy setting read the direction wrong in 2 of 6 records.
- **In flight on the theory side (his order of 14:26), not yet reconciled:** a score estimator for records where cells are hidden (the case E1 part 3 names), and perceived persuadability, which makes each link's gate one-sided.

**Labels.** **[M]** proved here, or a cited standard theorem. **[N]** checked numerically only. **[R]** a reading.

**Checks.** 14 tests, all passing: `py/test_compass_encoder.py` (numpy). Numbers: `py/run_part2.py`, output `runs/part2.json`.

## 0. The answer in plain words

1. **The encoder exists in closed form.** Take any matrix computed from a channel record that the ring's symmetry forces to be the same after a turn of the ring: the law's own coupling, or the plain "what follows what" predictor. Its first non-constant eigenvector is a complex number per channel. **The angle of that number is the channel's place on the compass.** No one buckets anything by hand.
2. **Two anchors finish it, and they must not be opposite.** The eigenvector is fixed only up to a turn and a mirror flip. One anchor fixes the turn. A second fixes the flip, unless it sits at the same place or directly opposite the first. Outer at 0° with input at 270° works. Outer at 0° with inner at 180° does not: the mirror image fits both.
3. **The loop's direction then comes out of the data.** With the two anchors set, the sign of the chiral weight is read from the record. N5 said it could not be learned without anchors; with two it is, and the second anchor supplies exactly that one bit.
4. **Then N2 applies as written.** Once every channel sits in a cell, the cell record is observed, and the theory track's exact, concave likelihood scores it. Checked: a shuffled record placed by the encoder scores the same as the law's own record, to 8 places.
5. **It needs no fit to try.** On simulated records with shuffled channels, the predictor route placed 288 of 288 channels and read the direction in 12 of 12 records at β = 10. At β = 4 with 3,000 moments it placed 88%; with 500 moments, 35%.
6. **The compass survives calendar windows.** Summing moments into windows does not move the eigenvectors, only the speed read from the eigenvalue. Channels placed: 100% on bucketed records; direction right in 6 of 6.
7. **The order gives a second ruler.** The delay at which one channel's firing reaches another through the order equals their distance round the ring. That fixes the arrangement up to the mirror flip, and checks the first reading.
8. **Where it is weak.**
   - The guarantee is tight: the coupling must be known to about 0.25% of β in the worst case. In practice random errors 10 times that size never misplaced a channel, 20 times did in 1% of trials, and 40 times in a third.
   - **Channels are not cells.** With two channels reporting each cell, 73 to 77% of channels landed in the right cell. The exact theorems are for one channel per cell.
   - Everything assumes the ring looks the same from every cell. A drive that favours one cell breaks that.
9. **Not done, by rule.** No coupling matrix was estimated by maximum likelihood, on simulated records or any other. That is fitting, and waits for his word.

## 1. The encoder family, and where the four quadrants sit in it

A **channel** is one value of one feature of an event record. Its record x_c(s) says whether an event with that value fell in moment s. An **encoder** gives each channel a complex weight z_c = r_c·e^(iφ_c). It reads a moment in two ways:
- **modes:** ℓ_k(s) = Σ_c r_c·e^(−ikφ_c)·x_c(s), for k = 0, 1, 2, …: the Fourier modes of Theorem M3, read at the channels' own angles;
- **cells:** cell i is lit when a channel whose angle lies within 7.5° of 15°·i is lit.

**E1 [M] (what the four quadrants lose, and when N2 applies).**
1. The four-quadrant coding is the encoder with every φ_c in {0°, 90°, 180°, 270°}. Its read of the 24 cells has rank 4 (N4).
2. If the channels reach every cell, the modes k = −11, …, 12 and the 24 cells carry the same information (the discrete Fourier transform is invertible), and the cell record is observed.
3. N2's likelihood is the exact likelihood of the encoded record if, and only if, the channels determine every cell's state at every moment. Any cell no channel reaches is a hidden unit, and N4's sum over hidden histories returns for it.
- *Proof.* (1) Four distinct positions give four sums. (2) Standard. (3) N2 is the likelihood of the full cell record; it applies to a function of the observations exactly when that function is the cell record. ∎
- *Check.* `test_E1_…`: rank 4 against rank 24.

## 2. Reading the compass from a matrix

Write T for the shift, (Tv)_i = v_(i+1), and ω = e^(2πi/n). In compass order the law's lag-1 coupling is W = w_f·T + w_b·Tᵀ = w_S(T + Tᵀ) + w_K(T − Tᵀ). Channels in unknown order see J = PᵀWP for a permutation P: J[c, d] = W[σ(c), σ(d)], where σ(c) is the cell channel c is.

**E2 [M] (the general likelihood is concave and contains the law).** Let each channel fire with probability σ(η_c), with η_c linear in: every channel's state at the last moment (a full matrix J), every channel's state at lags 2 to 13, the channel's own fatigue trace, and a constant.
1. The log-likelihood is concave in all of these.
2. The law is the special case J = β·PᵀWP, with lag-ℓ couplings β·κ_E where the ring distance is ℓ − 1 and zero elsewhere.
- *Proof.* (1) Each decision is a logistic regression (N2's argument with more features; Paninski 2004; Roudi & Hertz 2011). (2) The simulator's margin: neighbours at lag 1, and the order's retarded read, which adds cell j's firing d(i, j) moments late. ∎
- *Check.* `test_E7_lagged_form_…`: the lagged couplings reproduce the simulator's retarded read exactly.
- *Cautions.* The maximum need not be finite: where firing is nearly certain given a lit neighbour (β = 20), the data are separated and the estimate runs off to infinity. With 24 × 24 couplings per lag, plain maximum likelihood is biased long before it is consistent (Sur & Candès, arXiv 1803.06964, per strand L2). A sparse or penalised fit is the standard answer. None was run.

**E3 [M] (the spectral read).** Let n ≥ 5, w_S > 0 and w_K ≠ 0.
1. W's eigenvectors are the Fourier modes v^(k)_j = ω^(kj), with eigenvalues λ_k = 2w_S·cos(2πk/n) + 2i·w_K·sin(2πk/n): an ellipse, with k as the angle round it.
2. Set aside the constant eigenvector (k = 0). Among the rest, the largest real part belongs to the pair k = ±1, whose imaginary parts differ in sign.
3. For J = PᵀWP, let u be the eigenvector of that pair with positive imaginary part. Then arg u_c = sign(w_K)·15°·σ(c) + α for one constant α.
- *Proof.* (1) T v^(k) = ω^k v^(k), and W is a polynomial in T and Tᵀ = T⁻¹. (2) cos(2πk/n) is largest at k = 0 and next at k = ±1; sin changes sign with k. (3) If Wv = λv then J(Pᵀv) = λ(Pᵀv), and (Pᵀv^(k))_c = ω^(kσ(c)). For w_K > 0 the positive imaginary part is k = +1; for w_K < 0 it is k = −1, the mirror image. An eigenvector is fixed up to a complex scalar: α. ∎
- *If w_K = 0.* The pair is one real eigenvalue of multiplicity two. Any real basis (p, q) of its eigenspace places the channels on a circle, in order, up to a turn and a flip. This case is the circular seriation theorem of Recanati, Kerdreux & d'Aspremont 2018 (arXiv 1807.07122, Theorem 3.2), which holds for any symmetric circulant whose kernel does not increase with distance.
- *The constant mode.* The all-ones vector is the k = 0 mode in every channel order, so the eigenvector nearest to it can always be found and set aside. (An earlier draft of the code took "the second largest real part" and failed on records whose total activity drifts; the tests caught it.)
- *Check.* `test_E3_…` (two tests): the ellipse; 60 random shuffles at χ = 0.5, −0.5 and 0.2, every channel placed.

**E4 [M] (two anchors, not opposite).** The turns and flips of a circle that leave two points θ_a and θ_b where they are consist of the identity alone if, and only if, θ_a − θ_b is neither 0° nor 180°.
- *Proof.* A turn other than the identity fixes no point. The flip about the axis at angle γ sends θ to 2γ − θ, and fixes θ exactly when θ = γ or γ + 180°. It fixes both anchors exactly when they are equal or opposite. ∎
- *The procedure.* Turn the angles so that anchor a sits at θ_a. Compare anchor b's angle with θ_b, as read and as mirrored about anchor a. Keep the closer. The misfit of the kept one is a check the data can fail.
- *Check.* `test_E4_…` (three tests): one anchor leaves two placements; anchors at 0° and 180° leave two placements that both fit; every other second anchor leaves one.

**E5 [M] (the direction is identified).** Under E3 and E4, the sign of w_K is the sign of the imaginary part of the eigenvalue used, reversed if the placement had to be mirrored.
- *Proof.* By E3 the eigenvector with positive imaginary part has angles sign(w_K)·15°·σ(c). If they fit both anchors as read, sign(w_K) = +1; if only their mirror image fits, sign(w_K) = −1. By E4 exactly one fits. ∎
- *A second read of the same sign.* With the channels placed, the circulation Σ_i (J[i, i+1] − J[i+1, i]) round the ring equals 2n·w_K. It uses all n links at once, and is the harmonic part of a Hodge decomposition of the antisymmetric coupling (Jiang, Lim, Yao & Ye 2011). Strand L2 recommends it over a single eigenvalue when the estimate is noisy.
- *What this does to N5.* N5 stands: without anchors the direction is a premise. With two anchors that are not opposite it is a measurement, and it could come out against P1.
- *Check.* `test_E3_E4_E5_…` (direction and circulation on 180 cases), `test_E5_E9_…` (below).

**E6 [M] (how much error it takes).** Let A be normal (W and J are), λ a simple eigenvalue with unit eigenvector u, and δ its distance to the rest of the spectrum. For any E with ‖E‖ = ε < δ/2, A + E has exactly one eigenvalue within ε of λ, and its unit eigenvector û satisfies

sin∠(u, û) ≤ ε/(δ − ε).

- *Proof.* Every eigenvalue of A + E lies within ε of one of A (Bauer–Fike; A is normal), and the disc round λ holds exactly one by continuity. Write û = c·u + r with r ⊥ u. Then (A − λ̂)û = −Eû. A is normal, so (A − λ̂)r stays orthogonal to u, and ‖(A − λ̂)r‖ ≥ (δ − ε)‖r‖ because every other eigenvalue is at least δ − ε from λ̂. So (δ − ε)‖r‖ ≤ ‖Eû‖ ≤ ε. ∎
- *For the declared weights* (w_S = 1, w_K = 0.5, n = 24): δ = |λ₁ − λ₀| = 0.268. Each |u_c| = 1/√n, so each channel's angle is off by at most arcsin(√(2n)·ε/(δ − ε)). A channel is read against the anchor, so two such errors add, and every channel lands in its own cell when √(2n)·ε/(δ − ε) < sin(3.75°): **ε < 0.0025**, in units where w_S = 1. (The first draft of this file used sin(7.5°) and forgot the anchor's own error.)
- *Against the symmetric route.* Using only the symmetric part, the gap that matters is 0.068·w_S (strand L2, from Recanati et al.'s Proposition D.3). The chiral part helps: it separates k = ±1 from k = 0 along the imaginary axis, and the gap is four times wider.
- *Check.* `test_E6_…` (two tests): the sine bound on 200 random errors; every channel placed in 200 trials at 0.999 of the tolerance. Random errors are not the worst case; the bound is.

**E7 [M] (the order is a second ruler).** In E2's general model, the lag at which channel d's firing reaches channel c through the order, less one, is the ring distance between σ(c) and σ(d). The distance-1 pairs form one cycle, so the delays fix the channels' arrangement up to a turn and a flip. They cannot fix the flip.
- *Proof.* The retarded read (R8) adds cell j's firing to cell i's margin d(i, j) moments late. The pairs at distance 1 are the ring's edges, and a cycle's symmetries are the turns and flips. Distance is symmetric. ∎
- *So.* Two independent readings of the arrangement, one from who follows whom at once, one from how late the order's news arrives. If the compass is real they agree. The direction comes only from the first.
- *Limits.* It needs κ_E ≠ 0, and delays resolved in moments, which calendar windows blur (part 1).
- *Check.* `test_E7_…` (two tests).

**E8 [M] (a route with no fit: the predictor).** Suppose the law and its outside drive look the same from every cell. Then for the cell record, every covariance matrix C_ℓ = Cov(a(s + ℓ), a(s)) is a circulant, and so is the lag-1 linear predictor K = C₁C₀⁺. For shuffled channels the predictor is PᵀKP, and E3 to E5 apply to it with its own eigenvalues.
- *Proof.* If the law of the process is unchanged by the shift, Cov(a_i(s + ℓ), a_j(s)) depends only on i − j. Circulants are closed under products and pseudo-inverses, and share the Fourier eigenvectors. ∎
- *Which eigenvalue.* For one front at zero noise, K is the shift itself: eigenvalues ω^k, all of size 1, and the k = 1 mode turns 15° per moment. With noise the eigenvalues shrink, k = ±1 least among the non-constant modes **[N]**.
- *Check.* `test_E8_…` (two tests); numbers in §4.

**E9 [M] (through the likelihood).** Place a shuffled record with the encoder and score it with N2 at the true parameters.
1. The right placement scores exactly as the law's own record.
2. The mirrored placement scores the same only with the chiral weight negated; with it as it is, it scores lower.
3. A placement with two channels exchanged scores lower.
- *Proof.* (1) The placed record is the cell record. (2) N5. (3) not a theorem: **[N]**. ∎
- *Check.* `test_E5_E9_…` on a 300-moment record at β = 6: (1) and the mirrored-and-negated score agree with the truth to 8 places; the mirrored placement as it is scores more than 50 log-units lower; the exchanged one more than 20 lower.
- *Testing "the compass exists".* Compare the law (a circulant in the placed order) with the unconstrained J. The usual χ² reading is not valid: the order was learned from the same record, and the alternative has hundreds of parameters. Learn the placement on one stretch and test on another, or calibrate by simulating from the fitted law (strand L2, item 10). A direct check is that the eigenvectors are harmonics of one angle map: arg u^(2)_c = 2·arg u^(1)_c + const.

**E10 [M] (the compass survives calendar windows).** Sum the moments into windows by any clock that treats every cell alike. The windowed record is still unchanged in law by the shift, so its predictor is still a circulant with the same eigenvectors. Only the eigenvalues change: a wave that turns 15° per moment turns 15°·N per window.
- *Proof.* As E8; a sum over a window commutes with the shift. ∎
- *So.* Channel angles can be learned from windowed records. The direction's sign survives while the mean turn per window stays under half a ring. For a Poisson number of moments at mean λ, the k = 1 eigenvalue's angle is λ·sin(15°), below 180° while λ < 12.1 moments: the noise run's "half a turn per block".
- *Check.* `test_E10_…`: windows of 1 to 4 moments; all channels placed; direction right in 6 of 6.

## 3. The procedure, start to finish

1. Choose two anchor channels with known compass places, not opposite: for example the trigger class at outer (0°) and a class that is input by construction (270°).
2. From a moment-indexed channel record (or a windowed one, by E10), form the predictor K, or an estimate of J.
3. Set aside the constant mode; take the eigenvector of largest real part with positive imaginary part.
4. Turn it to the first anchor; mirror it if the second anchor says so; record the misfit at the second anchor.
5. Each channel's angle is its place. Round to cells. Read the direction (E5), and the circulation as a second read.
6. Check the placement against the order's delays (E7), where they can be resolved.
7. Score the placed record with N2. Fitting N2's seven parameters is fitting, and goes through his gates.

## 4. Numbers (`runs/part2.json`; every setting run is listed)

**Error tolerated by the spectral read** (declared weights; 200 random errors per row; guaranteed tolerance 0.0025):

| Error, as a multiple of the guarantee | 1 | 5 | 10 | 20 | 40 | 80 | 160 |
|---|---|---|---|---|---|---|---|
| Error size (w_S = 1) | 0.0025 | 0.0125 | 0.025 | 0.050 | 0.100 | 0.200 | 0.400 |
| All 24 channels placed | 100% | 100% | 100% | 99% | 66% | 5.5% | 0% |

**The predictor route on records of the law** (shuffled channels, events at random cells in 1% of moments, 6 records per row):

| β | 20 | 20 | 10 | 10 | 6 | 6 | 4 | 4 |
|---|---|---|---|---|---|---|---|---|
| Moments | 500 | 3,000 | 500 | 3,000 | 500 | 3,000 | 500 | 3,000 |
| Channels placed | 100% | 100% | 93% | 100% | 54% | 94% | 35% | 88% |
| Direction right, of 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 |

**Two channels reporting each cell** (48 channels; each firing shows in one of its cell's two channels; β = 10, 3,000 moments):

| Share of a cell's firings on its first channel | 50% | 70% | 90% |
|---|---|---|---|
| Channels placed in the right cell | 77% | 73% | 74% |
| Direction right, of 6 | 6 | 6 | 6 |

## 5. What this does not settle

- **Channels are not cells.** With several channels to a cell, or channels that mix cells, the predictor is no longer a shuffled circulant, and the exact theorems do not apply. The closer guarantee in the literature is for items at arbitrary places on a circle (Armstrong, Guzmán & Sing Long 2021, arXiv 2106.05944). A channel that reports several cells makes those cells hidden again (E1, part 3; Dunn & Roudi 2013).
- **The sameness of every cell.** E8 and E10 need the drive to treat cells alike. Outside events that favour one part of the loop tilt the predictor away from a circulant. How far is untested.
- **Which features become channels** in a real record, and which two are anchors. Those are his rulings: they define the ruler (MEASUREMENT-MAP §1).
- **The likelihood route in practice.** E2's fit was not run. Its sample needs are large where firing is rare.
- **Coverage.** If the record's channels reach fewer than 24 distinct places, either some cells are hidden, or the ring should be taken at the resolution the record has. The law is defined for any number of cells; 24 was declared, not derived.

## 6. Is it new?

Each piece is known (strand L2): concave likelihoods for such networks; placing a shuffled circulant on a circle by its eigenvectors; a turn-and-flip ambiguity fixed after the fact by alignment; complex eigenvectors for direction in directed graphs. The strand found no paper that places fitted network couplings on a chiral ring, adds the delay ruler, and uses two anchors to make the direction's sign a measurement. The remark that opposite anchors fail is elementary and, for this model, new.

## 7. Sources

Strand report with every source and how it was read: `lit/L2-compass-encoder.md` (114 Emergent Mind queries logged). Cited above, as checked there:
- Recanati, Kerdreux & d'Aspremont 2018, arXiv 1807.07122 (read in full). Armstrong, Guzmán & Sing Long 2021, arXiv 2106.05944 (read in full).
- Paninski 2004, *Network* 15, doi 10.1088/0954-898x_15_4_002. Roudi & Hertz 2011, *PRL*, doi 10.1103/physrevlett.106.048702. Dunn & Roudi 2013, *PRE*, doi 10.1103/physreve.87.022127.
- Jiang, Lim, Yao & Ye 2011, *Math. Program.*, doi 10.1007/s10107-010-0419-x. Sur & Candès, arXiv 1803.06964 (abstract only).
- Related, not used in a proof: Fanuel et al., magnetic eigenmaps, arXiv 1606.08266; Cucuringu et al. 2019, arXiv 1908.02096; Singer 2011, *ACHA*, doi 10.1016/j.acha.2010.02.001. The strand warns that the purely antisymmetric Hermitian form picks the wrong mode on a 24-ring; this file does not use that form.
- Bauer–Fike is cited from memory as the standard theorem; the sine bound is proved above.
