# The third product cannot unlock the bank through a cubic

[Report 24](README.md) · [Checker](support/cubics.py) · [Exact counts](support/cubics.log) · [Quartic case](support/Bounds.md)

## 1. A finite obstruction at all later depths

Here $A$ is the span of the constant and the nine raw window bits. Let $\partial$ add the values at the two phases $u,u+256$. The target $W=A+\ker\partial$ has dimension 265. Rank is binary throughout. If 257 products suffice, at most two independent dimensions outside $W$ are available. We can omit any step already in the bank, using an XOR instead. Thus if the first two products $p,q$ have independent images modulo $W$, every later product must lie in $W+\langle p,q\rangle$.

The [checker](support/cubics.py) uses truth vectors from the actual 512-bit word. On the 45 linear and quadratic square-free monomials $\partial$ is injective. On the 129 nonconstant monomials of degree at most three its kernel has dimension four. A nonconstant invariant, up to a constant, from this kernel has cubic top part with support dimension five (seven cases) or six (eight cases).

For clarity, the degree-$d$ part transforms as an exterior $d$-form under linear substitution. Any repeated variable lowers the square-free degree, and the determinant signs coincide in characteristic two. To find the least linear space supporting this form, contract with all coordinate $(d-1)$-tuples and take the span of the resulting linear forms. Every supporting space contains these contractions. Conversely in a basis extending their span no exterior coefficient can use a further variable, as contraction by the other indices would detect it. The same procedure at degree two gives the polar matrix rank.

Modulo affine functions the first product is a product of two linear forms. The second can involve the first, but its cubic top part is then a single exterior triple of support at most three. So no nontrivial combination of the first two independent gates and $A$ is invariant beyond constants. This proves the premise concerning $p,q$. The next new gate plus a combination of $p,q,A$ must yield a nonconstant invariant $h$ of degree three or four. We analyze degree three here.

## 2. Three products in normal form

By affine changes of operands we may put $p=ab$ and $q=cd$ or $q=(p+c)d$, with $a,b,c,d$ linear. Indeed if both factors involve $p$, add one to the other, which changes the product by an available factor since bits square to themselves. Remove constants by adding earlier rows. If $d$ is in the span of $a,b$, $pd$ is zero or $p$ and the independent form $q=cd$ suffices.

If $q$ occurs only as an additive correction to the third product, its possible cubic contribution and that of the third product sum to a single exterior triple with the two factors of $p$ in common. This was excluded. Otherwise eliminate $q$ from one operand, then absorb any additive $q$ correction into the other operand's constant. Modulo affine terms we obtain
$$
 h=(q+\alpha p+e)(\beta p+f)+\nu p
$$
for affine $e,f$ and bits $\alpha,\beta,\nu$.

* If $\beta=0$ and $q=(p+c)d$ with $a,b,d$ independent, the degree-four part is $a\wedge b\wedge d\wedge f_{\rm lin}$. Its vanishing puts $f_{\rm lin}$ in their span. The cubic support is then contained in $\langle a,b,c,d\rangle$, impossible.
* If $\beta=0$ and $q=cd$, cubic support at least five requires $\alpha=1$ and independence of $a,b,c,d,f_{\rm lin}$. Slicing at $f=0,1$ gives either a rank-zero and a rank-four quadratic, or two rank-two quadratics, one from $p$ and one from $q$. The order of the slices may be reversed.
* If $\beta=1$, absorb $\alpha p$ by changing $e$ by $\alpha f$ and correcting linear terms and $\nu p$, using $p^2=p$. Absorb the remaining $\nu p$ by changing the constant of $e$. When $q=(p+c)d$, the identity $(p+f)p=(p+f)(1+f)$ changes the **output formula** to $(p+f)(q'+e)$ with $q'=d(c+1+f)$. This step does not replace the stored $q$. For $q=cd$ put $q'=q$. If the two quadratic planes of $p,q'$ coincide, or one degenerates, the cubic support is at most three. If disjoint there is a nonzero quartic. Thus they intersect on a line with nonzero linear form $u$. Modulo affine terms we can write $p=u a'$, $q'=u b'$, absorbing affine residues into $e,f$. On each slice of $u$ the output is one product of affine forms up to affine terms. Both polar ranks are at most two. Moreover, up to affine terms the whole function depends on at most **five** independent linear readings $u,a',b',e_{\rm lin},f_{\rm lin}$.

## 3. Exhaustion and the final obstruction

Only top support five remains. For each of those seven invariants, scan all 511 nonzero normals. On each of the two parallel hyperplanes solve for a pivot bit and compute the square-free coefficients by binary Möbius inversion. The pairs with both restrictions quadratic or lower are as follows. The last dimension counts required linear readings up to affine terms. It is the codimension of the directions $v$ for which $h(x+v)+h(x)$ is constant in $x$. This is necessary since every common kernel direction of a presentation has this property. Sufficiency follows by subtracting an affine form matching these constant derivatives, which are linear on their subspace.

| Slice ranks | Essential dimension | Number |
| --- | --- | --- |
| 2 and 2 | 6 | 2 |
| 4 and 4 | 5 | 1 |
| 4 and 6 | 8 | 1 |
| 6 and 4 | 8 | 3 |

This excludes the entire $\beta=1$ case, including chained second products. For $\beta=0$ only the two rank-two pairs survive. Their normals are 255 and 510 in the raw low-bit-first convention. The two restricted quadratic planes are forced by their polar matrices. Lift each basis vector of each plane freely by the normal, giving $4\cdot4=16$ choices per normal. A basis change in a plane leaves its product unchanged modulo linear functions. Interchanging the planes does not change the joint bank. We have at most 32 banks $B=A+\langle p,q,h\rangle$.

For each, take its twelve nonconstant basis columns $x_i$. Modulo $B$, all products have the form $\sum_{i<j} r_{ij}x_ix_j$ where the alternating matrix $r$ is the exterior product of the two coefficient vectors. It is zero or has rank two. To be admissible with no further excess the image under $\partial$ must lie in $\partial B$. Compute the kernel of this condition by adjoining $\partial x_i$ to the list of pair columns and projecting relations onto the pair slots. Its dimension is nine in every bank. Test all 511 nonzero masks. Every rank-two mask gives a column already in $B$. Products with constants or equal indices add only old rows. Thus **no fourth product can enlarge any of these banks** within the allowed span. This exclusion applies to circuits of arbitrary depth.
