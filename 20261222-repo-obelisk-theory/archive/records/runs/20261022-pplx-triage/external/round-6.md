# Round 6 paste (verbatim, Will, 2026-10-23; Perplexity deep research)

Prompt sent: see PACKET.md round 6.

---

**The claim is false—even with both directions strictly outside the original cone and in the same vertical plane.**

Take
\[
A=(0,0,1),\qquad p=(2,0,\tfrac12),\qquad
R=|p-A|=\frac{\sqrt{17}}2.
\]
Choose the unit directions
\[
d_2=\frac{(4,0,-1)}{\sqrt{17}},
\qquad
d=\frac{(3,0,-2)}{\sqrt{13}},
\qquad
c=(0,0,-1).
\]
Here \(c\) points from \(A\) into \(K\), and
\[
d=
\frac{3\sqrt{17}}{4\sqrt{13}}\,d_2+
\frac{5}{4\sqrt{13}}\,c,
\]
so the required nonnegative-combination condition holds, with both coefficients positive.

## Exact reaches

**Along \(d_2\):** The point \(p=A+Rd_2\) belongs to \(F(p)\). Every point of \(F(p)\) has distance at most \(R\) from \(A\), and every point of \(K\) has distance at most \(\sqrt2<R\). Their convex hull therefore stays inside the radius-\(R\) ball, since a ball is convex. Thus[1]
\[
\operatorname{reach}(d_2)=\frac{\sqrt{17}}2.
\]

**Along \(d\):** The ray hits the floor at
\[
b=A+\frac{\sqrt{13}}2d=(\tfrac32,0,0).
\]
This point belongs to \(F(p)\), because
\[
b-A=\frac34(p-A)+\frac58c,
\qquad
|b-A|=\frac{\sqrt{13}}2<R.
\]
The whole segment \(Ab\) likewise belongs to \(F(p)\). Beyond \(b\), the ray lies below the floor, whereas all of \(H(p)\) lies at height between 0 and 1. Consequently,
\[
\boxed{\operatorname{reach}(d)=\frac{\sqrt{13}}2
<
\frac{\sqrt{17}}2=\operatorname{reach}(d_2).}
\]

**The obstruction is the floor:** moving the direction toward the cone can make the ray hit the floor sooner. This also disproves the reach-monotonicity step in my preceding answer.

Sources
[1] 6.079 Introduction to Convex Optimization, Lecture 2: Convex sets https://www.math.uh.edu/~jiwenhe/math6366/lectures/convexset.pdf
