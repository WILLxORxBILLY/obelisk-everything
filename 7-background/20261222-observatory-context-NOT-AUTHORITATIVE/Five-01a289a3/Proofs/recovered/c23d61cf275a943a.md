# The quarter of questions selected by the reader

A station retaining a register of dimension $D/2$ can save one bit by using one entangled qubit. The following estimate identifies a particular quarter of the masks from its readout observables alone. Every nearly lossless two-dimensional encoding into that register must act nearly diagonally on this same quarter. The set can be chosen before any input, source decomposition or writer is specified.

## The Fixed Quarter Theorem

Let $D=2^n$ with $n\ge2$, $a=D/2$, and let $\chi_t(x)$ be the full binary character table on the $D$ inputs. Include the constant mask $0$. One station has a fixed Hermitian contraction $A_t$ on its $a$-dimensional delayed register for each question, with $A_0=I$. Classical blocks may be embedded as diagonal blocks. The two stations use product observables $A_t\otimes B_t$ for their joint answers. Independent private readout coins can be included in the contractions. Any shared choice affecting both readers must be handled explicitly. In particular the proof does not replace a correlated mixture of products by a product of averages.

For this arm and any family of trace-preserving quantum channels $\Phi_x$ from a two-dimensional input to the delayed register, put
$$
L_t=D^{-1}\sum_x\chi_t(x)\Phi_x^*(A_t),\qquad
\eta_t=1-\tfrac12\operatorname{Tr}(L_t^2),\qquad
e=D^{-1}\sum_t\eta_t.
$$
The two-dimensional input may be the restriction to the first two Schmidt vectors of any one pure source component. The channel on that subspace may depend on an earlier random label. The readout observables remain fixed across the restrictions. Write $\|G\|_{\mathrm{av}}^2=\operatorname{Tr}(G^\dagger G)/m$ when the domain of $G$ has dimension $m$. Define
$$
W_t=\left(D^{-1}\sum_s\|[A_t,A_s]/2\|_{\mathrm{av}}^2\right)^{1/2}.
$$
Let $K$ contain the $D/4$ smallest scores, breaking ties by a fixed ordering with $0$ first. Then $0\in K$ and, in any orthonormal input basis,
$$
\boxed{\displaystyle D^{-1}\sum_{t\in K}|(L_t)_{12}|^2\le82e.}
$$
The same conclusion holds for the squared lengths of the full traceless parts in normalized Hilbert–Schmidt norm. The set $K$ depends only on the reader. No subgroup hypothesis is made.

### Comparing the input and output traces

Each $L_t$ is a Hermitian contraction and $L_0=I$. Let $P=D^{-1}\sum_x\Phi_x(I/2)$ be the average output corresponding to a maximally mixed input. For a contraction $G$ on the delayed register put $\|G\|_P^2=\operatorname{Tr}(G^\dagger GP)$. We claim
$$
\left|\|G\|_P-\|G\|_{\mathrm{av}}\right|\le2\sqrt e .
$$
The bound is independent of the output dimension.

For the proof attach a two-dimensional reference to form $|\Omega\rangle=(|00\rangle+|11\rangle)/\sqrt2$. The joint output and reference have dimension $2a=D$. Define
$$
\tau_x=(\Phi_x\otimes\operatorname{id})(|\Omega\rangle\langle\Omega|),\qquad
J_x=D^{-1}\sum_t\chi_t(x)A_t\otimes\overline{L_t}.
$$
These are auxiliary objects, with no reference required by the physical protocol. Orthogonality gives
$$
\sum_x J_x^2=D^{-1}\sum_t A_t^2\otimes\overline{L_t}^{\,2}\le I.
$$
Thus the $J_x^2$ together with their positive remainder form a measurement. The Bell identity $\langle\Omega|U\otimes\overline V|\Omega\rangle=\operatorname{Tr}(UV^\dagger)/2$ gives
$$
D^{-1}\sum_x\operatorname{Tr}(\tau_xJ_x)
=D^{-1}\sum_t\tfrac12\operatorname{Tr}(L_t^2)=1-e .
$$
Set $\sigma=D^{-1}\sum_x J_x\tau_xJ_x$. Since $0\le\tau_x\le I$, we have $0\le\sigma\le I/D$. Expanding the square gives
$$
0\le D^{-1}\sum_x\operatorname{Tr}\big(\tau_x(I-J_x)^2\big)
=1-2(1-e)+\operatorname{Tr}\sigma\le2e.
$$
In particular $\operatorname{Tr}\sigma\ge1-2e$. Write $\widetilde G=G\otimes I$. The root mean square of the ordinary Hilbert–Schmidt norms of $\widetilde G\sqrt{\tau_x}$ is $\|G\|_P$. Inserting $J_x$ immediately before the square root gives root mean square $b=(\operatorname{Tr}(\widetilde G^\dagger\widetilde G\sigma))^{1/2}$. The preceding square bound and the triangle inequality imply $|b-\|G\|_P|\le\sqrt{2e}$. Moreover $0\le\|G\|_{\mathrm{av}}^2-b^2\le2e$ by positivity and the trace of $I/D-\sigma$. Therefore
$$
\|G\|_P\le\|G\|_{\mathrm{av}}+\sqrt{2e},\qquad
\|G\|_{\mathrm{av}}\le\sqrt{(\|G\|_P+\sqrt{2e})^2+2e}
\le\|G\|_P+2\sqrt e.
$$

### Transporting commutators

Take an isometry $V_x$ into the register and an environment such that $\Phi_x^*(A)=V_x^\dagger(A\otimes I)V_x$. The defect
$$
E_{t,x}=(A_t\otimes I)V_x-\chi_t(x)V_xL_t
$$
satisfies $D^{-1}\sum_x\|E_{t,x}\|_{\mathrm{av}}^2\le\eta_t$. Indeed the first squared term averages to at most one, the second to $1-\eta_t$, and the cross term subtracts $2(1-\eta_t)$.

In the ordered product $A_t A_s$ the defect is $(A_t\otimes I)E_{s,x}+\chi_s(x)E_{t,x}L_s$. Each exterior factor is contractive. Subtract the reversed order and divide by two. For fixed $t$ the root mean square error over $x,s$ between
$$
([A_t,A_s]/2\otimes I)V_x
\quad\text{and}\quad
\chi_{t+s}(x)V_x[L_t,L_s]/2
$$
is at most $\sqrt{\eta_t}+\sqrt e$ by the triangle inequality. The root mean square norm of the second expression is
$$
w_t=\left(D^{-1}\sum_s\|[L_t,L_s]/2\|_{\mathrm{av}}^2\right)^{1/2}.
$$
For the first expression, averaging in $x$ gives the squared $P$-norm of the half commutator. Each half commutator is a contraction. Applying the trace comparison and then the triangle inequality for the root mean square over $s$ yields
$$
|W_t-w_t|\le\sqrt{\eta_t}+3\sqrt e .
$$

### Locating the scalar masks

Write $L_t=\ell_t I+v_t\cdot\sigma$ in the Pauli basis, with real vector $v_t$. Put $r_t=|v_t|$. Then $|\ell_t|+r_t\le1$ and $\ell_t^2+r_t^2=1-\eta_t$. Consequently $2|\ell_t|r_t\le\eta_t$.

For any orthonormal input basis and any $i,j\in\{1,2\}$,
$$
C_{ij}=\sum_t|(L_t)_{ij}|^2\le a=D/2.
$$
Indeed for $X_t=D^{-1}\sum_x\chi_t(x)\Phi_x(|j\rangle\langle i|)$ we have $|(L_t)_{ij}|^2\le a\operatorname{Tr}(X_t^\dagger X_t)$ by Hilbert–Schmidt Cauchy–Schwarz. Parseval bounds the sum of the latter squared norms by one. The channel maps each matrix unit to an operator with trace norm at most one, by duality with the operator-norm contraction of its adjoint. Since $\sum_{ij}C_{ij}=2D(1-e)$ and $C_{12}=C_{21}$, we also have $C_{12}\ge D(1/2-e)$.

Choose the input basis along $v_t$ if nonzero. Pauli multiplication gives $\|[L_t,L_s]/2\|_{\mathrm{av}}^2=|v_t\times v_s|^2=r_t^2|(L_s)_{12}|^2$ in this basis. Thus
$$
r_t^2(1/2-e)\le w_t^2\le r_t^2/2 .
$$
The same bounds hold when $v_t=0$. Summing the three upper bounds $C_{12}\le D/2$ in the three Pauli eigenbases counts each vector component twice. It follows that $\sum_t r_t^2\le3D/4$ and $\sum_t\ell_t^2\ge D/4-De$.

Call a mask scalar type if $|\ell_t|\ge r_t$ and vector type otherwise. The squared smaller part is at most $\eta_t/2$. Therefore there are at least $D/4-1.5De$ scalar-type masks. They jointly contribute at most $De/2$ to the sum of $r_t^2$.

### Selecting the same quarter for all components

For $e\ge1/320$ the desired inequality is immediate from $|K|=D/4$ and $r_t\le1$. Otherwise mark as exceptional each $t$ with $\eta_t>0.025$. There are at most $40De$ exceptional masks. On the others $|W_t-w_t|\le\sqrt{0.025}+3/\sqrt{320}<0.326$. The smaller of $|\ell_t|,r_t$ is at most $(1-\sqrt{1-2\eta_t})/2<0.013$, since their sum is at most one and their squared sum is $1-\eta_t$.

Every nonexceptional scalar-type mask thus has $W_t<0.35$. Every nonexceptional vector-type mask has
$$
w_t\ge\sqrt{(1-0.025-0.013^2)(1/2-1/320)}>0.695,
$$
so $W_t>0.35$. At least $D/4-41.5De$ nonexceptional scalar-type masks precede every nonexceptional vector-type mask. Consequently $K$ contains at most $41.5De$ nonexceptional vector-type masks and at most $40De$ exceptional masks. Adding the scalar-type contribution proves
$$
\sum_{t\in K}|(L_t)_{12}|^2\le\sum_{t\in K}r_t^2\le(41.5+40+0.5)De=82De.
$$
The constant mask has $W_0=0$, so the specified tie rule includes it. All choices used to define $K$ depend only on $A_t$. ∎
