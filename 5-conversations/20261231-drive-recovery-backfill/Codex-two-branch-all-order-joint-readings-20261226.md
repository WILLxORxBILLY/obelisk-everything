# Two continuation branches and the complete joint-reading law

**Dec 26, 2026 UTC.** This package preserves eight newly changed final source files (398,925 exact bytes), plus one unchanged supporting family definition (3,016 bytes), and independently extends the new two-reading result to arbitrary finite panels.

## Contents
- `sources/`, `SOURCE-MANIFEST.json`: original source bytes and exact Git/SHA-256 receipts.
- `JOINT-READING-PROOF.md`: closed all-order formulas for the full, quadratic and edge families; a sharp three-read distinction; same-clock cylinder control.
- `verify_joint.py`, `verification.json`, `verification.log`: independently implemented exact checks, no imported scripts. 3,024 character sums, 54,189 pair histograms, 77,233 triple histograms and 2,832 additional 4–7-reading panels.
- `MANIFEST.sha256`: exact member hashes; ZIP readback and CRC verified.

## New source pins
| Branch | Previous pin | New pin | Changed files |
|---|---|---|---:|
| Beal `claude/charming-lamport-jwhw0a` | 01c9b2d8d0ff8af199b712cb1de0ddcd7f6aa8f5 | 3cb2b237818f2262383ae0fbb57ad8c91a2f6c17 | 3 |
| Deep pass `claude/modest-ramanujan-xt1cwm` | b29d1887f9f025d222151b80d3a0a7a10d962792 | 6cb9ff2363eac8bf73108678257a7a81543c9dad | 5 |

The other five tracked Claude branch heads were unchanged.

## Source developments

The Beal continuation NEW-RESULTS §14o now **reports** a user decision "Present state only" dated Dec 26: the bare frame's selection reads present profiles, while history-reading policy, priorities and stops belong to a formulation. The source says this supplies P1, along with the prior P2 pair-anchor restriction and witnessed/reading-I decisions; it cites existing Lean theorems for positive comparisons, turns, no-last-step and endless new steps. This is a source-reported decision, not a newly accessed direct user message, not a derivation that P1 follows from grammar, and not an independent Lean replay. The deep-pass STATE.md at its current pin still describes the selection choice as open. Preserve both dated versions; do not silently turn disagreement into recovered history. The distinction is compatible with present-state microscopic dynamics producing non-Markovian visible readouts, as the same-clock cylinder example below shows.

The deep-pass version 51 closes the two-reading question on ranks 4 and 6 and explicitly leaves three or more readings open. The derivation and exact enumeration in this package give all finite panel distributions under the **declared uniform family law**, across all the model families, in every admissible rank. They do not derive the initialization/measure or a Born rule. The new continuation preserves the original limits and notes, rather than modifying them.

## Recovery boundary
This is a combined continuation archive and new independent mathematical result, not a reconstructed overnight turn. Drive is still signed out and the ZIP+Markdown are queued for the designated owner-only folder. The original 121 visual continuity boundaries and 44 historical index-only references remain separate; no new native bytes are claimed. The Mini remains untouched until Jan 3.


# Arbitrary joint readings under each uniform family

## 1. Source and exact problem

The [deep-pass v51 measure report](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6cb9ff2363eac8bf73108678257a7a81543c9dad/deep-pass-20261222/open-questions/MEASURE-FROM-THE-PROCESS.md) computes pair covariance for rank 4 and rank 6 and leaves three or more readings open. The [family definitions](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6cb9ff2363eac8bf73108678257a7a81543c9dad/deep-pass-20261222/tools/families_check.py) are full-nonzero, two quadratic value-one sets, and edge sets on d+1 or d+2 marks. The [new pair-check source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6cb9ff2363eac8bf73108678257a7a81543c9dad/deep-pass-20261222/tools/joint_check.py) computes covariance (not normalized Pearson correlation) of the ±1 readouts.

We solve the arbitrary finite-panel law for these explicitly specified sets and uniform measures. This is not a proof of the family classification, the bare process's initialization, or any measure on physical outcomes.

## 2. Universal exact formula

Let S be a finite nonempty support in a binary vector space with alternating bilinear form B, W uniform on S, and probes p_1,…,p_k. The binary outcome Y_i=B(p_i,W). Define signed read X_i=(-1)^{Y_i} and the raw character transform

$$F_S(v)=\sum_{w\in S}(-1)^{B(v,w)}.$$

For every bit mask a∈GF(2)^k,

$$\mathbb E\prod_{i:a_i=1}X_i
=\frac{F_S(\sum_i a_i p_i)}{|S|},$$

by bilinearity. The law follows by finite character inversion:

$$
\Pr(Y=y)=\frac1{2^k|S|}\sum_{a\in\mathbb F_2^k}
(-1)^{a\cdot y}F_S\left(\sum_i a_i p_i\right).
$$

The transform values at subset sums therefore determine the complete outcome distribution, not just any prescribed moments. We now evaluate them in closed form.

## 3. Full nonzero family, any panel

Take V=GF(2)^{2m}, nondegenerate B, N=2^{2m}, S=V\{0}. The full-space sum of a nontrivial character is zero (pair each w with w+u having opposite sign), so

$$F_S(0)=N-1,\qquad F_S(v)=-1\quad(v\ne0).$$

Equivalently suppose the panel linear map L:V→GF(2)^k has rank r. Every y in im L has N/2^r full-space preimages. Removing zero removes exactly one from the zero fibre:

$$
\Pr(Y=y)=\frac{N/2^r-\mathbf 1_{y=0}}{N-1}\quad(y\in\mathrm{im}\,L),
\qquad 0\quad(y\notin\mathrm{im}\,L).
$$

This gives every k, including dependent and repeated probes. For independent probes the reference is r uniform fair bits; the exact total variation discrepancy from uniform on the image is

$$\frac{1-2^{-r}}{N-1}.$$

Hence the missing zero explains the entire deviation. Distinct nonzero probes have signed covariance −N/(N−1)^2 (binary covariance is one quarter of that). The entire joint law is insensitive to the symplectic pairing of independent probes: only binary linear relations determine allowed outcome words. Two distinct panels with the same linear relation space but different Gram matrices have identical laws. This remains true at higher orders; adding more probes can reveal linear dependencies, not necessarily the comparison form. It is not correct to infer probe commutation or order sensitivity from pair independence under this supplied uniform law.

## 4. Quadratic value-one family: all orders, not just rank 4 and 6

Let q polarize to B, with normal form q_+=Σ x_{2j}x_{2j+1} and q_− adding x_0+x_1. Write ε=+1 for plus, −1 for minus, d=2m, N=2^d, H=2^m. The Gauss sum satisfies

$$G=\sum_{w\in V}(-1)^{q(w)}=\varepsilon H.$$

Each hyperbolic pair contributes +2, the modified first pair −2. Translating by v gives the exact Fourier identity

$$\sum_w(-1)^{q(w)+B(v,w)}=(-1)^{q(v)}G.$$

Since 1_{q=1}=(1−(-1)^q)/2, S={w:q(w)=1} has K=(N−εH)/2 elements and

$$F_S(0)=K,\quad F_S(v)=-\varepsilon 2^{m-1}(-1)^{q(v)}\quad(v\ne0).$$

Combining this identity with Section 2 is the all-order joint distribution for every probe panel on the quadratic family. If all p_i∈S, then for any subset J,

$$q\left(\sum_{i\in J}p_i\right)=|J|+\sum_{i<j\in J}B(p_i,p_j)\pmod2.$$

Thus pairwise comparisons and exact linear relation data determine all higher moments. The zero subset-sum case must be kept separate.

For p∈S put α=ε/(H−ε). Its signed mean is α. For p≠q in S, q(p+q)=B(p,q), so

$$\mathrm{Cov}(X_p,X_q)=
-\alpha(-1)^{B(p,q)}-\alpha^2.$$

The difference between positive and silent covariance is 2α, nonzero. Thus where both pair types exist, their distinct covariance values identify which comparison holds, in every rank. Rank-4 plus gives 2/9 vs −4/9; minus −6/25 vs 4/25. Rank-6 plus gives 6/49 vs −8/49; minus −10/81 vs 8/81. Rank-8 plus gives 14/225 vs −16/225; minus −18/289 vs 16/289. The exact formulas extend the source's finite checks, not merely extrapolate them.

A comparison table does **not** automatically certify linear dependency or physical quantum correlations. In particular the distributions here are defined by a single common classical random W; no incompatible observable measurement interface was supplied.

## 5. Edge family: arbitrary panels and an exact third-order separator

Let M marks, S all unordered distinct edges (two-element subsets), with B(p,w)=|p∩w| mod 2. Treat subsets of marks as binary coordinate vectors. For any subset v with t=|v|, an edge gives odd incidence exactly when one endpoint is inside v and one outside. There are t(M−t) such edges, hence

$$K=\binom M2,\qquad F_S(v)=K-2t(M-t).$$

This formula on all subset XORs gives every order in Section 2. There is also a direct histogram construction. Assign mark u its k-bit probe-incidence word e(u): bit i=1 iff u∈p_i. Count c_z marks with word z. For a uniformly drawn edge {u,v}, the complete outcome is e(u)⊕e(v). Therefore

$$
\Pr(Y=0)=\frac{\sum_z\binom{c_z}{2}}{\binom M2},
\qquad
\Pr(Y=y\ne0)=\frac{\tfrac12\sum_z c_zc_{z\oplus y}}{\binom M2}.
$$

This avoids character transforms entirely; it is an exact panel law from the incidence histogram.

Define μ_t=1−4t(M−t)/[M(M−1)]. All probes have signed mean μ_2. Distinct edges sharing a mark have XOR size two, disjoint edges XOR size four. Thus their covariances are μ_2−μ_2² and μ_4−μ_2² respectively, with difference

$$\mu_2-\mu_4=\frac{8(M-6)}{M(M-1)}.$$

They coincide at M=6 (the rank-four full-family incidence coincidence in the source). In general, for M≥5 except 6, pair covariance distinguishes positive and silent pair types. The finite checks at M=7,8 are exact and generalize.

### Three readings can distinguish geometries with identical pairwise comparisons

Take a triangle of edges (01,12,20) and a star (01,02,03). Every pair of probes shares exactly one mark in either panel. Thus the pairwise comparison tables agree, and all one- and two-read marginal distributions agree. But their triple XOR subsets differ: the triangle has zero odd-degree marks, the star has four. The triangle's three-bit parity is identically zero. The star's parity is one with probability

$$\frac{4(M-4)}{\binom M2}=\frac{8(M-4)}{M(M-1)}.$$

At M=7 that probability is 4/7. The actual counts in outcome order 000,001,010,011,100,101,110,111 (low-index first probe is the least significant bit) are:

- triangle: [6,0,0,5,0,5,5,0]/21;
- star: [3,3,3,2,3,2,2,3]/21.

All three pair covariances are 20/441 in both. The triangle is distinguished by its exact relation p1+p2+p3=0, which a comparison table alone does not encode. Higher panel data can see incidence relations that the pair comparison cannot. We do not claim they always reconstruct the entire hidden geometry uniquely.

## 6. Independent numerical evidence and scope

`verify_joint.py` computes actual character sums by enumerating the members, evaluates the closed transforms separately, and independently reconstructs panel outcomes by bitset intersections, then compares with Walsh inverses. For edge triples it also independently evaluates the incidence histogram. All counts and probabilities are exact. Checked:

- Full and both quadratic families in d=4,6,8; edges M=5,…,10.
- 3,024 character sums, 54,189 complete pair distributions, 77,233 complete triple distributions, 2,832 additional deterministic sampled panels of size four through seven.
- Every triple in the rank-4 and rank-6 full/quadratic families, and every triple for all six edge families. No claim to have enumerated every higher panel; the all-order proof supplies those claims under the stated assumptions.

No archived code executed. Joint laws are purely mathematical given uniform support. The user-requested question of whether the process itself forces a particular family and initialization, or whether these equations support a Born law under a physical interface, is distinct and unresolved here.

## 7. Connect to the cylinder: same initial law, different continuation

The prior sharp full-uniform n=8 cylinder construction places each microscopic active pair/square on one permanently fixed visible edge, with all remaining points inactive. It matches the one-step host Q=I+L/7, but no unreset trajectory can ever reach graph distance two. The earlier selected-orbit bundled control matches I+L/4 pointwise within every site. Choosing that bundled tick with probability 4/7 and identity otherwise gives the *same* Q=I+L/7 pointwise, and therefore exact all-time behavior.

Direct exact enumeration of all 64 starts under Q² yields a maximum distance-two endpoint probability 38/147 at radius shell 0, heights 2–5. At (0,2), the five endpoints and probabilities are (0,0),(0,4) each1/49; (1,1),(1,3) each4/49; (2,2)8/147. The corner total is 23/147. Under edge confinement, all these probabilities are zero at every horizon. Eleven independent ideal reinitialized two-tick trials would detect a distance-two endpoint with probability 1−(109/147)^11≈0.9627436 under the exact cylinder, zero under the edge-confined construction. This is not a calibrated physical sample-size claim.

Moreover, the explicit sharp construction has no finite visible Markov order. Pick a site v with distinct neighbors u,w. A-only components on both edges have a positive crossing probability1/7 and idle probability6/7. Starting from the stationary uniform microstate law, for every k≥1 the histories u→v→…→v and w→v→…→v with k copies of v both have positive probability. Their last k observations coincide, yet a future step toward u can occur only from the first history. The latent edge remains permanently different. This is specific to the explicit edge-confined construction, not a new universal bound for all sharp realizations.

The source-reported P1 present-profile selection concerns the complete microscopic state, not arbitrary visible compression. A present-state update can generate a visible process for which no bounded history suffices, without contradicting microscopic present-state selection. This is the same distinction the joint panel formulas expose: what is recoverable depends on the permitted reading, representation, and future continuation, not the name of the state.

## 8. Reproduce

```sh
python3 verify_joint.py
```

The exact source snapshots and independent results are separate. No additional overnight conversation text or physical experiment was recovered or performed.
