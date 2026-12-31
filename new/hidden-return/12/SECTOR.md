# Appendix A · A common period of 24

## A1 · The range of the theorem

Use the notation in [§2](REPORT-12.md). On any shift-averaged law,
$$
 |k|\le R,\quad |c+g|\le 2R,\quad
 |b+f|, |b+j|\le2r.
$$
For example $E[(C_i+C_{i+1})A_s]=2k$, while the absolute value of the integrand is two precisely on a C repeat. Pair the same sum with $B_{i+1}$ for the second bound. Pair $B_i+B_{i+1}$ with $A_i,A_{i+1}$ for the last two. Hence $\alpha\le R$. If $|k|\le R/5$, then $5q\ge 2R$, as required.

To connect to the interval count in [11 §2](../11/REPORT-11.md), choose the signs of A and C so the transformed $k$ is $-|k|$ and the transformed $c+g$ is $-|c+g|$. If needed, replace the three words by $A_{-i},C_{-i-1},B_{-i}$. This exchanges $c,g$ and $f,j$, preserving $b,d,e,k$. Thus $\alpha$ is the largest interval lower bound with the smaller available budget $q$. This change of variables is legitimate because the endpoint correlations hold at all pairs of dates.

The eight ordinary half-spaces defining the range are
$$
 9+4d+5e\ \pm10k\ \pm4(c+g)\ \pm2(f-j)\ge0
$$
with independent signs. Their smallest left side is $4(5q-2\alpha)$. These are restrictions on where we intend to decide the problem. They need not hold on every legal law.

<!-- page -->

## A2 · Proving completeness

An affine test is a list of nine integers in order $1,k,b,c,d,e,f,g,j$. Its evaluation must be nonnegative. [The proof file](data/poly.json) contains 27 representative tests with multipliers. Sign changes on A and C expand the list to 82. For each representative the [integer checker](../10/verify.py) reads a multiplier list $(m,0,u_0,\dots,u_{h-1},v_0,\dots,v_{h-1})$, $m>0$, $1\le h\le4$.

Keep the last $h$ endpoint pairs and the last B in a vertex. Shift in a new triple and number the resulting window from zero to $h$. Evaluate the test $G$ on the last step, with local products at its source. Give the edge cost
$$ mG+\sum_{i<h}u_i(A_i C_h-A_h C_h)
       +\sum_{i<h}v_i(A_h C_i-A_h C_h).$$
Initialize vertex values to zero, relax destination values downwards and verify explicitly that cost plus source value dominates destination value on every edge. Potentials telescope around each periodic word. Average over the law. All added terms vanish by the endpoint identity, proving necessity at **every** order. There are 13,440 checked edges across the representatives.

For the converse, each of 26 plans lists rows with positive rational weights followed by words in order A,C,B. The verifier checks their sum and computes all ten moments and **every** endpoint lag modulo the row length after mixing. It applies word symmetries, retains the eight requested means, and clears denominators. The resulting 90 distinct homogeneous points pass all tests and walls. Their lengths are 3, 4, 6, 8 and 12, all dividing 24.

<!-- page -->

## A3 · Why the finite calculation suffices

Here are the reproducible steps behind the completeness assertion. [sector.py](sector.py) calls the exact double description algorithm in [verify.py](../10/verify.py). Homogenize by replacing the constant one by a variable. All constants are positive. Select nine independent inequality normals by elimination, giving a pointed simplicial cone and its nine rays. All remaining intersections stay full dimensional because the first coordinate axis has a strictly feasible positive ray.

Insert one inequality at a time. Keep nonnegative rays. For adjacent rays with values $r>0$ and $-s<0$, form the combination with weights $s,r$, divided by the greatest common divisor. A transverse cut drops face dimension by one. Thus new extreme rays can only come from two-faces. The common active equalities specify the smallest face containing a pair of rays. Its only rays are that pair exactly when it is a two-face. The code checks this by exact incidence intersections.

The computed set of primitive rays is **equal** to the 90 listed homogeneous points. Every leading coordinate is positive, so the slice at one is their bounded convex hull. Rational phase-I simplex now gives a mixture of plans, preserving every requested lag including lags crossing a wrap. One may use at most nine vertices, by eliminating affine dependencies. This proves sufficiency and the common upper bound. Neither the completeness check nor the solver needs a numerical optimizer.

The [expanded table](data/expanded.json) records the inequalities and, for each vertex, the plan index and applied symmetry. Only an input with all eight entries has the stated decision guarantee. With omitted entries a feasible completion is sound and a universal cut using supplied coordinates alone is sound. Failure of a bounded completion alone need not reject all completions.

<!-- page -->

## A4 · An adversarial control and two divisors

In the eight-coordinate order the vector
$$
 x=(1,1,1,-7,-7,-7,5,5)/13
$$
has $q=1/13$, $\alpha=3/13$ and margin $-1/13$. It passes the 82 global tests. The further affine row
$$
 (47,-49,2,-23,19,21,15,-22,-10)
$$
evaluates to $-4/13$. Use $m=1$, $u=(-1,-1,-5,-4,-9)$, $v=(-1,-1,-3,-4,-6)$ in A2. [The replay](checks/exclude.py) checks all 16,384 edges. This proves impossibility globally and exhibits the danger of extrapolating the 82 tests.

Three feasible targets from [the examples](data/examples.json) establish sharpness.

* **Plan 0.** $f=1,j=-1$ imply $A_{i+2}=-A_i$ on each word. Every possible common period must be divisible by four.
* **Plan 19.** $k=b=f=j=1/3=R=r$ and $c=g=-1/3$. At any C repeat, saturation of the first inequality in A1 forces A at **every** date to match the repeated C. On such a word orient A positive. All C repeats are then positive. At their arrivals B is negative by $c+g=-2R$. Every B repeat is positive in that orientation by $b+f=2r$. Thus consecutive C repeats are impossible. The gap from one positive repeat to the next is odd since C alternates between them. All gaps are at least three. The required density $1/3$ forces equality on every orbit, also excluding orbits without repeats. Hence three divides any common period.

These arguments apply to each supported point because an extremal average leaves no positive weight on violations. The two targets need not use the same preparation.

<!-- page -->

## A5 · Excluding twelve

**Plan 22** gives
$$ y=(1,1,3,-9,-9,-11,7,9)/19 $$
at length eight, with $q=2/19$, $\alpha=5/19$. On a length-twelve word evaluate
$$
 127+2b-78c+76d+35e+31f-76g-27j+
 \sum_{h=0}^{11}w_h E_i[A_i C_{i+h}],
$$
where $E_i$ is the uniform phase average and
$$w=(-23,-21,-8,-12,-1,-6,-1,0,1,-6,1,-2).$$

Its minimum on **all** length-twelve words is zero. To verify this, fix one of the 4,096 A words. The coefficient at $C_i$ from the lag sum is $\sum_h w_h A_{i-h}$. All other terms live on adjacent states $(B_i,C_i)$. Initialize a four-by-four cost array with diagonal zero and other entries infinite. At each date replace entry $(s,v)$ by the minimum over $u$ of old entry $(s,u)$ plus the local edge cost from $u$ to $v$. Induction gives the minimum cost with those start and end states. Take the minimum diagonal after twelve steps, divide by twelve and minimize over A. [Python](checks/exclude.py) computes this recurrence. [Rust](checks/recheck.rs) independently fixes C and optimizes A,B.

For the target the lag terms all use $k$. The required cost is $-12/19$, impossible. Any common period must be divisible by twelve by A4. Twelve fails, and 24 works. This is a minimum **common period**. The proof does not require one target whose own minimum is 24.

Finally mix each obstructing target with a sufficiently small positive rational fraction of the zero vector, which is feasible by independent uniform signs at each of three phases. The margins become strict, all cells positive. For each forbidden candidate below 24, its exact feasible set is compact by finite simplex projection. Thus sufficiently small perturbations preserve the finite list of exclusions. This completes Theorem 12.1.
