# When does one binary charge give the qubit?

**A rank test and two inequalities suffice under one operational mixing law and reversible motion.** The state in this theorem means the complete record of answers to the allowed experiments. The initial dimension can be any finite number. No Pauli matrices, inner product, rotations, continuous family of gates, charge permutation symmetry, or complex amplitudes enter the hypotheses.

This is a mathematical proof. [Returns.lean](Returns.lean) checks the interval inequalities and part of the finite-group arithmetic. [geometry.py](geometry.py) checks explicit examples by exact algebra. The reduction to a rotation group and the rest of the argument below are written proofs.

## Input and observations

Take a compact convex set of preparations in finite affine dimension. Let \(Z\) be a binary reading with affine mean \(z\in[-1,1]\), and take \(p_+,p_-\) with certain opposite answers. Allowed contexts are words in two affine operations \(D,T\), where \(T\) is reversible with affine inverse. One may include the inverse among the words. Identify preparations giving identical means after every word, including the empty one. This quotient is the convex image of the preparation set in the space of all these means. It is compact and finite-dimensional. The operations descend to the quotient. If only forward words are used, the induced map of \(T\) is still onto and hence invertible on the finite-dimensional affine hull.

Assume a fair choice between doing nothing and applying \(D\) has the same record as reading \(Z\) and preparing the corresponding reference. In the quotient this says
\[
 \frac{p+Dp}{2}=\frac{1+z(p)}{2}p_+ +\frac{1-z(p)}{2}p_- . \tag{1}
\]
This is the main physical input. It is a condition on every preparation and every subsequent test. It is stronger than a comparison of two names. In three coordinates it says that randomizing the sign of both transverse responses erases exactly what the single charge fails to retain.

Choose either reference with equal probability. After \(n\) applications of \(T\), ask whether the answer differs from its original certain value. Write
\[
 r_n=1-2\Pr(\text{different at }n)
     =\frac{z(T^np_+)-z(T^np_-)}{2},\qquad r_0=1.
\]
These are separate experiments on fresh preparations. Simultaneous reversal of the answer names leaves the entire sequence unchanged. Put \(x=r_1,y=r_2,w=r_3\), and let \(H_j=(r_{|a-b|})_{0\le a,b<j}\).

**Theorem.** Suppose
\[
 0.65\le x\le0.68,\qquad |y|\le0.02,\qquad \det H_4=0. \tag{2}
\]
Then the quotient by all words is affinely a Euclidean unit three-ball. The closure of the reversible operations contains all proper rotations. All three orthogonal charge readings, including the two signed quarter turns used in the forcing argument, are available in that closure. Equality of the three means before, after one, and after two uses of \(T\) already decides equality after **every** word.

For example \(r_1=2/3,r_2=0,r_3=-1/3\) works. The three disagreement probabilities are \(1/6,1/2,2/3\). With these exact values the entire generated action on the quotient is by proper rotations and has a unitary qubit realization. If the quotient has dimension at most three independently, the third return can be omitted. The determinant condition is exact. Small experimental error in that condition does not establish an exact rank.

## Proof

### 1. Recover an inner product and a rank from the answers

Work on the quotient. Let \(m=(p_++p_-)/2\), \(v=(p_+-p_-)/2\), and write \(\ell\) for the linear part of \(z\). Then \(\ell(v)=1\). Equation (1) gives \(Dp=2m+2z(p)v-p\), so \(z(Dp)=z(p)\) and \(D^2=I\). Both operations are affine symmetries.

Center the convex body at its centroid in its own affine hull. Every affine symmetry fixes that centroid and acts linearly here. The covariance of uniform volume is positive definite and transforms as \(A\Sigma A^{\mathsf T}=\Sigma\), by change of variables. Its inverse therefore gives an invariant inner product. Rescale it so that \(v\) is unit. The linear part of \((I+D)/2\) is \(v\ell\). It is the orthogonal projector onto the fixed line of the orthogonal involution \(D\). Consequently
\[
 \ell(u)=\langle v,u\rangle,\qquad D=2vv^{\mathsf T}-I,\qquad
 r_n=\langle v,T^n v\rangle
\]
in orthonormal coordinates. The possible constant term in \(z\) cancels from the returns.

The span \(L\) of \(v,Tv,T^2v,\ldots\) is invariant under \(T,T^{-1},D\). Every word reading has its linear part in \(L\). An orthogonal direction outside \(L\) would give two nearby interior points with identical complete records, impossible in the quotient. Thus \(L\) is the entire space. Its dimension is the rank of the infinite Gram matrix of returns. The first linear dependence ends all rank growth, by applying \(T\) repeatedly.

In particular,
\[
 \det H_3=(1-y)(1+y-2x^2)>0.
\]
Together with \(\det H_4=0\) this proves dimension three. Applying the same argument to \(T^{-1}\) shows that the three indicated readings separate all preparations in the quotient. If \(b=z(\text{centroid})\), the three centered means are the inner products with \(v,T^{-1}v,T^{-2}v\). In that basis the state coefficients are \(H_3^{-1}\) times the column of centered means. We will obtain \(b=0\).

### 2. Why a finite group cannot explain these returns

There is no common invariant line. An invariant line of \(D\) is either the line of \(v\) or lies in \(v^\perp\). In the first case the orbit of \(v\) under \(T\) has span one. In the second case it stays in a plane. Both contradict the rank. Orthogonality also rules out an invariant plane.

Write \(s=\det T\in\{1,-1\}\). Then \(R=sT\) is a proper rotation. Let \(c\) be its angle cosine and let \(a\) be the squared projection of \(v\) on its axis. Resolving \(v\) into its axial and transverse parts gives
\[
 sx=a+(1-a)c,\quad y=a+(1-a)(2c^2-1),\quad
 1-y=2(1+c)(1-sx).
\]
The intervals in (2) put \(c\) in \([2/5,3/5]\) for \(s=1\), or \([-3/4,-2/3]\) for \(s=-1\). Neither interval meets the cosines of rotations of order at most five. Those satisfy
\[
 (c-1)(c+1)(2c+1)c(4c^2+2c-1)=0.
\]
The bounds and exclusion are checked in [Returns.lean](Returns.lean).

For completeness, project the generated group into \(SO(3)\) by \(A\mapsto(\det A)A\). This preserves invariant lines. Suppose its order is finite, \(N\). Count the pairs of a nonidentity rotation and a fixed unit pole. Each rotation contributes two. For each orbit of poles with stabilizer size \(n_i\), there are \(N/n_i\) poles contributing \(n_i-1\) each. Hence
\[
 \sum_i(1-1/n_i)=2-2/N.
\]
This is the classical [pole-counting argument for finite rotation groups](https://math.uchicago.edu/~may/REU2020/REUPapers/Bui%2CAn.pdf). Here \(N\ge6\), every \(n_i\ge2\), and some \(n_i\ge6\) because of \(R\). There are two or three orbits. For two, both stabilizers have size \(N\), giving a fixed line. For three, sort them \(a'\le b'\le c'\). Their reciprocal sum is \(1+2/N\). If \(b'\ge3\) it is at most \(1/2+1/3+1/6=1\). Thus \(a'=b'=2\), \(c'=N/2\). The size-two orbit preserves the line spanned by the difference of its two poles. Either outcome contradicts the preceding paragraph.

### 3. From infinitely many actions to the ball

The closed group of actions is compact and infinite. Its proper subgroup of determinant-positive elements is infinite as well, having index at most two. There are nonidentity rotations converging to the identity, by taking differences of convergent subsequences. Pass to a subsequence with axes converging to a unit direction and angles tending to zero. Integer powers approximating any desired angle give the full circle about that direction in the closure.

Conjugate that circle by the generated group. The resulting axes span three dimensions because their span is invariant and there is no invariant line or plane. Take three independent axes. The product of the three circle rotations as a function of their three angles has invertible differential at zero, since the three cross-product generators are independent. The inverse function theorem gives a neighborhood of the identity. An open subgroup of the connected group \(SO(3)\) is the whole group. Forward words have the same closure if inverses are unavailable, since positive powers of each orthogonal matrix return arbitrarily close to the identity by compactness.

The compact convex body about its centroid is now rotation invariant, hence a ball. Its extreme charge means are \(b\pm\text{radius}\). They equal \(+1,-1\), so \(b=0\) and the radius is one. This proves the claim.

### 4. What this gives in quantum language

Choose an orthonormal frame with third direction \(v\). The real response vector \(u\) has the representative
\[
 \rho(u)=\tfrac12\begin{pmatrix}
 1+u_3 & u_1-i u_2\\
 u_1+i u_2 & 1-u_3
 \end{pmatrix}.
\]
Its eigenvalues are \((1\pm\|u\|)/2\). This identifies the body exactly with all complex qubit density matrices. The outcome probability for a rotated direction \(n\) is \((1+n\cdot u)/2=\operatorname{Tr}(\rho(u)\rho(n))\). The frame, including handedness, is a convention. The complex representation implements the recovered statistics. No assertion about arbitrary composite systems follows.

For the exact example the rotation characteristic polynomial gives \(w=s(1+2c)y-(1+2c)x+s\). The improper branch would give \(w=-11/15\), so \(w=-1/3\) selects the proper branch. In general an improper symmetry of the ball should not be reported as a unitary or a CPTP gate.

The proper rotations include the two quarter turns and their inverses, without a postulate privileging one charge. The half turns about three orthogonal axes preserve their own coordinate and reverse the other two, which realizes the otherness sign table. Under the [unit quaternion double cover of the rotation group](https://www.cs.cmu.edu/~cga/dynopt-17/readings/Rmetric.pdf), a turn of angle \(\theta\) about \(n\) lifts to \(\pm(\cos(\theta/2)+n\sin(\theta/2))\), with \(n\) a unit imaginary quaternion. The inverse image of the identity and the three half turns is exactly \(\{\pm1,\pm i,\pm j,\pm k\}\). This gives the quaternion row **if one retains rotation paths up to fixed-endpoint homotopy**, since the covering sphere \(S^3\) is simply connected. Endpoint charge answers alone identify the two lifts. Realizing a physical interference measurement of that sign is extra input. Closure gives arbitrary approximation of the exchanges. It need not give exact finite words in \(D,T\).

## Sharpness and checks

* **Third return.** For \(x=2/3,y=0\), \(\det H_4=-(3w+1)(15w+11)/81\). Both roots give rank three. A unit four-ball with \(T\) the direct sum of planar rotations of cosines \(1/3,5/6\), \(v=(1/\sqrt3,0,\sqrt{2/3},0)\), \(p_\pm=\pm v\), and \(D=2vv^{\mathsf T}-I\) satisfies (1) and has \(w=-11/27\). Its rank is four. The first two returns alone cannot certify a qubit with no dimension bound.
* **Mixing law.** Let \(T=\frac13\left(\begin{smallmatrix}2&-1&2\\2&2&-1\\-1&2&2\end{smallmatrix}\right)\), \(v=e_3\). This order-six rotation gives the exact example on the unit ball. The polytope \(\operatorname{conv}\{\pm T^k v:0\le k<6\}\) has the same entire return sequence, is preserved by \(T\), and fails (1) with these references. Its three readings separate points. Even all returns of this motion alone do not select a ball.
* **Finite rotations.** An icosahedron centered at zero with vertices the cyclic permutations of \((0,\pm1,\pm\varphi)/\varphi\), \(\varphi=(1+\sqrt5)/2\), admits the three half turns and an order-five rotation fixing no coordinate line. It contains \(\pm e_3\), reaches \(z=\pm1\), and obeys (1) with the third-axis half turn. This explains why the general group argument must exclude order five. An order-six turn about the measured axis on a cylinder, by itself, fails the rank test.
* **Scope.** The theorem uses affine mixing, the erasure identity (1), reversibility of a particular motion, and exact dimension information from the returns. A record invisible to every allowed word can be adjoined freely. This is a result about the observable quotient. It does not imply a particular microscopic memory channel, an electric field, gravity, or the sharp high-order memory rate.

See [exact calculations](geometry.py) and [output](geometry.log).
