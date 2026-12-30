# 08 · Sharp higher-spin tests and a reducible counterexample

[Balanced-spectra background](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/FORCED.md) · [Earlier five-vector calculation](../../range/README.md) · [Two-pair global theorem](../../residual/README.md) · [Lean scalar checks](Balanced.lean) · [Axioms](lean.log) · [Exact replay](check.py) · [Results](check.log) · [Endpoint data](endpoints.csv)

Use even dimension $d=2n$ with at most n positive and n negative eigenvalues, mean trace one. A balanced probe is $(I+\sqrt a V)/d$, $a\ge1$, with V a traceless Hermitian involution. The action uses the variance subtraction $1/d$. **The units in this report change** to
$$
 s=d^3 S,\qquad t=d^2 T,\qquad \alpha=d\kappa,\qquad L=s+\alpha t .
$$
For $d=4$ these s,t equal the lowercase quantities in [the earlier range report](../../range/README.md) divided by 4 and 16 respectively. The action, bound and representation are supplied.

Write $d=2^m l$ with l odd, $k=2m+1$. Let W be the uniform signed law on k anticommuting Hermitian involutions $\Gamma_i$ at $a=2$. Let P use $a=1$ instead. These are maximum-size families. Indeed two anticommuting involutions can be put in the form $Z\otimes I,X\otimes I$ by pairing the eigenspaces of the first via the second. Every additional generator is $Y\otimes H$ by the two anticommutation equations. The remaining H's still anticommute and square to I. Iteration proves the divisibility bound and gives the converse construction starting with one involution.

## Results

* If $l>1$, a single explicit finite admissible measure with the **same point spectra** strictly improves both costs of every W by more than $1/k^2$ in the displayed units. It uses just one extra unsigned axis relative to a particular split realization. This rules out optimality at the W budget and every nonnegative multiplier. The first dimension is six.
* For $l=1$, $m\ge2$, the complete first-variation test over **all** balanced probes has the exact interval $[\alpha_-,\alpha_+]$ below. In dimension four this is $[1/36,3/8]$ in physical $\kappa$, including probes outside the five-dimensional vector span. For $k\ge13$ the upper obstruction changes to a product of three generators on a balanced three-plane. Beginning at $k=27$ it beats W before P does.
* These local tests leave room for global competitors. At fixed $\kappa=1/8$, P ties W in dimension 16 and beats it in every power-of-two dimension from 32 onward. At fixed $\alpha=1/2$ the balanced first variation passes for every $m\ge2$. There is no conclusion here about global optimality for $d=8$.

## Pair formula and the split-copy counterexample

Two balanced involutions split into two-dimensional blocks with anticommutator $2cI$ on each, by the argument of the [fixed-spectrum proof](../../geometry/README.md#the-fixed-spectrum-gap-identity-and-uniqueness). In any even dimension, the nonreal eigenvalues of the unitary product pair with their conjugates. The commuting remainder has matching multiplicities for signs $++$ and $--$, and likewise $+-$ and $-+$ by the two trace equations. Pair those spaces. Use $E$ for the average over blocks. For a W point and a probe put
$$
 r=\sqrt{a-1},\qquad z=\sqrt{2a},\qquad q=\max(r,|1+zc|).
$$
The product of the two operators multiplied individually by d has block trace $2(1+zc)$ and determinant $r^2$. Thus q is the mean of the two root moduli, and $2q^2-r^2$ is the mean of their squares, including multiple and zero roots. It follows that
$$
 t=(Eq)^2,\qquad s=2E q^2-r^2-t.
$$
Among W points $q=3$ on a repeated point and 1 otherwise, so
$$
 (s_W,t_W)=(4/k,1+4/k).
$$
For P the determinant vanishes and $q=1+c$, giving $(s_P,t_P)=(1+1/k,1+1/k)$. The crossing is $\alpha_P=(k-3)/3$. For $k=3$ P ties in action and improves size.

Now suppose $l\ge3$. Choose a frame $G_i$ on $\mathbb C^{2^m}$. In the first $l-1$ copies use paired blocks $\operatorname{diag}(G_i,-G_i)$ for every i, and on the last copy use $G_i$. These $\Gamma_i$ give one W realization. Let V swap each paired block and equal $G_1$ on the last. It is a traceless Hermitian involution. Put H equal to the uniform signed law on V at $a=2$. The swapped part anticommutes with every generator. In a W–H product, q equals 1 everywhere except for axis 1 and matching signs (probability $1/(2k)$), where q equals 3 on fraction $u=1/l$ of the blocks. In that event $Eq=1+2u$, $Eq^2=1+8u$. Hence the cross averages satisfy
$$
 s_{WH}=(6u-2u^2)/k<2/k,\qquad t_{WH}=1+(2u+2u^2)/k<1+2/k.
$$
On H alone the costs are $(4,5)$. For each of s and $t-1$ the value on $(1-e)W+e H$, $e=1/(2k)$, is strictly less than
$$
 (1-e)^2\,4/k + 2e(1-e)\,2/k + e^2\,4=4/k-1/k^2 .
$$
For example at $d=6$ the W values $(4/3,7/3)$ fall to $(292/243,515/243)$, as checked by all 64 ordered signed pairs. All W realizations have identical costs. The improving cross term was built for **one** realization. No conjugacy between different chirality multiplicities is used. The extra axis is compatible with the admissible matrix problem. It need not arise from the original m-pair binary algebra.

## The sharp first-variation interval at powers of two

For $l=1$, $m\ge2$, let $g(Y)$ be the average of L between Y and a W point. Testing the derivative in the direction of a trace-one atom is testing $g(Y)\ge L_W$. A failure yields a strict improvement with sufficiently small positive mass, by the exact quadratic mixture formula. A scalar multiple $bY$ with trace b can also be tested by dividing the whole perturbed measure's operators by $1+e(b-1)$ to restore the mean trace. Half the derivative is
$$
 b^2(g(Y)-L_W)+(b-1)^2 L_W .
$$
A trace-zero probe has nonnegative derivative by nonnegative cost. By integration the trace-one test also covers arbitrary competing distributions of these shapes of mean trace one with finite pair and cross costs.

Set
$$
 x=\sqrt{k-1},\quad R=(x+1)/(x-1),\quad
 \alpha_-=\frac4{k(R^2-1)-4}.
$$
For $k\ge13$ also set $y=\sqrt{(k-3)/3}$, $r_*=(y-1)/(y+1)$, $a_*=1+r_*^2$, so $k(1-r_*)^2=6a_*$. The upper endpoint is
$$
 \alpha_+=
 \begin{cases}
 (k-2)/2 & k\le11,\\
 [k(2-a_*)+12a_*-4]/4 & k\ge13 .
 \end{cases}
$$
Then $g(Y)\ge L_W$ for every balanced probe **if and only if** $\alpha_-\le\alpha\le\alpha_+$. For every interior multiplier, equality occurs exactly on the W points.

### The Clifford grade constraint

Use normalized matrix trace $\tau$. For each unsigned axis i put $C_i=(\Gamma_i V+V\Gamma_i)/2$ and denote its block values by c. Define
$$
 G=\sum_i\tau(C_i^2),\qquad H=\sum_i\tau(C_i)^2.
$$
Here H is a scalar. Products of up to m distinct generators, with phases making them Hermitian, form an orthonormal basis of Hermitian matrices for the real trace inner product. There are $2^{k-1}=d^2$ of these. Distinct products are orthogonal because their product is proportional to a nonempty proper subset product. For even length conjugate by a generator inside the subset to change sign, and for odd length use one outside it.

Let $h_j$ be the squared norm of the grade-j component of V. We have $h_0=0$, $\sum h_j=1$ and $H=h_1$. Multiplying $C_i$ by $\Gamma_i$ leaves the projection of V onto monomials commuting with $\Gamma_i$. A product of j generators commutes with j of the generators when j is odd and with $k-j$ when j is even. Consequently
$$
 G=\sum_{j\ \mathrm{odd}}j h_j+\sum_{j\ \mathrm{even}}(k-j)h_j
 \ \ge\ 3-2H\ \ge\ 1 .
$$
This lower bound has a dimension-independent coefficient of two on the mass outside grade one. The count uses the irreducible dimension, as the split-copy example shows.

### Lower endpoint

The generator chosen by W and its sign are independent and uniform. Use $Q$ for the mean of $E q^2$ over axes and signs, and A for the corresponding mean of $(Eq)^2$. Then $g=2Q+(\alpha-1)A-r^2$. Since $0<\alpha_-<1$ for $x\ge2$, at this endpoint $g\ge(1+\alpha)Q-r^2$. For $1\le a\le2$, ignoring the max in $q^2$ gives $Q\ge1+2aG/k$. Thus
$$
 k(g-L_W)\ge(2-a)(k-2(1+\alpha))+2a(1+\alpha)(G-1)\ge0 .
$$
Equality forces $a=2$, $G=1$, hence $V=\sum v_i\Gamma_i$. Then $c=v_i$ is constant on each axis. Equality in ignoring the max requires $|1\pm2v_i|\ge1$ for both signs, leaving only signed coordinate vectors.

For $r\ge1$ and $u=|zc|$, the average over signs of $q^2$ is at least
$$
 r^2+\frac{r+1}{2r}(u^2-(r-1)^2).
$$
Indeed on $u\le r-1$ use $r^2$, on $[r-1,r+1]$ the difference is $(u-r+1)(r+1-u)/(2r)$ and above it the difference is $(r-1)(u^2-(r+1)^2)/(2r)$. For $1\le r\le R$ insert $G\ge1$ and $\alpha=\alpha_-$. Multiplying the resulting lower bound for $(g-L_W)/(1+\alpha)$ by $2rkx$ gives
$$
 (r-1)(x+1-r(x-1))(r(x^2-x+2)+x^2-x)\ge0 .
$$
For $r\ge R$ use $g\ge\alpha r^2\ge L_W$. At $r=R$ choose $V=\sum_i \pm\Gamma_i/\sqrt{k}$ with any signs. Then $z/\sqrt{k}=R-1$ so q is constantly R. This proves sharpness from below, and $t=R^2>t_W$ at this extra contact.

### Upper endpoint

Here $\alpha\ge1$. Ignoring the max in the squared term gives $Q\ge1+2aG/k$. Also $A\ge1+2aH/k$ since $Eq\ge|1\pm z Ec|$. Inserting the grade bound gives
$$
 k(g-L_W)\ge k(2-a)+12a-4(1+\alpha)+2a(\alpha-5)H. \tag{1}
$$
For $k\le11$ we have $\alpha_+\le5$, so (1) with $H\le1$ gives zero as required for **every** a. Any P point gives equality at this multiplier and strictly improves above it.

To handle the larger k, we need a bound that measures the cost of clipping negative or small roots. Put $\ell=|r-1|$, $\eta=1$ for $r\le1$ and 2 otherwise. For a fixed axis and a block put
$$
 q_\pm=\max(r,|1\pm zc|),\qquad b=(q_++q_-)/2-1,\qquad f=(q_+-q_-)/2.
$$
Then $b\ge|f-zc|$ and $4b\ge u^2-\eta\ell^2$. For the latter inequality, it suffices to check the middle interval $\ell\le u\le r+1$ and the upper interval $u\ge r+1$. In the middle $4b-u^2+\ell^2=(u+r-1)(r+1-u)$. Above it $4b-u^2=-(u-2)^2$. For $r\le1$ use $r+1\le u\le2$, and otherwise use $2\le u\le z\le 2+\sqrt2(r-1)$ by squaring. It follows that
$$
 (1+Eb)^2+(Ef)^2\ge1+2Eb+(zEc)^2/2.
$$
Indeed $(Eb)^2\ge(Ef-zEc)^2$. Average over axes to obtain
$$
 k(A-1)\ge a(G+H)-\eta k\ell^2/2\ge a(3-H)-\eta k\ell^2/2 .
$$
Take two thirds of this and one third of $k(A-1)\ge2aH$. Hence
$$
 k(A-1)\ge2a-\eta k\ell^2/3 . \tag{2}
$$
For $a\ge2$ this implies $A\ge t_W$ whenever $k(a-2)\le4$, since $\ell^2=(a-2)^2/(r+1)^2\le(a-2)/k$. Otherwise $A\ge r^2\ge t_W$. The lower endpoint result now extends monotonically for these radii.

Suppose $k\ge13$ and use $\alpha=\alpha_+$. Then $4(\alpha-5)=(k-12)(2-a_*)>0$. For $1\le a\le a_*$, (1) gives $(k-12)(a_*-a)$ or better. For $a_*\le a\le2$ use $k(A-1)\ge2aH$ on four units of its coefficient $\alpha-1$ and (2) on the other $\alpha-5$ units. The H terms cancel. This yields
$$
 \begin{aligned}
 k(g-L_W)&\ge(2-a)(k-2(1+\alpha))-(\alpha-5)k(1-r)^2/3\\
 &=k(k-12)(1-r_*)(1-r)(r-r_*)/6\ge0 .
 \end{aligned}
$$

For sharpness let $u,v,w\in\mathbb R^k$ be orthonormal with $u_i^2+v_i^2+w_i^2=3/k$. Take the constant column $1/\sqrt k$ and the cosine and sine columns at $2\pi i/k$ scaled by $\sqrt{2/k}$. Orthogonality follows by summing first and second roots-of-unity harmonics. With $\Gamma(u)=\sum u_i\Gamma_i$ put
$$
 V=\mathrm i\Gamma(u)\Gamma(v)\Gamma(w).
$$
It is a traceless Hermitian involution. Multiplication out gives $C_i=\mathrm i(u_i\Gamma(v)\Gamma(w)-v_i\Gamma(u)\Gamma(w)+w_i\Gamma(u)\Gamma(v))$. These three Hermitian bivectors anticommute, are traceless and square to I. Thus $C_i^2=(3/k)I$ and $Ec=0$ for every i. At $a=a_*$ all $1\pm zc$ are at least $r_*$, and $A=1$, $Q=1+6a_*/k$. Substitution gives equality and strict improvement above $\alpha_+$, as claimed.

Affine interpolation gives the entire interval. Equality at an interior multiplier needs equality at both endpoints. At the lower endpoint the only possible extra contacts have $r=R$ and $A\ge R^2>t_W$. They cannot remain equal. This proves the stated interior rigidity of the first variation.

## What the upper blocker changes

For $k\ge13$,
$$
 \alpha_+-\alpha_P=(y^2+1)\left(\frac{3(y+2)}{(y+1)^2}-1\right).
$$
It is negative exactly for $y>(1+\sqrt{21})/2$, first at odd $k=27$. At that k, take $\alpha=8=\alpha_P$. The balanced three-plane probe strictly improves on the tied W and P by first variation, so even a prediction based on comparing their full costs fails. For any strict cross improvement $\delta=L_W-g>0$ the explicit mixture mass $e=\delta/(L_W+L(Y,Y)+2\delta)$ works by expansion and nonnegativity of g. The [exact check](check.log) also verifies the explicit mass $1/10000$ at $k=27,\alpha=8$ by a positive element of $\mathbb Q(\sqrt2)$.

For $d=2^m$, $m\ge2$, the direct P comparison at fixed $\kappa=1/8$ follows from $2^m/8$ versus $(2m-2)/3$ by induction from $m=4$. For $\alpha=1/2$ the lower endpoint is smaller since $kx/(x-1)^2>3$ for $x\ge2$ (equivalently $x^3-3x^2+7x-3>0$). These results specify the scaling used. They do not derive that scaling from the primitives. The tests leave open the full higher-spin minimization in irreducible dimensions, including split spectra. They are independent of any law of F18 execution.

## Verification

Run the following in this directory with Python 3.12, SymPy and Lean 4.36.0 with matching Mathlib.

~~~sh
python3 -B check.py
lean -j1 Balanced.lean
~~~

[Balanced.lean](Balanced.lean) checks the simultaneous mixing improvement, the radial chord, lower endpoint factor, clipping mean and both high-dimensional scalar inequalities. The representation arguments and assembly are mathematical proofs above. The [Python checks](check.py) are independent finite controls and exact algebraic identities. Neither checker assumes numerical rounding margins.
