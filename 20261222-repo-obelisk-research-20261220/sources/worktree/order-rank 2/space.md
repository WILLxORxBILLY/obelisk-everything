# What an identity costs

Take a binary comparison space \(W\) of even rank \(d\ge4\) with nondegenerate alternating form \(B\). A **cell** is two binary dimensions paired to one another. Choose a nonzero totally isotropic subspace \(R\) of dimension \(k\). Thus \(1\le k\le d/2\). There are
\[
  m=|W/R|=2^{d-k}
\]
fibers. Allow all permutations \(g_f(x)=x+f(x+R)\), for arbitrary functions \(f:W/R\to R\). A program can independently translate each fiber. Every comparison with a reference in \(R^\perp\) stays fixed. Conversely the one-input masks in [the term calculus](gram.md) realize these operations with that stock. We assume that this whole family must be supported in one register. A single specified operation can be much cheaper.

## The Composition Gap Theorem

Encode each address once, possibly nonlinearly, as \(i(x)\) in a binary symplectic space \(E\) with form \(\omega\). Require an orthogonal summand \(W\) with projection \(\pi\) satisfying \(\pi i(x)=x\). This keeps every original comparison probe available, with the original pairings between probes. Equivalently, the adjoint \(\pi^\dagger\), defined by \(\omega(v,\pi^\dagger u)=B(\pi v,u)\), satisfies \(\pi\pi^\dagger=I\). Indeed its image is then a symplectic copy of \(W\) with orthogonal complement \(\ker\pi\).

Each command has a linear symplectic lift \(T_f\) on \(E\) satisfying \(T_f i(x)=i(g_f x)\). This already makes **every word** work on every address. In the stronger contract require \(T_fT_g=T_{f+g}\) on **all** of \(E\). This forces \(T_0=I\) and removes every trace of an identity word, even on additional test vectors.

| Minimum total cells | One direction, \(k=1\) | Two or more directions, \(k\ge2\) |
|---|---:|---:|
| Correct on encoded addresses | \(m/2+1\) | \(m/2+k\) |
| Same group law on the whole register | \(m/2+1\) | \(m+k\) |

Subtract \(d/2\) for additional cells. No assumptions of an affine encoder, independent tags, a basis indexed by addresses, or an action on unused dimensions enter the lower bounds. Only the second line requires a group action there.

### The common lower bound

Write \(s_b=i(x_b)\) for one chosen address in each fiber \(b\). Let \(S\) span the code, \(V_b\) span all differences of labels in fiber \(b\), and \(V=\sum_b V_b\). Put
\[
 V_0=V\cap S^\perp,\qquad l=\dim V_0,\qquad t_b=\dim V_b/(V_b\cap V_0).
\]

1. **There are \(m\) independent representatives modulo \(V\).** Apply \(T_f-I\) to a proposed relation and then project by \(\pi\). When \(f\) translates only fiber \(b\) by a nonzero \(u\), the result on \(s_b\) is \(u\). It vanishes on every other representative and on every same-fiber difference. This forces each coefficient to vanish.
2. **The active parts of different fibers are independent.** A translation within \(b\) fixes every label in the other fibers. Invariance of \(\omega\) gives \(V_b\perp i(x)\) for every \(x\) outside \(b\). If \(\sum v_b\in V_0\), pairing with the labels of \(b\) forces \(v_b\) itself into \(V_0\). Hence \(\dim V=l+\sum t_b\). Since \(\pi V_b=R\), each \(t_b\ge k-l\).
3. **The silent part needs partners.** Since \(V_0\subseteq S^\perp\), nondegeneracy gives
\[
 \dim E\ \ge\ \dim S+l=m+2l+\sum_b t_b\ \ge\ m+2k .
\]
For \(l<k\) the last step uses \(m\ge2\). In our range \(m>2\), equality forces \(l=k,\ V=V_0,\ S=V^\perp\), and \(\pi:V\to R\) is an isomorphism. In particular **every** optimal code has the same difference vector for a given displacement in every fiber.

### Attaining the common bound

Choose coordinates \(x=(a,b)\) with \(a\in R\) and \(b\) in a complement, used only to write the construction. Arrange \(b\) as the \(k\) mates of the \(a\) coordinates and \(d-2k\) further paired coordinates. This is possible by successively choosing a mate for each independent isotropic vector and removing the resulting plane. Let \(Y\) have basis \(e_b\) indexed by fibers, \(L e_b=b\). In the following matrices the asterisk on a space denotes its linear dual.

Use \(E=R\oplus R^*\oplus Y\), with the first two summands paired naturally and \(Y\) symplectic of dimension \(m\). Write \(J\) for the inverse form matrix on \(Y\), so \(J\) is the pairing on covectors. Choose \(J\) to satisfy
\[
 L J L^T=0_k\oplus B_{\rm rest}^{-1}.
\]
The rows of \(L\) are independent. On their span specify just these pairings, give each of the \(k\) radical rows a fresh mate, and pair the remaining basis vectors. This fits because \(m\ge d\) and the surplus dimension is even. Then
\[
 i(a,b)=(a,0,e_b),\qquad \pi(a,t,y)=(a,t+(Ly)_{\rm mates},(Ly)_{\rm rest}).
\]
The displayed identity is precisely the missing block of \(\pi\pi^\dagger=I\).

Let \(F e_b=f(b)\). Choose any \(C\) with \(C+C^T=FJF^T\), for instance its strict upper triangular part since the diagonal is zero. Set
\[
 T_{F,C}(a,t,y)=(a+Fy+Ct,\ t,\ y+JF^Tt).
\]
Expanding the form cancels the cross terms in \(y,t\). The remaining extra form in \(t,t'\) has matrix \(C+C^T+FJF^T=0\). On labels these maps add exactly \(f(b)\).

For \(k=1\) take \(C(F)\) to be a quadratic refinement of \(FJG^T\), for example \(\sum_{p<q}J_{pq}F_pF_q\). Its polarization gives \(C(F+G)=C(F)+C(G)+FJG^T\). Direct multiplication gives the full group law, settling both minima in this case.

### Why two directions force extra space

Assume the full group law and \(k\ge2\). Let \(u_1,u_2\) be independent displacements, and choose probes \(p_1,p_2\in E\) reading linear coordinates of \(\pi\) dual to them. For each elementary translation of one fiber by one of the two displacements put \(D=T-I\). All these operators commute and are self-adjoint since the lifts are symplectic involutions.

Give \(E\oplus E\) the nondegenerate alternating form
\[
 [(x,y),(x',y')]=\omega(x,y')+\omega(y,x').
\]
The \(2m\) vectors \((Dp_1,Dp_2)\) are mutually orthogonal. For operators \(D,D'\) the cross pairing is
\[
 \omega(p_1,DD'p_2)+\omega(p_1,D'Dp_2)=0 .
\]
Their pairings in each component against \(s_c\) form the \(2m\) distinct unit rows, because \(\pi D s_c\) is precisely the selected displacement on the selected fiber. Both components annihilate \(V\) since \(\pi D V=0\). Thus one can adjoin \(V_0\oplus V_0\) while preserving isotropy and independence. A totally isotropic subspace has dimension at most half the ambient dimension, giving
\[
 \boxed{\dim E\ge 2m+2l.}
\]
This proves the bound if \(l\ge k\). If \(l\le k-2\), the common bound before its last simplification gives \(m+2l+m(k-l)\ge 2m+2k\), using \(m\ge4\).

It remains to exclude **one missing cell**. When \(l=k-1\), any smaller even dimension must be \(2m+2k-2\). Equality forces each \(t_b=1\), and \(\pi V_0\) has dimension \(k-1\) since \(\pi V_b=R\). The form vanishes on \(V\) because different fibers are orthogonal and each contributes just one dimension modulo \(V_0\). So \(V=V^\perp\).

Choose \(r_b\in V_b\) nonzero modulo \(V_0\). Its pairing with \(s_b\) is 1 since otherwise it would annihilate \(S\). Take \(p\in W\) with \(B(p,-)\) zero on \(\pi V_0\) and nonzero on \(R\). It reads 1 on every \(\pi r_b\). Choose \(q\in R\) with \(B(p,q)=1\). As \(R\) is isotropic, \(\pi^\dagger q\in V^\perp=V\). Its coefficients on the \(r_b\) modulo \(V_0\) are the bits \(B(q,x_b)\), by pairing against \(s_b\). Consequently
\[
 1=B(p,q)=\omega(\pi^\dagger p,\pi^\dagger q)=\sum_b B(q,x_b)=0 .
\]
The last sum is a nonzero linear functional on the quotient summed over all its points, of even weight \(m/2\). This excludes the smaller dimension.

### A lift with no residual action

Use the paired spaces \(R\oplus R^*\) and \(Y\oplus Y^*\) and the same labels with zero dual components. Put
\[
 T_F(a,t,y,r)=(a+Fy,\ t,\ y,\ r+F^Tt).
\]
The two cross terms cancel. These maps add exactly and preserve the form. To keep the native readout, output \(a\), then \(t+(Ly)_{\rm mates}\), then \((Ly)_{\rm rest}\) with the following correction. In a basis of \(Y^*\) beginning with the rows of \(L\), take the first row in each remaining pair and add to the **second** output row the coordinate dual to the first row on \(r\). This puts one pairing into each required pair, preserves zero pairings elsewhere and changes no label. The total dimension is \(2m+2k\). This proves the table.

## The Missing Cell Theorem

For \(k\ge2\), retaining linear decoding \(\pi i(x)=x\) while dropping the requirement \(\pi\pi^\dagger=I\) makes the second minimum **exactly \(m+k-1\) cells**. The proof above needed native probes only in the last contradiction. To attain the smaller size, assign a paired basis \(s_b,r_b\) to each fiber and \(k-1\) more pairs \(v_j,w_j\) for \(j=2,\ldots,k\). Use
\[
 i(a,b)=s_b+a_1r_b+\sum_{j=2}^k a_j v_j .
\]
Decode \(s_b\) to the chosen representative, every \(r_b\) to \(u_1\), and \(v_j\) to \(u_j\), the displacement basis. Decode the remaining partners to zero. A command adds \(f_1(b)r_b+\sum_{j>1}f_j(b)v_j\) to \(s_b\), and adds \(\sum_b f_j(b)r_b\) to \(w_j\). It fixes all \(r_b,v_j\). These are symmetric shears from one half of a paired basis into the other. Their matrices add, and they preserve the form. The last cell in the stronger theorem pays exactly for preserving the original comparison probes.

## The Residual Register Theorem

At the smallest size correct on addresses, the minimum number of distinct full-register transformations that **act as the identity on every label**, among groups generated by the chosen lifts, is
\[
 \boxed{2^{\binom{k}{2}}.}
\]
The lost information has one independent binary coordinate for every unordered pair of translation directions.

Indeed equality in the common bound forces \(V=V_0\) of dimension \(k\), and \(S=V^\perp\). Choose the basis on \(V\) using \(\pi\), choose dual partners and let \(Y\) be the symplectic complement of those pairs. The representatives \(s_b\) project to a basis of \(Y\). Each lift fixes \(V\) pointwise and acts on \(S\) by the prescribed \(F\), because every displacement has a unique difference vector. Symplecticity then forces the displayed \(T_{F,C}\) form in this splitting. The \(V\)-components of representatives cancel from this statement.

Multiplication adds the two \(F\) matrices and adds \(C,D\) with correction \(FJG^T\). The commutator is the central shear
\[
 (a,t,y)\longmapsto (a+(FJG^T+GJF^T)t,\ t,\ y).
\]
For every pair of distinct directions choose \(F,G\) supported in those respective rows with row pairing 1 under \(J\). This gives exactly that elementary symmetric off-diagonal matrix. All such matrices are independent and invisible on labels. Conversely choose for each row \(i\) the diagonal entry \(C_{ii}\) to be a quadratic refinement evaluated on row \(F_i\). Its polarization guarantees this diagonal rule survives every product and inverse. When \(F=0\), the diagonal is zero and \(C\) is symmetric. Hence the indicated subgroup is the entire residual group for that choice.

[Explore the commutator in 3D](trace.html) · [Exact construction and tests](space.py)

