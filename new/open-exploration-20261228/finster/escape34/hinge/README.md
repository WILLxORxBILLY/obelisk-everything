# 229 · Cubic separation on every star with direction-dependent radii

[Twenty-row obstruction 227](../../exterior33/extend/README.md) · [Five price rows 34](../../boundary/probe/README.md) · [Angular moments 225](../../exterior33/active/README.md) · [Kernel normalization 223](../../exterior33/response/README.md) · [Dual cells](turn.json)

## 1. An unrestricted-probe obstruction

Use trace-four shapes, $\tau=\operatorname{tr}/4$ and the supplied independent-product cost $C=.86Q-.72M^2$ at $\kappa=7/172$ in [223](../../exterior33/response/README.md). Fix any Clifford star with $\Gamma$ a linear isometry from $\mathbb R^5$ into traceless Hermitian matrices satisfying $\Gamma(v)^2=|v|^2I$. Take **any joint law** on
$$
 X=I+\sqrt3\,u\,\Gamma(n),\quad |n|=1,\qquad .996\le u\le1.004.
$$
Test the angular marginal once. With $\epsilon=10^{-5}$ require, for every unit vector e and $m=n\cdot e$,
$$
 |Em|,\quad |Em^2-1/5|,\quad |Em^3| \ \le\epsilon.
$$
This allows u to encode n injectively. There is no condition on angles within a radius. For every admissible trace-four matrix Y, including arbitrary orientations, spectra, zero eigenvalues and defective product roots, the computer-assisted result is
$$
 \boxed{\quad E_X C(X,Y)\ge .9401,\qquad
 E_X C(X,Y)\ge .94+10^{-6}\tau(Y^2).\quad} \tag{1}
$$

Thus **every** support of a nonpositive minimizing population in 223 must omit the following configurations. It cannot contain any choice of these sites supporting the displayed moments, even with weights unrelated to the optimizing weights. This includes simultaneous independent radial changes at every one of the twenty signs of 227. In compact units permit each listed site also to move arbitrarily by $10^{-48}$ in operator norm, including independently splitting its spectrum.

Indeed use $x=X/\sqrt{1+3u^2}$, $|y|^2=\tau(y^2)=1$, $t=\tau y\ge0$. Weight the compact rows by $1+3u^2$ before normalizing the probability. Equation (1) gives mean excess K at least $10^{-6}/4.025$ uniformly, including $t=0$ by scaling and closure. A single-slot movement costs below $10^{-8}$ by [227 §2](../../exterior33/extend/README.md). For k multiply the weights by the new positive diagonal square roots and normalize once more. Integrate against the supposed minimizing population. Every supported row would have its common nonpositive price, contradicting strict positivity. The argument only uses row stationarity, so it applies to a compatible response on arbitrary additional sites regardless of its own energy. If an actual population contains a positive portion of the packet, weighted in K as prescribed, removal decreases the unnormalized excess strictly by the positive cross and self terms. Repeating with mixtures of packets is allowed.

**Equivalent support condition for this test.** Fix one frame and form the compact set of directions n represented in that support with any allowed u and perturbation. If it is nonempty, a necessary condition for a minimizing support is a strictly separating polynomial
$$
 h(n)=\sum_{r=1}^3\langle A_r,n^{\otimes r}-M_r\rangle,\qquad
 \min_n h(n)>\epsilon,
$$
where $M_1=M_3=0,\ M_2=I/5$. Normalize the functional to dual norm one for the norm on triples of symmetric tensors given by $\max_{r,e}|\langle T_r,e^{\otimes r}\rangle|$ over unit e. This is a norm by polarization. Separation follows because the compact convex hull of the centered feature image misses its closed $\epsilon$ ball, and conversely a strict separator precludes the test. A violation has a witness of at most **50 actual sites**. Dimensions of the three symmetric powers total $5+15+35=55$, and the trace of the second and five contractions of the third are fixed by the unit sphere relation and the first moment. Thus the affine dimension is at most 49 and Carathéodory applies. For a fixed frame and explicit finite list of admitted labels this trades a search over weights for one cubic separator. The theorem does not prove that every escaping support must fail this test.

**Order three is necessary for this moment test.** Take the six vertices of an inscribed regular simplex in $\mathbb R^5$ (the sphere $S^4$), with $u=1$ and equal weights. Their pairwise cosine is $-1/5$, so their first two moments are exact. Probe with the opposite of any vertex at the same radius. Every cosine is $-1$ or $1/5$. The actual hinge $[(1+3m)^2-4]_+$ vanishes, giving $.56$ against every row. Even joint zero stationarity at precisely these six rows is feasible. On all twelve signed vertices the price table is $.56J+12I$ since distinct cosines are $-1,\pm1/5$. Give $19/600$ to each original and $81/600$ to each opposite. All masses are positive, sum to one, and the excess table is positive definite since $12>12(.94-.56)$. Each original row sees $.94$, while the other rows have higher price. This is a feasible partial response with strictly positive independent excess. It cannot evade the cubic test on the full twelve-site carrier.

## 2. A determinant-sensitive odd-moment bound

Use [225 §§1–2](../../exterior33/active/README.md). Write
$$
 Y=I+\Gamma(v)+Z,\quad V=|v|^2,\quad S=\tau Z^2,\quad B=\sqrt{3V},
 \quad D=V+S-1,\quad g=\sqrt{\det Y},\quad d=D-g .
$$
Here Z is the Clifford bivector of the two-form z. Put $e=v/|v|$ when possible and take any unit e otherwise. In the notation of 225 write the probe spectrum as $1+R\pm p,1-R\pm q$ with $R\ge1$, $t=(p+q)/2,\ s=(p-q)/2,\ j=t^2$. The determinant identity of [35 §3](../../boundary/coupling/README.md) gives $D-2j\ge g\ge0$ and
$$
 4(Rs-t)^2=(d-2j)(2D-d-2j).
$$
For $x=\sqrt{1+D-d/2}$ we obtain
$$
 Rts=j+t(Rs-t)\ \ge\ -d(x-1)/4 .
$$
Indeed the square of $j+d(x-1)/4$ minus $j(d-2j)(x^2-1)/2$ is $(4jx-d(x-1))^2/16$. This uses the actual correlation with the determinant loss.

Write $w$ for the vector part of $Z^2$, so $|w|\le S$ by the two-form normal form and $v\cdot w=2Rts$ by the cubic trace in 225. Define
$$
 U=\sqrt3\,n\cdot w,\qquad Z_n=3(S-|\iota_n z|^2)+U,\qquad
 Z_n(u)=u^2 Z_n+(u-u^2)U .
$$
Then $0\le Z_n\le4.733S$ and $|U|\le1.733S$. The lower bound follows by restricting z to $n^\perp$ since $|n\cdot w|$ is at most the squared norm of that restriction by the four-dimensional alternating form. We have
$$
 |E Z_n-1.8S|\le8\epsilon S,\qquad
 E(m Z_n)+\eta d\ge-32\epsilon S
 \quad\text{if }B>0,\quad \eta\ge .3(x-1)/B .
$$
The contraction square has matrix trace $2S$ and second moment error at most $2S\epsilon$. Its product with m has third moment error at most $2S(27/6)\epsilon$ by spectral decomposition and polarization of three unit directions. The U terms cost at most $1.733S\epsilon$ each by first and second moments. At exact moments $E m Z_n=\sqrt3\,e\cdot w/5=6Rts/(5B)$, yielding the claim.


## 3. Directed proof for arbitrary radial dependence

Apply the five pointwise prices of [34 §2](../../boundary/probe/README.md), with $r=3u^2-1,\ H=1+u Bm$. Each row of the following matrix applied to $(H^2,D,g,Z_n(u))$ is a lower bound for C.
$$
 \frac1{300}
 \begin{pmatrix}
 0&0&42r&0\\42&0&0&0\\300&-258r&0&300\\
 192&-96r&-54r&192\\128&0&-86r&0
 \end{pmatrix}.
$$
As there, $\tau((XY)^2)=2H^2-rD+2Z_n(u)$. The angular variable m and the polarization Z in these rows are evaluated on the original direction n. No change of distribution of n at fixed u is allowed.

Here $1.975\le r\le2.025$, $E H^2\ge1-.0081 B+.198B^2$ and $E Z_n(u)\ge1.778 S$ from §2. The latter uses $.996^2(1.8-8\epsilon)-.004016(1.733)>1.778$. The following analytic tails suffice for $P=E_X C(X,Y)$.

* If $g\ge3.5$, row one gives $P\ge .2765g$. If $B\ge5.5$, row two gives $P\ge .14(1-.0081B+.198 B^2)$. Each exceeds $.9401$ in its case.
* Row three gives $P\ge2.7415-.0081B-.383 B^2+.036 S$, sufficient for $B\le2$.
* Row four gives $P\ge1.288-.005184B-.08928 B^2-.3645 g+.48992 S$, sufficient for $B\le5.5,\ g\le3.5,\ S\ge8$.

On the remaining compact region use $2\le B\le5.5,\ 0\le S\le8,\ 0\le d\le18$ since $d\le D$. [turn.json](turn.json) supplies a closed binary cover. Begin at integer corners $(32,0,0),(88,128,288)$ in sixteenths. An internal node is an axis in zero-based order and both children, split at the floored integer midpoint. Each leaf is a triple $[k,p,W]$ with $k>2$. Take $\eta=k/10^5$, p and W divided by $10^8$. Subtract $10^{-5}$ from $p_{15}$ for rounding slack. Both readers check $\eta$ by squaring at upper B and S and lower d for x, using lower B in the denominator.

Define
$$
 (c_1,c_2,c_3)=\sum_{j=0}^4 (1,B,V,S,d)_j(p_{3j},p_{3j+1},p_{3j+2}).
$$
For $m=-1+i/8$, $i=0,\ldots,16$, take the five convex weights in $W_i$ and interpolate **weights** linearly on each subinterval. The certified combination of the five price rows dominates
$$
 p_{15}+c_1m+c_2(m^2-.2)+c_3m^3+
 p_{16}(Z_n-1.8S)+p_{17}(m Z_n+\eta d).
$$
Crucially **no u occurs in this minorant**. The error after averaging is bounded by
$$
 \epsilon\left[\sum |c_i|+(8|p_{16}|+32p_{17})S\right]
$$
since $p_{17}\ge0$. Check the absolute sums on the polarized B pairs and endpoint S,d. Convex interpolation then gives $P>.9401$.

For the pointwise domination treat $Z_n=v_0 S,\ U=v_1 S$ with $0\le v_0\le4.733,\ |v_1|\le1.733$. The difference is multi-affine in $S,d,v_0,v_1$, quadratic separately in B and u and at most cubic in m on each angular interval. Both readers test Bernstein coefficient positivity over the full domain. [check.py](check.py) uses integer polarization of B, u and m, minimizing the signed $v_1$ term separately at each polarized pair. For a product of an affine weight and a quadratic in m one averages the three choices of which polarized argument gets the weight. The reader merges the shared angular endpoints. [replay.py](replay.py) evaluates the actual polynomials with both signs, in exact FLINT rationals, and reconstructs the coefficients from $0,1/2,1$ or $0,1/3,2/3,1$ in the respective intervals. The two readers report the same least adjusted slack, $3442613889499/351562500000000000$, on 54 leaves and respectively 190,512 and 497,664 coefficient checks. A relaxed LP that interpolates maximized endpoint prices instead would have the wrong convexity direction. The affine mixtures here precede every bound.

Finally row two gives $P\ge.13+.027 B^2$ globally by completing the square. Row four gives $P\ge-.1 B^2-.3645g+.48S$ by the preceding quadratic bound. Together with $P\ge.2765g$ these imply $\tau(Y^2)=1+B^2/3+S\le100P$. Thus $P-10^{-6}\tau(Y^2)\ge .9999(.9401)>.94$.

## 4. Replay

Run bash verify.sh using Python with python-flint and Lean 4.36.0 with Mathlib. [Cone.lean](Cone.lean) checks the odd estimate and three scalar implications. The geometric, separation and incidence arguments are written proofs. [tg.py](tg.py) and [turn.py](turn.py) document optional discovery using SciPy linear programming, with 107 node solves using 103 scalar variables per node. Solver outputs have no authority in acceptance. Executing the generators can replace the proposed ledger, so use a temporary copy. A negative control in the checker mutates the first descending dual and must fail. The shell theorem is independent of [the shared-radius work](../insert/README.md). It has a narrower radius range, but allows arbitrary dependence and even a fully identifying angular mark.
