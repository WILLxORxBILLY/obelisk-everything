# 04C · Exact growth from one verified policy

## 1. A polynomial bit algorithm for arbitrary explicit alphabets

Keep the cumulative all-start contract of [03C](../blueprint-cyclic/GROWTH.md). For integer radix $R\ge1$ form the **unscaled** rows $p$ at each target $i$, one indicator for each actual incoming fibre and $R e_i$ for the previous width. This last row is an accounting device. A policy $P$ independently takes one row at each target. Write $\beta=\max_P\rho(P)$ and $\lambda=\beta/R$. The exact pair for growth $\Theta((t+1)^d\lambda^t)$ can be found in polynomial bit complexity **without enumerating the policies**. The output for $\lambda$ is an integer polynomial for $\beta$, a rational isolating interval and the scale $R$. In general $\lambda$ is algebraic.

At a rational $q>0$ test the LP
$$v\ge0,\quad qv_i-pv\ge1\quad\text{for every available row }p\text{ at }i.$$
Feasibility implies $v>0$ and $Pv<qv$ for every policy, hence $\beta<q$ by diagonal scaling. Conversely if $q>\beta$, every $v_P=(qI-P)^{-1}\mathbf1$ exists. Among the finitely many policies take one maximizing the sum of these coordinates. Any row strictly improving its dot product would increase the sum by the nonnegative inverse argument of 03C. Thus $v_P$ is feasible, and multiplying by each inverse shows it is the least feasible vector. Minimizing the sum in the LP recovers this vector. Any choice of one **tight** row per target at this optimum solves its equations. This maximization over policies appears only in the existence proof.

## 2. Verify a candidate without trusting the LP

For the returned policy compute
$$ D(X)=\det(XI-P),\qquad N(X)=\mathrm{adj}(XI-P)\mathbf1.$$
Verify $(XI-P)N=D\mathbf1$ identically. Let $b$ be the largest real root of $D$, necessarily $\rho(P)$ by Perron–Frobenius. Require $b\ge R$. On the immediate right of $b$ check that all $N_i$ are strictly positive and
$$ XN_i-pN-D\ \ge0 $$
for every row. An identically zero slack is permitted. $D$ is positive there by monicity and maximality of the root. These are exact sign tests using the first nonzero derivative at $b$. Therefore the LP is feasible arbitrarily close to $b$ from above. This proves $b=\beta$. The policy realizes the least LP vector throughout this right neighborhood, by its equalities. By the resolvent proof of 03C,
$$d=\operatorname{ord}_b D-\min_i\operatorname{ord}_b N_i-1.$$
Indeed the old parameter is $z=R/X$, and its resolvent vector is $X N/D$ for this policy. This change of variable preserves pole orders since $\beta\ge1$. **Counting roots of the determinant alone can overstate the degree.** In the four-state shift example the determinant has multiplicity two and every numerator vanishes once. Its true degree is zero.

## 3. How many calls?

Maintain lower and upper endpoints $R$ and $\max(n,R)+1$ by row sums. Try the upper first. Bisect with §1, moving the lower endpoint on infeasibility and the upper otherwise. Test each new feasible policy by §2. Stop at the first valid certificate.

Every nonzero determinant, numerator and slack polynomial for any candidate has degree at most $n$ and height bounded for instance by $H=(n+1)!(n+R+2)^{n+2}$, by the determinant expansion and the row lengths. Any two **distinct** roots anywhere in this collection are separated by at least $2^{-\mathrm{poly}(n,\log(R+1))}$. To see uniformity, multiply the two relevant polynomials and take the primitive square-free part over the integers. Its degree is at most $2n$, its leading coefficient in absolute value at most $H^2$ by Gauss's lemma, and all roots have modulus at most $1+H$. In the discriminant formula, isolate the squared distance in question. The integer discriminant has absolute value at least one. Bounding every other difference by $2+2H$ and the leading factor by $(H^2)^{4n}$ gives the assertion. No factor counting policies enters.

$\beta$ itself is a root in the collection. Once an upper endpoint lies within that gap, its optimizing policy has no sign changes or denominator zeros between $\beta$ and that endpoint. Its determinant **must** vanish at $\beta$, since otherwise continuity gives a feasible finite LP solution at $\beta$, impossible by strictness. It passes §2. This proves a polynomial number of rational LP calls with polynomial-bit inputs. Polynomial determinant, univariate isolation, gcd and algebraic sign algorithms suffice. For the derivative tests one may use the same separation argument including derivatives, whose heights grow by at most a factorial. Bit complexity here refers to an explicit row list. A succinct product may have exponentially many such rows.

## 4. Reproduction

[Implementation](spectral.py) uses a fraction-free Bland tableau, integer polynomials and exact SymPy isolation. The algorithmic bound uses polynomial-time rational LP. There is no corresponding worst-case claim for the pivot count of this backend. The function `verify` checks the policy against the graph and regenerates the certificate without LP calls. Labels in `policy` are target-local indices, with zero the previous-width row. The graph and radix are part of the input to be authenticated separately. The pivot and search counters are instrumentation.

[28 records](evidence/spectral.jsonl) include all 19 report 03 cases. The three Fibonacci chains have $\lambda=(1+\sqrt5)/2$ and $d=0,1,2$. The first policy for `switch` wins a tie at 7, then fails the right-neighborhood test. At 4 the LP is infeasible. The next upper query produces a certified root of 4. The [synchronization examples](SEPARATOR.md) show why $\lambda=1$ by itself cannot decide finiteness.

For two letters at radix two the [graph-only decision](ALLOCATION.md) is even simpler. The general method also works for more letters and different radices.
