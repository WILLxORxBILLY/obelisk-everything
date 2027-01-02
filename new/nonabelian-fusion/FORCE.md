# Theorem U. Five local comparisons force the Fibonacci equations

**Scope.** This theorem derives the coefficients of a differential law from a declared class of realizations and three rules of composition. We then construct and continue the period column directly. The proof uses neither existence of Yang–Lee chiral blocks nor a choice of special functions at higher arity. The Gauss functions reappear as a calculation of the two-channel exchange. [Harmonic descent](HARMONIC.md) supplies an independent route to O's polarization from the braid action and the general compact Kähler harmonic metric theorem. The paper proof and the checked implications are distinguished below.

## 1. Which law does the record force?

The source consists of distinct finite marks with one output at infinity. The mathematical realization uses translation-invariant scalar germs with the same comparison at every site. Supply a monic second derivative at site i whose repair is linear in the scalar and its first derivatives, summed over other sites j. Each summand sees just the two named derivatives and their nonzero complex difference. Its coefficients are holomorphic, with covariance under common complex scaling and no other length or index dependence. These are **added hypotheses**. Pairwise locality and linearity are substantial restrictions. The native dictionary supplies neither a complex derivative nor a physical field.

Scaling forces a derivative coefficient to be a constant divided by the difference, and a scalar coefficient to be a constant divided by its square. Evaluate the scaling law at difference one. The full menu is consequently
$$
 \partial_i^2 f=\sum_{j\ne i}
 \left(\frac{b\partial_j+c\partial_i}{z_i-z_j}+
              \frac{e}{(z_i-z_j)^2}\right) f.
$$
Retain the Fibonacci rule $\tau\tau=\tau+1$ and vacuum deletion. Supply nonzero distinct leading powers x and $y=rx$ for a pair returning $\tau$ and vacuum respectively. The powers here are actual exponents in a common affine normalization, with no shifts by arbitrary integers. All five local readings below must be available with nonzero leading terms in a common normalization, allowing different external channels. In particular the fused active label must have the same two powers against the third input. This uses enough remaining labels to realize both possible triple outcomes. At nine the remaining six labels admit either matching resultant. The question is which local comparison law admits this record. No fifth root, conformal weight or connection matrix is supplied as numerical data.

Place the first mark at zero. Test the next mark at distance w with remote spectators fixed and distinct. The leading coefficient of the comparison after multiplication by $w^2$ is
$$
       P(p)=p(p-1)+(b-c)p-e .
$$
The term involving the derivative at zero uses translation. For the next test place the third mark at distance z, with $w/z$ small and z itself small relative to the others. The leading powers are $w^p z^q$. At the third site the corresponding coefficient is
$$
       C(p,q)=q(q-1)+(b-2c)q-2e-bp .
$$
Indeed the derivatives of the first two sites with the same denominator give $-q$ in the scaled equation. The difference of their denominators times the derivative at the second mark scaled as $z\partial_w$ contributes p. More explicitly the term after translation is $z w/(z-w)\,\partial_w$. The two center readings give $2q$. The remaining spectator terms disappear at this leading order. These are indicial tests on a nested expansion, so no claim of differentiability of a bare asymptotic equivalence is needed.

After an active pair the two choices are available again. After a vacuum pair the third mark is alone, hence the exponent is zero. This gives exactly the following five residuals, normalized by the common nonzero x. Set $u=e/x$.

| Test | Comparison | Residual |
|---|---|---|
| P | $P(x)/x$ | $x-1+b-c-u$ |
| Q | $P(rx)/x$ | $r^2x-r+rb-rc-u$ |
| L | $C(x,x)/x$ | $x-1-2c-2u$ |
| M | $C(x,rx)/x$ | $r^2x-r+(r-1)b-2rc-2u$ |
| V | $C(rx,0)/x$ | $-2u-rb$ |

All five vanish **if and only if**
$$
          x=1/5,\quad y=2/5,\quad b=2/5,\quad c=0,\quad e=-2/25 .
$$
Indeed $C(x,q)-P(q)=-cq-e-bx$ vanishes at two distinct q, giving $c=0$ and $e=-bx$. The pair roots give $xy=-e$, hence $b=y$. Vacuum deletion forces $y=2x$. The root sum gives $x+2y=1$. Direct substitution proves the converse. See [Indicial.force](Indicial.lean) over an arbitrary characteristic-zero field. Dividing by b gives exactly the level-two equation with second derivative coefficient $5/2$ and double-pole coefficient $h=-1/5$.

This comparison has a strict logical boundary. It presupposes a compositional *rule for the leading terms*. The later construction supplies actual solutions. Changing the action menu changes what can be forced. For instance multiplying every solution by $\prod_{i<j}(z_i-z_j)^s$ preserves its projective line but shifts both pair exponents. Conjugating the differential law introduces cross terms of the form $(z_i-z_j)^{-1}(z_i-z_k)^{-1}$ and changes the vacuum normalization. Thus the projective line alone cannot select the scalar normalization.

## 2. Minimal repair and exact tolerance

In the original algorithm take X to be the proposed laws, S a sublist of the five zero tests, T joint acceptance and A the permitted interventions on a finite verdict bank below. The cost here is the number of individual binary readings. On the complex models one presumes exact equality. We also give a separate real-valued robustness result.

At fixed $r=3$ each of the following rows satisfies precisely four comparisons. Its name gives the one failure.

| Failure | x | b | c | u |
|---|---:|---:|---:|---:|
| P | 1/5 | 3/10 | 1/20 | −9/20 |
| Q | 1/4 | 3/8 | 3/16 | −9/16 |
| L | 3/17 | 6/17 | 1/17 | −9/17 |
| M | 1/5 | 2/5 | 1/5 | −3/5 |
| V | 1/7 | 3/7 | 0 | −3/7 |

Compare each row with the true law at $r=2$. Omitting any one reading collides. At fixed r the normalized residuals are affine in these four columns. Average the rows of any nonempty failure set to realize exactly that set. With the true law this gives all 32 records by rational coefficient candidates. The failing candidates are counterexamples to inference from a reduced list of tests. They are not being asserted to give consistent braided theories. All five tests are needed even adaptively on the accepting branch. This lower bound uses only the individual comparison menu. An installed global acceptance predicate would have a different price.

[Indicial.obl](Indicial.obl) encodes this same bank in five paired ports of comparison bits. The hit is the single all-clear record. Each turn toggles one failure bit, then selects the corresponding rational representative. The intervention is explicitly supplied, with no claim that it physically interpolates models. Under composition any two distinct records are separated by translating the first to zero. Thus the least future record has 32 states. [law.py](law.py) regenerates the source, including all labels, from the rational witnesses. [native.py](native.py) checks the receipt, witnesses, future count and all twelve individual judgment reversals. The arithmetic producing the verdicts is external to the interpreter.

**Sharp tolerance.** Fix a real $r>1$. Minimize the maximum absolute normalized residual over $x>0,b,c,u$ real. Put $W=3r^3+4r^2+14r-3$. The exact answer is
$$
             \delta(r)=\frac{|r(r-1)(r-2)|}{W}.
$$
The dot product of the five residuals with
$$
 (2r(r^2+1),-2(3r-1),-r(r^2+2r+2),5r,(r-1)(2r+1))
$$
is $-r(r-1)(r-2)$. The sum of absolute weights is W, proving the lower bound. Equality occurs at
$$
 W(x,b,c,u)=(3r^2+2r-3,\ r(5r+3),\ 4r(r-2),\ -r(2r^2+3r-1)).
$$
[Indicial](Indicial.lean) checks both directions. For $r=3$ the price is exactly $1/26$. As $r\to1$ the price tends to zero. A precision-only inference that the exponent ratio must be near two is false without excluding near-coincident powers. This bound concerns the declared normalized equations, with no conversion into a gate leakage or a physical noise rate.

**The full complex error region.** Write $w$ for the five weights above, $d=r(r-1)(r-2)$ and $R$ for a proposed residual vector. For any complex $r\ne0,1$ temporarily allow $x=0$ in the five normalized polynomials. There is exactly one coefficient tuple producing R if $w\cdot R=-d$, and none otherwise. In fact put $(P,Q,L,M,V)=R$, then recover
$$
 \begin{aligned}
 s&=\frac{2Q-2r^2(1+L)+2r-(3-r)r(P-L)+(r-1)V}{5r(r-1)},\\
 x&=1+L+2s,\quad b=P-L-s,\quad u=(-V-rb)/2,\quad c=s-u.
 \end{aligned}
$$
The first, third and fifth comparisons force these last four expressions in terms of $s=c+u$. The second gives the first displayed equation. The coefficient of M is $5r\ne0$, so the weighted equation fixes the remaining reading. [Indicial.image](Indicial.lean) verifies the image in both directions.

Consequently for nonnegative tolerances $t_i$ the **closed** residual image intersects the five complex disks $|R_i|\le t_i$ precisely when
$$
                 |d|\le S=\sum_i |w_i|t_i .
$$
Necessity is the triangle inequality. If $S>0$, use $R_i=-(d/S)t_i\overline{w_i}/|w_i|$ at nonzero weights and zero elsewhere. For $S=0$ use zero. The actual image removes the affine slice $x=0$ by the inverse formula. Under strict inequality one can keep $x\ne0$ when all tolerances are positive, by an arbitrarily small perturbation of x. Thus the exact uniform **infimum** for complex coefficients with $x\ne0$ is $|d|/\sum_i|w_i|$. This formulation handles vanishing weights and distinguishes unattained limits. The real positive minimum above is stronger on its specified domain.

In particular suppose $|r|\ge1$ and the relative separation $|1-1/r|\ge\sigma>0$ is independently known. If every absolute residual is at most $\eta<\sigma/26$, then
$$
                 |r-2|\le\frac{52\eta}{\sigma-26\eta}.
$$
Indeed $\sum_i|w_i|\le 3|r|^3+4|r|^2+16|r|+3\le26|r|^3$. Divide by $|r|^3$, giving $|1-2/r|\le26\eta/\sigma$, and use $|r|\le2+|r-2|$. No reality assumption enters this implication. The constant 26 here is a convenient upper estimate.

The executable construction uses the declared constant one, five free binary complements and four distinct products by change. Four is minimal in this XOR and AND model with arbitrary fan-out. The all-clear answer has Boolean degree five because every verdict vector occurs. With m product gates, express the output as an affine form in inputs and gate outputs. Substitute the gates in reverse topological order, reducing to multilinear form after each step. A gate occurs at most once in any squarefree monomial, and its replacement is a product of two affine forms in earlier symbols. Each elimination adds at most one to degree. The maximum degree is therefore $1+m$. This cost starts after reading the verdicts and does not include the external rational comparisons or any device.

## 3. Why all orders close

Write $z_0$ for the origin, $x_i=z_i-z_0$ for the other finite sites and let the output be at infinity. Use the following differential operators, where B has its own dependence on the evaluation variable t.
$$
\begin{aligned}
 B_i(t)&=\sum_{j\ne i}\left(\frac{\partial_j}{t-z_j}+
                        \frac{h}{(t-z_j)^2}\right),\\
 D_i&=\tfrac52\partial_i^2-B_i(z_i),\qquad
 H_i=B_i(z_i)\partial_i-\tfrac15 B_i'(z_i),\qquad h=-1/5 .
\end{aligned}
$$
The derivative in the prime acts only on t. We first impose $D_i f=0$ only for $i>0$. In the ratio coordinates of [Pivot](PIVOT.md) the scaled operator $G_i=x_i^2D_i$ is triangular. Its diagonal on a legal comb channel at m is
$$
 \Delta_i(m)=\tfrac12\left(u_i(5u_i+2e_i-3)-2m_{i-1}\right),
 \quad u_i=m_i-m_{i-1},\quad e_i=1+\epsilon_i-\epsilon_{i-1}.
$$
Here $m_0=m_N=0$, $N=d+1$ and the two endpoint bits are zero. The coefficient domain permits the fixed fractional leading powers and arbitrary formal power series in the d coarse ratios. All nonconstant shifts subtract a positive integer on a nonempty consecutive interval when reading predecessors. Every coefficient comparison is finite.

**Exact commutations.** For $i\ne j$ set $r=z_i-z_j$. With all rational factors multiplying on the left,
$$
\begin{aligned}
 [D_i,D_j]&=-2r^{-2}(D_i-D_j),\\
 [D_i,H_j]&=3r^{-2}H_j+2r^{-2}\partial_j D_i
                   -\tfrac45 r^{-3}D_i+\tfrac65 r^{-3}D_j .
\end{aligned}
$$
A reproducible algebraic proof uses [brackets.py](brackets.py). Replace derivatives in normal order by symbols y. For monomials of differential order at most two the commutator of symbols P and Q is the antisymmetrization of
$$
  \sum_a P_{y_a}Q_{z_a}+\frac12\sum_{a,b}P_{y_a y_b}Q_{z_a z_b}
$$
by the product rule. It suffices to check exactly two and three sites. Indeed write each operator as the pair terms plus a sum of individual spectator terms. In $D_i$ the term for spectator a differentiates only a. In $D_j$ or $H_j$ the term for a different spectator b differentiates only b or j. Neither differentiates any coefficient of the other. Thus distinct spectator terms commute. The remaining discrepancy is the two-site one plus a sum of three-site differences. The program shifts $z_j$ to zero **after** differentiation, then checks each symbol coefficient by polynomial cancellation in the other coordinates. All coefficients are translation invariant. This finite verification is independent of the number of inputs. Changing the potential weight to $-1/4$ fails both identities. A contribution such as $\partial_j D_i$ means the composite, including derivatives of its coefficients.

For $i,j>0$, $i\ne j$, the product rule now gives
$$
 [G_i,G_j]=\frac{-2x_i x_j}{(x_i-x_j)^2}(G_i-G_j).
$$
For example $[D_i,x_j^2]=-2x_j^2/(x_i r)$ from the two derivative readings at j and zero. If T is the product of ratios from the smaller index through one before the larger, the multiplier in this bracket is $-2T/(1-T)^2$. Its constant term is zero. This is the crucial closure property. The identities apply formally because each rational inverse difference expands as a monomial times a geometric series in a nonempty ratio product, and translations have already been eliminated.

**Independent polynomial verification.** [Weyl](Weyl.lean) takes $a=1/r$, $u=1/(z_i-z_s)$ and $v=1/(z_j-z_s)$ for spectator s. The ordinary derivative symbols at i, j, s are p, q, t. In the file P, Q, R are the pair parts of $D_i,D_j,H_j$. A spectator contributes $U(u,t),U(v,t),W(v,q,t)$ respectively. For example the mixed second derivative of R in p and q equals $-a$. In the reversed product for the second bracket this yields $-aP_{ii}$ after using $P_{ij}=-P_{ii}$. For a spectator the additional first derivative of W in q is $-U(v,t)$, giving the term $-U(v,t)P_i$ in site3. Both spectator defects are polynomial multiples of $a(v-u)-uv$, which is zero. The kernel checks the two identities after summation over any finite set and the scaled factor calculation. The dictionary from differential products to these polynomials still uses the product rule above.

**Coefficient repair.** Suppose all equations vanish below a given positive total degree. At a new m choose any provisional coefficient and let $R_i$ be the residual of $G_i$. The bracket implies
$$
               \Delta_i R_j-\Delta_j R_i=0
$$
at this index. Only the diagonals on the left can see the current residuals. Every term on the right sees smaller total degree. At the first positive entry of m the pivot is strictly positive. Subtract $R_i/\Delta_i$ from the provisional coefficient. This kills **every** residual, independently of the chosen nonzero pivot. Other terms of this degree are unaffected. The constant seed one already solves every equation at degree zero by legality. Induction gives existence and uniqueness at all orders. The large-slope choice and majorant of Pivot therefore apply to the simultaneously solved equations. Convergence follows without invoking a sewing theorem.

[Closure](Closure.lean) proves existence and uniqueness by constructing the successive repairs. [Radial](Radial.lean) instantiates the exact rational coefficient equations, triangularity, pivot and the implication from the scaled bracket. The bracket itself is established by the normal-symbol computation and the expansion argument above. The link from differential operators to formal series is outside the Lean kernel.

## 4. The omitted site and the missing simple pole

An error in a differential identity could in principle be invisible to all the nonzero-site pivot comparisons. There is a second, reverse direction of comparison that rules this out.

Put $Y_2=D_0 f$, $Y_3=H_0 f$. For $i>0$ the first commutation gives
$$
              (D_i-2/x_i^2)Y_2=0 .
$$
Once $Y_2=0$ is known, the second commutation gives $(D_i-3/x_i^2)Y_3=0$. Each $Y_\ell$ is translation invariant and belongs to the original formal monomial class times $x_1^{-\ell}$. Indeed $\partial_0=-\sum_{i>0}\partial_i$ on translated germs, and $x_1/x_i$ is a product of nonnegative powers. Each ordinary derivative costs at most one inverse $x_1$ and each reciprocal difference at zero has the same bound. Higher powers behave multiplicatively.

Compute the shifted diagonal in that class. Site 1 loses $\ell$ from its Euler exponent. For every later site the sum of preceding Euler exponents loses $\ell$, canceling the subtracted $\ell$ in $x_i^2 D_i-\ell$. At the first site the subtraction is included by setting $m_0=\ell$ in the very same diagonal formula. Keep $m_N=0$. All other shifts remain strictly triangular. At a first nonzero term, take the **last** positive entry of $m_0,\ldots,m_{N-1}$, say $m_j=a>0$. Such an entry exists even for a constant residual. At site $j+1$ the diagonal equals
$$
                       a(5a+1-2e_{j+1})/2>0 .
$$
A contradiction. [Radial.residual](Radial.lean) proves this vanishing for any positive integer shift in the rational recurrence, including $\ell=2,3$. Thus both missing equations hold. This is why the level-three relation that removes the simple poles in [Ward](Ward.lean) need not be an independent null-vector postulate.

## 5. What the comparison buys

The logic of this route is ordered as follows.

1. The five observations select the local law. The all-order bracket forces the simultaneous series, and the backward test handles the omitted identities. [Pivot](PIVOT.md) gives the convergence estimate directly.
2. [Exchange](EXCHANGE.md) uses these identities to continue the solution as an actual braid column with the required symmetric F gauge. The origin relation transports to all sites. Its final section gives the direct root extension and all-strata dimensions at nine, including changes of output.
3. [Harmonic](HARMONIC.md) constructs a polarized variation for that same representation using ordinary compact Kähler theory. [S](YANG-AUDIT.md) compares the two lines by the signed moving-sphere degree and degeneration, and [T](SEWING.md) reconstructs the filtration. These two comparisons use the individual variation and the flat restriction to sectors. In this route the latter also follows from the leading coefficient factorization in Exchange. The proof of O before comparison can use the usual ribbon gluing independently.
4. The earlier estimates and geometric arguments in O, P, Q and N are unchanged. The new route bypasses both the individual conformal-block Hodge existence theorem and the Virasoro intertwining-operator existence theorem for the nine-point result. Classical harmonic metrics, analytic continuation, the moduli interpretation and the remaining geometric arguments still have paper status. The proof does not add a physical gate or identify every differential comparison with a native operation.

### Prior work

The differential operators are the familiar level-two Belavin–Polyakov–Zamolodchikov equations at the Yang–Lee parameters. Compare [Dubédat, Commutation relations for SLE, §3](https://arxiv.org/pdf/math/0411299v4) for the second-order commutation principle and the Virasoro references in S for the null equations. Stochastic evolution is not used. [Godfard's rigidity theorem](https://arxiv.org/pdf/2303.15366v2) and [Simpson's harmonic bundle methods](https://archive.numdam.org/item/PMIHES_1992__75__5_0.pdf) precede this application. The claims here concern the explicit comparison menu, the sharp loss and the constructive path from local comparisons through the simultaneous recurrence to the required line. No claim of historical priority is needed.
