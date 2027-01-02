# 31.17 · A compressed test for other proposals

The following alternative applies to **arbitrary private history at any proposed widths**. Fix the initial densities and actual pre-release unitaries. Fix terminal effects and post-release unitaries. Leave every first branch free. Widths before and after are $d$ and $k$. For a prelude $v$ write $A_{v,x}$ for the actual transported density, $z=vx$ for the transported ideal position. Form
$$
 \mathcal P_j=\operatorname{span}_{\mathbb R}\{(A_{v,x},e_z): |v|\le j\}.
$$
Start at the 135 supplied columns and close by simultaneous conjugation and permutation through depth $j$, keeping shorter words. Similarly form $\mathcal Q_j$ from pairs of pulled-back physical terminal effects and their ideal probability vectors on positions for each outcome and suffix of length at most $j$. Prepending a command is again a simultaneous linear update, now in the opposite direction. Retain bases consisting of actual pairs.

For each $i=0,\ldots,6$ take all cross pairs from the bases of $\mathcal P_i$ and $\mathcal Q_{6-i}$. For $p=(A,f)$ and $q=(D,h)$ require the branch Choi matrix $C_b$ to satisfy
$$
  \langle A^\mathsf{T}\otimes D,C_b\rangle
             = \sum_z f_z a_b(t,\chi_1(z))h_z .
$$
Use a common triple of positive matrices with $\sum_b\operatorname{tr}_{out} C_b=I_d$. The equations suffice by bilinearity and are necessary since the chosen bases are actual rows. This accounts for total delay, including zero on either side. No time index is passed to the apparatus.

Per branch this uses at most $7(d^2+135)(k^2+135)$ scalar comparisons prior to further elimination, and the same three Choi matrices throughout. Recomputing after changing unknown turns or preparations is necessary. Fixing these inputs makes the remaining problem convex. Optimizing all of them jointly is a separate problem.

<!-- page -->

## 31.18 · A sharp dual criterion

Let $L$ index the cross pairs, $M_l=A_l^\mathsf{T}\otimes D_l$, and $b_{jl}(t)$ be the target for branch $j$. For any real table $w$ solve
$$
 h(w)=\min_Y\{\operatorname{tr}Y:
     Y\otimes I_k\succeq\sum_l w_{jl}M_l\ \text{for each }j\}
$$
over Hermitian $Y$. The fixed apparatus can be completed **if and only if** $\sum_{jl}w_{jl} b_{jl}(t)\le h(w)$ for every $w$. Indeed the feasible channel triples form a compact convex set. Its support function after the readouts equals this dual by strict feasibility of the uniformly depolarizing triple and a large positive scalar dual. Separation proves sufficiency. A strict violation is a verifiable impossibility certificate.

At fixed terminal law the right sides of 31.17 are affine in first contrast. If $t=0$ passes, the sharp first-contrast limit within $[0,1/15]$ is the lesser of $1/15$ and
$$
       \inf_{w:\, w\cdot b'>0}
               \frac{h(w)-w\cdot b(0)}{w\cdot b'} .
$$
Use infinity for an empty constraint family. If *any* contrast passes then zero passes by privately discarding the first label and assigning a fresh label with law $q$ while forwarding the same nonselective channel. This argument uses the requirement of identical future probabilities conditional on each first outcome. A transcript-dependent future law would change it.

The test gives three distinct failure modes. A linear dependency with incompatible target forbids even signed maps. A projected effect can require norm greater than one as in 31.15. Finally all projected scores may fit separately while the common positive lift fails. Testing the support function of the channel triple enforces their actual coexistence.

<!-- page -->

## 31.19 · Why a finite rank proof alone cannot decide this instance

For each width, the set of achievable contrast pairs is compact and downward closed on the indicated square. Compactness follows from the bounded density, unitary, POVM and normalized Choi parameters and finitely many joint equalities. For downward closure one can independently resample either public label with its zero-contrast law with fixed probability, forgetting the coin. For the first label the conditional second law is unchanged after merging branches. This uses supplied open instruments and no persistent coin.

There is a stronger distinction. For every $t,u>0$ the statistical row spaces through each allowed depth, the supports of all outcomes, and their underlying turn permutations are identical. Indeed each binary sign has a full-column-rank output channel, so products and both means are recovered by signed scoring. In the reverse direction each branch likelihood is affine in each sign. Yet there is a *single* collection of preparations and unitaries admitting positive delivery at weaker contrasts and prohibiting delivery at the requested pair, even if all instruments may change. In particular the exact linear interpolation of the requested law with positive writes, unitaries, terminal effects and first marginals already exists in 35 dimensions. A proof of a universal lower bound of 50 at the requested law would have to exclude that interpolation by an additional condition.

The new tests do not prove that some other 35-level encoding fails. Nor do they show that the global minimum varies with contrast. For the weaker pair the mathematical upper bound drops to 35, while [30.14](../30/WEYL.md) still forces 50 under stationarity by full rank. Its upper construction at the stronger contrast can be attenuated. This proves a **strict finite private-history saving** on the same turns and answer alphabet, with the changed response law declared.

For independent falsification, one can first test a proposed set of writes and turns by the projected score test of 31.14, without fixing the second-stage apparatus. For survivors, the cross pairs and dual above give an exact channel-completion target once the terminal apparatus is specified.
