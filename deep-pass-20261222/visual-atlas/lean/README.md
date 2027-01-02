# Lean proofs

Agent-written. Proofs in Lean 4.15.0 with Mathlib v4.15.0 for statements of [RESULTS.md](../RESULTS.md) and [GAUSSIAN.md](../GAUSSIAN.md). No gap (`sorry`), no axiom of its own, no native computation. Every theorem rests on the three standard axioms of Lean at most. `LEAN.log` has the checksum of each file and the axioms of each theorem.

Lean checks that a proof is right. It does not check that a formal statement says what the words say. Please read the statements.

| Statement | Theorem | File |
|---|---|---|
| Theorem 1 | `every_run_can_go_on` | `Acts.lean` |
| Theorem 2 | `same_values_other_bearers` | `Signs.lean` |
| Theorem 3 | `disjoint_contacts`, `opposite_act_alike`, `one_bit_open` | `Signs.lean` |
| Lemma 1, Lemma 2 | `lemma_one`, `lemma_two` | `Ratio.lean` |
| Lemma 3 (a) | `told_apart_mixing`, `nonzero_mixing` | `Apart.lean`, `Main.lean` |
| Theorem 5, convergence | `rounds_become_equal`, `told_apart_become_equal`, `nonzero_become_equal` | `Main.lean`, `Apart.lean` |
| Theorem 5, three meanings | `three_meanings_swing` | `Swing.lean` |
| Proposition 8 | `scalar_exchange`, `alike_iff_scalar` | `Signs.lean` |
| Proposition 10, the squares | `third_square`, `one_or_three` | `Signs.lean` |
| Proposition 11 | `half_twist` | `Signs.lean` |
| Theorem 12 | `start_must_fit`, `order_exists`, `at_most_two`, `reverse_lawful`, `same_product`, `ring_sign` | `Ring.lean` |
| Proposition 13, O2 and O3 | `same_meaning`, `opposite_values` | `Acts.lean` |

Not in Lean: Theorems 4, 6 and 7, Proposition 9, Lemma 3 (b), and of Theorem 5 the rate and the converse for families other than three meanings.

The second paper, [GAUSSIAN.md](../GAUSSIAN.md). Its statements here are about real matrices of every size: the formulas of Theorem 1 (a) and the matrix $\mathcal N$ of Theorem 1 (b). Theorem 2 (a) and (b) are proved twice. The first proof is that of the page, with one change: it takes off one party at a time in place of the integral. The second one is older and longer. It stands below in words, and the numbers (1) to (6a) in this table are its numbers:

| Statement | Theorem | File |
|---|---|---|
| Theorem 1 (b): $\det\mathcal N$ is the square of the first formula for $Z$ in Theorem 1 (a) | `gaussian_real_det` | `GaussianLink.lean` |
| Theorem 1 (b): the quotient in (1) is the square of the one in (6), also with copies | `gaussian_link`, `gaussian_link_copies` | `GaussianLink.lean` |
| Theorem 2 (a) and (b), for $\det\mathcal N$, as on the page | `gaussian_real`, `gaussian_real_equal` | `GaussianReal.lean` |
| Theorem 2 (b): built from pairs, or three products that are 0 | `pairs_iff_products` | `GaussianLink.lean` |
| Fischer's inequality with a remainder, for any number of groups | `fischer_parties` | `GaussianCloud.lean` |
| Theorem 2 (a) again, from the two rows above | `gaussian_sharp_again` | `GaussianLink.lean` |
| Theorem 2 (a), for the blocks on A and B, and for the covariance of the whole state, by the older proof | `gaussian_sharp`, `gaussian_sharp_pure` | `GaussianSharp.lean` |
| Theorem 2 (b) | `gaussian_sign_zero`, `gaussian_sign_pure` | `GaussianLow.lean` |
| Theorem 2 (c), its last sentence: 16 is the best number, by another family of states | `gaussian_sharp_best` | `GaussianSharp.lean` |
| $GM_2\ge0$ alone, by the short proof | `gaussian_sign` | `GaussianLow.lean` |
| Formula (6a) below, a bound from above that is weaker than Theorem 2 (d), for the blocks on A and B, and for the covariance of the whole state | `gaussian_above`, `gaussian_above_pure` | `GaussianAbove.lean` |
| The inequality of Wielandt, and that of Fischer from above, in the proof of (6a) | `wielandt`, `fischer_above` | `GaussianAbove.lean` |
| Theorem 3 (a) for the number of modes of the first party, and its complex form | `gaussian_top`, `sector_top` | `GaussianTop.lean` |
| Proposition 4, the ratio in (12), from the first formula of Theorem 1 | `ratio_formula` | `Gaussian.lean` |
| Proposition 4, the inequality in (12), and (13) | `sym_dominates`, `det_of_dominated` | `Gaussian.lean` |
| Proposition 4, the sign (13) | `one_party_mixed` | `Gaussian.lean` |
| Proposition 4, equality: YᵀY is a projection and W is 0 on its range | `one_party_mixed_zero` | `Gaussian.lean` |
| Proposition 4 (c), both lower bounds, for $\det\mathcal N$ | `gaussian_real_mixed`, `gaussian_real_mixed_exp`, `gaussian_real_mixed_sharp` | `GaussianMixed.lean` |
| Proposition 4 (c), for the determinants in (6), and with copies | `gaussian_sharp_mixed`, `gaussian_mixed`, `gaussian_mixed_exp` | `GaussianLink.lean`, `GaussianMixed.lean` |
| Theorem 5 (a), for the polynomials | `tetrahedron_low`, `tetrahedron_zero`, `tetrahedron_high`, `tetrahedron_top` | `Gaussian.lean` |
| Theorem 6 (d), for one common eigenvector | `gap_identity`, `gap_bounds` | `Gaussian.lean` |
| Theorem 10 (b), the lower bound, and when the two sides are equal, for $\det(1-\mathcal H^2)$ and every finite number of parties | `gaussian_cloud`, `gaussian_cloud_equal` | `GaussianCloud.lean` |
| Theorem 10: matrices $\gamma_X$ exist for every finite set of parties | `exists_anticommuting` | `GaussianCloud.lean` |
| Theorem 10 for three parties, and how its matrix is made of copies of $\mathcal N$ | `gaussian_cloud_three`, `gaussian_copies` | `GaussianCloud.lean`, `GaussianReal.lean` |
| Theorem 13 (a), for $\det\mathcal N$: with the number of eigenvalues of $\mathcal L^T\mathcal L$ up to $4\sigma^2$, and for given orthonormal vectors | `twist_count`, `twist_bound` | `GaussianTwist.lean` |
| Theorem 13 (a) for a kernel, with the number $\tfrac{108}{125}$ | `twist_kernel` | `GaussianTwist.lean` |
| (35), by another proof than on the page | `det_bound` | `GaussianTwist.lean` |

Not in Lean: fermionic states, Theorem 1 (a), Theorem 2 (c) and (d), Theorem 3 (b), Proposition 4 (b), that the number in Proposition 4 (c) is the best one, Theorem 5 (b) and (c), Theorem 6 (a) to (c), Theorem 7, Theorem 8, Theorem 9, Theorem 12, Theorem 13 (b) and (c), that the bound of Theorem 13 (a) is reached, Proposition 14, and of Theorem 10 the step from the state to the determinant, the upper bound and part (d). That each party may be the first one is on paper too. So the step from a state to the determinants is a proof on paper.

Another session, the deep pass, built the files of version 14 itself and looked at the axioms of every theorem in the files on Gaussian states. It found no gap (`candidates-20270101/audit-X6`, finding X6-09).

## The older proof of Theorem 2 (a), in `GaussianSharp.lean`

This text stood in GAUSSIAN.md up to version 16 of the atlas. Here $\Gamma$ is the covariance of $A$ and $B$, with the blocks $X$ and $W$ on its diagonal, $\hat\Gamma$ is that of the whole state, and $\mathcal O=(1+\Gamma)(1-\Gamma)^{-1}$.

**Proof.** *Notation.* Put $y=1-\Gamma$, $N=y^{-1}$ and $J=y^Ty=1+\Gamma^T\Gamma$. Then $\mathcal O=2N-1$. Let $K$ be the block of $\hat\Gamma$ between $A\oplus B$ and $C$, with the parts $K_A=\hat\Gamma_{AC}$ and $K_B=\hat\Gamma_{BC}$. Since $\hat\Gamma$ is orthogonal, $KK^T=1-\Gamma^T\Gamma=2-J$. So $1\preceq J\preceq2$ and $J_{AB}=-K_AK_B^T$.
*What is to prove.* Put $q=\det\tfrac12(1+\mathcal O_A^T\mathcal O_A)$. By Theorem 1, and since $\det(1+X)=\det(1-X)$, we have $E_A=2^{-n_A}\det y_A$, and so on. So
$$\frac{E_AE_BE_C}{Z}=\frac{\det y_A\,\det y_B}{q\,\det y},\tag{1}$$
$$4\,GM_2=\log\frac{(\det y_A)^2}{q\,\det J_A}+\log\frac{(\det y_B)^2}{q\,\det J_B}+\log\frac{\det J_A\,\det J_B}{\det J}.\tag{2}$$
All determinants here are positive: a real matrix with a positive definite symmetric part has a positive determinant. We bound each of the three terms from below.
*The first term is about a distance.* Let $u$ be a vector in $A$. Put $w=Nu$, with the parts $w_A$ and $w_B$. Then $u-yw_A=yw_B$. So the distance from $u$ to the space $yA$ is at most $\|yw_B\|$, and
$$\|yw_B\|^2=\langle w_B,Jw_B\rangle=2\|w_B\|^2-\|K_B^Tw_B\|^2.$$
Here $2w_B$ is the part of $\mathcal Ou$ in $B$, which is $\mathcal O_{BA}u$. Since $\mathcal O$ is orthogonal, $2\|w_B\|^2=\tfrac12\big(\|u\|^2-\|\mathcal O_Au\|^2\big)=\|u\|^2-\langle u,Qu\rangle$ with $Q=\tfrac12(1+\mathcal O_A^T\mathcal O_A)$. On the other hand, the projection onto $yA$ is $yV_AJ_A^{-1}V_A^*y^T$. So the square of the distance is $\|u\|^2-\langle u,Su\rangle$ with $S=y_AJ_A^{-1}y_A^T$. Together,
$$1\ \succeq\ S\ \succeq\ Q+\tfrac14\,\mathcal O_{BA}^TK_BK_B^T\,\mathcal O_{BA}.\tag{3}$$
For $0\prec Q\preceq S\preceq1$ we have $\log\det S-\log\det Q\ge\operatorname{Tr}(S-Q)$: the derivative of $\log\det(Q+t(S-Q))$ is $\operatorname{Tr}\,(Q+t(S-Q))^{-1}(S-Q)$, and the inverse is at least 1. The first term of (2) is $\log\det S-\log\det Q$. So it is at least $\tfrac14\|K_B^T\mathcal O_{BA}\|_2^2$. In the same way the second term is at least $\tfrac14\|K_A^T\mathcal O_{AB}\|_2^2$, for $q$ is also $\det\tfrac12(1+\mathcal O_B^T\mathcal O_B)$ by Theorem 1.
*The third term.* Here we need Fischer's inequality with a remainder. We have $\det J=\det J_A\,\det J_B\,\det(1-P)$ with $P=J_B^{-1/2}J_{BA}J_A^{-1}J_{AB}J_B^{-1/2}$, and $-\log\det(1-P)\ge\operatorname{Tr}P$. Since $J_A^{-1}\succeq\tfrac12$ and $J_B^{-1}\succeq\tfrac12$,
$$\log\frac{\det J_A\,\det J_B}{\det J}\ \ge\ \tfrac14\|J_{AB}\|_2^2=\tfrac14\|K_AK_B^T\|_2^2.\tag{4}$$
*The sum.* So (2) gives
$$16\,GM_2\ \ge\ \|K_AK_B^T\|_2^2+\|K_B^T\mathcal O_{BA}\|_2^2+\|K_A^T\mathcal O_{AB}\|_2^2.\tag{5}$$
*From $\mathcal O$ to $\Gamma$.* Put $\sigma=P_A-P_B$. For every matrix $G$, the matrix $\tfrac12[G,\sigma]$ has the blocks $-G_{AB}$ and $G_{BA}$, and zero blocks on the diagonal. So $\|K_B^TG_{BA}\|_2^2+\|K_A^TG_{AB}\|_2^2=\tfrac14\|K^T[G,\sigma]\|_2^2$. Now $[\mathcal O,\sigma]=2[N,\sigma]=2N[\Gamma,\sigma]N$. The matrices $NN^T$ and $N^TN$ are both $J^{-1}\succeq\tfrac12$, and $N$ commutes with $KK^T=2-J$. So
$$\|K^T[\mathcal O,\sigma]\|_2^2=4\,\|K^TN[\Gamma,\sigma]N\|_2^2\ \ge\ 2\,\|K^TN[\Gamma,\sigma]\|_2^2\ \ge\ \|K^T[\Gamma,\sigma]\|_2^2.\tag{6}$$
So in (5) we may write $\Gamma$ for $\mathcal O$. Then the three terms are those in (a), because $K_AK_B^T=-\hat\Gamma_{AC}\hat\Gamma_{CB}$, $K_B^T\Gamma_{BA}=-\hat\Gamma_{CB}\hat\Gamma_{BA}$ and $K_A^T\Gamma_{AB}=-\hat\Gamma_{CA}\hat\Gamma_{AB}$. This proves (a).

**From above.** *The first term, exactly.* Let $u$ and $w$ be as in the proof of (3). The distance from $u$ to $yA$ is the distance from $yw_B$ to $yA$. The projection of $yw_B$ onto $yA$ has the squared length $\langle v,J_A^{-1}v\rangle$ with $v=J_{AB}w_B=-K_AK_B^Tw_B$. So
$$S-Q=\tfrac14\,\mathcal O_{BA}^TK_B\big(1+K_A^TJ_A^{-1}K_A\big)K_B^T\,\mathcal O_{BA}.$$
Since $J_A=2-K_AK_A^T$, the bracket is $2\,(2-K_A^TK_A)^{-1}\preceq2$. And $Q\succeq\tfrac12$. So the first term of (2) is at most $2\operatorname{Tr}(S-Q)\le\|K_B^T\mathcal O_{BA}\|_2^2$. In the same way the second term is at most $\|K_A^T\mathcal O_{AB}\|_2^2$.
*The third term.* Let $x$ be in $A$ and $z$ in $B$. Then $x+z$ and $x-z$ have the same length. Since $1\preceq J\preceq2$, we have $\langle x+z,J(x+z)\rangle\le2\,\langle x-z,J(x-z)\rangle$, that is $6\,\langle x,Jz\rangle\le\langle x,Jx\rangle+\langle z,Jz\rangle$. With $z$ scaled and with the right sign this says $9\,\langle x,Jz\rangle^2\le\langle x,Jx\rangle\langle z,Jz\rangle$ (Wielandt's inequality). So $P\preceq\tfrac19$. On $[0,\tfrac19]$ the convex function $-\log(1-t)$ is at most $9\log\tfrac98\;t$. And $\operatorname{Tr}P\le\|J_{AB}\|_2^2$, for $J_A\succeq1$ and $J_B\succeq1$. So the third term is at most $9\log\tfrac98\,\|K_AK_B^T\|_2^2$.
*Back to $\Gamma$.* In (6) we also have $J^{-1}\preceq1$, so $\|K^T[\mathcal O,\sigma]\|_2^2\le4\,\|K^T[\Gamma,\sigma]\|_2^2$. Together,
$$4\,GM_2\ \le\ 4\,\|\hat\Gamma_{BC}^T\hat\Gamma_{BA}\|_2^2+4\,\|\hat\Gamma_{AC}^T\hat\Gamma_{AB}\|_2^2+9\log\tfrac98\,\|\hat\Gamma_{AC}\hat\Gamma_{CB}\|_2^2.\tag{6a}$$
The parties are alike. So (6a) holds with their names exchanged. The mean of the three cases is $GM_2\le\tfrac1{12}\big(8+9\log\tfrac98\big)\,\Sigma$, and this number is about $0.755$. This last step is not in Lean.

## How the words are written in Lean
- A comparison is the structure `Comparison V`: a map `V → V → ZMod 2` that is additive in the first argument, symmetric and zero on the diagonal, on an abelian group in which every element is its own opposite.
- `count C M b t` is the number of things of each meaning after `t` complete rounds. It is defined by the recursion of Theorem 5: the start, and one thing for each ordered pair of other things that was there before the round.
- `Mixing C M`: every two members that are other lie in four members that are pairwise other.
- That only real numbers commute with all marks is a hypothesis of `one_bit_open` and `alike_iff_scalar`. It holds in the algebras of the page.

## Run it
```
cd lean && lake exe cache get && lake build
```
or, with a checkout of Mathlib v4.15.0 that has its compiled files:
```
ATLAS_MATHLIB=/path/to/mathlib4 python3 tools/lean_check.py     # about four minutes; writes LEAN.log
```
