# The exact cost of forgetting the setting

This chapter closes the converse for the Forgotten Setting Theorem. The idea is to compare two effects of making the responses more uniform. It can lower their reciprocal sum, but it also makes reproducing the same average signal more expensive. We bound both effects on one and the same set of questions.

### Fixed readers and numerical conventions

Let $T$ denote all $D$ masks including zero. In this chapter $\langle h\rangle=D^{-1}\sum_{a\in T}h_a$, and $\langle h\rangle_K$ denotes the same sum restricted to $K$, **still divided by $D$**. Set the constant response to one. Only the real Fourier coefficient
$$
\alpha_a=\mathbb E_{x,y\ {\rm uniform}}\chi_a(x+y)\mathbb E[B\mid x,y,a]
$$
will enter the converse. It equals $\beta_a$ for a calibrated channel.

If the two readers have fresh shared randomness independent of the writing and source, for each question fix a pair of local contractions that maximizes this coefficient for the already chosen encoding. A maximum exists by compactness. Its value is at least the randomized average. These selected observables need not make a calibrated channel. The only statistical property required of them is
$$
0<\alpha_a\le1,\qquad
\sum_{a\ne0}\frac1{\alpha_a}\le\sum_{a\ne0}\frac1{\beta_a}\le N/\beta_0.
$$
We therefore have one fixed $A_a,B_a$ per question throughout the proof. All encoding-only choices can still be arbitrary. The same reasoning conditions on any externally supplied common setting when such settings are explicitly allowed.

### Components and products

Take a pure decomposition of the source and condition on early coins. In a component, write its Schmidt state as $\sum_i\sqrt{p_i}|i,i\rangle$ in local bases, $v_i=\sqrt{p_i}$ in nonincreasing order. The two local Fourier operators are
$$
L_a=\mathbb E_x\chi_a(x)\Phi_x^*(A_a),\qquad
R_a=\mathbb E_y\chi_a(y)\Psi_y^*(B_a).
$$
Restrict the input domains to the corresponding Schmidt supports. Pad with a zero-weight input direction and extend the channel arbitrarily if the rank is one. At mask zero both operators are identities. Define
$$
u_{A,a}=\sum_{ij}v_i v_j|(L_a)_{ij}|^2,\quad
u_{B,a}=\sum_{ij}v_i v_j|(R_a)_{ij}|^2,\quad
M_a=\tfrac12\sum_{ij}v_i v_j|(R_a)_{ij}-\overline{(L_a)_{ij}}|^2.
$$
The component's joint Fourier coefficient is
$$
c_a=\tfrac12(u_{A,a}+u_{B,a})-M_a.
$$
Indeed expansion gives the real part of the product of the two matrix entries weighted by $v_i v_j$. The original product expectation is real, and $\mathbb E_{\rm comp}c_a=\alpha_a$. Contraction gives $|c_a|\le1$ and $0\le u_{i,a}\le1$, the latter by $2v_i v_j\le p_i+p_j$ and the row and column norm bounds.

On the left put $T_{ij}=\langle |(L_a)_{ij}|^2\rangle$ and likewise on the right. Each matrix is symmetric, substochastic and entrywise at most $1/2$. The entry bound is the matrix-unit Parseval estimate of the Fixed Quarter Theorem, valid for each pair of indices. Thus the Two-Coordinate Theorem applies on both sides to $u_i=\langle u_{i,a}\rangle$.

Use the same tangent at $F_*$ on both arms. Write $m=G_2'(F_*)\in(2.8,3)$, with upper bound from convexity and $2/\ln2<3$. Let
$$
J_i=H_{\rm Sh}(p)-G_2(F_*)-m(u_i-F_*),\quad
J=(J_A+J_B)/2,\qquad M=\langle M_a\rangle.
$$
All are nonnegative. The total excess above the tangent for this decomposition, of mean entropy $E_{\rm av}$, is
$$
\Gamma=\mathbb E_{\rm comp}(J+mM)=E_{\rm av}-G_2(F_*)-m(\langle\alpha\rangle-F_*).
$$

## The Common Quarter Theorem

There is a set $K$ of exactly $D/4$ masks including zero, chosen from the left reader alone, for which
$$
\boxed{\langle1-\alpha\rangle_K\le1000\,\Gamma.}
$$
The inequality holds for every pure decomposition. Neither component-dependent relabeling during writing nor a high-rank source invalidates the choice of $K$.

**Proof.** Use the $K$ from the Fixed Quarter Theorem for $A_a$. If either $J_i\ge0.001$ then $J\ge0.0005$ and $\langle1-c\rangle_K\le1/2\le1000J$ directly.

Otherwise let $t=\sum_{i\ge3}p_i$, compress $L_a,R_a$ to the first two coordinates, denoting the compressions by $L'_a,R'_a$, and write $\eta_{A,a}=1-\operatorname{Tr}((L'_a)^2)/2$ and likewise for $B$. The Two-Coordinate Theorem gives $p_2>0.316$, $t\le(\ln2)J$, and $e_i=\langle\eta_{i,a}\rangle\le2J_i/3$. Discarding all but two diagonal terms gives
$$
1-u_{A,a}\le t+2\eta_{A,a}+|(L'_a)_{12}|^2 .
$$
Indeed the two diagonal deficits are the corresponding diagonal entries of $I-(L'_a)^2$ plus $|(L'_a)_{12}|^2$. Their weighted sum is at most the trace of the positive deficit plus the latter scalar. On the right the same estimate holds with $R'$. Both off-diagonal entries occur in $M_a$, so
$$
|(R'_a)_{12}|^2\le 2|(L'_a)_{12}|^2+2M_a/\sqrt{p_1p_2}.
$$
Consequently $1-c_a\le t+\eta_{A,a}+\eta_{B,a}+1.5|(L'_a)_{12}|^2+5M_a$. Average over $K$, apply the bound $82 e_A$ and use nonnegativity. This yields
$$
\langle1-c\rangle_K\le t/4+124e_A+e_B+5M
\le170J+5M\le1000(J+mM).
$$
The same set works in the two cases. Averaging proves the assertion. ∎

## The Reciprocal Tangent Theorem

For this set $K$, write $v_a=1$ on $K$ and $v_a=b$ elsewhere. Here $v_a$ denotes a reference signal, distinct from the Schmidt coordinates. If a positive response vector has reciprocal sum no greater than the reference, then
$$
F_*-\langle\alpha\rangle\le(1-b^2)\langle1-\alpha\rangle_K.
$$
**Proof.** For $x>0$ the pointwise inequality is
$$
v_a-x\le(1-b^2)\mathbf1_K(a)(1-x)+b^2(1/x-1/v_a).
$$
The right side minus the left side is $b^2(x-1)^2/x$ on $K$, and $(x-b)^2/x$ elsewhere. Average at $x=\alpha_a$. The reciprocal term has nonpositive sum since the reference vector has the same multiplicities as the construction. ∎

## The Entropy Margin Theorem

Every feasible station pair at the stated widths and clean count satisfies
$$
E_{\rm av}-G_2(F_*)\ge \Gamma/5\ge0 .
$$
**Proof.** We have $1-b^2\le8(1-F_*)/3\le1/3750$. The last two theorems give
$$
E_{\rm av}-G_2(F_*)=\Gamma-m(F_*-\langle\alpha\rangle)
\ge (1-3\cdot1000/3750)\Gamma.
$$
Infimizing over decompositions proves the lower bound and completes the Forgotten Setting Theorem. The scalar and finite-sum steps are checked in [Lock.lean](Lock.lean). ∎

The argument applies more generally whenever the target is the reciprocal sum of a vector with one quarter at strength one, the rest at $b=1-4(1-F_*)/3$ and $F_*\in[0.9999,1]$. No trial-count argument enters after imposing that reciprocal constraint.

## The Fixed Reader Price Theorem

Let $p=\min(w_C,w_Q)$ and $z=2p-w_Q$. At 95% confidence with all retained registers billed, the **exact minimum** of the storage and entanglement-of-formation bill is
$$
\boxed{\displaystyle R_0\min\{2np,\quad 2np-2z+\delta E_{\rm fixed},\quad
2np-2kz+\delta G_{2^k}(F_0)\}.}
$$
The three choices save zero, one or $k$ binary units per station. For $z>0$ the one-unit saving wins strictly between source prices
$$
\frac{2z(k-1)}{G_{2^k}(F_0)-E_{\rm fixed}}
\quad\text{and}\quad
\frac{2z}{E_{\rm fixed}} .
$$
There are ties at the boundaries. For $z\le0$ full ordinary storage attains the minimum. The earlier powers-of-two and clean row-count conclusions survive.

**Proof.** The lower bounds in the earlier [Entropy Tariff](previous/Entropy.md) and [Exact Levels](previous/Levels.md) proofs remain valid because free relabeling enlarges the competitor class. A subtle point is that excluding an architecture only by comparing it to the previous winning hybrid would not suffice. The exclusions of extra rows, asymmetric savings, nondividing dimensions and oversized registers there compare directly with full ordinary storage or the perfect Bell design. Both remain feasible. At unequal prices this uses the same split into the storage-capacity lower bound and the equal-price comparison at $w=z$ for $z>0$. The two endpoint bills of that comparison are achieved with the cheaper medium storing all ordinary coordinates. If $z\le0$, the unrestricted-rank storage inequality suffices directly. Padding variable blocks and the strict weighted-trace comparison of the [Peak Block Theorem](previous/Levels.md) work unchanged with the new equal-price bound.

It remains to compare the integer savings at $R_0$. Saving zero requires the ordinary bill. At $s=k$ the isotropic source with erased preparation label still attains $G_{2^k}(F_0)$. At $s=1$ the present proof replaces the old entropy bound by the exact $E_{\rm fixed}$. This is also attainable when ordinary coordinates are held as orthogonal quantum states. All other $s$ retain the earlier lower bound $E_s=G_{2^s}(F_0)$.

For completeness check that the replacement still excludes intermediate savings. In the strict concavity proof of the [Single-Pair Theorem](previous/Single.md) write $d_s=(s-E_s)/\epsilon$. Only $d_1$ changes. Binary entropy curvature gives
$$
\frac{1-E_{\rm fixed}}{\epsilon}
\ge\frac{2F_*(1-F_*)}{\epsilon\ln 2}
\ge\frac{2(1-10^{-4})}{(1+10^{-4}/3)\ln2}>\frac83.
$$
This is the only lower estimate on $d_1$ needed there. In particular it exceeds $2d_2-d_3$, while $d_s$ is strictly convex for $s\ge2$. Thus the positive-index entropy lower bounds are strictly concave, and all positive indices between 1 and $k$ cost strictly more than one of these two endpoints when $\delta>0$. At zero source price the comparison is linear. Also $E_{\rm fixed}<G_{2^k}(F_0)/k$ for $k\ge2$ by $d_k/k\le5/3$, so the stated interval is nonempty. This completes the comparison. ∎

