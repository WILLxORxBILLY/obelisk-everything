# How many modes can beat the occupation bound?

**Global interval.** The occupation lower bound and the [all-dimension cubic proof](../even-fourth-moment/constant-one/cubic.md) give 1.078066172756 < C_occ ≤ C_Q ≤ 3/2 bits per unit cost. The cubic endpoint gives the entropy coefficient (3/2) ln 2. The sharp entropy coefficient one holds [through eight modes](../eight-mode-proof/README.md). Section 1 below gives the earlier small-mode argument.

**Two per side cannot.** In the 16-dimensional problem the optimum in bits is
$C_Q(2)=C_{\rm occ}$, including arbitrary mixtures of the two total parities.
For the separate pure-state question the sharp constant in nats is one
for $1\le n\le4$. These are written deductions. The [exact check](certificate.py)
and [output](certificate.txt) cover finite matrix identities and the scalar
interval. Neither deduction is registered in WALL.

Use the [hopping convention](../../codex-thread-outputs/01a26738/repeated/bound.tex)
with all $A$ modes before $B$, $H=\sum_i(A_i^\dagger B_i+B_i^\dagger A_i)$
and $E=n-\langle H\rangle$. Entropies below use natural logs.
For a mode $c$ write $x=c+c^\dagger,\ y=i(c^\dagger-c)$. Concatenate
$u=(-y_A,x_A)$ and $v=(x_B,y_B)$ over sites, so
$H=(i/2)\sum_{j=1}^{2n}u_jv_j$. Write $P$ for local fermion parity.
In the ordinary tensor product $u_j=\tilde u_j\otimes I$,
$v_j=P_A\otimes\tilde v_j$ and
$H=\frac12\sum_j(i\tilde u_j P_A)\otimes\tilde v_j$.
Each local list is a Hermitian Majorana system by anticommutation.

## 1. The pure-state bound through four modes

For a definite-parity unit vector take a Schmidt expansion
$\sum_s d_s |e_s\rangle|f_s\rangle$, $d_s\ge0$, with parity eigenbases.
This follows by separate singular value decompositions of its two allowed
blocks. Zero singular values cause no problem. Each summand in the expectation
of $H$ involves two matrix entries $a,b$ and a nonnegative weight $d_s d_t$.
Use $\Re(ab)\le(|a|^2+|b|^2)/2$. Thus $\langle H\rangle$ is at most
the average of two numbers of the following form, one per side:

$$
 F(X)=\operatorname{Tr}(X K(X)),\quad K(X)=\tfrac12\sum_j\gamma_j X\gamma_j,
 \qquad X=\sqrt{\rho_{\rm local}} .
$$

Here $\gamma$ is the local list, $X$ commutes with parity, and
$\operatorname{Tr}X^2=1$. Both sides have the same entropy.
Consequently it suffices to bound $F(X)\le n-n\ln2+S(X^2)$.

This reduction also detects genuine violations. Let $\Omega$ fill all
bonding orbitals. It is maximally entangled (each complementary pair of
strings has equal amplitude in modulus) and has eigenvalue $n$.
Each local tensor term before the factor $1/2$ is an involution with
expectation one, hence fixes $\Omega$. Applying $\sqrt{2^n}X$ on the
reservoir gives a unit vector with marginal $X^2$ and hopping $F(X)$.
This last assertion also holds for Hermitian even amplitudes of either sign.

### Why four modes suffice for a rearrangement

Split $X=X_++X_-$ into its parity blocks extended by zero. $K$ exchanges
blocks and is trace self-adjoint. Hence $F=2\operatorname{Tr}X_+K(X_-)$.
For any even Majorana word of length $k$, conjugation by a generator
changes its sign exactly when that generator occurs. Thus $K$ acts by $n-k$.

For $n\le4$, **on one output block** $K(X_-)$ is a scalar plus a quadratic
Majorana Hamiltonian. Indeed even words span the even algebra by trace
orthogonality and dimension. Multiplying a word by parity replaces its
indices by their complement up to phase. On one block parity is scalar.
Lengths above $n$ therefore reduce to lengths below $n$ and the middle
length has multiplier zero. The largest surviving reduced even length is two.

A real orthogonal change of the generators puts the real skew coefficient
matrix of the quadratic part into two-by-two blocks. One sign can be flipped
to ensure determinant one. In these axes $K(X_-)$ on the plus block is
diagonal in the joint eigenbasis of $i\gamma_{2j-1}\gamma_{2j}$, an
occupation basis. All $2^n$ strings occur once, since every nonempty product
of these commuting signs has zero trace. The map $K$ is unchanged by the
rotation, by orthogonality.

Keep $X_-$ fixed and arrange the eigenvalues of $X_+$ diagonally in that
basis in the same order as those of $K(X_-)$. This cannot decrease $F$.
Indeed squared overlaps of the two eigenbases give a doubly stochastic
matrix and the largest scalar product is obtained by sorting. Now $K(X_+)$
is diagonal in the **same** basis, since each generator flips its own bit
up to phase. Sort $X_-$ against this diagonal as well. The two replacements
preserve the entire spectrum and increase or preserve $F$. These are
variational replacements. There is no assumption that the original
marginal is Gaussian or diagonalizable by a common rotation.

### The diagonal bound

Write $p_x=X_{xx}^2$ after rearrangement. Then
$n-F=\sum_{\{x,y\}\ {\rm cube\ edge}}(\sqrt{p_x}-\sqrt{p_y})^2$.
For binary entropy $h$,
$\ln2-h(s)\le1-2\sqrt{s(1-s)}$. With $t=|2s-1|$ both sides vanish at zero
and their derivatives are $\operatorname{artanh}t$ and $t/\sqrt{1-t^2}$,
ordered by differentiating once more. Use continuity at one.
By the chain rule and conditioning on all other bits,

$$
 n\ln2-H(p)\le\sum_i[\ln2-H(X_i\mid X_{\ne i})]\le n-F .
$$

Here $X_i$ denotes a random bit. The last step applies the binary bound
on each edge with weight $p_x+p_y$, ignoring zero weights. This gives
$n\ln2-S(\psi_B)\le E$. One bonding pair with probabilities
$(1\pm t)/2$ and all other pairs balanced makes the ratio tend to one
as $t\to0$, since both deficit and cost are $t^2/2+O(t^4)$.

At five modes the fourth degree survives with multiplier one. The step
diagonalizing the output by rotating generators then lacks a justification.
In any dimension the diagonal argument still applies if each local square
root is diagonal in some occupation basis for its own Majorana list.

### Larger tests

[search.py](search.py) minimizes $E-D$ for the filtered bonding vector,
where $D=n\ln2-S(\psi_B)$. In the code $Z=\sqrt{2^n}X$ has normalized
Hilbert–Schmidt norm squared $\tau(Z^2)=1$, $\tau=2^{-n}\operatorname{Tr}$.
Set $Z=\sqrt{1-r^2}I+rY$, with $Y$ traceless even Hermitian and
$\tau(Y^2)=1$. The objective is $\tau[Z(nZ-KZ-Z\ln Z^2)]$. The projected
gradient follows by differentiating the spectral trace and removing radial
and scalar components. The code checks it by a directional difference.
For each size 3 through 7 it uses four fixed radii and five starts per
radius (two dense, two from positive matrices and one near an occupation
sign). The [100 local runs](search.txt) found no negative minimum.
This floating-point test leaves the all-size inequality and the proposed
$1/\ln2$ ceiling open.

## 2. Arbitrary mixed states at two modes per side

Suppose $[\rho,P_AP_B]=0$. Partial trace gives $[\rho_B,P_B]=0$.
Its even and odd blocks are two by two, so an independent special unitary
in each block diagonalizes it (adjust a scalar phase in each block).
Every such pair is attained by exponentiating a real combination of the
six $v_jv_k$, $j<k$. These act on B alone, are anti-Hermitian, and have
trace zero in each block since multiplication by parity sends each to a
different degree-two word up to sign. They are trace orthogonal and span
the six real dimensions of $\mathfrak{su}(2)\oplus\mathfrak{su}(2)$.
Each special unitary has a traceless anti-Hermitian logarithm by pairing
its eigenphases.

Apply the same combination of $u_ju_k$ on A. The sum of each pair of
generators commutes with $H$ since it rotates the two lists identically.
Thus this local change preserves both marginal entropies, total parity
and hopping. **Only B must be diagonal.** This is the step allowing the
[occupation argument, p. 7](../../codex-studies/joint-record-memory/shared-cut/shared-cut.tex)
to cover every state here.

Measure $X_i=N_{A_i}$ and $U_i=1-N_{B_i}$ in the transformed state.
Dephasing gives $S(A)\le H(X)$ and diagonality gives $S(B)=H(U)$.
Condition on $W_i=(U_{<i},X_{>i})$. Its projectors commute with the
transfer $A_i^\dagger B_i$ which maps $00$ isometrically to $11$ in
$(X_i,U_i)$ labels, including its fermionic sign. For each conditional
state write $p=\Pr(X_i=1)$ and $q=\Pr(U_i=1)$. By Cauchy–Schwarz on a
purification the conditional hopping is at most

$$
 2\sqrt{P_{00}P_{11}}\le b(p,q)=2\sqrt{\min(p,q)\min(1-p,1-q)} .
$$

Define $c_1=(\ln2)C_{\rm occ}$ as the supremum of
$[h(p)-h(q)]/[1-2\sqrt{(1-p)q}]$ over $0<q<p\le1/2$.
Then $h(p)-h(q)\le c_1(1-b(p,q))$ everywhere. For positive difference
complement both bits to make $q\le1/2$, which gives $q<p<1-q$.
Replacing $p$ by $\min(p,1-p)$ preserves entropy and can only increase
$b$. Use continuity for $q=0$. The nonpositive case follows from $b\le1$.
Average over $W_i$ and telescope the hybrid string entropies to get

$$
 S(A)-S(B)\le H(X)-H(U)=
 \sum_i [H(X_i\mid W_i)-H(U_i\mid W_i)]\le c_1 E .
$$

For sharpness take the first pair in
$(p-q)|00\rangle\langle00|+|w\rangle\langle w|$ with
$w=\sqrt{1-p}|10\rangle+\sqrt q|01\rangle$ in **physical** labels.
Bond the second pair symmetrically and reorder modes with fermionic signs.
The spectator adds $\ln2$ to each entropy and zero cost.
The first pair gives entropy difference $h(p)-h(q)$ and hopping
$2\sqrt{(1-p)q}$. Taking the supremum gives equality of the constants.
The [rational certificate](../../codex-studies/joint-record-memory/shared-cut/certify.py)
and its stationary-point argument on the final page of the shared-cut study give

$$
 1.078066172756<C_Q(2)=C_{\rm occ}<1.078066172757 .
$$

The unrestricted supremum still includes larger systems. At three modes
the local rotation space has dimension 15 whereas a generic pair of
four-dimensional eigenflags needs 24 parameters.

## Replay

Run `python3 certificate.py` (SymPy) and `python3 -W error search.py`
(NumPy and SciPy) here. The exact script checks the matrix steps and replays
the rational interval. The entropy arguments above are written mathematics.
For the general logarithmic Sobolev bound with the larger coefficient see
[Carlen and Lieb, Theorem 4](https://arxiv.org/pdf/hep-th/9209053).

