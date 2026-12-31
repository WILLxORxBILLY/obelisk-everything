# The least leakage of a sharp receipt

[Hidden return 16, C5–C6](https://github.com/WILLxORxBILLY/obelisk-everything/blob/21f08239/new/hidden-return/16/APERTURE.md#c5--the-reference-is-another-test) obtains the collision ceiling for one purified launch. Keeping **every** record direction yields a sharp operator order and a positive remainder. This gives a second connection to the original geometry, independent of the feedback implementation.

## 1. Arbitrary implementation with an untouched reference

Give each occupied label $h$ its own inaccessible, orthogonal reference. For a record cell $r$ write $u_h=p(h\mid r)$ and let $P$ project onto the orthonormal rows
$$
             \Omega_r=\sum_{h\in r}\sqrt{u_h}\,|h,h\rangle .
$$
They represent the original conditional projection after the square-root change of coordinates. Let $V$ be any isometry on the live system with an initially fixed apparatus, tensored with identity on this reference. Retain all output registers. Require a sharp external answer $y(h)$ on every occupied basis input, in orthogonal apparatus sectors. These hypotheses can be imposed on real linear tables. They are additional physical specifications if used to model an actual measurement.

Write $e_h$ for the apparatus component after projecting the returned system onto $h$ on this input. Put $a_y=\sum_{h\in r:y(h)=y}u_h$ within the current cell. Since the reference fixes $h$, projection of $V\Omega_r$ onto the old record space has **only** the $r$ component, with apparatus vector $\sum_{h\in r} u_h e_h$. Consequently the leakage $P V^*(I-P\otimes I)V P$ is diagonal in record cells. Its exact entry is
$$
 1-\sum_y a_y^2
 +\sum_{h\in r}a_{y(h)}u_h(1-\|e_h\|^2)
 +\frac12\sum_{\substack{h,k\in r\\ y(h)=y(k)}}
       u_hu_k\|e_h-e_k\|^2 .
$$
Expand the last square, using orthogonality between answer sectors. The last two terms are nonnegative. They price failure of basis return and residual distinctions within a single answer, including relative phase. Equality in the minimum requires unit norms and identical environment vectors within each occupied cell-answer intersection. These conditions are sufficient. The clean basis copy attains the minimum simultaneously on every superposition of cells.

## 2. The operator price of December's area

For a binary answer let $T$ multiply by its sign. Then $1-\sum a_y^2=(1-m_r^2)/2$, with $m_r$ the signed mean. On the original record space the result is
$$
 \boxed{P V^*(I-P\otimes I)V P\ \succeq\ \tfrac12 PT(I-P)TP .}
$$
Thus the folded area divided by $2\pi$ is exactly the minimum mean leakage over sharp receipts in this class. The conditional mean weights are the declared cell masses. The minimum applies as a lower bound for a restricted apparatus too, with equality if it can realize the stated conditions.

For the original 294 names the lower operator has eight entries $1/2$ and 286 zero entries. For the $55/64$ site refinement each occupied half of each active name contributes $1071/8192$ as its diagonal entry. Inactive entries remain zero. Weighted averaging gives $2/147$ and $51/14336$ respectively. The latter is smaller because the retained subspace already includes more information. The sharp output here is still the four-slide sign.

**Hypotheses that cannot be erased.** If both copies are writable, the isometry $|h,h\rangle\mapsto\Omega_{r(h)}\otimes|h\rangle$ on the occupied subspace has a sharp receipt and zero leakage. Orthogonal outputs allow isometric extension, given enough apparatus. If the receipt is allowed to be constant, the identity is enough. If the test only compares basis labels, a clean copy restores every label with certainty. Thus the positive lower bound needs all three ingredients, namely reference protection, an actual sharp distinction and a comparison sensitive to the matched superposition. None is a law of occurrence.
