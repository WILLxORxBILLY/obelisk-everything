# Round 5 paste (verbatim, Will, 2026-10-23; Perplexity deep research)

Prompt sent: see PACKET.md round 5.

---

**Yes. The smallest rule is obtained by adjoining an apex-centered spherical sector to \(K\), taking their convex hull, and retaining the part outside the cone.**

I read rotational symmetry literally: each \(W(p)\) is invariant under axial rotations. Since the rule is defined only for cells, statements involving \(W(q)\) are understood for cells \(q\); if the cone itself is meant to be included in every drawing, omit the final "retain the outside part" step.

## Explicit construction

For any point \(x\), write
\[
t_x=1-z_x,\qquad r_x=\sqrt{x_1^2+x_2^2}.
\]
Thus \(K=\{0\le t\le1,\ r\le t\}\). For a cell \(p\), put
\[
R_p=\sqrt{r_p^2+t_p^2}=|p-A|,
\qquad
\Theta_p=\arctan(r_p/t_p).
\]

Define the **solid spherical sector**
\[
E(p)=
\left\{x:
0\le t_x\le1,\quad
r_x\le \frac{r_p}{t_p}t_x,\quad
r_x^2+t_x^2\le R_p^2
\right\}.
\]
In words: take every ray making no greater angle with the downward axis than \(Ap\), and follow it no farther than \(p\)'s distance from \(A\), stopping at the floor.

The answer is
\[
\boxed{
H(p)=\operatorname{conv}\bigl(K\cup E(p)\bigr),
\qquad
W_{\min}(p)=H(p)\cap\{r\ge t\}.
}
\]
Both \(K\) and \(E(p)\) are convex, so \(H(p)\) consists of the straight segments joining their points.[1]

## Why it satisfies the properties

The main geometric fact is:

> If \(q\in H(p)\), then \(E(q)\subseteq H(p)\).

Here is a direct verification. Work in a vertical meridian, using coordinates \((r,t)\), and set
\[
B=(1,1),\qquad P=(r_p,t_p),\qquad R=|P|.
\]
Only the sector outside \(K\), between angles \(\pi/4\) and \(\Theta_p\), needs checking.

- **If \(R\ge\sqrt2\):** \(K\subseteq E(p)\), so \(H(p)=E(p)\). Its radial bound is the constant \(R\), subject to the floor.
- **If \(R<\sqrt2\) and \(P\cdot B\ge R^2\):** the outer meridian boundary is the segment \(BP\). Distance from \(A\) decreases along this segment from \(B\) to \(P\), because the derivative of squared distance at \(P\) has sign \(R^2-P\cdot B\le0\).
- **If \(R<\sqrt2\) and \(P\cdot B<R^2\):** the boundary runs from \(B\) along a tangent to the circle of radius \(R\), then along that circle to \(P\). Distance decreases along the tangent and stays constant along the arc.

Consequently, turning a ray toward the downward axis never decreases the available radial bound, provided the point remains above the floor. This proves the fact.

Now, if \(q\) is a cell in \(W_{\min}(p)\), the fact gives
\[
H(q)=\operatorname{conv}(K\cup E(q))\subseteq H(p),
\]
and hence \(W_{\min}(q)\subseteq W_{\min}(p)\): **heredity holds**. Property 1 follows immediately, since \(H(p)\) contains every segment from \(p\) to \(K\).

For Property 2, the direction of \(Ap\) belonging to the fan of \(q\) implies
\[
\Theta_p\le\Theta_q.
\]
Together with \(R_p\le R_q\), this gives \(E(p)\subseteq E(q)\), and therefore
\[
W_{\min}(p)\subseteq W_{\min}(q).
\]
Closedness, axial symmetry, the height restriction, and containment of \(p\) follow directly from the construction.

## Why it is smallest

Let \(V\) be any competing rule.

First, **every cell of \(E(p)\) must belong to \(V(p)\)**. For such a cell \(x\) in the same meridian and azimuth as \(p\), its direction belongs to \(p\)'s fan and \(R_x\le R_p\). Property 2 therefore gives
\[
x\in V(x)\subseteq V(p).
\]
Axial symmetry supplies all other azimuths.

Next, heredity gives \(V(x)\subseteq V(p)\) for every such \(x\). Property 1 then forces every cell on every segment from \(x\) to \(K\) into \(V(p)\). Those segments, allowing limits at their endpoints, fill all cells of \(H(p)\).

Finally, those cells are dense in \(H(p)\cap\{r\ge t\}\); closedness therefore forces
\[
W_{\min}(p)\subseteq V(p).
\]
Thus the displayed rule is **contained in every admissible rule**, as required.

If every drawing must also contain the already drawn cone, the smallest rule is simply **\(H(p)\)**; define the drawing of a point in \(K\) to be \(K\) itself.

Sources
[1] 6.079 Introduction to Convex Optimization, Lecture 2: Convex sets https://www.math.uh.edu/~jiwenhe/math6366/lectures/convexset.pdf
[2] Property ₃ and the union of two convex sets https://www.ams.org/proc/1970-025-03/S0002-9939-1970-0259750-3/
[3] On Unions of Two Convex Sets https://www.cambridge.org/core/product/identifier/S0008414X00040840/type/journal_article
[4] Algorithms for Subpath Convex Hull Queries and Ray-Shooting Among Segments https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.SoCG.2020.69
[5] PROPERTY P3 AND THE UNION OF TWO CONVEX SETS1 https://www.semanticscholar.org/paper/70215969045b5e9ba6173d1792f3445b2512ba2c
[6] The Kernel Deficit Dominates Twice the Hull Deficit: A Sharp Strengthening of Nakano's Inequality https://www.semanticscholar.org/paper/fb40e5dbe7a38a7b4543e13812278357b3a800ca
[7] Nine convex sets determine a pentagon with convex sets as vertices http://link.springer.com/10.1007/BF00184161
[8] On the positive fraction Erdos-Szekeres theorem for convex sets https://linkinghub.elsevier.com/retrieve/pii/S019566980600117X
[9] A simplex-based measure of symmetry https://arxiv.org/abs/2607.03815
[10] Computational Geometry Lecture 1: Convex Hulls https://www.semanticscholar.org/paper/606f6cfe7aa723086b… (hash not captured exactly in transcription; Will's original paste holds it)
[11] A Short Proof of an Assertion of Thurston Concerning Convex Hulls http://link.springer.com/10.1007/978-3-030-55928-1_7
[12] CS3110 Spring 2017 Lecture 15: Constructive Synthetic Geometry https://www.semanticscholar.org/paper/f0cb2c9d88f58eae8adfa3e34f61f34ee41aee03
[13] I. Bárány, Lecture 1 https://www.semanticscholar.org/paper/bf9f168fc175fb3ddf64a6bcd7d2e2358afd2387
[14] Real Algebraic Geometry in Convex Optimization https://www.semanticscholar.org/paper/16549d06eac6567a1ea82f1b2f74be0070f468bf
[15] CONVEX CHARACTERIZATION OF LINEARLY CONVEX DOMAINS https://www.semanticscholar.org/paper/0eebd651b33047d0ba8704fb3270f155a473fc08
