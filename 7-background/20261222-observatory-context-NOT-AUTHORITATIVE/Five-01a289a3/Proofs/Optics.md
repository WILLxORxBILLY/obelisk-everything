# What a scalar forgets about a loop and a null ray

The early three-frame problem O008 and the bracket calculation J016 have the same final ambiguity only in a restricted sense. One scalar suppresses a conjugation sign. The other suppresses the sign of a projection, and the projection direction can be changed. This gives two different recovery theorems. We first derive the comparison itself in each model.

## 1. The three-frame carrier

Give three $r$-frames $A,B,C$ pair overlaps $aU,bV,cW$ in cyclic order, with the capital letters on the right unitary, $0<a<1$, $b,c>0$. Replace $B$ by $BU^\dagger$ and $C$ by $C(UV)^\dagger$. The first two overlaps become positive scalar matrices and the third is $cH$ with $H=UVW$. Changing the first frame as well leaves a conjugacy class. This is the exact coordinate freedom, [including the inverse frame change](archive/143).

The Gram matrix and its leading block are
$$
G=\begin{pmatrix}I&aI&cH^\dagger\\aI&I&bI\\cH&bI&I\end{pmatrix},
\qquad L=\begin{pmatrix}I&aI\\aI&I\end{pmatrix}.
$$
Write $D=(cH,bI)$. Subtract $DL^{-1}$ times the first block row from the second, and perform its adjoint column operation. The result is block diagonal with $L$ and
$$
I-DL^{-1}D^\dagger
=\frac{2abc}{1-a^2}\left(\frac{H+H^\dagger}{2}-qI\right),
\qquad q=\frac{a^2+b^2+c^2-1}{2abc}.
$$
The first block has eigenvalues $1\pm a$. The scalar in front is positive. The second block therefore determines feasibility, and contributes its rank beyond $2r$. A positive Gram factor constructed by taking square roots of the positive eigenvalues supplies exactly the minimum carrier. Its column blocks are isometries by the diagonal constraints. [Recovered block proof](archive/146)

At $r=1$ put $H=x+iy$. The determinant is $2abc(x-q)$ and the arc satisfies $x^2+y^2=1,\ x\ge q$. Thus the best worst-case estimate of $y$ from the determinant alone has error
$$\sqrt{1-\max(q,0)^2}\qquad(q\le1).$$
Indeed at $x=\max(q,0)$ both signs occur. The maximum error of a shared answer is at least half the distance between them, attained by the estimator zero on the whole arc. For $q<1$ one orientation bit suffices in addition to the determinant. At $q=1$ the phase is forced, and at $q>1$ no realization exists. [Original precision theorem](archive/149)

**Extension to repeated eigenvalues.** Suppose the *whole* real part $S=(H+H^\dagger)/2$ is known in fixed coordinates. Write $H=S+iT$ with $T$ Hermitian. Unitarity in both orders gives $[S,T]=0$ and $T^2=I-S^2$. Hence on every eigenspace $E_x$ with $|x|<1$ we have
$$ T|_{E_x}=\sqrt{1-x^2}\,(2P_x-I) $$
for an arbitrary orthogonal projection $P_x$ on that eigenspace. On the endpoints $T=0$. Conversely every such choice works. If only the residual unitary orbit matters, the ranks of the projections are a complete invariant, since two projections of equal rank are unitarily conjugate separately on each eigenspace. Thus the exact alphabet needed beyond $S$ to recover the orbit has size $\prod_{|x|<1}(1+\dim E_x)$. For a named operator with any interior multiplicity at least two, a continuously rotating rank-one projector already gives infinitely many alternatives. A scalar orientation bit cannot solve that problem. This is a matrix instance of the difference between named restoration and orbit recovery in O055.

## 2. Reconstruct a geometry from a common bracket

In the [archived bracket proof](archive/72) the input is a four-dimensional Lie group with bi-invariant Lorentz metric. At the identity the invariant form $g([u,v],w)$ is alternating in all three entries. A chosen volume form identifies it with $\operatorname{vol}(a,u,v,w)$ for a unique $a$. A concrete case is the matrix
$$Q(v)=tI+xX+yY+zZ,\qquad S(v)=-iQ(v)/2.$$
Here $X,Y,Z$ are Pauli matrices. The determinant gives $-\det Q=-t^2+x^2+y^2+z^2$. The Pauli product identity gives $[S(u),S(v)]=S(0,\vec u\times\vec v)$, corresponding to $a=(1,0,0,0)$ for the matching orientation. Replacing group multiplication by ordinary vector addition preserves the scalar determinant and makes the bracket zero. This is where geometry enters.

Metric invariance reduces the Koszul formula on left-invariant fields to $2\nabla_uv=[u,v]$. Substitution followed by Jacobi gives
$$ R(u,v)w=-\tfrac14[[u,v],w]. $$
For a null tangent $k$ and a spacelike unit $e\perp k$, $[k,e]$ is the metric dual of the volume contraction by $a,k,e$. Its norm squared is minus the determinant of their Gram matrix, namely $g(a,k)^2$. Set $\omega^2=g(a,k)^2$. Invariance gives $g(R(e,k)k,e)=\omega^2/4$. This is constant on the unit circle of the two-dimensional screen $k^\perp/\langle k\rangle$, hence the screen matrix is $(\omega^2/4)I$ and its trace is $\omega^2/2$. Equivalently the trace of the double bracket gives
$$\operatorname{Ric}(v,w)=\tfrac12(g(a,v)g(a,w)-g(a,a)g(v,w)).$$

The initially parallel beam has scalar width $j''+(\omega^2/4)j=0$, $j(0)=1,j'(0)=0$. Thus $A=\cos^2(\omega s/2)$. Independently the adjoint action rotates the screen at speed $|\omega|$. Encode its direction by biases $(\sin\omega s,\cos\omega s,0)$ and compare against $(1,0,0)$, sampling the coordinates uniformly with independent signs conditional on the coordinate. The mean product is $\sin(\omega s)/3$. Mismatch has probability $p=(1-\sin(\omega s)/3)/2$. At launch binary entropy has derivative zero in $p$ and second derivative $-4/\ln2$. Thus
$$
 -A''(0)=\operatorname{Ric}(k,k)
 =-\frac{9\ln2}{2}\,\frac{d^2}{ds^2}h_2(p(s))\bigg|_{s=0}.
$$
**This equality needs no independent entropy–area law.** Geometry and this comparator use the same bracket. A new detector rate or sample weight changes the coefficient. General gravitational coupling in J006–J018 is stronger. At finite displacement $4A(1-A)=9(1-2p)^2$, so launch and $\omega s=\pi$ have equal entropy and areas one and zero. The branch requires another datum.

## 3. Seven rays and a sharp error-correction law

Use $k(r)=(1+r^2+r^4,2r,2r^2,1-r^2-r^4)$ at distinct nonnegative $r$. The difference of squares of the first and last entries is $4r^2+4r^4$, so each ray is null. Every four are independent. An annihilating functional gives a polynomial in $1,r,r^2,r^4$. Four distinct nonnegative roots would force a nonzero cubic coefficient in a genuine quartic, and lower degree cannot suffice. The four coefficient functions are independent.

Two sources $a,b$ give identical curvature tensors iff $a=\pm b$. Sufficiency follows from the double bracket. Necessity follows by taking scalar trace to recover $g(a,a)$ and then the rank-one tensor of the covector dual to $a$. The data are squares $g(a,k_i)^2$. Every agreeing position annihilates either $a-b$ or $a+b$. For inequivalent sources each can vanish on at most three positions. Thus seven determine the curvature. Six arbitrary rays never suffice. Split them into triples, take nonzero $c,d$ orthogonal to the respective triples, and compare $c+d$ with $c-d$.

For $N\ge7$ in the displayed family the minimum number of disagreeing readings is **exactly $N-6$**. The same construction on any six gives agreement on those six and independence prevents a seventh. Therefore $b$ known lost rays and $e$ arbitrary corrupted readings are correctable iff $N\ge7+b+2e$. Two explanations of one record can differ only on erased positions and the union of their two error sets. Conversely erase differences of a nearest pair and split the rest between the two explanations. This extends the seven-ray calculation for exact scalar readings without statistical error in the entropy estimates.
