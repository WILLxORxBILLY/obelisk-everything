# Quantitative bounds and adversarial checks for the nine-strand result

## 1. Independent last step at six points

Here is a second argument for the last edge after the cable reduction in [N §4](NINE.md). It uses [O](THICKENING.md) at six. The primary proof in N §2 works directly at nine. It recovers the needed part of Ng Proposition 7.1. We still use the four-point and modular-functor inputs of O.

At six points $E_3=0$. The disk bundle is the base itself. In a frame at a lift of the separating $3|3$ divisor the vacuum line e is negative by factorization (two τττ vertices, one step below the top). The top period line on that divisor is orthogonal to e. The two cut channels are orthogonal also by invariance under the distinct unit-modulus twist eigenvalues. The selected lift is closed and lies in the inverse image of the hyperplane $e^\perp$.

Take a positive two-plane Q in $e^\perp$ in the contraction in §5 of O, with no equivariance requirement. The segment in $Q^\perp$ stays perpendicular to e when it starts that way. Thus the full inverse image of the hyperplane is connected. It is smooth of complex dimension two because at a zero the negative three-plane of derivatives cannot lie in the tangent hyperplane, whose negative index is two. The divisor lift of the same dimension is both open and closed there, hence exhausts it.

At a three-pair star the highest line has all three internal labels τ. This is v in the flat pair basis by the three commuting node twists. Continuing it by any six-label motion gives a period point over a possibly relabeled star, since every relabeled star has its own top line characterized by the same three channel tests. This uses flat transport of the cut generators and the grading rule at every trivalent tree. No such star contains a $3|3$ node. Thus the continued line cannot be perpendicular to e. The row functional is the flat vacuum projection along the other cut channel in either embedding. Its vanishing transfers algebraically. This proves $p>0$ in the physical theory. In particular the geometric argument needs neither approximate density nor a hypothesis that the induced physical unitary is an arbitrary point of a matrix group.

## 2. A bound priced on the original nine-strand input

Use the left comb. Write S,A,B for the three sorting words, respectively arranging upper pairs at positions 1,3,5 with the singletons last, rows with the lower triple last, and the three columns consecutively. Count all signed elementary crossings in those words once, $m=|S|+|A|+|B|$. No claim of an optimal word. Take $P_j$ to project the pair beginning at j to vacuum and $Q_j$ the corresponding triple. Write $\bar P=I-P$ for a complementary projector and use pullbacks under the indicated braid matrices. Put
$$
 U=S^{-1}\bar P_1\bar P_3\bar P_5 S,\qquad
 R=A^{-1}Q_7 A,\qquad
 V=B^{-1}\bar Q_1\bar Q_4\bar Q_7 B.
$$
Under inclusion, U commutes with R and V, both UR and UV have rank one, and $p=\operatorname{Tr}(URV)$. These are intrinsic traces, unaffected by the aligning coordinates. Let $α=φ+√φ$, $H_m=φ^6 α^{2m+4}$. With $d=v_{\sqrt5}(p)$ in the real quadratic ring,
$$
\boxed{p≥5^d/H_m,\qquad 1-p≥1/(1+H_m),\qquad d≥1.}
$$

**Proof.** In the scaled comb of [the six-strand norm argument](BRAIDS.md), adjacent vacuum projectors have repeated mixed rows $(a^2,a)$ with $a=1/φ$. All generators and inverses are over $\mathbb Z[ζ]$. For the triple,
$$Q_j=I-φ(P_j+P_{j+1}-P_jP_{j+1}-P_{j+1}P_j).$$
Indeed on total vacuum the two pair tests vanish. On total τ their unit lines have squared overlap $a^2$ and the expression in parentheses is $(1-a^2)I=aI$. Hence p is real and belongs to $\mathbb Z[φ]$.

After reduction at $ζ-1$ all braid lifts of a given permutation agree. Reordering within a block leaves its total charge unchanged. Thus p reduces to the standard shuffle result $7φ-11≡0$ since $φ≡3$. In characteristic zero $p>0$ by N. It cannot equal one, already by reduction. The prime above five in the real ring has norm five, so $|p p'|≥5^d$ for the other embedding $φ↦-1/φ$. The valuation printed by nine.py is in the cyclotomic ring, twice d for this real element.

For the size of $p'$ use the original orthonormal comb transported algebraically to the conjugate embedding. Every crossing and inverse has operator norm at most α by its two-path block. The pair tests and their complements have norm at most $φ^3=φ^2+φ$ by the rank-one F block. The first pair and the first and last triples are diagonal on this comb (the last triple has the same total as its complement). To expose the middle triple, first combine its first two leaves, then their product with its third leaf. This takes two F moves starting at the prefix ending just before it, each of norm at most α, and the inverse two moves cost the same. Thus the conjugated V before braid transport has norm at most $α^4$. Since URV has rank at most one also under the field embedding, $|p'|≤H_m$. Apply the nonzero integer norm also to $1-p$. This proves the bounds. The trace of a wrong output in a row-to-column test depends on its input, so p by itself is not an operational preparation or an unconditional probability law.

For example in the standard positive shuffle $σ_6σ_7σ_3σ_4σ_5σ_6$ the actual five weights in order $000,011,110,101,111$ are
$$
 (2φ-3,\ 5-3φ,\ 5-3φ,\ 5-3φ,\ 7φ-11).
$$
The last entry is approximately 0.32624. Multiplying on the left by $σ_2^2$ keeps all weights and inclusion but changes an individual endpoint projector. Multiplying the shuffle on the **right** by $σ_6^2$ preserves the same permutation and destroys inclusion. The new theorem cannot drop the inclusion check. Also, inside an abstract five-space one could choose a unitary sending e to the equal sum of the four even lines divided by two. This has a missing fifth edge and is excluded by the actual braid hypothesis. This countertest does not claim that arbitrary unitaries preserve the integral lattice.

## 3. The original comparison workflow

On the eight upper masks let the target be whether the row-vacuum test has **nonzero overlap** with the all-τ column line, within that mask. It is not a sample from an unknown probability. The table is forced for every admissible lift by N and the same prime computation on the other sectors.

| Active weight | Number of masks | Squared overlap modulo the prime | Exact nonzero bit |
|---|---:|---:|---:|
| 0 | 1 | 1 | 1 |
| 1 | 3 | 0 | 0 |
| 2 | 3 | 3 | 1 |
| 3 | 1 | 0 | 1 |

At weight one the upper total is τ, so there is no row-vacuum sector. At weight zero the sector is one line. At weight two the active four-leaf calculation reduces the all-τ entry to 3. [nine.py](nine.py) and [native.py](native.py) check the table directly on all 21 dimensions for the standard representative.

The original residue nonzero reading is $s=1+x+y+z$ over the bits. It loses 111 among the three singleton masks. A supplementary linear bit would have to differ on 111 from its value on every singleton. Its three coefficients would therefore be equal, and then their sum equals each, a contradiction. An affine offset changes nothing. A single product $xy$ suffices since the exact answer is $s\lor xy$. In [Nine.obl](Nine.obl) the interpreter checks this as a derivability and collision task. The exact hit table is supplied and checked against the categorical result separately. No Hodge computation occurs in the interpreter.

If the menu additionally allows toggling any bit of the mask using the three transverse actors, all eight states are needed for future hits. Any invisible nonzero translation would preserve the three singleton zeros, impossible since a nonzero binary translation splits an invariant set into pairs. The residue bit plus two raw bits is a stable record. These turns operate on case records, and do not enact a physical charge flip. Costs here are supplemental readings on that record, independent of braid length. No hardware or compilation advantage is inferred.

## 4. Verification and source ledger

* [N](NINE.md) and [O](THICKENING.md) are the new all-length arguments. N now uses O directly. The six-point argument and Ng Theorem 1.1 are independent comparisons for this step. The geometric inputs and section references are specified in O. Godfard v2 PDF SHA-256 is `0e4ba8cdbc6e550bf8bc13175bbf154b94b100f34cb0e110571cda98276d303d`. Ng's Hexagon PDF and prior art are pinned in [SOURCES](SOURCES.md). The result at nine is not attributed to those authors. No assertion of independent review, physical realization, or priority.
* [v6](https://github.com/WILLxORxBILLY/obelisk-v6/tree/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/research/categorical-overlap) supplies the weighted index formula and the earlier cable dichotomy. [K](RECTANGLE.md) gives the weaker prior inclusion transfer. The new geometric argument supersedes that remaining alternative at nine. Scope and interpreter provenance follow [ROUTING](ROUTING.md). The audit refreshed branch heads including routing dc788b23 and Master 3a736877. The existing signed-group and ordinary continuation lanes are unchanged.
* [geometry.py](geometry.py) independently enumerates labeled fusion assignments on all unlabelled rooted binary shapes through ten points, tests the curve pairings and verifies the depth cutoff. Its scalar negative controls show why the norm estimate needs both inequalities. It does not compute a variation of Hodge structure.
* [nine.py](nine.py) constructs 21-dimensional sparse matrices with exact cyclotomic coefficients, verifies all generator relations and the seven triple formulas against full twists, compares six- and nine-strand calculations and tests both same-permutation controls. Finite checks do not prove all-length nonvanishing.
* [Nine.lean](Nine.lean) checks the order step in the extremum argument, algebra of the equivariant contraction and comparison of two changes of coordinates under explicit premises, degree cancellation, final numerator, and the binary repair and obstruction. See [the formal proof map](REFEREE.md) for the later local analytic, ODE, group and index proofs and their remaining geometric inputs. [Replay log](replay.log) records component axioms and tests. [Nine.receipt.json](Nine.receipt.json) is the unedited historical interpreter output.
