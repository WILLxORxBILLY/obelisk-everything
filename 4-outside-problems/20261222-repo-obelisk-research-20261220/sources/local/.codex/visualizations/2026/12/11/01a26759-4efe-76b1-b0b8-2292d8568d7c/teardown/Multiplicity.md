# Why six appears, and when triality disappears

**Research supplement · 11 December 2026 · Obelisk v6 at `a1c9250`**

In the elementary binary model, six is the first ambient dimension admitting mixed-flux multiplicity greater than one. The reason is that the two fluxes use two directions, and the smallest space carrying three nonsingular alternating forms whose sum vanishes has dimension four. At the next possible size, the transfer has order seven.

| Ambient dimension $n$ | Largest nonzero multiplicity | Possible orders of the reduced transfer at the maximum |
|---|---:|---|
| 0 through 5 | 1 | No positive exponent |
| 6 or 7 | 4 | 3 |
| 8 or 9 | 8 | 7 |
| 10 or 11 | 16 | 3, 5, 6, 15 |

**Scope.** The [all-dimension multiplicity formula](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Games/MixedFluxMultiplicity.lean#L798), [five-dimensional exclusion](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Games/MixedFluxMultiplicity.lean#L1953) and [six-dimensional triality theorem](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Games/EmergentTwoCellTriality.lean#L565) are in Lean. The general maximum, reduction and order classification below are written deductions. They assume the binary model. The geometry of two fields alone supplies no choice of this model.

## The invariant behind the count

Let $V=\mathbb F_2^n$ and let $T$ be an [alternating trilinear form](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Games/MixedFluxMultiplicity.lean#L1079). Write $B_u(x,y)=T(u,x,y)$, $2r_u=\operatorname{rank}B_u$ and $\ell=\dim(\ker B_g\cap\ker B_h)$. For each compatible output of flux $g+h$, the repository gives multiplicity $m=2^e$, where

$$e=r_g+r_h+r_{g+h}+\ell-n.$$

An incompatible central character gives multiplicity zero. The exponent itself makes sense using linear algebra alone.

Give the three spaces $V/\ker B_u$, for $u=g,h,g+h$, their induced alternating forms and take their orthogonal direct sum $S$. Its diagonal image $L$ of $V$ has dimension $n-\ell$ and is isotropic because the three forms sum to zero. Hence

$$\boxed{2e=\dim(L^\perp/L)}.$$

This exhibits what survives after identifying the common action. In particular $e\ge0$. Dependent fluxes give $e=0$ directly.

## Remove the flux directions

Assume $g,h$ independent. Set $t=T(g,h,\cdot)$. On $\ker t$ both forms $B_g,B_h$ annihilate $g,h$. Descend them to $\ker t/\langle g,h\rangle$ and divide out their common radical. Call the resulting space $W$, its dimension $d$, and its forms $P,Q$. Let the ranks of $P,Q,P+Q$ be $2p,2q,2r$.

If $t=0$, this just removes the original common radical. If $t\ne0$, choose $s$ with $t(s)=1$. The common kernel $U$ of $t,T(g,s,\cdot),T(h,s,\cdot)$ complements $\langle g,h,s\rangle$, since the three functionals restrict to a dual basis there up to order. Both forms split across this direct sum. On the three-dimensional summand the three contractions each have rank two, with zero common radical. Their three half-ranks cancel the three removed dimensions. Also $U$ maps isomorphically onto $\ker t/\langle g,h\rangle$. In both cases

$$e=p+q+r-d\ \le\ 3\lfloor d/2\rfloor-d,
\qquad d\le n-2.$$

In dimensions zero through three this permits a positive value only at $d=2$. A binary plane has only one nonzero alternating form, so one of the three forms must vanish there. This proves the exclusion through five without classifying trilinear forms.

For $n\ge6$ put $k=\lfloor(n-2)/2\rfloor$. Then $e\le k$, with equality exactly when $d=2k$ and all three forms on $W$ are nonsingular. Indeed odd $d=2a+1$ gives at most $a-1$, while even $d=2a$ gives at most $a$.

## What forces the transfer order

At equality define $J$ uniquely by $P(Jx,y)=Q(x,y)$. It is self-adjoint for $P$, and $J,J+I$ are invertible. Every cyclic span of $J$ is isotropic. In fact $P(v,J^{2j}v)=P(J^jv,J^jv)=0$ and $P(v,J^{2j+1}v)=Q(J^jv,J^jv)=0$. Self-adjointness gives all other pairings of iterates.

Choose a longest cyclic span with basis $v,\ldots,J^{b-1}v$. By nondegeneracy choose $w$ pairing with this basis as $(0,\ldots,0,1)$. The matrix $P(J^iv,J^jw)$ has zeros before its antidiagonal and ones on that antidiagonal. Thus $w$ generates a second isotropic $b$-plane, by independence and maximality. Their sum is symplectic and invariant. Repeat on its invariant perpendicular complement. In dual bases for the two resulting families of planes,

$$J=\operatorname{diag}(A,A^{\mathsf T}),\qquad
A,\ A+I\in\operatorname{GL}_k(\mathbb F_2).$$

Conversely every such $A$ works with $P((x,y),(u,v))=x^{\mathsf T}v+y^{\mathsf T}u$ and $Q=P(J\cdot,\cdot)$. This characterizes the possible orders in every dimension. In particular the characteristic polynomial of $A$ has no linear factor.

- **Degree two or three.** The polynomial is irreducible, so $A$ acts by multiplication by a nonidentity field element in a multiplicative group of prime order $3$ or $7$ respectively.
- **Degree four.** Write $f=X^2+X+1$. A reducible characteristic polynomial must be $f^2$. Minimal polynomial $f$ gives order three, realized by two companion blocks for $f$. Minimal polynomial $f^2$ gives order six, realized by the companion matrix for $f^2$, since $f^2$ divides $X^6+1$ and does not divide $X^3+1$. In the irreducible case the order divides $15$ and cannot be one or three. Both remaining orders occur. A primitive element of the cyclic group $\mathbb F_{16}^{\times}$ has order $15$, and its cube has order $5$. Neither lies in a proper subfield, whose nonzero elements have order at most three. Multiplication by each therefore has irreducible degree four.

An [exact enumeration](check_orders.py) of the reduced binary matrices through degree four gives the [same orders](check_orders.log).

## Why the bound is attained

Every $k\ge2$ is a sum of twos and threes. Use companion blocks for $X^2+X+1$ and $X^3+X+1$ to obtain an admissible $A$. On $V=\langle g,h\rangle\oplus W$ with one extra unused direction if necessary, take

$$T=g^*\wedge P+h^*\wedge Q,$$

extending the forms by zero off $W$. Its contractions give exactly the desired forms. Thus the maximum rank exponent is $k$.

For actual multiplicity, choose a basis and set $\omega(a,b,c)=(-1)^{\sum_{i<j<l}T_{ijl}a_i b_j c_l}$. Trilinearity cancels the terms in the cocycle identity and ensures normalization. Expanding the [transgressed commutator](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Games/MixedFluxMultiplicity.lean#L81) sums the six permutations of each monomial, giving $(-1)^{T(g,x,y)}$. This extends the [six-coordinate construction](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Games/MixedFluxMultiplicity.lean#L2195).

For each input flux choose an irreducible summand of the twisted regular action $U_x e_y=\alpha(x,y)e_{x+y}$. These are unitary matrices, so invariant subspaces have invariant orthogonal complements. The [twisted tensor product](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Games/MixedFluxMultiplicity.lean#L345) likewise contains an irreducible summand. Projection onto it is a nonzero intertwiner, so the compatible branch of the Lean multiplicity formula applies and realizes $2^k$.

**Control on the binary assumption.** For the same rank expression over an odd prime field, a plane already allows $P=Q$ nonsingular with $P+Q=2P$ nonsingular. The wedge construction then gives exponent one in dimension four. This is a rank calculation only. It isolates the role of characteristic two in the six-dimensional onset.
