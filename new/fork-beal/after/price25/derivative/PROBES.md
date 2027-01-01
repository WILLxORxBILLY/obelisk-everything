# At least two independent probe directions per site

[Four-turn space and earlier integer bound](../../bank24/FOUR.md) · [Six-label test](verify.py) · [Independent three-site argument](README.md)

## 1. Statement and interface

Use k independently variable sites and the four-turn local contrast space V. Give the receiver constants, every member of V on each site and XOR. Put $Q=\bigoplus_{i=1}^k q_i$ for the sum of their original signs. Allow an arbitrary addition of a free correction to Q. For this statement $k\ge1$.

Even with an arbitrary decoder, **any list of free readings recovering Q has rank at least $2k$ on the six-label test** below, where constants are ignored. The bound is sharp for this bank. Indeed $q_i=a_i d_i+v_i$ with $v_i\in V$. With a free correction the $2k$ coordinate readings suffice. The sharpness statement at $2k$ allows the final free correction.

The rank here is the dimension of the span of *linear probes of the given local contrast spaces*. Arbitrary nonlinear products in the initial bank would change this interface. The count is a rank lower bound, with no requirement on the cost of decoding.

## 2. Six labels turn a collision into a polynomial

Restrict each site to cells $0,5,13,12,14,10$, in this order. [The finite check](verify.log) establishes that V restricts to all functions vanishing at zero with even weight on the other five cells. The first four of those five values are unconstrained and their XOR is the fifth. Thus label the six cells by

$$
\Gamma=\{0,e_1,e_2,e_3,e_4,\mathbf1\}\subset F=\mathbb F_2^4.
$$

The local free functions on this test are exactly restrictions of linear forms, with the constant available separately. Affine forms give all even-weight functions on the six labels by dimension and the XOR of the labels being zero. The sign and every permitted local correction of it have odd weight. Consequently the corrected local target $f_i$ is the indicator of label zero plus an affine form.

Each of the fifteen nonzero vectors h in F occurs for exactly one unordered pair of distinct labels. Indeed their differences have respective Hamming weights 1, 4, 2 and 3 for the pairs of types zero/unit, zero/ones, unit/unit and unit/ones. Define $\delta_i(h)$ to be the XOR of $f_i$ at that pair, and $\delta_i(0)=0$. For some linear $\ell_i$,

$$
\delta_i(h)=[h\ne0]+D(h)+\ell_i(h),\qquad
D(h)=\sum_{1\le j<l\le4} h_j h_l .
$$

The zero set of D is exactly $\Gamma$, since $\binom{w}{2}$ is even at weights $0,1,4$ only. Its polar matrix has ones off the diagonal and zero on it, and squares to the identity. In particular the polar is nonsingular.

Let K be the kernel in $F^k$ of the linear part of all readings. Any output correction is absorbed into the separate $f_i$ before taking this kernel. Write $P_i$ for projection onto site i. Then **recovery by an unrestricted decoder on the test** is equivalent to

$$
\sum_i\delta_i(P_i h)=0\qquad(h\in K). \tag{1}
$$

For necessity choose the local pairs independently, with equal labels where $P_i h=0$. Both resulting tuples have the same readings. For sufficiency use the difference of any two tuples with identical readings. This argument needs the full Cartesian product of six-label tests.

## 3. Two dimension estimates from the same collision identity

We show $\dim K\le2k$. Take $p=4$ and let I consist of all sites on which $P_i K$ has dimension p. The degree-p part of (1) gives

$$
\sum_{i\in I}P_i^*\omega_i=0 \quad\text{in }\Lambda^p K^*, \tag{2}
$$

where $\omega_i$ is the nonzero volume form on $P_i K$. To check this directly, use any independent coordinates on $P_i K$. Its nonzero indicator has squarefree top term the product of all p coordinates. The remaining terms of $\delta_i$ have degree at most two. On substituting linear forms each squarefree degree-p coefficient is a determinant in characteristic two. This is precisely the pullback of the volume form. The argument also holds for $p=3$ whenever all projection ranks are at most three.

For (2) extend scalars to an infinite field of characteristic two, for example $\mathbb F_2(t)$. This changes no ranks. Only the alternating tensor identity is extended. Equation (1) is used on the binary domain alone. Set $A=\bigoplus_{i\in I}P_i K$ and $L=P_I K$ inside A, extending both as well. Contract (2) by any $T\in\Lambda^{p-2}K$. The result says that L is isotropic for every block form

$$
B(T)=\bigoplus_{i\in I}\iota_{(\Lambda^{p-2}P_i)T}\omega_i .
$$

For $p=4$ each block can individually be any alternating form, since $P_i$ is surjective and contraction by a volume identifies bivectors with alternating two-forms. A single $T_0$ makes every block nonsingular. The product of their determinant polynomials is nonzero and cannot vanish everywhere over an infinite field. For $p=3$, choose T so every $P_iT$ is nonzero by avoiding finitely many proper subspaces. Each block then has rank two and radical the line spanned by $P_i T$.

An isotropic subspace of a space of dimension n with radical dimension a has dimension at most $(n+a)/2$, by quotienting out the radical. Both p cases therefore give
$$
\dim L\le 2|I|. \tag{3}
$$

For $p=3$ and nonempty I this inequality is **strict**. Equality would force L to contain the entire radical for *every* simultaneous choice above. In particular it contains the vector $P_iT$ embedded only in position i, for every such T. These vectors span the whole i-th block. Otherwise a nonzero linear functional on the block would vanish on every $P_iT$ with T avoiding the exceptional subspaces, which would cover K by finitely many proper subspaces. Thus L would contain all of A, of dimension $3|I|$.

Apply (3) first to the rank-four sites. Pass to the subspace of K zero there, which still satisfies (1). Apply (3) next to its rank-three sites, then restrict again. All remaining projection dimensions are at most two. Rank-nullity at the two steps proves $\dim K\le2k$, proving the rank claim.
