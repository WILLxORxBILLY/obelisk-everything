# Independent check of the Taylor enclosures

[Exact oracle](check.py) · [SIMD probe](probe.cpp) · [Cases](cases.txt) · [Log](audit.log) · [Generation](../proof/generate.py) · [Core arithmetic](../proof/core.h)

This audit addresses the eight scalar coefficient tables and their intervals. The comparison of the final scalar cost and the global traversal are separate obligations.

The selected paths are the eight smallest reported margins among the **267,968 successful pairs of pass one**. The 1,777 pending pairs in that pass enter no ranking. The smallest positive bound in the replay is $\mathtt{0x1.2b00f28p-35}$ at pair 264929, indices 636 and 671. This is a rounded proof margin. The actual slack may be larger. Later retries can have smaller margins.

## Replaying a weak leaf

Run `sh replay.sh /path/to/eleven/kernel_all.json` here with Python 3.12, python-flint 0.9.0, GCC and AVX-512. To rerank the cases independently run `python3 -B select_cases.py pass1.log pass1.bin 8` on the traversal's paired outputs. The saved cases make replay independent of that binary ledger. A star in a path rebuilds the Taylor series. A through L take respectively the lower and upper halves of w, m, d and the three partner coordinates. The selector keeps every path in the weakest exponent bucket of a selected pair. The probe repeats the actual bound computation on those paths and requires the logged minimum to match exactly in binary64.

For each point the oracle reconstructs the [734 boxes](../domain/README.md) and trims by scanning all 32 slices with integers in units of 1/1024. The C++ trimming tests use exact binary64 operations here. Multiplying the sign-checked shape inequality by the fourth power of 1024 and then by four gives integers with at most 47 significant bits throughout the grid. The resulting split endpoints are dyadic. The bisection guard in [run.cpp](../proof/run.cpp) stops before widths below $2^{-46}$ are halved. Even with a numerator of 31 left over from trimming, a midpoint accepted by this guard and its two half widths are representable.

## Coefficients and translation

The raw features indexed by $(a,b,i)$ are
$$
 (2\xi)^a d^b w^i=(1-w^2-2d^2+2wd-4m)^a d^b w^i .
$$
The exact oracle expands these expressions in FLINT polynomials. If $X$ lists the resulting coefficients as columns and $A+B\sqrt2$ is the symmetric raw matrix, the translated table is $XAX^t+(XBX^t)\sqrt2$. Every emitted interval is tested by rational sign and squaring in $\mathbb Q(\sqrt2)$. This checks **31,427 entries**, independently of the generating recurrence and of its square-root enclosure. An incorrect sign, omission of a nonzero monomial, or a bound rounded inward at the actual algebraic value fails the check.

The shift in `Mat::move` implements Horner translation. After the first descending sweep along one coordinate, the coefficient of degree $j$ is the Horner evaluation of terms at degrees $j$ and higher with that power factored out. After sweep $t$ (starting at one), degree $j\ge t-1$ has coefficients $\binom{k-j+t-1}{t-1}c^{k-j}$ against original degrees $k\ge j$. This follows by summing the previous sweep along the descending chain, using the hockey-stick identity. Degree $j$ freezes after sweep $j+1$, giving $\binom{k}{j}c^{k-j}$. The same reasoning applies to `Taylor::child` and shifts of the second point. Transposition swaps which point is being translated. Degrees sort the chains and the core asserts the required immediate predecessors.

**Radius scaling deserves a separate check.** A single upward-rounded radius product multiplying a signed interval would be unsafe in general. Here every trimmed radius is an integer at most 32 times a power of two. Bisection changes only the power of two. The raw maximum single-side degree is **nine** and the oracle checks this bound in the emitted basis too. Every radius product therefore has at most $5\cdot9+1=46$ significant bits, so the product used inside `Mat::move` is exact. Width guards keep it in normal range. A different grid or higher degree must recheck this fact.

## Rounding, tails and derivatives

A real interval is stored as $(-l,h)$. Negating it exchanges lanes. Adding upward in both lanes gives outward endpoints. For a product, taking the largest of the four upward signed products in each lane bounds both the supremum and the supremum of the negative. For scalar multiplication in a shift, a negative scalar first swaps lanes, then uses the positive magnitude in a fused multiply-add. Lower square roots use explicit downward rounding and upper ones the active upward environment. These statements require strict compilation, finite endpoints and active dynamic rounding. The probe checks the exception flags for invalid operations, overflow, division by zero and underflow.

The omitted tail on the unit cube has magnitude at most the sum of the absolute coefficients of total degree above three. The SIMD sum takes one maximum per endpoint pair, and adds it once. The child operation restricts the cubic and carries this same error until a rebuild. For each tested leaf the oracle independently expands the raw features at the last rebuild, sums the **exact** absolute higher coefficients and compares with this error. It then restricts the retained polynomial to the leaf by the multinomial formula, checking all 84 coefficients per kernel. At every one of the 64 corners the interval must contain both that cubic and a separate direct evaluation of the full raw feature matrix.

A uniform value error alone gives no derivative bound for an arbitrary function. The core's derivative intervals concern the **retained cubic**. At any point the tail may be replaced by a fixed scalar in the error interval to interpolate the comparison there, provided the corner and curvature bounds are uniform over that fixed scalar. The linear derivative of any retained monomial is bounded by its coordinate exponent times its magnitude. Its half pure second derivative uses the binomial coefficient of order two. The linear and pure quadratic leading coefficients are kept signed.

For an additional independent stress test the oracle evaluates the raw matrix at a non-dyadic offset $(-13,4,8,15,-6,11)/17$ in the leaf and extracts six first and six half pure second derivatives from one-side feature expansions. If $E$ is the parent tail bound and $r$ the ratio of leaf to parent radius in that coordinate, the derivative error of order $n=0,1,2$ divided by $n!$ is at most $E\binom9n r^n$. This follows termwise on the parent cube. Both the exact discrepancy and the enlarged intervals are checked. These derivative error allowances belong only to this stress test.

The exact coefficient and per-leaf tests independently corroborate these arithmetic steps. A successful sampled replay alone does not establish a global comparison.

## Final ledger

[Weakest-case selection](weakest.py) · [Paths and search modes](selected.txt) · [Final checks](final.log). From this directory run

```sh
python3 -B weakest.py ../proof/ledger > selected.txt
sh replay.sh /absolute/path/to/eleven/kernel_all.json selected.txt
```

The selector takes the eight smallest reported pair margins and the weakest pair in each search mode, retaining all paths tied in the minimum power-of-two bucket of a selected tree. The last number in each row is the mode. The probe retests those paths and identifies the weakest. For these nine pairs the oracle ran 49,571 containment checks. It additionally maximized each of the 64 final endpoint quadratics at the weakest accepted slab by evaluating its endpoints and its interior stationary point in exact rational arithmetic. These quadratics are inputs from the directed calculation. This extra check does not independently rederive every curvature and sign-loss bound.
