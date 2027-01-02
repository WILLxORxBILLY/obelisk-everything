# 34.1 · Reversible turns eliminate the two-write twist loophole

## What is forced

**Theorem 1.** At minimum memory for the original two-write service, with arbitrary legal turns before the terminal choice, the set of feasible pairs (message dimension, retained spectrum) is **exactly** that of a real product writer. This holds for all sender isometries. More strongly, for every actual solution and every fixed final write $y_0$, its sender works on the entire Cartesian test family
$$
                    y\otimes W_{y_0}x\qquad(x,y\in\mathcal X).
$$
Here $W_{y_0}$ is the hidden unitary in the [common chart of Report 32](../report-32/01-writers.md). The assertion is simultaneous for every such $y_0$. This conclusion concerns the sender's equal marginal. It does not identify different physical histories or their recovery phases.

The unrestricted optimization therefore requires just **one** positive matrix $J$ with two marginal conditions, specified vanishing coefficients and a rank bound, as in §34.3. No choices of hidden rotations, optional-turn depth or line-dependent real forms remain in the existential problem.

## What is supplied

Same declared operations as [Report 33](../report-33/01-channel.md). Sixteen-dimensional line inputs and their signed turns come from the ten-case F8 pairing and F18 action. $\mathcal X$ is their orbit of 4,320 real projective lines. The scalar extension to Hilbert space, the command source, unitary execution and external coherent path control at recovery are supplied. Every prefix may stop for a binary line test or, on a mutually exclusive branch, the sender may transmit one quantum system. No classical message, released intermediate result, preshared entanglement, additional persistent memory or free flags. Exact restoration retains the inaccessible reference. The service decoder has no command history.

At minimum dimension 256 the proven chart forces two-write states $y\otimes W_yx$ up to phases. Legal turns have the form $R_a\otimes B_a$, with $R_a=(I+G_a)/\sqrt2$ for the real signed word $G_a$ of the original charged generator. The eight hidden unitaries $B_a$ preserve the **same line** by the one-write layer. They need not form a representation of the visible finite group. This is exactly why equating all $W_y$ before analysis would be unjustified.

Let $N$ be the channel to the sender remainder after a common terminal isometry. Coherent path recovery is equivalent to $N$ being constant on the required path projectors. One implication uses purity on the basis paths and their pairwise coherent sums. The converse aligns purifications by controlled unitaries on the message with the actual phases. This uses the path owner's control. Write $\tau=N(I/256)$, the common value since coordinate histories give a full orthonormal basis. For an arbitrary retained Hermitian test $H$ put
$$
 D_H=N^*(H)-\operatorname{Tr}(\tau H)I .
$$

## Minimum repair and proof

**Step 1. Ground the product actually being tested.** In the 8-bit grade space $F$ let $q$ be square and $B$ its polar. The source is split. For $p$ with $q(p)=0$ use the real symmetric representatives $G_p$. The other representatives are real skew and vanish on every real line. Write
$$
 D_H=\sum_{p\in F}G_p\otimes C_p .
$$
The coefficients on singular grades are Hermitian. A real orbit line has exactly sixteen nonzero expectations, each $\pm1$, on a maximal singular four-space $L$. All 270 supports occur and the sixteen sign characters for each give a basis. The [integer reconstruction](orbit.py) and [turn replay](turns.py) check these facts from the historical inputs. The 136 singular words span all real symmetric matrices.

**Step 2. The common action.** Take the closure of the legal simultaneous turn semigroup, ignoring scalar front phases. This is a compact group, since powers approximate the identity and hence inverses. Equalities of path projectors persist in this closure. It is used only to deduce linear identities. No inverse instruction, averaging device or infinite legal word is installed.

The group projects onto the grade action $O^+(8,2)$. Restrict to the preimage of the simple derived subgroup $S=\Omega^+_8(2)$. The [small representation lemma in §34.2](02-group.md) supplies a finite subgroup $H_0$ still projecting onto $S$ with these two properties.

1. All 256 front Pauli conjugations occur with hidden action identity.
2. In the hidden action on operators, the representation on endomorphisms of the operator space has no copy of the 50-dimensional constituent inflated from $S$.

**Step 3. Separate signs before averaging.** Fix $y_0$ with support $L_0$ and put $W=W_{y_0}$. For $g\in H_0$ write $U_g$ for its hidden unitary and $s$ for its action on grades. Apply $g$ after the second write. Then append each independent front conjugation by $G_z$. The zero expectation of $D_H$ becomes a sum over $p\in sL_0$ with signs multiplied by $(-1)^{B(z,p)}$. The sign columns are orthogonal. Thus for every $p\in sL_0$,
$$
 (U_g W x)^* C_p (U_g W x)=0\quad(x\in\mathcal X).
$$
In particular the identity coefficient vanishes on all $Wx$ by taking the identity turn. This is a joint response test. Dropping signs before comparing paths would not isolate a coefficient.

**Step 4. Remove the incidence restriction.** For singular $p\ne0$ and fixed $x$ define
$$
 d(g)=\mathbf{1}_{p\in sL_0},\qquad
 f(g)=\big|(U_gWx)^*C_p(U_gWx)\big|^2 .
$$
The second function is a matrix coefficient of the tensor product of hidden conjugation with its complex conjugate. By the incidence calculation in §34.2, $d-1/9$ is a matrix coefficient of the inflated irreducible 50. By property 2 and finite-group orthogonality their inner product is zero. But $df=0$ pointwise. Consequently
$$
             0=\sum_{g\in H_0}d(g)f(g)=\tfrac19\sum_{g\in H_0} f(g).
$$
All summands are nonnegative. In particular $f(1)=0$ even for $p$ originally outside $L_0$. Neither counting measure nor the factor $1/9$ is an execution prior. The sum enforces a deterministic identity on every admitted case.

All singular coefficients therefore vanish on every $Wx$. Reassemble for every real $y$. This proves the asserted full cross-test, by real polarization in both slots. It is sufficient to use one fixed $W$ to obtain a product solution by precomposing the sender with $I\otimes W$. Conversely the real product tape rotates a blank, writes on it and allows all turns on the front. Use real blanks so earlier stops are also products. The marginal test then holds throughout, and the path owner uncomputes the actual phase at recovery. The spectrum and message size are unchanged.

## Next irreducible reduction

For a fixed installation, the enlarged equalities do not authorize an input or prove a universal gate implementation. The proof uses the full optional-turn language and minimum writer tower. If turns are absent the sign and incidence steps are unavailable. If the old register has no invariant line the small representation argument below no longer gives its dimension cutoff. The optimization now genuinely reduces to the real product problem.
