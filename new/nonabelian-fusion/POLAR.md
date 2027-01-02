# Pure Fibonacci motions force the signed form

[Polar.lean](Polar.lean) constructs the Hermitian space and the polarized grading at a comb origin for all $n=d+3$ vacuum strands. The form also works in parallel coordinates away from the origin. Its pointwise Hodge decomposition must vary for $d>0$. These statements concern the conjugate Fibonacci realization used in [O §1](THICKENING.md). They introduce no metric at the primitive layer of Obelisk.

## A small pure generating family suffices for rigidity

Use the channel words of [Fibers](FIBERS.md). Write $v(a)$ for the number of vacuum positions in the word $a$. Let $z=\exp(2\pi i/5)$ and use the conjugation which sends the original fifth root to $z^2$. In the order $(\tau,1)$ the exchange eigenvalues and the nontrivial recoupling are
$$
 R_\tau=-z^3,\qquad R_1=z,\qquad
 F=\begin{pmatrix} A&B\\ B&-A\end{pmatrix},
 \quad A=\frac{1+\sqrt5}{2},\quad B=i\sqrt A.
$$
The two choices of the sign of $B$ are related by changing each comb ket by $(-1)^{v(a)}$. The convention is that of O after reversing its displayed channel order. For each internal edge $i$, use two motions.

* $U_i$ is the named normalized rotation of [Fibers](Fibers.lean). It acts by $z$ on channels vacuum at $i$ and by one otherwise.
* $V_i$ is the square of the adjacent crossing across that edge. Number the $n$ marks along the comb starting at one. With $i$ starting at zero, $V_i$ exchanges positions $i+2$ and $i+3$ twice.

**Rigidity theorem.** For every $d$, on the complex vector space of admissible comb words the $2d$ specified endomorphisms have no proper nonzero common invariant subspace. Their common linear centralizer is scalar. Every invariant sesquilinear form is a scalar multiple of
$$
 H(x,y)=\sum_a(-1)^{v(a)}\overline{x_a}y_a.
$$
The theorem requires neither the full mapping class group nor existence of the period map. These motions need not generate the entire group. In a geometric application the required input is that they occur in the monodromy up to unit phases in this common frame. Nonzero scalar changes do not affect invariant subspaces or the centralizer. Unit phases also preserve $H$. In particular, once a polarized variation is known and the top line at the comb has been identified, the normalization $H(e_{\rm top},e_{\rm top})=1$ determines its flat form.

## What the code constructs

For each $i$, `mate` toggles bit $i$ when the resulting channel is admissible and fixes the word otherwise. This is an involution and opposite members have opposite signs. The operator `F i` is the displayed recoupling on each two-element orbit and the identity on every singleton. Since $A^2+B^2=1$, $\overline A=A$ and $\overline B=-B$, this involution preserves the signed sum on a pair. Summing the pair identities using the permutation `mate i` proves `recouple` on the entire fiber. Each diagonal phase is unitary for the same form.

The two end crossings read the first and last channel, respectively, with external default $\tau$. The inner crossing is $F_i D_i F_i$. On a pair the labels in $D_i$ are the corresponding two channels. On a singleton the two neighboring flags determine the only possible outcome. With both neighbors vacuum the pair fuses to vacuum, and with exactly one vacuum it fuses to $\tau$. The missing neighbor at either end is $\tau$. This follows directly by fusing the pair first and demanding an admissible vertex with those neighbors. A middle vacuum in the old labeling always has two neighboring $\tau$ flags. In particular a singleton cannot simply read its old bit. For example the middle edge in $(1,\tau,1)$ is forced to be $\tau$ yet the exchanged pair has vacuum outcome.

`letter` constructs each signed crossing as a complex linear equivalence. `wordH` proves invariance for every finite word, and `inertia` treats all independent named fifth-root rotations. `square` identifies the square of an exchange diagonal in a given channel with $R_\tau^2 U_i$ because $(R_1/R_\tau)^2=z$. It does not identify every inner crossing square with $U_i$. In the two-channel pair, `pureEigen` evaluates $V_i$ on the recoupled eigenvectors. With $r=R_1/R_\tau=\exp(\pi i/5)$ the code proves $r+(r-1)^2 A^2=0$ and the two-channel Artin relation for $\operatorname{diag}(1,r)$ and its $F$ conjugate. The local relation is a sign and gauge check. The Lean word theorem acts on lists, with no quotient by a presentation of the full braid group.

## Two independent propagation arguments

**Irreducibility.** Suppose a stable subspace contains a vector with a nonzero coordinate $a$. For each $i$, subtract the opposite eigenvalue times the identity from $U_i$ and apply the resulting operator. Each step retains a nonzero coordinate at $a$ and removes every channel disagreeing at that bit. The coordinate ket $e_a$ therefore belongs to the subspace. Whenever $b$ is its distinct partner at $i$, the $b$ coordinate of $V_i e_a$ is
$$
 F_{aa} B (R_{a_i}^2-R_{b_i}^2)\ne0.
$$
Isolate once more to get $e_b$. All words connect by removing their vacua one at a time and reversing such steps. The proof uses `Fibers.type_value` for the rational indicator of membership minus the vacuum count. The one-step difference is exactly minus one, so the indicator is constant. These are `isolate`, `crosses` and `irreducible`.

**Uniqueness.** In any invariant sesquilinear form $Q$, distinct words are orthogonal by the named rotations. For a pair with $a_i=\tau$ and $b_i=1$, the recoupled vectors $F_i e_a,F_i e_b$ are orthogonal by the distinct unit eigenvalues of $V_i$. Expanding gives
$$
 AB\left(Q(e_a,e_a)+Q(e_b,e_b)\right)=0.
$$
Thus the diagonal flips sign at every change of one bit. Propagating and expanding both arguments proves `Invariant.unique` without assuming $Q$ is Hermitian, nondegenerate or definite. Applying that result to $Q(x,y)=H(x,Ty)$ for a commuting endomorphism $T$ proves `centralizer`. In particular every commuting projector is zero or identity. Even on a single four-point block a definite invariant form is impossible.

## The pointwise polarization and its limit

`origin` constructs Hodge projections by cutting out each vacuum count. They sum to the identity, commute with inertia and have ranges exactly the submodules $E_j$ computed in Fibers. Different ranges are orthogonal. For nonzero $x\in E_j$,
$$
 (-1)^j H(x,x)=\sum_a|x_a|^2 >0.
$$
These are `image`, `equivariant`, `orthogonal`, `definite` and `positive`. At nine labels this gives signature $(11,10)$ from ranks $(1,6,10,4)$.

Taking these same grades as constant in every parallel frame would produce a nontrivial invariant subspace, already excluded by the two families of pure motions. The grading at one point and a globally invariant polarization therefore do not supply a horizontal holomorphic period flag. The remaining inputs include identifying monodromy paths and their ribbon action in the geometric atlas, constructing the varying flag, and proving that its value at the comb is the displayed grading. See [the geometric reduction](VARIATION.md) and [the certification boundary](REFEREE.md).
