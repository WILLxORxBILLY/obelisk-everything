# Round 7 paste (verbatim, Will, 2026-10-23; Perplexity deep research)

Prompt sent: see PACKET.md round 7.

---

**The claim is false as stated: \(d_2\) can point outside the cone while \(d\) points inside it.**

Take
\[
A=(0,0,1),\qquad p=(\tfrac45,0,\tfrac25).
\]
Then \(p\notin K\), since \(\tfrac45>1-\tfrac25\), and
\[
|p-A|=\sqrt{\tfrac{16}{25}+\tfrac9{25}}=1<\sqrt2.
\]

Choose the unit directions
\[
d_2=\frac{(9,0,-8)}{\sqrt{145}},\qquad
c=\frac{(-1,0,-1)}{\sqrt2},\qquad
d=(0,0,-1).
\]
The direction \(c\) points into \(K\), and
\[
\boxed{
d=\frac{\sqrt{145}}{17}\,d_2+
\frac{9\sqrt2}{17}\,c.
}
\]
Thus the required combination holds with both coefficients strictly positive.

## Comparing the reaches

**Along \(d\):** Both \(K\) and \(F(p)\) lie above the floor—the latter because its radius about \(A\) is 1—so their convex hull does too. Since the base center belongs to \(K\),[1]
\[
\operatorname{reach}(d)=1.
\]

**Along \(d_2\):** Let \(B=(1,0,0)\) be a base-rim point. Because \(p\in F(p)\), their midpoint belongs to \(H(p)\):
\[
q=\frac{B+p}{2}=(\tfrac9{10},0,\tfrac15)
=A+\frac{\sqrt{145}}{10}\,d_2.
\]
Consequently,
\[
\boxed{
\operatorname{reach}(d_2)\ge\frac{\sqrt{145}}{10}>1
=\operatorname{reach}(d).
}
\]

Your observation about the floor applies to **rays outside \(K\)**, but the stated claim quantifies over all directions. This counterexample uses an outside direction \(d_2\) and the downward axial direction \(d\); it does not settle the different claim obtained by requiring **both** directions to lie outside \(K\).

Sources
[1] 6.079 Introduction to Convex Optimization, Lecture 2: Convex sets https://www.math.uh.edu/~jiwenhe/math6366/lectures/convexset.pdf
