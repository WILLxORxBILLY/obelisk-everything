# A four-state theorem from one reading

**Obelisk · 11 December 2026**  
[General memory theorem](Memory.html) · [The Lean statement](Kernel.lean) · [Axiom report](replay.log) · [Small experiment](Experiment.html)

Give one real number $f(w)$ for each finite word on $A,B$, including the empty word $e$. The rightmost letter acts first. No plane, angle, matrix representation, or hidden state space is supplied. Assume just these identities inside **all** surrounding words $u,v$, for the same real $t$.

$$
\boxed{f(uAAv)=f(uBBv)=f(uABv)+f(uBAv)=t\,f(uv).}
$$

For any nonzero reading $f(w)$, the ratio $f(AAw)/f(w)$ recovers $t$. Define $Q(x,y)=x^2-xy+y^2$ and write $(p,q,r,s)=(f(e),f(A),f(B),f(AB))$.

## 1. The criterion

If the record is nonzero, at most four classical states suffice at some common positive contrast **if and only if**

$$
\boxed{\quad 3t\le2\quad\text{and}\quad Q(tp,s)=t\,Q(q,r).\quad}
$$

Classical realization means one initial distribution $\mu$, two fixed column-stochastic transition matrices, and a fixed binary readout row $h$ with $|h_j|\le1$. Choose one $c>0$ for the whole record, with $hT_w\mu=c f(w)$ for every $w$. The positive outcome has probability $(1+c f(w))/2$. Equivalently allow a real linear readout by absorbing the contrast. Unused states can be padded. For $f=0$ there is no restriction on $t$.

The first inequality comes from a convex hull. The second equation comes from conserving total probability. Both are necessary. The Lean declaration [FourPoint.kernel_total](Kernel.lean) includes zero, negative and arbitrarily large real multipliers.

**Four values determine the record within this class.** Replace $AA$ and $BB$ by $t e$, and $BA$ by $t e-AB$ inside a word, extending linearly. Either length or the inversion count decreases. The unreduced words are $e,A,B,AB$. This is a uniqueness argument. Four measurements by themselves do not certify the identities of an unknown device.

## 2. Why a probability distribution loses a dimension

Take four future tests and four histories indexed by $e,A,B,AB$. The entry in row $u$ and column $v$ is $f(uv)$. Reducing the words gives

$$
H=\begin{pmatrix}
p&q&r&s\\
q&tp&s&tr\\
r&tp-s&tp&t(r-q)\\
s&t(q-r)&tq&t(s-tp)
\end{pmatrix},
\qquad
\det H=-[Q(tp,s)-tQ(q,r)]^2.
$$

In a realization with a real readout $g$, this table factors into rows $gT_u$ and columns $T_v\mu$. Consider the signed vector

$$
z=(T_AT_B+T_BT_A-T_A^2)\mu.
$$

Its total mass is $1+1-1=1$. But **every future test gives zero** on it by the word identities. The four response rows therefore share a nonzero kernel, so the determinant vanishes. The vector need not be a probability distribution. See [Raw.lean](Raw.lean).

For $t<0$, positive definiteness of $Q$ then forces all four numbers to be zero. For $t=0$ it forces exactly $s=0$. A deterministic four-state model remembers the start, the two possible one-letter states and a silent sink reached after any second letter. See [AtZero.lean](AtZero.lean).

## 3. Where the plane comes from

Take $t>0$ and put $a=\sqrt t$. On functions obeying the word identities let $Ry(u)=y(uA)/a$ and $Sy(u)=y(uB)/a$. Then

$$
R^2=S^2=I,\qquad RS+SR=I.
$$

These multiplication rules encode the 60° relation. They have not been derived from the physical boundary. What follows does not require input coordinates or an inner product.

By the [simplex section argument](Memory.html#s2), four stochastic states give an invariant hull with at most four generators in the space of future predictions. Every point there satisfies the same identities. The Lean [construction](Predict.lean) uses the section of distributions whose entire future satisfies the identities.

**Any nonzero such hull spans exactly two dimensions.** Write $U=RS$. Then $U+U^{-1}=I$, $U^2-U+I=0$ and $U^3=-I$. For any point $x$ the hull contains $-a^6x$, hence zero. Four points whose affine hull contains zero span at most three dimensions. Their span is invariant because $a>0$. Now $J=(2S-R)/\sqrt3$ satisfies $J^2=I$ and $JR=-RJ$. It swaps the two eigenspaces of $R$ bijectively. The dimension is positive and even, hence two. Choose a nonzero $+1$ eigenvector and its image under $J$ as basis. In this basis

$$
R=\begin{pmatrix}1&0\\0&-1\end{pmatrix},\qquad
S=\frac12\begin{pmatrix}1&\sqrt3\\\sqrt3&-1\end{pmatrix}.
$$

The statement also applies to a four-point invariant hull in an arbitrary real vector space. The [abstract bound](Abstract.lean), [dimension and injectivity](Dimension.lean) and [prediction theorem](Shape.lean) certify the change of coordinates. Square shape refers to these coordinates. An arbitrary external coordinate system may shear it.

## 4. Why the square wins

Here is the geometric argument, with details checked in [Plane.lean](Plane.lean). Assume $a^2\ge2/3$. The product rotations and their cubes put two independent directions and their negative multiples in the hull, so zero is interior. A supporting point at angle $\alpha$ from its outward normal can be rotated 60° toward the normal by one of the two gate products. Thus

$$
a^2\left(\tfrac12+\tfrac{\sqrt3}{2}\tan|\alpha|\right)\le1.
$$

Hence $|\alpha|\le\arctan(2/\sqrt3)<50^\circ$. Every normal has a supporting vertex. Three arcs of radius 50° cannot cover the circle, so all four points are genuine vertices. Their angular gaps are at most 100° and at least 60°. Each incident normal lies between the two vertex directions and within 50° of each. Consecutive normal gaps are also at most 100°.

Order vertices cyclically with angles $\theta_i$, radii $r_i$, and edge normals $\phi_i$ of heights $h_i$ between vertices $i$ and $i+1$. Lift both angle lists by 360° every four steps. Put $x_i=\phi_i-\theta_i$, $y_i=\theta_{i+1}-\phi_i$, $D=\prod_i r_i/h_i$. The eight offsets sum to 360°. Strict concavity of $\log\cos$ and incidence give

$$
D^{-2}=\prod_i\cos x_i\cos y_i\le\cos^8(45^\circ)=1/16,\qquad D\ge4.
$$

Match vertex $i$ with edge $k-i$. Set $e_i=\theta_i+\phi_{k-i}-30^\circ$. Advancing $k$ by one adds a full turn to the sum of the four errors. Choose $k$ with mean error of magnitude at most 45°. The difference of two errors compares arcs of the same number of gaps. For $q$ gaps, each arc lies between $360^\circ-(4-q)100^\circ$ and $q100^\circ$. The spread is at most 40°.

The two reflected images give $a r_i F(e_i)\le h_{k-i}$ with $F(e)=\max\{\cos(e-30^\circ),\cos(e+30^\circ)\}$. Their product has the bound

$$
1\ge a^4D\prod_i F(e_i)\ge a^4\cdot4\cdot9/16.
$$

To see the last factor, if all $|e_i|\le60^\circ$, every $F$ is at least $\sqrt3/2$. Otherwise flip signs if needed. One error exceeds 60°, the others exceed 20° and the mean lies between 30° and 45°. The variance is at most $(40^\circ)^2/4$ by comparison with the midpoint. The mean square deviation from 30° is at most $(25^\circ)^2$. Using $\cos z\ge1-z^2/2$ in radians, the product is at least $1-2(25\pi/180)^2>9/16$.

This forces $3a^2\le2$. At equality $D=4$, so strict concavity forces all offsets to equal 45° and all radii to agree. Testing the two gates on a square with vertex angle $\theta$ gives the two orientations $\theta=-7.5^\circ,37.5^\circ$ modulo 90°. Indeed reduce $2\theta+45^\circ$ modulo 90° to $u\in[0,90^\circ)$. The supporting lines impose $\cos u,\cos(u-60^\circ)\le\cos30^\circ$, forcing $u=30^\circ$. Conversely the two gate images use the two adjacent vertex weights $a\cos15^\circ,a\sin15^\circ$, possibly interchanged. Their sum is at most one exactly at or below cutoff. Assign the remainder to the center.

## 5. Why the two tests suffice

Normalize the four readings to $(P,X,Y,Z)=(p,q/a,r/a,s/a^2)$. Define

$$
M=\begin{pmatrix}
(P+X)/2 &[2Y-X-(2Z-P)]/(2\sqrt3)\\
[2Y-X+(2Z-P)]/(2\sqrt3)&(P-X)/2
\end{pmatrix}.
$$

The four traces against $I,R,S,RS$ give precisely $P,X,Y,Z$. Its determinant is $[Q(P,Z)-Q(X,Y)]/3$, zero by the scalar test. Factor $M=xg^\top$. Then $f(w)=a^{|w|}g^\top R_w x$ for every word by uniqueness, where $R_w$ is the undamped product. See [Discriminant.lean](Discriminant.lean) and [Attain.lean](Attain.lean).

Scale one of the invariant squares until it contains $x$. Decompose the input and each transformed vertex into the square's vertices. These are stochastic columns. Choose one common contrast small enough that the readout on all vertices is bounded. This finishes the converse.

**Independent failures.** With $t=1/2$, the signal $a^{|w|}\mathrm{tr}(R_w)/2$ has normalized readings $(1,0,0,1/2)$ and determinant obstruction $Q(1,1/2)-Q(0,0)=3/4$. It passes the cutoff. With $t=3/4$, the single matrix coefficient $x=g=e_1$ has normalized readings $(1,1,1/2,1/2)$. It passes the determinant test and fails the cutoff.

## 6. What cannot be removed

**A fixed contrast changes the result.** Here is a paper-level consequence of the square classification. At $t=2/3$, fix a nonzero coefficient $x,g$ in the displayed plane. Any four-state realization at contrast $c$ induces an invariant square containing $x$ and bounded by $|c\,g^\top y|\le1$. Indeed $y\mapsto(u\mapsto c a^{|u|}g^\top R_u y)$ is injective because the product has no real eigenline. The orbit of $x$ affinely spans the plane by the negative multiples and rotation. Thus its affine prediction space is precisely this plane and the simplex section argument applies.

Let $U_\theta$ rotate by an allowed vertex angle. A square of radius $\rho$ contains $x$ iff $\|U_\theta^\top x\|_1\le\rho$. Its four readout magnitudes are bounded iff $c\rho\|U_\theta^\top g\|_\infty\le1$. These give the exact largest contrast

$$
c_{\max}^{-1}=\min_{\theta\in\{-7.5^\circ,37.5^\circ\}}
\|U_\theta^\top x\|_1\,\|U_\theta^\top g\|_\infty .
$$

Take $x=g=(\cos15^\circ,\sin15^\circ)$. The raw readings are $(1,1/\sqrt2,1/\sqrt2,1/3)$. Every mean lies in $[-1,1]$ and both scalar tests pass. Either square costs $(1+\sqrt2)/2$, so the best common contrast is $2(\sqrt2-1)<1$. This rules out a unit-contrast four-state device even though the sequence itself is bounded. [Exact check](examples.log)

**The original probabilities retain their original scope.** The [separate adapter](Records.lean) verifies the half-contrast diamond of four preparations, two binary probes and seven words. Its 56 probabilities give exactly the cutoff $3a^2\le2$ for $a\ge0$. At equality it certifies a square for the accessible simplex section of the same four-state device, including singular preparations. No claim is made for the unconstrained raw readout columns. The [15-setting alternative](Experiment.html) is a different fixed experiment with a written proof.

**The interaction law is still an input.** Removing the metric does not establish a universal 60° interaction. The mixed-word identity is where this particular relation enters. The general [hidden-state separation](Memory.html) requires none of the three word identities.
