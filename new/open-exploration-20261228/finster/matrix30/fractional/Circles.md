# 205 · Exact fractional threshold and complete minimizers on four circles

[Fractional theorem 204](README.md) · [Arithmetic](check.py) · [Plate 235](../graph/atlas/235.png)

Replace each pentagon by its **entire circle**. Allow
$$ 21/5000\le b\le4/625,\qquad u_i(\phi)=\sqrt{1-b}\,e_i+\sqrt b\,v_i(\phi) $$
where $v_i$ runs around the unit circle perpendicular to the tetrahedral center. Keep $R=3/2$ and $p=n=t=1/20$. No restriction is placed on the probability along the circles. All orientations are sign-plane orientations of the actual Hermitian matrices of 204. This is an exact support calculation and a sharp test of the covering method.

## 1. A sharp threshold for the certificate

Use $z,g,a,V_*$ of 204 and set
$$
 U=1+t^2+a,\quad L_0=4(1+g),\quad
 q=\frac{U-\sqrt{U^2-2(V_*-L_0)}}{a},\qquad
 \delta=\arccos(1-q/b).
$$
With goodness defined by the optional scalar tests of 203, the **supremum of the minimum fractional costs over all finite subsets** is exactly $8\pi/\delta$. Thus 204 applies on the whole support precisely for
$$
 b\le b_c=\frac{q}{1-\cos(4\pi/5)}=\frac{4q}{5+\sqrt5}=.00443557633\ldots .
$$
At this point an ordinary cover needs twelve sets. No fractional cover of cost less than ten suffices. Coverage for all finite subsets is the criterion, independent of which probability one wishes to test.

**Proof.** The real and constant branches in 204 are valid on the whole stated parameter interval by the same endpoint comparisons. Every group here has $G=g$ and $K=V$. Thus a good set is exactly one with every weighting giving $V\ge L_0$. Testing two sites at equal weights shows that it stays on one circle and has angular diameter at most $\delta$ in the short-arc metric, by solving the quadratic in 204. We have $.00802403<q<.00802404$, hence $0<\delta<\pi$ throughout.

Conversely every arc of length $\delta$ is good. Center the arc at zero, put $p=\cos(\delta/2)$, $A=U-ab$, $B=ab$. Here $p>1/5$ and $Ap>B$. The energy kernel within the circle is
$$ f(\phi-\psi)=(A+B\cos(\phi-\psi))^2+4t^2-z^2 . $$
It is nonnegative on signed measures of total mass zero as a quadratic form by its two positive nonconstant Fourier coefficients. The equal endpoint distribution has energy $L_0$. Its potential at $\phi$ minus that at either endpoint is, with $r=\cos\phi$,
$$ (r-p)\big[2ABp+B^2\cos\delta\,(r+p)\big]\ge0 . $$
Expand any competing probability about the endpoint law to prove the claim.

Averaging the arc indicator over all shifts and rescaling gives a fractional cover costing $2\pi/\delta$ per circle. On a finite list only finitely many membership patterns occur, so the integral is a finite cover. For a lower bound, a measurable subset of angular diameter at most $\alpha<\pi$ has length at most $\alpha$. Indeed its sum with the forbidden interval $(\alpha,2\pi-\alpha)$ is disjoint from itself. Adding an open interval of length d increases length by at least d unless the circle is filled. If the sum misses a point, cut there after translating the interval to $(0,d)$, and apply the line inequality $|E+(0,d)|\ge|E|+d$ (the gaps shrink by d up to their lengths, or use compact inner approximation). This proves $2|E|+2\pi-2\alpha\le2\pi$. For a regular n-gon thicken each selected point symmetrically to an arc of length $2\pi/n$. The union has diameter at most $\delta+2\pi/n<\pi$ for large n. Thus a good set has at most $1+n\delta/(2\pi)$ vertices. Counting all four polygons gives the matching limit. At $b_c$ we have $\delta=4\pi/5$, so at least three ordinary groups per circle are necessary and three arcs suffice.

## 2. The actual optimum has no transition there

Put $D=A^2+B^2/2-z^2>0$. For circle masses $w_i$ and conditional Fourier moments $m_{ki}=E_i e^{ik\phi}$, direct independent integration yields
$$
 L_\beta=4t^2+\beta g^2+\sum_i w_i^2\left[D+2AB|m_{1i}|^2+\tfrac12 B^2|m_{2i}|^2\right].
$$
Thus the exact minimum is $4t^2+\beta g^2+D/4$. All minimizers give each circle mass $1/4$ and kill Fourier modes one and two there. Equilateral triples, regular pentagons and uniform angular measures all realize the same price. The same equations hold for the pure action by setting $\beta=0$. The minimum lies strictly above $.94$ at the crossing throughout. The change at $b_c$ belongs entirely to the conditional cover certificate. It is **not** a variational transition. The physical trace-one version follows as in 203 for a support restriction on normalized positive traces.

This is also a direct information separation. These four masses and eight complex conditional moments suffice for the supplied price when the two draws are independent. They do not specify which minimizer is present. Sharing a single point instead would give the constant self price $V_*+\beta g^2$. No shared draw or physical preparation law is inferred from the common Fourier data.
