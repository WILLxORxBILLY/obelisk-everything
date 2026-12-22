# Round 2 paste (verbatim, Will, 2026-10-22; Perplexity deep research)

Prompt sent: see PACKET.md round 2.

---

**The shadow rule leaves the cone's footprint on the base plane unchanged; the sweep rule always enlarges it.**

## Short proof

Write \(p=(u,h)\), where \(u\) is its horizontal position, \(0<h<1\), and \(r=\|u\|>1-h\).

**Shadow:** Every point is a convex combination \((1-t)k+tp\), with \(k\in K\) and \(0\le t\le1\). Its height is \((1-t)k_z+th\); since both terms are nonnegative and \(h>0\), height zero forces \(t=0\) and \(k_z=0\). Thus the footprint remains exactly the original unit disk.[1]

**Sweep:** Let \(e=u/r\). The vector \(v=(he,-h)\) is allowed because \(A+v=(he,1-h)\) lies on the cone's side. Taking the segment point \(x=p\) produces
\[
q=p+v=((r+h)e,0).
\]
Since \(r+h>1\), this is a new base-plane point outside the original disk—for every admissible \(p\).

## Case \(p=(2,0,\tfrac12)\)

Let \(D(c,R)\) denote the disk in \(z=0\) with center \((c,0,0)\) and radius \(R\).

| Base-plane feature | Shadow | Sweep |
|---|---|---|
| Exact footprint | \(D(0,1)\) | \(\operatorname{conv}\!\bigl(D(0,1)\cup D(2,\tfrac12)\bigr)\) |
| Rightmost point | \((1,0,0)\) | \((\tfrac52,0,0)\) |

For the sweep, the segment point \((2t,0,1-t/2)\) contributes the base disk \(D(2t,1-t/2)\), for \(0\le t\le1\); these disks fill exactly the stated hull. In words, **shadow keeps the round unit footprint; sweep stretches it toward a half-radius round cap centered directly below \(p\)**, reaching
\[
(2,0,\tfrac12)+(\tfrac12,0,-\tfrac12)
=(\tfrac52,0,0).
\]

Sources
[1] 6.079 Introduction to Convex Optimization, Lecture 2: Convex sets https://www.math.uh.edu/~jiwenhe/math6366/lectures/convexset.pdf
[2] Mathematical Programming Algorithms for Convex Hull Approximation with a Hyperplane Budget https://arxiv.org/abs/2407.17341
[3] An effective method to determine whether a point is within a convex hull and its generalized convex polyhedron classifier https://linkinghub.elsevier.com/retrieve/pii/S0020025519306772
[4] 4 Simplicial Complexes 4.1 Convex Hull https://www.semanticscholar.org/paper/9fc424539a62ec81bb3d2232bac51d6f1829dba1
[5] A Geometrical Analysis of a Class of Nonconvex Conic Programs for Convex Conic Reformulations of Quadratic and Polynomial Optimization Problems https://www.semanticscholar.org/paper/c0a47e9e8fd735c1ac48357f2a082031ca31518b
[6] The Convex Hull of a Hypersurface http://doi.wiley.com/10.1112/plms/s3-50.2.370
[7] Convexity from order: a theory of faces and generalized separation https://www.semanticscholar.org/paper/10cc5f53d702919b7fad4c0b221aa3a7728ade96
[8] Choric Masking in Ambient Release Systems: A Finite Certificate Calculus for Trace Indistinguishability under Bounded Audiences https://arxiv.org/abs/2606.13967
[9] Ball characterizations in planes and spaces of constant curvature, II \vskip.1cm \centerline{\rm{This pdf-file is not identical with the printed paper.}} https://www.semanticscholar.org/paper/476cf221475725f3aee559e9c3e1aeafbf6652aa
[10] Exact Convex Hull Computation for Plane and Space Parametric Curves https://inria.hal.science/hal-04345541/file/Exact_Convex_Hull_Computation_for_Plane_and_Space_Parametric_Curves.pdf
[11] CIS677: Notes for lecture 6: Delaunay triangulations, Convexity https://kenclarkson.org/cis677/lecture/6/index.html
[12] Chapter9 ConvexPolytopes - ETH Z https://ti.inf.ethz.ch/ew/courses/Geo23/lecture/gca23-9.pdf
[13] Lecture 3 https://www.wisdom.weizmann.ac.il/~/feige/LP15/Lect3Geometry.pdf
[14] [PDF] Notes on Convex Sets https://sites.math.washington.edu/~reu/papers/2010/mark/Convex%20Sets.pdf
[15] arXiv:1612.09382v2  [math.AG]  23 Jan 2017 https://arxiv.org/pdf/1612.09382v2.pdf
[16] Convex.dvi https://personal.math.ubc.ca/~cass/research/pdf/Convex.pdf
[17] [PDF] Properties of the Composite Quadratic Lyapunov Functions http://congres.cran.univ-lorraine.fr/2003/CDC%202003/pdffiles/papers/FrM02.5.pdf
[18] Lower Bounds for the Extension Complexity of Polytopes http://timroughgarden.org/w15/l/l5.pdf
