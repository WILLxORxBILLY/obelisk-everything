# Two families in one register

Here a family means all independently chosen translations of each fiber. Costs count symplectic binary cells, and the original probe space remains an orthogonal summand as in [the composition proof](space.md).

## The Joint Register Theorem

Let \(d=2k\ge4,\ m=2^k,\ n=m^2\). Give the machine **both** complementary Lagrangian families. Either family alone takes \(k+m/2\) cells for correctness on the code, or \(k+m\) for the group law everywhere. Together the two minima coincide at
\[
 \boxed{\quad k+\frac{n}{2}\quad}.
\]
Each family has \(m\) fibers of \(m\) addresses. The first compiles by remembering a fiber. The joint lower bound is indexed by **all addresses**.

The argument works for any address group containing the alternating group, including the group of all transpositions. For these two families a chosen row translation and a chosen column translation meet at just one point. Their commutator is a 3-cycle. The [corner argument](sight.md) gives the alternating group. Thus any two ordered distinct addresses can be taken to any other such pair.

Let \(i(x)\) denote the code. Invariance under all program words forces its off-diagonal pairings to be a single bit \(\alpha\). A relation among code vectors stays a relation under every even permutation. If its coefficients are nonconstant, cycle three indices on which they are nonconstant and add back the original relation. Exactly two coefficients remain. This contradicts the distinct readouts. The space of relations thus has dimension at most one.

* If \(\alpha=0\), the code span is isotropic of dimension at least \(n-1\). That requires ambient dimension at least \(2(n-1)\ge n+d\).
* If \(\alpha=1\), write \(i(x)=(x,h_x)\) in the orthogonal splitting. Let \(P_{xy}=B(x,y)\), let \(J\) be all ones, and let \(I\) be the identity. The hidden Gram matrix is \(K=I+J+P\). We have \(J^2=JP=PJ=P^2=0\). For \(P^2\), sum the product of two linear forms over all addresses. The possible weights are \(0,n/2,n/4\), all even. Hence \(K^2=I\) and the hidden space needs dimension at least \(n\).

To attain the bound, use a hidden basis \(h_x\) of size \(n\) with alternating form \(K\). The code has Gram \(I+J\), itself its own inverse. Thus its span is nondegenerate with the code as basis. Permute this basis and fix its orthogonal complement. Every permutation acts symplectically and the lifts multiply exactly. In particular the two locally invisible families attain the joint bound even with the stronger group law.

One consequence for a fixed native register is quantitative. For \(k=4\) each family fits in 12 cells on the code or 20 cells with the full law. Sharing one encoding that supports both takes **132**. This compares static linear implementations. It does not bound the size of nonlinear circuits that can recompute their controls.

## The Comparison Repair Theorem

There is a cheaper task one might confuse with composition. Given a **single** prescribed \(g\), append labels \(h_x\) to its outputs to restore the original pairings:
\[
 B(gx,gy)+\omega(h_x,h_y)=B(x,y).
\]
The minimum extra cells equal half the binary rank of the defect matrix \(\Delta_{xy}=B(gx,gy)+B(x,y)\). Necessity is the Gram rank bound. Sufficiency follows by taking the vector space on formal generators indexed by addresses with this alternating form, then quotienting by its radical. The images of the generators supply exactly the labels.

For a translation family write \(f=\sum_i f_i u_i\) in a basis of \(R\), and \(\ell_i(x)=B(u_i,x)\). Because \(R\) is totally isotropic,
\[
 \Delta=\sum_{i=1}^k (f_i\ell_i^T+\ell_i f_i^T).
\]
Here each \(f_i\) is a column on the addresses, constant within fibers. Thus at most \(k\) extra cells suffice, and \(k\) are sometimes necessary. The \(\ell_i\) are independent on the quotient. Since \(m\ge2k\), extend them by \(k\) independent columns on the quotient and take these as the \(f_i\). The displayed matrix is then a full-column-rank matrix times a nondegenerate alternating matrix times its transpose, of rank \(2k\).

A single transposition uses **exactly one** such cell. Put \(z\) equal to the address difference, and \(f\) equal to the indicator of the pair. The two columns \(f,B(z,-)\) are independent by their weights \(2,n/2\). These repair labels need not carry any common group action. Conversely if an encoder itself preserves the original pairings and a symplectic map carries its labels to the permuted labels, the defect must be zero. Nonlinear permutations require an explicit distinction between reading the original address and preserving the full encoded pairing.

