# Dossier: fermionic Rényi-2 genuine multi-entropy (Dec 19 manuscript, register C007–C009)

Independent check, 2027-01-01. Source pin for every manuscript line: `d92abba426b55635cc47e15e88d22c280556e9bf:<path>:<line>`, with `PKG = 4-outside-problems/20261222-repo-obelisk-research-20261220/local-paper-packages-2026-12-19/paper-03-fermionic-multi-entropy`. Register pin: `2a6cc702743860bab1e08c3130c63f59349935b9:new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md:26-31`. Nothing in the repository was changed. No script or Lean file from the collection was run. Lean was read as text only.

## Bottom line

- Every stated number is right. I recomputed all of them exactly, by two different contraction routes.
- The one-mode-per-party theorem (Theorem 3) is true, including the sharp bounds and the zero set. I proved it by a different method from the manuscript's (critical points, certified complete). The maximisers are exactly the W-type states (W up to per-mode particle–hole flips and phases).
- The headline is not new. The same quantity was already computed as nonzero for fermionic Gaussian states in October 2024 (Liu, Zhang, Ohyama, Kusuki, Ryu), with a Majorana covariance-matrix method. An exact nonzero Ising-chain value at adjacent sites was published in June 2025 (Harper, Mollabashi, Takayanagi, Tasuki). The exact W and GHZ values used as witnesses were published in February 2025 (Iizuka, Nishida). The Camargo–Nishida question of September 2026 had in effect been answered before it was asked.
- What survives as new, as far as I checked: the sharp two-sided bound with its full classification of maximisers and zeros at one mode per party; the one-bit repair of the purity record; and, pending a complete proof, the extension of the bound to every partition where some party has one mode (numerically robust here).
- An announced competitor exists: a paper titled "Fermionic Rényi multi-entropy: additive replica contractions and Gaussian states" (K. Tasuki, "in preparation", cited in arXiv:2611.34715v2 of 14 Dec 2026). It is not on arXiv as of today.

## 1. Exact source statements and hypotheses

**Conventions (fixed for the whole dossier).** Modes are grouped by party, A first, then B, then C (`PKG/main.tex:89`). Four replicas are wired by g_A = (12)(34), g_B = (13)(24), g_C = identity (`PKG/main.tex:32`, `:89`). Z is the resulting four-copy contraction of rho_AB = Tr_C |psi><psi|. E_X = Tr rho_X^2. GM_2 = −(1/2) log(Z / (E_A E_B E_C)) (`PKG/main.tex:28`). "Pure fermionic Gaussian" means a pure state whose real Majorana covariance Gam satisfies Gam^T = −Gam and Gam^2 = −1 (`PKG/main.tex:42`). The manuscript's sign convention has the vacuum at Gam_01 = +1, so the local parity of a one-mode party is a = Gam_01 = <(−1)^n>, and Pf(Gam) is the global parity (checked against `PKG/lean/Probe.lean:403-421`). Note: the Lean covariance `fockMajoranaCov` sets same-type Majorana entries to zero (`Probe.lean:414`); that is correct only for real-amplitude states, which all Lean witnesses are.

**Where the Jordan–Wigner order matters.** With parties as contiguous blocks, the qubit contraction of the Jordan–Wigner image equals the manuscript's fermionic Z. The manuscript also claims invariance under all six block orders (`PKG/main.tex:91-95`). If a party's modes are interleaved with another party's in the Jordan–Wigner order, the plain qubit contraction gives a different number (Section 3).

**Theorem 1** (`PKG/main.tex:40-50`). For any pure Gaussian state on (M_A, M_B, M_C): Z = 2^{−2(M_A+M_B)} det [[I − P_A G, −P_B G], [−P_B G, I + P_A G]], with G the AB block of Gam and P_A, P_B the projectors onto A's and B's Majoranas. The ratio Z/(E_A E_B E_C) is also given as a Schur-complement determinant ratio in K = G_AB^T (I + G_AA)^{−1} G_AB. The source has a sketch only (`:99-116`). Lean checks it only on the two witnesses and on vacuum padding (`Probe.lean:534-546, 729-742, 981-991`), plus a general block identity (`GeneralBounds.lean:41-45`). No general Lean theorem links it to the contraction.

**Theorem 2** (`:52-59`). (a) The even state (−|000> + |011> + |110>)/√3 has Z = 1/9, E_X = 5/9, ratio 81/125. (b) The one-particle W state (|100> + |010> + |001>)/√3 attains the (1,1,1) maximum ratio 81/125. A two-particle Slater state has Z = 121/729, E = (65, 41, 41)/81, ratio 88209/109265. (c) Vacuum padding gives GM_2 > 0 on every partition, in both parity sectors.

**Theorem 3** (`:61-67`). At (1,1,1), Z = (1 + a^4 + b^4 + c^4 + 4 eps·abc)/8 and E_X = (1 + x^2)/2, with (a, b, c) the local parities and eps = Pf(Gam). Hence 0 ≤ GM_2 ≤ (1/2) log(125/81). GM_2 = 0 exactly for fully separable, biseparable, or equal-weight "Majorana triangle dimer" states. GM_2 cannot be decoded from the three purities. Small imprecision: not every (a, b, c, eps) in the cube is realisable; the realisable set is a tetrahedron for each sector.

**Theorem 4** (`:70-76`, sketch `:135`). For every partition with min(M_A, M_B, M_C) = 1, 0 ≤ GM_2 ≤ (1/2) log(125/81). In Lean, the sharp inequality is proved for a four-parameter normal form (a, b, s1, s2) under two polynomial constraints (`GeneralBounds.lean:950-962`). The reductions to that normal form are split into lemmas that assume invertible square roots and an invertible S − iJ (`MinOneReduction.lean:64-72, 170+`; `GeneralDimensionReduction.lean:242-262`). The step from an arbitrary state to the normal form, and the singular boundary, are prose.

**Theorem 5** (`:78-84`). (a) On (2,1,1), (2|00,0,0> + |01,1,0> + |10,0,1> − |11,1,1>)/√7 has Z = 1/7, E = (19, 29, 29)/49, ratio 16807/15979 > 1, so GM_2 < 0; by Theorem 4 it is non-Gaussian. (b) GM_3 takes −(1/6) log 2 and +(1/12) log(2187/196) on Gaussian (1,1,1) states and is not a function of GM_2.

**Register** C007–C009 (`REG:26-31`) restate these, with the overlap note "Camargo–Nishida arXiv:2609.30754v2 §6 explicitly asks whether fermionic GM2 vanishes. Candidate direct negative resolution."

## 2. Independent derivation and results

All code is mine (`fm_core.py`). Two contraction routes are used throughout: the explicit four-replica index sum (the definition), and the realignment form Z = Tr[(R^† R)^2], R_{(a,a'),(b,b')} = rho_{ab,a'b'} (the Penington–Walter–Witteveen identity, arXiv:2211.16045 Eq. 2.6).

**Exact witnesses** (`check_witnesses_exact.py`, exact rationals, both routes agree on every state).
- W and the Bogoliubov state: Z = 1/9, E = 5/9, ratio 81/125, GM_2 = 0.216932. The Bogoliubov state is a local image of W, so the equality is expected.
- Two-particle Slater state: Z = 121/729, E = (65, 41, 41)/81, ratio 88209/109265.
- Equal-weight dimer: Z = 1/8, ratio 1. Bell pair (|000> + |011>)/√2: ratio 1.
- (2,1,1) witness: Z = 1/7, E = (19, 29, 29)/49, ratio 16807/15979, GM_2 = −0.025260.
- Order 3 (nine replicas, brute force): Z_3(W) = 14/6561, so GM_3 = (1/12) log(2187/196); Z_3(dimer) = 1/256, so GM_3 = −(1/6) log 2; Z_3(Bell) = 1/64, GM_3 = 0.
- Vacuum padding of W (odd) and of the Bogoliubov state (even) to (2,1,1), (1,2,1), (1,1,2), (2,1,2), (3,1,1) leaves every value unchanged.

**Closed form at (1,1,1)** (`check_111_symbolic.py`). Symbolic, with arbitrary complex phases, in both sectors. The realignment route (with arbitrary phases) and a Pauli-correlation route (Z = (1/16) Tr[(T^T T)^2], T the two-qubit Pauli correlation matrix; real amplitudes, since local diagonal unitaries remove all four phases) both give Z = (1 + a^4 + b^4 + c^4 + 4 eps·abc)/8 = (Σ p_i^2)^2 + 16 p_0 p_1 p_2 p_3, and E_X = (1 + x^2)/2. Phases drop out. Every parity-definite 3-mode state is Gaussian (Gam Gam^T = I symbolically, and on six random exact complex states).

**Sharp bounds at (1,1,1), by a different method** (`check_111_symbolic.py`, `check_111_completeness.py`). Write F = Z/(E_A E_B E_C) on the sector tetrahedron. Its symmetry group (coordinate permutations and double sign flips, order 24) acts transitively on faces, edges and vertices.
- Interior: the identity a·g_a − b·g_b = 2(a^2 − b^2) Q_ab, together with Q_ab − Q_ac = 2(b^2 − c^2)(1 + a^2 + b^2 + c^2), forces two of a^2, b^2, c^2 to coincide at any critical point. So one may take b = a. Exact real roots of both resultants then give all critical points: the centre (F = 1, a strict maximum of F), and two saddle orbits with F = 2√2 − 2 ≈ 0.8284 and F = 1/2 + √2/4 ≈ 0.8536.
- Faces: after removing a factor that is positive on the closed face, the only critical point is the face centre, F = 81/125.
- Edges: F = 1 identically. Vertices: F = 1.
- So min F = 81/125 (GM_2 max (1/2) log(125/81)), attained exactly at the four face centres of each sector, weights (1/3, 1/3, 1/3, 0) with any phases. Max F = 1 (GM_2 = 0), attained exactly on the six edges (biseparable, including the product vertices) and at the centre (the dimer). A numeric root search finds the same orbits.
- The manuscript's own certificates are also correct as polynomial identities: the upper-bound sum of squares (`Probe.lean:1060-1091`) and the ordered-chart lower bound (`Probe.lean:1221-1253`). The ordered chart covers the whole simplex because both sides are symmetric under all permutations of the weights. That symmetry step is not in Lean.

**The dimer, concretely** (`check_extras.py`, E1). (|000> + |011> + |101> + |110>)/2 = H⊗H⊗H applied to GHZ. It is a stabilizer state (ZZZ, XXI, IXX). Its Majorana covariance pairs γ1–γ2, γ3–γ4, γ5–γ0 (0-based): a closed three-site Kitaev ring. GM_2 = 0 for it also follows from the known vanishing of GM_2 on stabilizer states.

**Party reordering, a shorter proof** (`check_extras.py`, E2). On a fixed-parity sector, the sign from swapping blocks A and B is (−1)^{P_A P_B} = i^{P_A} · i^{P_B} · i^{−(P_C ⊕ p)}. That is a product of local phases, so every local-unitary invariant is unchanged, at every replica order. Numerically, all six block orders agree exactly on random parity-definite non-Gaussian states.

**Determinant formula (Theorem 1), tested** (`check_min1_numeric.py`, T1). On 10 partitions with a one-mode party ((1,1,1), (2,1,1), (1,2,1), (1,1,2), (2,2,1), (2,1,2), (1,2,2), (3,1,1), (1,3,1), (1,1,3)), both sectors, random complex Gaussian states: the determinant formula matches the direct contraction to relative error ≤ 5×10^−15; the Schur ratio matches to ≤ 7×10^−15. The formula is unchanged under Gam → −Gam. This is evidence, not a proof.

**Bounds at min = 1 (Theorem 4), attacked** (`check_min1_numeric.py`, T4). Haar sampling: 3,000 states per partition with at most four modes and 1,200 per five-mode partition, both sectors; all values lie in [0.0004, 0.2142]. Adversarial search (L-BFGS-B over the orthogonal group from random starts, both sectors, maximising and minimising): on all 10 partitions the maximum found equals (1/2) log(125/81) to within 4×10^−10 and the minimum found is 0 to within 2×10^−10; no run crossed either bound. Both ends are attained (padded W-type states at the top, biseparable states at the bottom). Numeric evidence only; see obligation 2.

**The side formula of Section 3.3** (`check_extras.py`, E3). When G_AA = G_BB = 0, the ratio equals Π_j (1 + s_j^4)/(1 + s_j^2) (checked to 3×10^−15 on (1,1,2), (2,1,3), (1,2,3)). The per-factor minimum is 2√2 − 2 ≈ 0.8284. `GeneralBounds.lean:147` proves the weaker 9/11 and its header calls it sharp; it is not.

**Literature formulas recomputed** (`check_literature_formulas.py`).
- Berthière–Parez (arXiv:2307.11009, Eqs. 21–22, m = n = 2), for number-conserving states: equals my direct contraction to 6×10^−15 on eight min = 1 partitions. On W it gives the doubled matrix [[2/5, 1/5], [1/5, 3/5]], reflected purity 9/25 and Z = (5/9)^2 (9/25) = 1/9.
- The general Majorana canonical-purification route (the reflected-entropy method for paired states) equals my direct contraction to about 10^−8 (limited by matrix square roots of singular blocks; 10^−14 where there are none).
- Harper et al. (arXiv:2506.10396, Eqs. 93–100): my contraction of their listed correlators reproduces their closed form at r = 1, 2, 3, 5. At r = 1 (adjacent sites), GM_2 = 0.0512220242 > 0.
- Exact diagonalisation of a critical open Ising chain (L = 14): the Jordan–Wigner image is a pure fermionic Gaussian state (covariance singular values 1 to 10 digits); adjacent middle sites give GM_2 = 0.0412 (finite size).

**Additivity under the fermionic product** (`check_additivity.py`). Products of W or the Bogoliubov state with a two-mode pair, built directly from Jordan–Wigner creation operators on (2,2,1), (2,1,2), (1,2,2), plus random parity-definite factors: GM_2(product) = GM_2(first factor) to 7×10^−16. Reason: when one factor lives on two parties, its fixed parity turns every cross-party exchange sign into a local phase.

## 3. Countermodels and adversarial controls

Negative controls that must fail, and do:
- GHZ (|000> + |111>)/√2 mixes parities 0 and 3. It is not an admissible fermionic state. As a qubit state, GM_2 = 0 and GM_3 = −(1/6) log 2, the same as the dimer.
- Generalized GHZ (|000> + 2|111>)/√5 is a qubit state with GM_2 = −0.134 < 0. The minimum over all 3-qubit states is −0.137133, attained by a parity-mixing generalized GHZ state (analytic optimum matches). So GM_2 ≥ 0 at (1,1,1) is exactly what parity superselection buys.
- The upper bound does not need parity: over all 3-qubit states the numerical maximum is 0.21693229, the W value (`check_qubit_controls.py`). The fermionic upper bound is therefore a special case of an apparently general 3-qubit fact, not yet proved in general as far as I found.
- The GKS 2022 isospectral pair (W vs (|000> + √2|111>)/√3) shares all one- and two-party spectra. Its GM_2 values are +0.2169 and −0.1011. The partner mixes parities.
- A parity-mixing state breaks party-reordering invariance (Z changes by 6.6% under an A↔B block swap).
- Interleaved Jordan–Wigner orders, with the plain qubit contraction, change Z by 40% to 109%. So "fermionic value = qubit value" holds for contiguous parties only.
- The (2,1,1) witness is genuinely non-Gaussian, independently of Theorem 4: its covariance singular values are all 0.515, not 1. Random parity-definite (2,1,1) states reach GM_2 = −0.077, so the witness is not extremal.

Collisions (the purities do not determine GM_2):
- Manuscript pair (Lean `Probe.lean:1281-1301`): amplitudes (41, 37, 37, 1)/√4420 and (47, 29, 29, 23)/√4420, even sector. Same purities; local parities (84/221, 84/221, ∓264/1105); Z differs; GM_2 = 0.2115 vs 0.0786.
- Own cross-sector pair: W (odd) and the even state with weights (1/2, 1/6, 1/6, 1/6). Same local parities (1/3, 1/3, 1/3), so the same purities 5/9. Z = 1/9 vs 4/27.
- In both cases only the sign of eps·abc differs. Adding that one bit to the record makes Z determined (Section 7).

## 4. External priority, per claim (primary sources read; dates are arXiv v1 unless stated)

- **Non-vanishing for fermionic Gaussian states (C007 headline): known; "open question resolved" framing superseded.** Liu, Zhang, Ohyama, Kusuki, Ryu, arXiv:2410.08284 (10 Oct 2024; PRB 112, 125160), define G(A:B:C) = −(1/2) log Tr[(ρ^R ρ^R†)^2] (their Eq. 8, = S_2^(3)) and κ = (1/2)(S^R_{2,2} − I_2) (= GM_2). Their abstract: "To calculate multi-entropy numerically for free fermion systems (such as Chern insulators), we develop the correlator method for multi-entropy." Their v1 abstract (10 Oct 2024) already states this method and the lower bound (c_tot/4) ln 2 for (2+1)d gapped ground states; in the current HTML version, App. C gives the Majorana covariance method and App. D verifies κ = (c/4) ln 2 for 1+1d free fermions numerically. Harper, Mollabashi, Takayanagi, Tasuki, arXiv:2506.10396 (12 Jun 2025), give an exact two-site formula for the critical Ising chain (Eqs. 98–100); at adjacent sites the spin and fermion reduced states coincide, giving GM_2 = 0.0512 > 0. Camargo–Nishida's question (arXiv:2609.30754, §6, identical in v1 of 25 Sep and v2 of 12 Oct 2026): "It would be interesting to identify the differences between them and in particular verify whether GM_2^(3)=0 also holds for tripartite fermionic Gaussian states. We would also like to contrast this with the general CFT prediction ΔS_2^(3) = c log(2)/4 …". Yang–Falstin–Dai (arXiv:2612.23129, 14 Dec 2026) write h_{2,2} = 2 G_2^(3) and state that Rényi-2 genuine multi-entropy results for 2D free fermions are "qualitatively the same" as the Markov gap.
- **W value (Thm 2b) and GM_3 values (Thm 5b): known.** Iizuka–Nishida, arXiv:2502.07995 (Feb 2025; PRD 112, 026011), Eq. 27: GM_2(W) = log(5√5/9) = (1/2) log(125/81) and GM_3(W) = (1/12) log(2187/196); Eq. 32: GM_n(GHZ) = ((1+n)/n − 3/2) log 2, which is −(1/6) log 2 at n = 3. Gadde–Krishna–Sharma, arXiv:2206.09723 (PRD 106, 126001): the table after their Eq. 23 lists S_2^(3) = Log 9 and S_3^(3) = (1/2) Log(6561/14) for W (older normalisation), i.e. Z_2 = 1/9 and Z_3 = 14/6561. The fermionic reading (W is a one-particle Slater determinant; the dimer is H⊗H⊗H GHZ) is a one-line observation.
- **Determinant formula (Thm 1): known kind; the specific 2N×2N real determinant and Schur form are new as far as checked.** Liu et al. 2024 App. C (general Majorana covariance method, via the (2,2) reflected entropy and the Gaussian canonical purification). Berthière–Parez, arXiv:2307.11009 (2023; PRD 108, 054508), Eqs. 21–23, number-conserving case (numerically identical to Z here). Camargo–Iizuka–Nishida, arXiv:2612.15680 (9 Dec 2026), §10: "For fermionic Gaussian states, an analogous determinant formula exists, but the merging property must be reexamined because reduced states of disconnected regions carry Jordan–Wigner strings."
- **Realignment / reflected-entropy bridge: known.** Penington–Walter–Witteveen, arXiv:2211.16045, Eq. 2.6; Berthière–Gaudin, arXiv:2509.00593 (the sentence "G_2^(3) = (1/2) M_{2,2}" is already in v1 of 30 Aug 2025); Iizuka–Nishida 2025, Eq. 26.
- **Bosonic collapse: misattributed in the manuscript.** It is already proved for all pure bosonic Gaussian states in Camargo–Nishida 2609.30754 §4 (present in v1 of 25 Sep 2026); Camargo–Iizuka–Nishida 2612.15680 generalise it to all q and n < q.
- **Spin structures: known context.** Harper–Takayanagi–Tsuda, arXiv:2401.04236, §4.2.1 (Eqs. 169–178): spin-structure-dependent torus partition functions, and twist correlators equal to NS ± R combinations. The manuscript's discrete "NS plaquette" story is a lattice analogue, not shown equivalent.
- **(1,1,1) closed form, sharp bounds, zero set and maximiser classification (C008): new as far as checked.** Partial overlaps: the face formula (Σ p^2)^2 is in Iizuka–Nishida 2025 App. A (W-class with d = 0); GM_2 = 0 on biseparable states is built into the definition; GM_2 = 0 on stabilizer states is cited in 2612.15680 §10.
- **Min = 1 bound (Thm 4): new as far as checked.** Liu et al.'s lower bound κ ≥ (c/4) ln 2 concerns topological ground states in a continuum limit and is a different statement.
- **Purity non-decodability: known kind** (GKS 2022 isospectral pair); the within-Gaussian twin and the one-bit repair: new as far as checked.
- **Negative GM_2 as a non-Gaussianity witness (Thm 5a): new as far as checked, elementary;** the same logic appears for bosons in 2612.15680 §10 ("a nonzero GM_2^(3) … excludes local-unitary equivalence to a pure bosonic Gaussian state").
- **Bibliography error:** `PKG/refs.bib:1-8` gives 2609.30754 as "Fermionic multi-entropy" by "Masamichi" Nishida. The actual paper is "Genuine Multi-Entropy of Fully Symmetric Gaussian States" by Hugo A. Camargo and Mitsuhiro Nishida.
- **Announced competitor:** arXiv:2611.34715 (K. Tasuki, "Rényi multi-entropy from Riemann surfaces"). v1 (25 Nov 2026) cites an in-preparation "Determinants of Rényi multi-entropy: Fermions and spin structures". v2 (14 Dec 2026) cites "Fermionic Rényi multi-entropy: additive replica contractions and Gaussian states" and says its graded contraction "retains the exchange signs of odd operators and restores additivity under the graded tensor product of independent fermionic systems". Not posted as of 2027-01-01 (arXiv API author listing).

**Testing the earlier verdict** (`d92abba426b55635cc47e15e88d22c280556e9bf:4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/M12.md:3-18`). Confirmed: the witness is correct; the literal §6 wording; the 2609.30754 title, author and dates; the GKS values; the 2612.15680 §10 wording; the Berthière–Gaudin bridge; the Berthière–Parez numbers for W (reproduced); the Yang–Falstin–Dai identity; the Harper–Takayanagi–Tsuda spin-structure content; the Lean assumption of invertible factors. Missed: Liu et al. 2024 (the most direct prior art, both for non-vanishing and for the covariance method); Iizuka–Nishida 2025's exact GM values; the Harper 2025 two-site formula as an exact fermionic value; Camargo–Nishida's own §4 bosonic proof; the Tasuki announcement. M12's novelty score is too high for C007 and C009. Its view that the sharp one-mode inequality is the strongest part stands.

## 5. Unresolved obligations

1. A complete written proof of Theorem 1 for all mode numbers (contraction → Pfaffian → determinant). Numerics here agree to 10^−15; Lean has only instances.
2. A complete proof of Theorem 4: the reduction of an arbitrary state to the normal form (a, b, s1, s2); realisability of every normal form by a pure state; and the singular boundary (pure normal modes, non-invertible S) by a limit argument.
3. Fix the definition against the graded alternatives (Harper–Takayanagi–Tsuda spin structures; the announced Tasuki contraction). Show where they agree. At (1,1,1) and on the min = 1 products tested here, the sign-free contraction is additive. Products of two three-party factors (partition at least (2,2,2)) are for the other lane.
4. Classify all maximisers for min = 1 beyond (1,1,1). Padded W-type states attain the bound; are there others?
5. Prove the upper bound (1/2) log(125/81) for all 3-qubit states (numerically true here). That would contain the (1,1,1) upper bound as a special case.
6. Rewrite the priority section: cite Liu et al. 2024, Harper et al. 2025, Iizuka–Nishida 2025, Penington–Walter–Witteveen 2022, Berthière–Parez 2023, and Camargo–Nishida §4; fix `refs.bib:1-8`.
7. Scope the abstract's "All core theorems are machine-checked" (`main.tex:22`): the bridges are prose, `arbitrary_modes_nonvanishing` covers only the even sector at the determinant level, the lower bound is stated only on the ordered chart, and `fockMajoranaCov` is valid only for real states.

## 6. Evidence roles per claim

| Claim | Written proof (whose) | Our exact script check | Lean (reported by source, not rebuilt) | Native .obl |
|---|---|---|---|---|
| Non-vanishing (C007) | Manuscript; ours (W is a one-particle Slater state) | `check_witnesses_exact.log` | `Probe.lean:534-546, 729-742` | none |
| Determinant formula (Thm 1) | Manuscript sketch only | numeric only: `check_min1_numeric.log` T1; `check_literature_formulas.log` | instances only | none |
| Party reordering (Sec 3.1) | Manuscript (F2); ours (local-phase identity) | `check_extras.log` E2, `check_min1_numeric.log` K | `Probe.lean:83-98` | none |
| (1,1,1) closed form (Thm 3) | Ours (symbolic, two routes) | `check_111_symbolic.log` | p-form as a definition `Probe.lean:1050-1054` | none |
| (1,1,1) bounds, zero set, maximisers | Manuscript (certificates); ours (critical points) | `check_111_completeness.log` | `Probe.lean:1056-1260`, `GeneralBounds.lean:950-962` | none |
| Purities do not decode; one-bit repair | Ours | `check_witnesses_exact.log`, `check_extras.log` E4 | `Probe.lean:1303-1317` | none |
| Witness values (Thm 2a, 2b) | Arithmetic | `check_witnesses_exact.log` | `Probe.lean:534-546, 729-742`; `NonGaussianWitness.lean:84-99` | none |
| All partitions, both sectors (Thm 2c) | One line (factorisation) | `check_witnesses_exact.log` | `Probe.lean:981-991` (even sector, determinant level) | none |
| Min = 1 bounds (Thm 4) | Manuscript sketch | numeric only: `check_min1_numeric.log` T4 | `GeneralBounds`, `MinOneReduction`, `GeneralDimensionReduction` lemmas | none |
| Non-Gaussian witness (Thm 5a) | Arithmetic + Thm 4 | `check_witnesses_exact.log`; `check_min1_numeric.log` NG | `NonGaussianWitness.lean:134-150` | none |
| GM_3 sign, non-decoding (Thm 5b) | Arithmetic | `check_witnesses_exact.log` | `ObeliskFibreObstructions.lean:198-261` | none |

## 7. The section-4.1 reading (a reading; adjacent language marked)

Protocol: `4e55549d9fce8b6c72efdcfde647feca1faec91a:algorithm-20261223/ALGORITHM.md:1283-1336`. Executable words in `code`; everything else is adjacent language. The Python test in `check_extras.py` (E4) imitates `covers`; it is not a native `.obl` run.

- **Formulate (F12).** 𝓕 = (X, S, T, 𝒜, C). X (`case`): the 498 pure (1,1,1) states of both parity sectors whose local parities lie on the 1/4 grid, in a fixed order (sector +1 first, then (a, b, c) lexicographically). S (`read`): three multivalued columns E_A, E_B, E_C. T: Z (equivalently GM_2). 𝒜: `other`, `change`; no admitted law or selector. C: the finite bank; repair measured in added bits.
- **Strip and name what is supplied.** Supplied: parity superselection (removing it admits the generalized GHZ case, GM_2 < 0); the replica wiring g_A, g_B, g_C (it defines T); the party-grouped Jordan–Wigner order (removing it admits the interleaved case, different values). Gaussianity is automatic at (1,1,1) and not load-bearing there; it is load-bearing at (2,1,1), where the non-Gaussian witness has GM_2 < 0. Layer: sufficiency (does the bipartite record suffice for the tripartite target?).
- **Test (`covers`).** `Collision(41, 43)` under the declared order (least j0, then least i0): sector +1, (a, b, c) = (−1/2, −1/4, −1/4) and (−1/2, −1/4, +1/4); same purities (5/8, 17/32, 17/32); Z = 121/1024 vs 153/1024. This is D4/F15's rule R(x) = R(y) ⟹ q(x) = q(y) failing. The manuscript's Lean uses the same rule through `Obelisk.recovery_iff_constant_on_fibres` (`Probe.lean:1303-1317`).
- **Repair (4.2).** One bit, sign(eps·a·b·c). Lower bound: a collision exists, so at least one bit is needed. Construction: with the bit, `covers` returns `Determined`, and `derive` can emit Z = (1 + Σ_X (2E_X − 1)^2 + 4·bit·Π_X √(2E_X − 1))/8 (checked on all 498 cases). Where the bit comes from: a three-body parity correlation, which no bipartite purity reads.
- **Repeat after composition (F21, F22; `reuse`).** Appending an independent two-mode pair (min = 1 products) leaves the test result unchanged, because GM_2 is additive there. Products of two three-party factors are not tested here.
- **Outcome.** Prove (the (1,1,1) theorem, with certificate), refute with a witness (purities alone do not determine GM_2; least twin above), and a one-bit repair.

## Replay

Python 3.13, sympy 1.14, numpy 2.5, scipy 1.18. Run from this folder:

| Script | What it does | Runtime |
|---|---|---|
| `check_witnesses_exact.py` | exact witnesses, padding, collisions, GM_3 | 3 s |
| `check_111_symbolic.py` | closed form (two routes), Gaussianity, critical points | 2 min |
| `check_111_completeness.py` | certified critical sets, manuscript certificates | 3 min |
| `check_min1_numeric.py` | Thm 1 formulas, Thm 4 sampling and adversarial search, reordering, non-Gaussianity | ~25 min (4 cores) |
| `check_literature_formulas.py` | Berthière–Parez, Harper et al., Ising chain, purification route | 1 min |
| `check_extras.py` | dimer, reordering proof, Sec 3.3, covers run | 20 s |
| `check_additivity.py` | graded products on min = 1 partitions | 20 s |
| `check_qubit_controls.py` | GM_2 extremes over all 3-qubit states | 1 min |
| `make_figure.py` | `gm2_simplex.svg` | 2 s |
| `make_results.py` | `results.json` from the check outputs | 1 s |

Each `*.log` is the output of the matching script; each `*.json` holds its numbers.
