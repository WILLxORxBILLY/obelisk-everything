# What several inputs can compute

A comparison can control an arbitrary vector in three flips. This gives a compiler for expressions in any number of inputs. It also explains a limitation. Two input lists may satisfy different linear relations while answering every internal comparison identically.

Work over \(\mathbb F_2\). Let \(W\) have finite dimension \(d\ge 2\) and a nondegenerate alternating form \(B\). References span a fixed subspace \(U\le W\). The \(m\ge1\) inputs \(X=(x_1,\ldots,x_m)\) vary freely in \(W^m\), so repetitions, zeros and linear dependencies are allowed. Circuits may reuse wires, join by addition and apply
\[
 \tau_v(y)=y+B(y,v)v
\]
with both arguments computed. The only constants lie in \(U\). A scalar reading is a single final comparison of two wires. There is no separate branching operation.

## The Selector Theorem

**Exactly three flips suffice in the worst case to compute \(B(x,a)y\)** from three free inputs with no references. Joins are free. The construction also works when the arguments themselves are computed.

Put \(J_v(s)=s+\tau_v(s)=B(s,v)v\). Use the three gates
\[
 u=J_x(a),\qquad v=J_{a+y}(u),\qquad
 \boxed{J_{y+v}(u)+v=B(x,a)y.}
\]
Indeed \(p=B(x,a)\) gives \(u=px\) and \(pv=v\). Since \(B(u,v)=B(u,a+y)^2=B(u,a+y)\), the last gate fires with bit \(B(u,y+v)=B(u,a)=p\). Its extra summand \(pv\) cancels \(v\).

**Sharpness by finite exhaustion.** Restrict the inputs to any symplectic plane. A wire now has a truth table on 64 triples. Let \(L\) contain the eight joins of the input projections, including zero. For each \(e,f\in L\) set \(D=L+\langle J_e(f)\rangle\). For each \(c,h\in D\) test whether the target truth table belongs to \(D+\langle J_c(h)\rangle\). These spaces include all intermediate joins and both orders of the gate arguments. A flip and a \(J\) gate generate the same span given their arguments. The [exact replay](gram.py) checks all \(8^2\,16^2=16{,}384\) choices with repetitions and finds no match. The restriction is valid because the plane is closed under both operations.

## The Gram Theorem

Set \(V=U\oplus\mathbb F_2^m\), \(n=\dim V\) and
\[
 E_X(u,c)=u+\sum_i c_i x_i,\qquad
 G_X(v,w)=B(E_Xv,E_Xw).
\]
In a basis of \(U\) followed by the input slots, \(G_X\) lists all pair comparisons including those against references. Call the set of realized forms \(\mathcal G\). A fiber consists of the tuples with a specified form.

**The executable vector functions are exactly**
\[
 \boxed{f(X)=E_X F(G_X),\qquad F:\mathcal G\to V\ \text{arbitrary}.}
\]
Several outputs admit independent choices of \(F\). With one input the variable part of \(G_X\) is just \(B(x,\cdot)|_U\).

Every initial wire has fixed coefficients in \(V\). Joins add coefficients. For wires with coefficients \(v,w\) at \(G\), a flip of the second in the first direction changes \(w\) to \(w+G(w,v)v\). This proves necessity by induction.

Conversely each \(E_Xv\) is a join. For a desired matrix \(G\), start with \(E_X F(G)\). For every upper triangular entry above the diagonal, apply the selector with the two corresponding basis wires to retain the current value on a one. To retain it on a zero, join the selected value back to the previous wire. The result survives exactly on \(G_X=G\). Join the results for all \(G\). These masks work even when the evaluated vectors are dependent or the entire form vanishes.

## The Reading Theorem

**A scalar reading realizes precisely the Boolean functions of \(G_X\) that vanish at the zero form if it occurs.** If the final detector is a prescribed \(u\in U\), the required vanishing set is instead all \(G\) with \(u\in\operatorname{rad}G\).

Necessity follows from the coefficient formula. On each form where the desired bit is one, choose two vectors paired to one, or a single vector paired to one against the prescribed detector. Use zero elsewhere. The Gram Theorem compiles the chosen wires simultaneously. In particular \(B(x,a)B(y,b)\) is read by comparing the selector output \(B(x,a)y\) with \(b\), with no additional reference.

Distinct forms are separated by one basis comparison. Equality of forms can hide linear dependence. With \(U=0\) in dimension four, choose independent perpendicular \(a,b\). The pairs \((a,a)\) and \((a,b)\) have zero Gram form. Joining the inputs gives zero for one pair and a nonzero vector for the other, yet no internal reading separates them.

## The Realization Theorem

For any alternating form \(G\) on \(V\) extending \(B|_U\), write
\[
 R=\operatorname{rad}G,\quad T=R\cap U,\quad
 g=\operatorname{rank}G,\quad t=\dim T.
\]
Then
\[
 \boxed{G\in\mathcal G\quad\Longleftrightarrow\quad g+2t\le d.}
\]
On this fiber the actual kernels \(K=\ker E_X\) are precisely
\[
 K\le R,\qquad K\cap U=0,\qquad
 g+2(\dim R-\dim K)\le d.
\]
Two tuples are related by a symplectic automorphism fixing every reference exactly when their forms and kernels coincide.

**Proof.** The kernel lies in \(R\) and misses \(U\). The quotient \(V/K\) splits as a nondegenerate space of dimension \(g\) and a radical \(R/K\). In any embedding of this quotient into \(W\), the radical must be isotropic inside the nondegenerate orthogonal complement of dimension \(d-g\). Hence its dimension is at most \((d-g)/2\).

Conversely, embed the nondegenerate part using \(g/2\) symplectic pairs in \(W\). Map a basis of \(R/K\) to one vector from each of as many unused pairs. The resulting copy of \(U\) can be carried to the prescribed one by an ambient symplectic automorphism. To see this extension fact, in each of two isometric subspaces take matching symplectic bases of a nondegenerate complement to the radical, then matching bases of the radical. In the orthogonal complements of the first pairs, give each radical basis vector a partner paired to one with it and to zero with the remaining radical vectors. Nondegeneracy solves these independent linear equations. Remove each completed pair orthogonally and continue. Complete both bases and match them. This extends the given isometry, even on degenerate subspaces.

After aligning \(U\), the images of the free slots supply \(X\). The smallest possible \(\dim(R/K)\) is \(t\), attained by a complement of \(T\) in \(R\). This proves the first test. For equal \(G,K\), the map \(E_Xv\mapsto E_Yv\) is a well-defined isometry fixing \(U\), so the same extension argument proves the orbit assertion. The converse is immediate.

## The Collapse Theorem

The ambiguity in the coefficients of a function on the **whole** fiber is
\[
 I_G=\bigcap_{G_X=G}\ker E_X=
 \begin{cases}
 R&g=d,\\
 0&g<d.
 \end{cases}
\]
Consequently the number of distinct executable single-output vector functions is
\[
 \boxed{2^{\sum_{G\in\mathcal G}\dim(V/I_G)}}.
\]
The exponent contributed by one form is \(d\) at full ambient rank and \(n\) otherwise.

At \(g=d\) the only possible kernel is \(R\). Otherwise \(d-g\ge2\). A nonzero element of \(T\) is never killed. Given \(z\in R\setminus T\) with \(t>0\), choose a complement of \(T\) containing \(z\), then replace that basis element by \(z+t_0\) for some nonzero \(t_0\in T\). This gives an admissible complement missing \(z\). When \(t=0\), a hyperplane of \(R\) missing \(z\) is admissible. This proves the intersection formula. Two coefficients agree throughout the fiber precisely when they differ by an element of \(I_G\). Choices on distinct fibers are independent.

## The Composition Theorem

For an \(m\)-output operation, choose a linear map \(A_G:V\to V\) fixing \(U\) pointwise on each realized form. Its input-slot columns are the output coefficients. Writing \(Y\) for the result,
\[
 E_Y=E_XA_G,\qquad H=G_Y=A_G^*G,\qquad
 \ker E_Y=A_G^{-1}(\ker E_X),
\]
where \(A^*G(v,w)=G(Av,Aw)\). Every such assignment is executable. Following it by an operation \(C\) gives the coefficient map \(A_G C_H\).

**The operation permutes \(W^m\) exactly when the form map \(G\mapsto H\) permutes \(\mathcal G\) and each \(A_G\) admits an invertible representative fixing \(U\)**. Representatives may differ by maps into \(I_G\) vanishing on \(U\). Two forms can trade places exactly when they have the same rank and the same actual subspace \(R\cap U\).

Indeed a permutation is onto, so its map on the finite set of forms is onto and bijective. Rank cannot increase under pullback, hence stays fixed on each cycle. Raise the operation to its finite order. The coefficient product around the resulting closed path is the identity modulo \(I_G\). When \(g<d\) it is the identity, so each factor is invertible.

At \(g=d\), equality of ranks means that \(A_G\) followed by projection to \(V/R_G\) is onto, where \(R_G=\operatorname{rad}G\). Its kernel is \(R_H\), by nondegeneracy of the quotient. Thus it induces an isomorphism \(V/R_H\to V/R_G\). Both radicals miss \(U\). Choose complements to them containing \(U\), lift the quotient map between these complements and match the radicals by any isomorphism. The result fixes \(U\) and differs from \(A_G\) only by values in \(R_G=I_G\). In the converse direction, use the inverse representatives on the permuted fibers.

An invertible representative carries \(R_H\) onto \(R_G\) and fixes \(U\), proving the necessary condition for trading forms. Conversely, let the ranks agree and \(T=R_H\cap U=R_G\cap U\). Matching the copies of \(U/T\) in the two nondegenerate quotients extends to an isometry of the quotients by the basis argument above. Lift using complements containing a common complement of \(T\) in \(U\). Match the radicals fixing \(T\). This gives the required invertible maps in both directions. Use the identity on all other fibers.

## The Four Samples Theorem

**A function \(f:W^m\to W\) is executable if and only if every set of at most four tuples admits one expression agreeing with \(f\) on that set.** The expression may vary between sets. The bound four is sharp.

There is a sharper test within each Gram fiber. Put \(w=(d-g)/2\) and \(z=\dim R-t\). The following sample sizes suffice. Each exceptional bound is necessary in its indicated case.

| Condition | Samples |
| --- | ---: |
| \(w=1,\ t=1,\ z\ge2\) | 4 |
| \(w=1,\ t=0,\ z\ge2\) | 3 |
| All other cases | 2 |

**Proof.** On one fiber each sample asks for a coefficient \(v\) satisfying \(E_Xv=f(X)\). A single-sample fit gives a solution \(v_X\), with all solutions \(v_X+K_X\), \(K_X=\ker E_X\). For a linear functional \(\ell\) on \(V\) killing some \(K_X\), define \(b(\ell)=\ell(v_X)\). Pairwise agreement makes this independent of the chosen sample. It suffices to extend \(b\) to a linear functional on \(V^*\). It then equals evaluation at a common \(v\in V\), and \(v-v_X\) lies in every functional kernel containing \(K_X\), hence in \(K_X\). The Gram Theorem combines the resulting coefficients.

Call a list of functionals available together if some \(K_X\) is killed by the entire list. Stack the list as rows of \(L\). By the Realization Theorem this holds exactly when
\[
 t+\operatorname{rank}(L|_R)-\operatorname{rank}(L|_T)\le w.
\]
Indeed the largest possible dimension of a subspace of \(R\cap\ker L\) disjoint from \(T\) is \(\dim(R\cap\ker L)-\dim(T\cap\ker L)\). The values of \(b\) are linear on any jointly available span. Also, an additive relation among at most \(k\) individually available functionals holds for their values whenever \(k\)-sample agreement is assumed. Take one sample per functional and a common fit.

If \(w=0\), all kernels equal \(R\), so pairwise agreement suffices. If \(w>t\), all functionals are available and triples force linearity. Pairs already suffice when \(w\ge t+2\), since any two functionals are then available together. When \(w=t+1\) and \(t>0\), the same holds for two functionals if at least one is nonzero on \(T\). To prove additivity for two vanishing on \(T\), add an auxiliary functional nonzero on \(T\) to the first, apply additivity with the second, then cancel the auxiliary functional by additivity again. When \(w=1,t=0,z\le1\), the zero kernel is available.

It remains to consider \(w=t>0\). The available functionals are those nonzero on \(T\) and those vanishing on \(R\). For \(\delta\) vanishing on \(T\), define
\[
 \widehat b(\delta)=b(\ell)+b(\ell+\delta)
 \quad\text{using any }\ell\text{ nonzero on }T.
\]
Four-sample agreement makes this independent of \(\ell\), since two such pairs have the same sum. In fact pairwise agreement suffices if \(t\ge2\). For \(\ell,\ell'\) with independent restrictions to \(T\), both pairs \((\ell,\ell')\) and \((\ell+\delta,\ell'+\delta)\) are jointly available and have the same sum. For equal nonzero restrictions use a third independent restriction as an intermediary. If \(t=1,z\le1\), there are at most two possible kernels, the complements of \(T\) in \(R\), and pairwise agreement suffices directly.

The definition agrees with \(b\) when \(\delta\) vanishes on \(R\), by joint availability with \(\ell\). Successive differences telescope, so \(\widehat b\) is additive on the annihilator of \(T\). Keep \(b\) unchanged elsewhere. Mixed sums are additive by the definition. Two nonzero restrictions to \(T\) are either equal, when the difference formula applies, or independent, when the pair is jointly available. This proves linearity everywhere.

**Sharp examples.** Write \(R=T\oplus Z\) and choose independent \(r,s\in Z\). When \(w=t=1\), identify \(T\) with \(\mathbb F_2\) by a generator \(a\). Each kernel is the graph of some \(\phi:Z\to\mathbb F_2\), with graph vectors \(v+\phi(v)a\). Prescribe the output \(\phi(r)\phi(s)a\). A common coefficient would have to lie in \(R\), by reduction modulo \(R\). Its values would therefore be affine in \(\phi\). Any three distinct points of a binary vector space admit arbitrary affine values, but this product fails the four-point parallelogram identity. The smallest instance has \(d=2,\ U=\langle a\rangle,\ m=2,\ G=0\). On \((ia,ja)\) it asks for \(ij a\).

When \(w=1,t=0\), the kernels are \(R\) and the hyperplanes \(\ker\phi\) in \(R\) for nonzero \(\phi\in R^*\). Prescribe zero for kernel \(R\). For each hyperplane choose \(v_\phi\in R\) with \(\phi(v_\phi)=\phi(r)\phi(s)\) and prescribe \(E_Xv_\phi\) on its samples. Any two distinct nonzero functionals are independent, so any two constraints fit. The desired values violate additivity at the two coordinate functionals dual to \(r,s\) and their sum. Both examples extend by zero to every other fiber.

## The Tuple Swap Theorem

Take distinct lists \(X,Y\in W^m\). A transposition exchanges **just these two lists** and fixes all others. It can be executed with a proper reference space exactly when there are a nonzero \(z\in W\) and a nonzero binary list \(\delta\) such that
\[
 y_i=x_i+\delta_i z,\qquad \alpha_i=B(x_i,z),
 \qquad
 \boxed{\delta=\alpha\quad\text{or}\quad(\alpha=0\ \text{and}\ m\le2).}
\]
The only possible proper space is \(U=z^\perp\). Thus the minimum reference dimension is \(d-1\) in these cases and \(d\) otherwise. With all references, every tuple has a distinct Gram form and arbitrary outputs are available.

**Necessity.** Suppose \(U\) is proper and write \(K=U^\perp\). For every \(v\in K\), the simultaneous flip \(\tau_v\) on all slots fixes the references and preserves the form. It therefore commutes with every tuple operation, by induction on expressions. In particular it preserves the two-element support of the transposition.

If some \(\tau_v\) exchanges the endpoints, the nonzero differences \(y_i+x_i\) all equal \(v\). Every other nonzero \(w\in K\) must fix both endpoints under \(\tau_w\), since an exchange along \(w\) would have a different nonzero difference. If \(\dim K>1\), choose \(w\notin\{0,v\}\) in \(K\). Both \(w\) and \(w+v\) would pair to zero with every \(x_i\), forcing the same for \(v\). This contradicts the exchange. Thus \(K=\langle v\rangle\), giving the first case with \(z=v\).

Otherwise every such flip fixes both endpoints individually. Then \(X,Y\in U^m\). For any \(v\in K\), the list \((x_1+v,x_2,\ldots,x_m)\) shares the form of \(X\). If \(\dim K>1\), choose a nonzero \(v\) different from one nonzero component of \(Y-X\). This modified list differs from both endpoints, hence must be fixed. The two lists with form \(G_X\) use the same coefficient matrix. Their outputs can therefore differ only by multiples of \(v\) in each slot. Their actual outputs are \(Y\) and the modified list, contradicting the choice of \(v\).

Now \(K=\langle z\rangle\), \(U=z^\perp\), and \(z\in U\). For any \(X\), agreement on reference comparisons forces the same-form candidates to be \(X+\epsilon z\), meaning slotwise addition of \(\epsilon_i z\). Pair comparisons require precisely
\[
 \alpha_i\epsilon_j+\alpha_j\epsilon_i=0\quad\text{for all }i,j.
\]
In the fixed-endpoint case \(\alpha=0\), so this fiber is a cube of \(2^m\) points. It contains \(Y\), since otherwise another point of the fiber is fixed and the entire fiber must keep its form. On the cube the coefficient formula is affine in \(\epsilon\). A nonidentity affine map fixes at most half the points, since its fixed set is empty or a proper affine subspace. Moving just two therefore requires \(m\le2\).

**Sufficiency.** If \(\alpha\ne0\), the displayed equations force \(\epsilon=0\) or \(\alpha\). Thus the first case has exactly the two desired lists in its fiber. Add \(\alpha z\) there and leave all other fibers unchanged.

When \(\alpha=0\) and \(m=1\), add \(z\) on that fiber. When \(m=2\), take a nonzero linear functional \(\lambda\) on the binary square with kernel \(\{0,\delta\}\). On that cube apply
\[
 \epsilon\longmapsto\epsilon+(1+\lambda(\epsilon))\delta .
\]
Only \(0,\delta\) move. For a running input \(Z\) in the cube, the wires \(Z_i+x_i=\epsilon_i z\) are available because \(x_i\in U\). Joins with \(z\) implement the required affine expression. The Gram Theorem confines each construction to its chosen fiber.

### Replay

Run **python3 gram.py** to repeat the [finite checks](gram.log). The [compiler](gram.py) represents each join by a bit mask over input and previously computed wires. Its generated circuits use only joins and flips. For tuple swaps the checker independently enumerates all one-slot displacement functions supported on one or two points of each fiber. It includes possible exchanges across different fibers and checks every reference subspace for \(d=2,4\) and \(m=1,2,3\). The general bounds follow from the arguments above.
