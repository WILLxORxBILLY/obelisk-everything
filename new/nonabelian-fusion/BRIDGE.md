# Theorem W. One moving equation can be omitted

Fix the Yang–Lee law of [U](FORCE.md), a translation origin and an output at infinity. A comb with $d$ ratios has $d+1$ other finite sites. Choose a binary path starting active and containing no adjacent vacua. Fix the formal monomial of [Pivot](PIVOT.md) and a rational regular series with constant one.

**One omission.** For any choice of one moving site to omit, the second-order equations at the other $d$ moving sites determine exactly one such series. They force both null equations at **every finite site**, including the omitted site and the origin. In fact the coefficient map sending an array to its constant and those $d$ residual arrays is injective even on the normalized system for an arbitrary binary string. This latter statement is uniqueness only.

**At nine.** Any six of seven moving equations give the same 21 columns, channel by channel. Each is an infinite series with coefficient bound $73^{|m|}$. This concerns whole equations at all orders. V's five of six test concerns first-order comparisons to decide path legality. These are different tests.

[Complete](Complete.lean) proves the theorem in the formal Euler representation. The proof below also gives the precise obstruction when constant defects are erased. We use ordinary complex analysis at the realization layer to discuss the resulting germs. No new primitive gate or physical state preparation enters.

## Comparing actual coefficient operators

Number moving sites from zero. Set $X_i=z_{i+1}-z_0$, $t_s=X_{s-1}/X_s$ for $1\le s\le d$, and let $\epsilon_i=1$ mean vacuum. In grade $\ell$ represent an array by
$$
 X_0^{-\ell}\prod_{i=0}^d X_i^{e_i/5}\sum_m f_m t^m,\qquad
 e_i=1+\epsilon_{i+1}-\epsilon_i.
$$
Set the two outside cuts to $m_0=\ell$, $m_{d+1}=0$. The Euler derivative $E_i=X_i\partial_{X_i}$ multiplies coefficient m by $b_i=e_i/5+m_{i+1}-m_i$. Lean uses arrays indexed by functions from a finite set to the natural numbers. Interior cut s is stored at index $s-1$.

For distinct sites let S multiply by the intervening product of ratios. In [Shifts](Shifts.lean) the endomorphisms $G=\sum_{p\ge0}S^p$ and $W_{ij}=\sum_{p\ge1}pS^p$ are finite at each coefficient. Both inverse laws for $1-S$ hold and $W_{ij}=G^2-G$. [Ratios](Ratios.lean) implements $r_{ij}=X_i/(X_i-X_j)$ by $1-G$ for $i<j$, by G for $j<i$. The multipliers commute. With $r=r_{ij},u=r_{ik},v=r_{jk}$ at three distinct indices, telescoping the intervals gives
$$
 r_{ji}=1-r,\quad ru-rv+uv-u=0,\quad r-r^2=-W_{ij}.
$$
[EulerSeries](EulerSeries.lean) verifies on these arrays that the E commute and
$$
 [E_k,r_{ij}]=(\delta_{ki}-\delta_{kj})(r-r^2).
$$
These are the product rules used below. In particular differentiating a pole is part of operator composition.

Write $A_i=10X_i^2 D_{i+1}$, $C_i=25X_i^3 H_{i+1}$, using the numbering in U. Eliminate the origin derivative by translation. With $F_i=25E_i^2-15E_i+2$ the scaled Euler expressions are
$$
\begin{aligned}
 A_i&=F_i+\sum_{k\ne i}(2u^2-10uE_k),\\
 C_i&=-F_i+\sum_{k\ne i}
 (25u E_kE_i-5u^2E_i-2u^3+5(u+u^2)E_k),\qquad u=r_{ik}.
\end{aligned}
$$
For example the free second derivative in A contributes $25(E_i^2-E_i)$, while the origin contributes $10E_i+2$ and combines with the moving derivatives to give the displayed poles. In C the free term uses $E_i(E_i-1)$ because the rightmost derivative has already acted.

## The collision and its exact repair

[EulerWeyl](EulerWeyl.lean) and [Mixed](Mixed.lean) expand the products on an arbitrary input vector using the preceding Weyl rules. Put $s=1-r$. The two identities are
$$
\begin{aligned}
 [A_i,A_j]&=20(r-r^2)(A_i-A_j),\\
 [A_i,C_j]&=30(r^2-r)C_j-30r^2s A_j\\
 &\quad+\big(50(s^2-s)E_j+20s^3-10(s+s^2)\big) A_i .
\end{aligned}
$$
Here $E_j A_i$ differentiates the result of $A_i$. Each proof separates the pair, one common spectator and distinct spectators. The last commute. After product expansion the single-spectator remainder factors through $ru-rv+uv-u$. Summing gives the exact actions. This derivation uses neither a normal-ordering oracle nor a bracket hypothesis. The normal-symbol checks in [Weyl](Weyl.lean) are independent.

Let $c_i=\epsilon_i\epsilon_{i+1}$. [Readout](Readout.lean) identifies the scaled operator with the previously defined rational recurrence, even for illegal labels and arbitrary grade,
$$
 A_i^{(\ell)}=10L_i^{(\ell)}+(2\epsilon_0+10\ell-2c_i)I.
$$
The inside constant poles telescope and the remaining shifts are exactly the interval sums. Substituting into the first bracket gives
$$
 [L_i,L_j]=-2W_{ij}(L_i-L_j)+\tfrac25(c_i-c_j)W_{ij}.
$$
Hence equality of the edge products suffices for the uncorrected bracket. Conversely that bracket gives a seeded solution by [Closure](Closure.lean) and [Radial](Radial.lean). The first-order test of [V](FORCE.md) on any such solution forces equality on successive edges. Thus the following three conditions are equivalent at every arity.

1. All adjacent products have the same value.
2. The normalized grade-zero bracket holds on every array.
3. There exists a seeded simultaneous normalized solution.

[Bracket](Bracket.lean) proves the cycle. Active start pins the common value to zero. Without it the all-vacuum word has all products one and passes even at infinite order. This word violates the fusion rule. Restoring the boundary datum removes the ambiguity. On a legal path the repair at each new coefficient is unique since one nonzero diagonal fixes the scalar. The bracket propagates that repair to all residuals of the same degree.

## Two pivots eliminate the missing sites

At positive total degree let a and b be the first and last positive interior cuts. At sites $a-1$ and b respectively, twice the grade-zero diagonal of L is
$$
 m_a(5m_a+2e_{a-1}-3),\qquad m_b(5m_b+1-2e_b).
$$
Both are positive since $0\le e_i\le2$. Even for a single positive cut the sites are distinct. If an array with zero seed has vanishing L readings away from j whenever all lower coefficients vanish, its first nonzero coefficient is impossible. At least one pivot survives. Applying this to a difference gives the uniqueness with one omission.

For existence use the full A solution from the first bracket. Set $Y=C_j f$. In the constant coefficient of $(C_j+A_j)f$ the free terms cancel, and the sum is
$$
 5 b_j\sum_{k<j}(5 b_k-1) f_0=5 b_j\epsilon_j f_0=0,
$$
where b is evaluated at zero grade and order. If j has a vacuum then $e_j=0$ by separation. For $i\ne j$ the mixed bracket now gives
$$
             A_i Y=30W_{ij}Y .
$$
The right side is strictly lower in the coefficient recursion. The two-pivot argument gives $Y=0$. [TwoPivots](TwoPivots.lean) proves this directly for every moving site. In particular no permutation of the analytic germs is needed to transfer the third-order equation.

## Sharp converse for a block of omissions

Omit exactly the moving sites $a,a+1,\ldots,b$ and keep only the other moving second-order equations. Let $r=b-a+1$. Restriction to the internal ratios $t_{a+1},\ldots,t_b$ gives a **bijection** from formal solutions to arbitrary rational series in those $r-1$ variables. Setting the seed to one fixes just the constant. No convergence condition is imposed on these free data.

Here is why the off-diagonal terms give no hidden constraints. Call a multi-index internal if all its positive cuts are between $a+1$ and b inclusive. Both cuts at a retained site are then zero. Any nonempty interval shift incident to a retained site would consume a positive cut outside the internal set, so every retained equation vanishes identically at every internal index.

At any other index at least one outer pivot is retained. If both were in the omitted block, all positive cuts between them would be internal. Give internal indices depth zero and every other index its total degree. Every shift in a retained row decreases depth strictly. The same holds for the commutator of two retained rows. Thus the original simultaneous repair theorem applies with this new depth and with the retained sites as its index set. Its initial data are the whole internal face. This proves existence and uniqueness for arbitrary face data without dividing at a resonant diagonal.

[IntervalData](IntervalData.lean) proves this for normalized L on separated paths and spells out the adjacent pair result for A with active start. The grade-zero identification transfers it to A for every block. For two neighboring omissions the free sequence can differ from the full column for the first time arbitrarily late, or even grow factorially. Hence no fixed finite precision in **order** can restore the missing uniqueness. This statement concerns formal solutions of a reduced system. The origin and third-order equations are also absent in this converse.

Through total degree N the kernel dimension is $\binom{N+r-1}{r-1}$ by counting the free monomials. The construction respects truncation, since every off-diagonal retained term lowers ordinary degree too. At nine and degree three, block lengths one through seven give dimensions $1,4,10,20,35,56,84$. [Exact basis checks](test_interval.py) solve 588 systems on the 21 paths and verify every one of the 9702 basis vectors against all retained rows. This proves sharpness for the guarantee over **arbitrary** omissions. It makes no classification of disconnected omitted sets.

## The origin by grade transport

An operator raising the grade by a extracts $X_0^{-a}$ from the result. Write $M_j=X_0/X_j$ and $Z_a=\sum_j M_j^a(5E_j+a-1)$ with grade increase a. The identities
$$
 E_k^{(\ell+a)}M_j^a=M_j^a(E_k^{(\ell)}-a\delta_{kj}),\qquad
 r_{ij}(M_j-M_i)=M_j
$$
follow from interval translation. Fix $A=A_i,M=M_i$. Write brackets with the output grade on the left action. [Modes](Modes.lean) and [Translation](Translation.lean) verify
$$
\begin{aligned}
 [A,Z_1]+10MA &=10Z_1+20M,\\
 [A,Z_2]+20M^2 A &=30MZ_1+20Z_2+150M^2,\\
 [A,Z_3]+30M^3 A &=50M^2Z_1+40MZ_2+30Z_3+500M^3,\\
 [Z_a,M]&=-5M^{a+1}.
\end{aligned}
$$
After grade extraction the two origin operators $10D_0,25H_0$ are $Q=Z_1^2+2Z_2$ and $J=Z_2Z_1+Z_3$. Indeed $5\partial_0,-5B_0,-5B'_0$ correspond to $-Z_1,Z_2,Z_3$. For the full A solution [Origin](Origin.lean) obtains
$$
 A_i^{(2)}Q f=20Q f,\qquad A_i^{(3)}J f=30J f+30 M_i Q f .
$$
After subtracting the grade correction in Readout, the last positive cut pivot in U kills Q and then J. This completes existence. Uniqueness with one omission identifies every candidate with this solution.

## From arrays to the Fibonacci line

[Estimate](Estimate.lean) proves $|f_m|\le K^{|m|}$, $K=1+d(d+6)$, by the slope estimate of Pivot applied to the actual recurrence. For $d>0$ the finite majorant telescopes with
$$
 B_n=K^{-n}\left(\frac{d+2+2n}{K-1}+\frac{2K}{(K-1)^2}\right),
 \qquad B_n-B_{n+1}=\frac{d+2+2(n+1)}{K^{n+1}}.
$$
[Converge](Converge.lean) builds continuous multilinear forms for the monomials, repeating each coordinate with its prescribed multiplicity. Bounding each degree by the product of geometric sums gives analyticity and the exact homogeneous series whenever $K\|t\|_\infty<1$.

On the actual path fiber let S be the set of vacuum positions, g a common scalar per vacuum, and $t_i=s_i^5$. [CombLine](CombLine.lean) constructs the vector with components
$$
 g^{|S|}\left(\prod_{i\in S}s_i\right)\sum_m f_{S,m}(s^5)^m.
$$
It transforms by the prescribed fifth-root characters. The empty component equals one at zero, so division gives an analytic local representative. Its polarized norm is positive near zero by continuity. [Tangent](Tangent.lean) proves the singleton differentials there are $g\,ds_i$. For $g\ne0$ the differential is injective. This leaves the gauge free locally. [Exchange](EXCHANGE.md) supplies the connection normalization on paper.

**Scope.** Lean proves both formal Euler identities, their instantiated all-order consequences and convergence to the displayed analytic vector. The coordinate change from unscaled pointwise differential operators, termwise analytic differentiation, global continuation and identification of the polarized variation remain paper steps. A positive local line alone does not prove a global Hodge theorem.

**Independent replay.** [Integer jets](test_radial.py), [origin modes](modes.py) and [mixed matrices](mixed.py) test arbitrary inputs as well as solutions. Changing the cubic pole fails. [Bracket.obl](Bracket.obl) computes the six jump verdicts on the 64 active-end paths by AND and XOR. It tests every omission of one or two comparisons and closure under supplied bit toggles. The native checks operate on Boolean data. Rational and analytic claims use the proofs above.
