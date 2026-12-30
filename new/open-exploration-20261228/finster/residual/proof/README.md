# 03 · How to check the comparison

[Exact region](../domain/README.md) · [Penalty proof](../analytic/README.md) · [Endpoint and parabolic interpolation in Lean](Chords.lean) · [Axioms](lean.log) · [Independent arithmetic check](../independent/README.md)

The spectral variables on either side are ordered $(w,m,d)$. The seven-dimensional test includes the weight $s$ of the product. It covers more pairs than are geometrically realizable. There is no floating-point root search.

## 1. Reduction to four bounds

Use the [spectral inverse and pairing theorem](../../geometry/README.md), including their closure argument for singular products. Write $t=(1-w^2)/2-d^2-m$, $q=mt$, $\xi=t-m+wd$, $e=\sqrt{\xi^2+d^2-d^4}$. Use primes for the partner. Here $t$ is the larger paired product of **one** spectrum, unrelated to the original trace. Define
$$
 U=tt',\quad V=mm',\quad Z=qq'=UV,\quad b=\sqrt U,\qquad
 4Z^{1/4}=L\le s\le H=\sqrt{(1+w^2)(1+w'^2)} .
$$

Read the exact coefficients $A,B,C,D,E,F,G,R$ of the [kernel](../../kernel/README.md). For each sign $\sigma$ absorb it in $A,B,C$, retaining the symbols. Set $M=2A-B$, $g=A-B+C$, $h=2-D+E$, $P=h-Ms$. On every computed leaf check $h\ge0$, $P>0$, $P+gs/2>0$ and $288P+176gs>0$ on the whole weight range. The quantity upper bounded in the code is **minus** the desired normalized slack,
$$
 G + F(\sigma s-ww') + (D-7/8)s^2+A s^3+|R|ee'+\Phi+\text{loss}.
$$
Here $\Phi=P e_2+g e_3$ uses the magnitudes. By the [sign estimate](../../band/README.md) the loss can be taken as the maximum of zero and the following quantities over $0\le u\le\min(s,1+\sigma ww')$,
$$
 -2s(s-u)(D+Au),\qquad
 -s(s-u)\left(D+E+Bu-|g|(b-\sqrt V)/2\right).
$$
If both signed upper bounds are at most $-m_0$, apply the merging lemma there with the cost reduced by $m_0$. At $s=0$ the uncorrected constant term suffices directly.

The [determinant and cap lemmas](../analytic/README.md) give four choices for $\Phi$.

| Mode | Upper bound | Validity |
|---|---|---|
| 0 | $3Ps^2/8+gs^3/16$ | All s, by nonnegative chord slope |
| 1 | $Ps^2/3+gs^3/27+(288P+176gs)Z/(27s^2)$ | $s>0$ |
| 2 | $P(s^2/4+U+V)+gs(U+V)/2+(g(U-V))^2/(4P)$ | All s |
| 3 | Mode 2 with square numerator $(g(U-V)-\eta)^2$ and extra $\eta(s-4b)/2$ | $b>0$, $s\ge3b+V/b$, $\eta\ge0$ |

Use one choice on an entire closed s interval. The fourth uses a fixed dyadic $\eta$. Testing at the box upper bounds for $b,V$ is safe since for the actual $V$ the threshold is increasing from the actual $b\ge\sqrt V$ onwards. The other cases cover the transition, $U=0$, the multiple root and every boundary.

## 2. Weight first, then shape

[bound.h](bound.h) implements the following two successive chord bounds. The order matters. At a fixed **admissible** shape, interpolate the excess between weights $a$ and $b_1$, writing $s=(1-v)a+vb_1$. Permit the two endpoint formulas as algebraic extensions even below $L$ or above $H$. The bound needs to dominate the true cost only at the actual weight.

* The quadratic and cubic part is $u_2s^2+u_3s^3$ with $u_2=D-7/8+\alpha h$, $u_3=A-\alpha M+\beta g$. Use $(\alpha,\beta)=(3/8,1/16),(1/3,1/27),(1/4,0)$ respectively, the last for either vertex mode. Its excess over the endpoint chord is at most $c v(1-v)$, where $c=(b_1-a)^2\max(0,\sup(-u_2-3u_3s))$.
* The inverse term in mode 1 is convex in the required chord sense. Apply [inverseChord](Chords.lean) with $288h,176g-288M$ and multiply by $Z/27\ge0$. This is where a signed extension of Z over the shape box would be unsafe. The inverse-P correction in modes 2 and 3 is convex too, since the numerator is fixed and nonnegative and P is positive affine.
* For a fixed u take the positive part of the coefficient multiplying $s(s-u)$ and use $s\max(0,s-u)$ on the entire positive axis. That is convex. The supremum over u up to the box trace cap remains convex. This justifies using the price separately at the two endpoints even when u exceeds the lower endpoint.

Now hold the endpoint fixed. On the six normalized shape coordinates $[-1,1]^6$ use multilinear interpolation. For a smooth function the error above this interpolant is at most the sum of the positive parts of upper bounds for minus half the pure second derivatives. Indeed adding a quadratic of that coefficient makes the slice convex, with chord loss at most that coefficient. Apply in each variable in succession. The same statement holds with upward jumps of first derivative.

[core.h](core.h) builds interval jets with value, gradient and half of each pure second derivative. Its product rule is $H(fg)=gHf+fHg+f'g'$. In this paragraph write $J=ww'$ and let $r_2,r_3$ denote the multipliers of P and g in the chosen formula, excluding the inverse-P and $\eta$ terms. Write $r_i=r_i^0+c_i T_0$, with $T_0=0,Z,U+V$ respectively. The ordinary implementation differentiates the products directly. The tighter option regroups the identical half derivative into
$$
 (s^2-r_2)HD+r_2 HE+(s^3-2sr_2+r_3)HA+(sr_2-r_3)HB+r_3 HC
 +(\sigma s-J)HF+HG-F'J'
 + (Pc_2+gc_3)HT_0+(P'c_2+g'c_3)T_0'.
$$
Here $HJ=0$. In the vertex modes charge a uniform upper bound for the inverse correction at the endpoint. For the extra $-2\eta\sqrt U$ use separate convexity of the negative square root of a nonnegative concave function, only on boxes with both t's nonnegative.

For $|R|ee'$ use $e=\|(\xi,d\sqrt{1-d^2})\|$. Along a coordinate the absolute first derivative is at most the speed of this vector, and the second derivative from below is at least minus its acceleration norm. In $(w,m,d)$ order one can take speeds $|d-w|,2,\sqrt{(w-2d)^2+1}$ and accelerations $1,0,2+3|d|/(1-d^2)^{3/2}$ on the full starting box. Multiply by the radius and radius squared respectively. Thus for a coordinate on the left charge
$$
 e'\left(|HR|e+|R_i|\,\mathrm{speed}+|R|\,\mathrm{acceleration}/2\right).
$$
Absolute values and norms have upward derivative jumps at zeros. The same rule works for the other side.

For each price bracket take its negative and add the analogous lower-curvature allowance, uniformly in u. Use a uniform upper bound on the $|g|$ correction. Maximize at each vertex, which is safe by convexity of a supremum of linear functions of the bracket coefficients. The endpoint calculation for $(s-u)(q+fu)$ checks zero and the two ends. An interior maximum requires $f>0$, $fs-q>0$ and $f(2u_{max}-s)+q>0$, with positive maximum bounded by $\max(0,q+fs)^2/(4f)$. These two derivative tests use upper bounds.

## 3. Restricting the interpolant to possible inputs

For each of the following quantities, interpolation of the **upper** endpoint data at the vertices has nonnegative value on feasible inputs. Adding a nonnegative multiple to the upper estimate is therefore safe. The choices of multipliers are heuristics. Acceptance always checks their effects with directed arithmetic.

1. $s-L$ since each q is separately concave and nonnegative when both t intervals are nonnegative. Otherwise simply use $s$.
2. $H-s$ since H is separately convex.
3. $s^4-256Z$ on boxes with both t intervals nonnegative. Use convexity of the fourth power and separate concavity of Z.
4. $\xi-|d|\sqrt{1-2d^2}$ on either side, adding $r_w^2/2+r_d^2$ to its corner values to compensate the concave quadratics of $\xi$. The starting boxes each have one weak sign of d. On either half interval the subtracted term is concave, so its negative needs no allowance.

The final test at each of 64 vertices has the form
$$
 (1-v)x+vy+c v(1-v),\qquad 0\le v\le1 .
$$
If $c=0$ take the larger endpoint. Otherwise use [peak](Chords.lean) with upper bound $\max(x,y)+(c-|x-y|)_+^2/(4c)$. Every vertex must give at most $-2^{-35}$. A successful leaf covers the full weight interval by closed bisections, for both signs. The minimum recorded for it covers the whole six-coordinate box intersected with the domain.

## 4. From exact numbers to intervals

[generate.py](generate.py) pins the original JSON by SHA-256, substitutes $2\xi=1-w^2-2d^2+2wd-4m$ symbolically, retains both rational components, and brackets $\sqrt2$ by integer square root at 160 bits. Exported binary64 endpoints are checked as exact fractions. Each form is a bilinear table of monomials with one-side degree at most nine.

Translation works by repeated descending Horner additions on each chain of exponents. For each axis and pass $j=0,1,\ldots$, add the center times coefficient $k$ to coefficient $k-1$ for all $k>j$ in descending order. The final entries are the binomial expansion about that center. Scale by the radius powers. After applying this to both arguments, retain **all** terms through total degree three. The tail error is the sum of the absolute upper bounds of **all** remaining coefficients on the unit box. Thus, at each query point one may treat each omitted value as an unknown **constant** offset within its error interval throughout the interpolation proof at that point. No use is made of a bound on omitted derivatives. Offsets enter every value and corner enclosure. Children retranslate the cubic exactly in interval arithmetic and inherit the entire offset allowance until a fresh expansion is built.

The derivative intervals sum absolute contributions of nonconstant monomials with the appropriate exponent multipliers. The corner evaluation groups by parity, then takes sums and differences in each axis. The [independent oracle](../independent/README.md) checks the coefficient change and selected enclosures from the raw unexpanded kernel.

[run.cpp](run.cpp) starts from the 734 closed boxes of [Report 01](../domain/README.md), sorted by w, m, d indices. In each coordinate it tests 32 slices with the exact intersection criterion, keeping the closed span of the possible ones. At this stage all endpoints are multiples of $2^{-10}$. The polynomial test uses fewer than 53 significant bits. [ledger.py](ledger.py) recomputes this using integers. Each subsequent radius has a numerator of at most five significant bits times a power of two. A product of up to nine such radii is exact, including after dyadic subdivision. The width guard prevents a split below $2^{-46}$ and the checker tests exact representability of each midpoint. Smaller shape boxes are excluded only by necessary inequalities using outward arithmetic. The sole delegation test uses both spectra with $0.697107\le w\le0.717106$ and $\xi\le0.0099999$, strictly inside the [earlier certificate](../../cells/README.md).

All interval operations use binary64 with upward rounding, endpoints stored as negative lower and upper. Thus a lower product negates an input before rounding and negates the result exactly. The vector translation and multiplier updates use explicit upward fused multiply-add. Lower square roots use embedded downward rounding. The remaining upper roots use upward rounding. The only precomputed non-dyadic constant for the bounds, one third, uses adjacent hexadecimal endpoints. Decisions on splitting and multiplier proposals need not be exact. The checker requires AVX-512, dynamic rounding and assertions, prohibits fast-math, disables implicit contraction and checks rounding state, gradual underflow and floating-point exceptions. Compile with [build](build) as supplied. The scope is this arithmetic model and compiler platform. The C++ implementation itself has no formal compiler verification.

## 5. Exact ledger and independent reproduction

Use GCC 14.2, an AVX-512 x86-64 host, Python 3.12 and zstandard 0.25. The [source pin](../../README.md) provides the only external mathematical input. From this directory run

```sh
sh replay.sh /absolute/path/to/eleven/kernel_all.json
```

[replay.cpp](replay.cpp) consumes the complete [tree stream](ledger/trees.bin.zst) and [summary](ledger/summary.csv.zst). It reconstructs the boxes from scratch and checks all leaves, starting with the negative pole. It shares the arithmetic and bound implementations with the search. It ignores the heuristics that chose each split. It verifies every accepted lower bound and the exact hexadecimal pair minimum, tests all exclusions and delegations, and requires precisely one tree per pair with no trailing data. Assertions are required. Any unproved cell or absent record aborts verification. [Replay output](check.log) · [Weakest cases](ledger/weak.csv) · [Coverage and raw-stream hashes](assemble.log).

The tree stream is a concatenation of little-endian unsigned 32-bit pair ID and byte count, then that many bytes in preorder. Index the [boxes](ledger/boxes1024.csv) starting at zero. Pair $(i,j)$ with $i\le j$ has ID $734i-i(i-1)/2+j-i$. The ID and the following tree determine all rational endpoints exactly.

| Byte | Semantics |
|---|---|
| 0 through 5 | Bisect that coordinate, lower child first. Order w, m, d, then partner. |
| 6 | No admissible point |
| 7 | Delegate to the proved contact neighborhood |
| 9 | Recompute the exact-polynomial enclosure on this same box, one child |
| 16 through 51 | Both signs and the full weight range certified with slack at least $2^{16-\mathrm{byte}}$ |

The terminal record is a **six-dimensional box times the whole allowed weight interval**. Its internal one-dimensional tests are recomputed on replay. The summary gives the minimum on computed leaves alone, never a positive lower bound on contact itself. Coverage is a count of closed boxes. Common faces may be checked twice. No mass or volume estimate is inferred.

To repeat the search instead, generate the tables and build the searcher.

```sh
python3 -B generate.py /absolute/path/to/eleven/kernel_all.json > /tmp/finster.tensors
./build /tmp/finster.search
OMP_NUM_THREADS=4 /tmp/finster.search /tmp/finster.tensors 0 1 3200 /tmp/first.bin > /tmp/first.log
```

That first bounded pass intentionally returns nonzero if any job is open. The [batch history](ledger/runs.csv) reports all retries. For a reproducible direct search by final settings use [search.sh](search.sh), which reads only the search-mode choice per pair. Mode 0 uses the ordinary depth policy, 1 refines weight intervals further, 2 also uses the regrouped derivative, finer dual choices and earlier Taylor rebuilds. Log and tree order within a batch can vary by thread scheduling. [ledger.py](ledger.py) sorts successful trees, checks complete coverage and topology, and fails for a gap. It also checks the minimum exponent against each hexadecimal minimum. The flags under [build](build) apply to both executables. The original discovery runs used the same bound formulas with checks added later for midpoint representability, input degree and the rounding environment. The saved trees have to pass the final verifier under all checks.

A redundant pass for ID 267467 starts by bisecting the six coordinates in order then the first three once more. [stratify.cpp](stratify.cpp) tests each of those 512 sectors independently, producing [all sector records](alternate/strat.log). [join.py](join.py) produces the [alternate tree](alternate/trees.bin.zst) and [aggregate](alternate/joined.log). This second partition is excluded from the canonical counts.

```sh
./build /tmp/finster.sectors stratify.cpp
OMP_NUM_THREADS=3 /tmp/finster.sectors /tmp/finster.tensors /tmp/strat.bin >/tmp/strat.log
python3 -B join.py /tmp
```

A separate [exact rational audit](../independent/README.md) checks all transformed matrix entries and discharges additional tests at the weakest leaves. The Lean files verify scalar mathematics. The proof of the implementation and the full traversal are computer-assisted and have not been formalized end to end.
