# 1. Forced sensitivity on identical model sets

[Input convention](../PROMISE.md) · [Guard](../witness/Guard.lean) · [Original omission contract](../bridge/OMISSION.md#21-hypotheses) · [Obelisk cost](../../ALGORITHM.md) · [Small controls](native/README.md)

## 1.1 Statement

Fix $m\ge2$. Assume $\mathrm{NP}\ne\mathrm{coNP}$. This follows in particular under the [intermediate **minimum** cap](../witness/TOTAL.md#12-excluding-total-validity-histories-under-an-intermediate-minimum). Finiteness alone is a different hypothesis.

Suppose a polynomial verifier on ordered guarded CNF lists has the following property. Whenever the $m$ proposed switch fixes survive in pattern $1^t0^{m-t}$, at least one rank in $[0,m]$ has an accepted polynomial-length certificate, and every accepted rank differs from $t$. The verifier may inspect **all syntax**, have many outputs and many certificates per output, and behave arbitrarily on nonnested instances.

**Theorem.** Fix any positive polynomially bounded, polynomial-time length function $d=d(n)$. There are arbitrarily long unsatisfiable sources $G$ of bit size $n$ with a common base tuple such that **every** accepted rank $i$ there determines a $d$-bit sign cube through that tuple with the following properties.

* All tuples have identical literal positions and clause lengths. Every corresponding base has the very same set of complete satisfying assignments. Every committed formula is infeasible.
* On this cube the predicate “rank $i$ has a certificate” is exactly the indicator of the all-zero corner. The same is true of the verifier with **any one accepting certificate for $i$ at the corner held fixed**.
* On the supplied affine sign inputs, a shared-product program exposing $w$ bits from which that acceptance bit is freely decoded requires $w\ge1$ and $s+w\ge d$, where $s$ is the number of paid products. The boundary is exact for the restricted indicator. In particular a single output requires $d-1$ products. At $m=2$ the certified rank is unique throughout this cube and is 2 at zero and 1 elsewhere.

The earlier [commonality obstruction](../bridge/OMISSION.md#25-an-exact-equivalence-for-one-extra-requirement) did not quantify how much syntax had to matter, nor did it fix a certificate while varying the syntax. Here one proof string can be tested at every point because their encoding lengths coincide. No invariance of the verifier is assumed.

## 1.2 Construction and proof

Work with an explicit dense-variable representation of arbitrary source CNFs. Unused variables can be deleted and occurring variables renamed consecutively in polynomial time. This restriction of UNSAT remains coNP-complete by the same translation. Put
$$
 M_a(G)=G\land (z)\land\left(\bigvee_{h=1}^d [z=a_h]\right)
$$
on one extra variable. These are ordered literal occurrences, including repetitions. Its satisfiability is exactly that of $G$ together with $a\ne0$. Each guard is $B(F)=(x)\land\bigwedge_{D\in F}(\neg s\lor D)$, with just $x$ in the prefix. A commitment appends $(s)$. The base always admits $x=1,s=0$ with arbitrary suffix. If $G$ fails then $B(M_a(G))$ has **exactly** these models, and the commitment has none. This is [Masked.lean](Masked.lean) for all lengths.

For $2\le i\le m$ let $T(i,a)$ consist of independent guarded copies of

$$
 G,\quad \underbrace{M_a(G),\ldots,M_a(G)}_{i-1},\quad
 \underbrace{M_0(G),\ldots,M_0(G)}_{m-i}.
$$

All $T(i,0)$ are literally the same tuple $T_0$. For satisfiable $G$, the rank function $r$ is 1 at $T_0$ and $i$ at $T(i,a)$ for $a\ne0$. For unsatisfiable $G$ the rank is always zero. Every tuple is nested. A failed restriction has no answer bit.

Mark $G$ if **some** such tuple admits a certificate excluding its $r$ value. Guessing $i,a$ and one certificate is an NP predicate. No universal scan of a cube is needed. Soundness for satisfiable $G$ implies the mark lies inside UNSAT. If all but finitely many negatives were marked, the finite exceptions could be hardwired into an NP verifier, giving NP = coNP. Hence arbitrarily long negatives are missed. In fact the missed set is in coNP and is not contained, even modulo finitely many points, in any NP subset of UNSAT. Otherwise the union with the mark and finite exceptions covers UNSAT.

Fix a missed negative. At $T_0$ no output is 0 by actual soundness or 1 by the missed mark. Take **any** remaining accepted $i$ and proof $p$. At every other point of the corresponding cube, $i$ is forbidden by the missed mark, even with an entirely different certificate. This proves the indicator assertion. For $m=2$ no alternative is left at any point. [Fibre.lean](Fibre.lean) proves one-sidedness, simultaneous avoidance and the two-rank implication. The theorem `point` selects an accepted pair and a face. Its argument applies separately to every accepted pair by `avoid`. The quantification over NP predicates and the choice of missed sources are written arguments.

## 1.3 Cost, decoding and bit lengths

Translate the indicator by XOR of two $d$-bit words. Its matrix is the identity of size $2^d$ over the binary field. The unrestricted [shared translation bound](../../Bound.lean) gives rank at most $2^{w+s}$. [SignCost.lean](SignCost.lean) proves this specialization, allowing every decoder. On a fixed face all raw bits, including repeated sign copies, are affine functions of $a$. Everything else, including the fixed proof, is constant. A deterministic record mediating every certificate check obeys the same bound. No such mediation is assumed of the original promise panel.

Zero exposed bits cannot distinguish two points. For $1\le w\le d$ expose the product of $d-w+1$ complemented signs and the remaining $w-1$ complemented signs. It takes $d-w$ products and a free conjunction at decoding. With $w\ge d$ the signs themselves suffice. This proves sharpness for that Boolean test, without purporting to build the entire verifier. With $m=2$ all nonzero sign words force the opposite output. Rejecting just Hamming weight one would be much weaker, since parity is affine.

In the finite data a plain source is encoded with the variable and clause headers and literal lists below, omitting the prefix header since it has no designated prefix. For a plain $F$ on $v$ variables with clause lengths $\ell_j$ and $C$ clauses define $q=1+\lceil\log_2(v+2)\rceil$, $g(t)=2\lfloor\log_2 t\rfloor+1$. The exact guarded bit count, with commitment flag $b=0,1$, is
$$
 H_b(F)=g(v+2)+g(1)+g(C+2+b)+(1+b)(g(2)+q)
       +\sum_j[g(\ell_j+2)+(\ell_j+1)q].
$$
For $M_a$ increase $v$ by one and append lengths $1,d$ **before** applying that formula. A framed list occupies $L_b=g(m)+H_b(G)+(m-1)H_b(M_a)$. No prefix flag encodes the status of a restriction. The switch convention is fixed. The clause count in the base list is $m(C+1)+2(m-1)$ clauses, with $m$ more when committed. Each variable-index width is recalculated. For $d=n$ and a dense source, $L_b=O(n\log(n+2))$ at fixed $m$, so the lower bound is at least of order $L_b/\log(L_b+2)$ along the selected lengths. It is compatible with polynomial time.

If accepted certificates use at most $p(L)$ bits and checking takes $q_V(L+p(L))$ steps, the mark adds $d+\lceil\log_2(m+1)\rceil$ choice bits and deterministic construction time polynomial in $n+L$. Here $L$ can be the base size with fixes implicit, or both lists with explicit framing. Pad fields canonically when testing one fixed length. The exponent may depend on $m$, the chosen growth of $d$, and the verifier. There is no efficient way of identifying missed sources in this proof and no bound on gaps between them.

## 1.4 What is sharp

A syntax-dependent relation on this family alone can omit 2 at the corner and 1 on any other tuple, reading the repeated sign clause in the second component. These ranks avoid the true rank for either status of $G$. Thus the local constraints are consistent, even realized by a simple deterministic rule on this family. They place no obligation on unrelated nested tuples. For $m>2$ avoidance need not determine an output away from the corner. For example, the local rule can also allow 3 when the positive rank is 2 and $m\ge3$. A single binary face chosen in advance could be evaded by a constant third output. Having a common zero tuple for **all** faces resolves this quantifier issue.

The [native examples](native/README.md) test formulas and finite truth tables. No particular finite UNSAT source is claimed to be missed by an unknown verifier. No separation, global verifier or deterministic witness selection follows.
