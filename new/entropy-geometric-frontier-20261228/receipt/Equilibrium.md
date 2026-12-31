# Equilibrium with a record already committed

[Report 29](README.md) · [Rational proof checks](equilibrium.py) · [Phases and curve](equilibrium.json) · [Results](equilibrium.log)

## 1. Which maximum?

Fix a binary sign $X$ and preserve an initial record $R$. Write $d=|EX|$, $g(b)=h_2((1+b)/2)$ in bits, $f(u)=g(\sqrt u)$. For a refinement let $m$ be the final conditional prediction, $q=Em^2$, $t=1+d^2-q$. The December 21 simultaneous **sum** uses spectral entropy $S=f(t)$ and conditional answer entropy $C=Ef(m^2)$. Joint entropy includes the label entropy and gives a different problem. No optimization principle is assumed.

At unrestricted equilibrium $t=q=(1+d^2)/2$ and the magnitudes of the conditional means are constant. See the two strict concavity inequalities in [Realization](../Realization.md). Indeed
$$
 (\ln2) f(u)=\ln2-\sum_{j\ge1}\frac{u^j}{2j(2j-1)}
$$
by integrating the series of the inverse hyperbolic tangent and taking the continuous endpoint.

**Constrained equilibrium.** Put $b_R=|E[X\mid R]|$. There is a unique $\tau\in[0,1]$ solving
$$
 \tau+E\max(b_R^2,\tau)=1+d^2 .
$$
Over arbitrary weighted refinements preserving $R$, the optimum is $f(\tau)+E f(\max(b_R^2,\tau))$. Equality requires exactly $m^2=\max(b_R^2,\tau)$ almost surely. Thus only parents whose old prediction was already too large remain above the common magnitude. At the optimum $t=\tau$.

**Proof.** The left side is continuous strictly increasing and brackets the right. For $d=1$ all predictions are forced. Otherwise use the tangent to $f(t)$ at $\tau<1$. Up to a constant the objective is bounded by the average of $f(m^2)-f'(\tau)m^2$. On each parent Jensen bounds that average by the value at the local second moment. The moment is at least $b_R^2$, and this strictly concave function peaks at $\tau$. All equalities follow. The prescribed magnitudes admit opposite signs in proportions giving the old mean. Assign child masses separately within the two original sign groups by the binary posterior formula. This proves weighted attainment. [The transcript theorem](Budget.md) tests actual instruments.

## 2. The unaltered finite packet

Take the counted prior and keep the 294 names. The 286 flats are forced. Each of eight active names has 256 plus and 256 minus phases of the four-slide sign. Thus $a=4/147$ is active mass, $d=6/7$ and $\tau=(d^2+a)/(1+a)=112/151$. The magnitude $\sqrt{\tau}$ is irrational. Rational rows cannot realize equality. Now forbid random splitting and duplication. A deterministic transcript can retain any fields but each original word goes to one leaf.

**Finite theorem.** Every such transcript satisfies
$$
 S+C\le f(37221/50176)+\tfrac4{147}g(55/64)=0.373513471513\ldots\ {\rm bits}.
$$
Equality holds exactly when every attained active leaf has bias magnitude $55/64$. This leaves about $1.63\cdot10^{-7}$ bit to weighted equilibrium. Revealing the sign completely gives $0.371232326641\ldots$ bit. The original named crossing gives $0.368644870490\ldots$ bit. Refining to the optimum leaves that crossing, with population and target unchanged.

**Proof including unequal leaves.** Set $u=220/256$, $v=222/256$, $t_0=d^2+a(1-u^2)$, $k=-(\ln2)f'(t_0)$ and
$$
 H(x)=(\ln2)g(x)+kx^2,\qquad 0\le x\le1.
$$
The tangent to the spectral term at $t_0$ reduces the required upper bound to $E_{\rm active}H(|m|)\le H(u)$. We prove it in every address. On a leaf of size $n$ write $l$ for the absolute excess of one sign over the other, so $|m|=l/n$. Total signed excess is zero. Hence the two orientations each contribute the same integer excess $j$ and $E|m|=j/256$ in this address. The parity of each leaf size equals that of its excess.

For each $x$ in $\{u,v,c=221/255,z=221/257\}$ the tangent to $H$ is a strict upper support except at contact. Indeed $H''(x)=2k-1/(1-x^2)$ decreases, the four contacts have negative curvature, and their tangent intercepts $J(x)=H(x)-xH'(x)$ exceed $H(0)$. This proves support also on the initial convex segment by its chord bound.

* For $j\le220$, the tangent at $u$ with positive slope gives the claim, with equality only at constant $u$.
* For $j\ge222$, use the tangent at $v$ with negative slope and $H(v)<H(u)$.
* For $j=221$, assign balanced leaves arbitrarily to either orientation. Both total sizes are odd. The smaller $n$ is at most 255. Use the tangent at $c$ on this side and at $z$ on the other. The bound on the sum is

$$
 nJ(c)+(512-n)J(z)+221(H'(c)+H'(z)).
$$

Since $J(c)>J(z)$ it peaks at 255, giving $255H(c)+257H(z)<512H(u)$. Thus even asymmetric leaves cannot interpolate to a better score.

All strict comparisons here have a [rational certificate](equilibrium.py). Sum the first 150 terms of the displayed series and its derivative, bounding each omitted absolute tail by $x^{150}/(1-x)$ at squared argument $x$. The two normalized score gaps exceed 37 and 14 millionths in natural units, respectively. No rounding decides a sign. Strictness and attainment also give equality in the initial spectral tangent. This proves the result for arbitrary partitions, including adaptive deterministic ones.

## 3. One retained comparison is enough

Number the nine installed bit positions from zero, least significant first. Write $w_i$ for the prescribed chronological word, $b_i$ for the minus bit (XOR at offsets 0, 4, 6 and 10 of the cyclic trace). Form
$$
 E_i=[((w_i\bmod128)\mathbin{\rm XOR}23)<9],
 \qquad Z_i=b_i\mathbin{\rm XOR}E_i .
$$
Equivalently mark residues 16 through 23 and 31. The seven-coordinate predicate is
$$
 w_4(1+w_5)(1+w_6)(1+w_3+w_3w_2w_1w_0)
$$
over the binary field, with subscripts here denoting bits. Direct enumeration gives exactly 18 marked phases of each sign. Thus each active address has two receipt cells with plus/minus counts $(238,18)$ and $(18,238)$. A single extra bit attains the bound and some new distinction is necessary. Finer subdivisions preserving these ratios in every leaf are allowed. The reduced ratio $119:9$ makes each leaf a multiple of 128 rows. Each orientation has 256 rows. This also classifies the possible optimal active cell sizes.

For this balanced two-code construction any deterministic **error flag computed from linear raw comparisons alone** needs rank at least seven per address. After orienting the codes there are 36 errors. Each fibre of rank $r$ has size $2^{9-r}$, which must divide 36. The above mask attains seven. This does not price an unrestricted decoder, the four-slide sign, or the creation of a live instrument. XOR and the products use [admitted read operations](native/Native.md) given the sign, raw axes and unit on active rows. Choose a constant code on flats. A private calculation retaining $b$ or all scratch in the observer's transcript would change the objective. The public optimum requires excluding those fields or reversibly cleaning them before release. The computation specifies a feasible comparison, with no requirement that it be selected.
