# Bulk audit and a counterexample to the numerical enclosure

[Original bulk source][src] · [Driver][driver] · [Archived log][log] · [Reproduction](audit.py) · [Exact output](audit.log) · [Lean real-number obstruction](Root.lean) · [Axioms](lean.log)

## Coverage

In the [exact domain](../geometry/README.md), $0\le w\le1$, $0\le m=m_2\le1/4$, $-1/\sqrt6\le d\le1/\sqrt3$. The negative bound follows from $(w-2d)^2+2d^2\le1$. Thus [the initial grid][grid] on $[0,1]\times[0,1/4]\times[-7/16,10/16]$ covers even the closure. The spectral weight $s\le\sqrt{(1+w^2)(1+w'^2)}\le2$ fits in the eight closed slices. On a box put $l=\min|d|$, $r=\max|d|$ and $P=(1-w_{lo}^2)/2$. Then
$$2m\le P-l^2 + \max_d (w d-|d|\sqrt{1-2r^2})$$
where each factor w uses its favorable endpoint and d ranges over its box. Each initial box has one weak sign, so the maximum is at an endpoint. Squaring with a sign check gives an exact rational exclusion test. With the two other necessary tests in `outside`, the surviving **list**, not just its cardinality, agrees with the C implementation in both builds. There are 800 boxes, hence 320,400 unordered pairs. Exchange symmetry suffices. For identical base boxes one may work on $w<w'$ then take closure on the diagonal. In particular the symmetric exclusions at a bisection face leave no open hole.

These checks stop at the initial grid. The two numbers of attempted cells in the source log sum to 279,442,789. The second run starts over on 444 timeouts. Summing both passes does not count distinct certified leaves. Neither the failed IDs nor the final subdivision tree and inward margins are archived. [My replay](../cells/original.log) includes the original quick check and the sample `bulk k.txt 0 100 8 open1` (every hundredth pair) followed by the four timeouts with `bulk k.txt @ids 1 120 open2`, using the last column of open1 as ids. All 3,204 returned success. This is a diagnostic, not a rigorous check of these cells.

## Exact failure

The doubled pair envelope calls [rootr][root] near the lower spectral boundary. Let
$$P(r)=3r^4-sr^3+Z,\qquad 0\le256Z\le s^4.$$
The largest root lies between $s/4$ and $s/3$ since the signs at those endpoints are nonpositive and nonnegative and $P'=3r^2(4r-s)$. [The cell code][call] inflates a rounded Newton estimate by $1+10^{-9}$ to bound it from above. In the following table the compiled routine supplied r. The Python and Lean sign checks then use exact rationals.

| GCC 14.2 x86-64 | s | Z | reported upper r |
|---|---:|---:|---:|
| -march=native -ffast-math | 1/2 | $(2^{53}-1)/2^{65}$ | $281474977865983/2^{51}$ |
| -fno-fast-math -ffp-contract=off | 31/32 | $7932984984338431/2^{61}$ | $4362862144919033/2^{54}$ |

In both rows Z is the very next binary64 **below** $(s/4)^4$, the smallest positive representable decrement. In each, $r>s/4$ but $P(r)<0$. The second undershoot exceeds $7\cdot10^{-10}$. For the first build the first row also uses the least possible denominator of a dyadic $0<s<1$. For the second build the search tests every smaller dyadic denominator there for a one-step failure strictly above $s/4$. The analytic parameters can satisfy the scalar domain. For example take both $m_1=1/4$, both $m_2=4\sqrt Z$, $d=0$, $w=\sqrt{1-2(m_1+m_2)}$. The top cap is then 1/4 and does not cure the undershoot. This is a counterexample to a **subroutine contract**. I have no evidence that these exact inputs occurred in a production cell, that a particular pass decision changed, or that there is an admissible measure violating the action bound. Small root errors can have much smaller effects on an extremal value.

Run `python3 -B audit.py /path/to/finster-20261230` here. The procedure includes the pinned C file with its main renamed. Reassociation or an architecture change can move the fast-mode example. The proof in `lean Root.lean` with Mathlib v4.36.0 is independent of hardware once the returned rational is fixed.

## Repair and remaining obligations

* [enclose](audit.py) brackets the largest root by rational bisection. After 96 steps the width is $s/(12\cdot2^{96})$. A faster implementation may propose a Newton point and accept it only on the correct side by an exact polynomial sign test. Use outward endpoints for s and Z, increasing s and decreasing Z for the upper bound. For lower bounds where no root is guaranteed at the chosen extreme, use $s_{lo}/4$. No fixed relative padding is needed.
* [The independent contact proof](../cells/README.md) removes this root entirely from the near-word slopes. On the doubled family, the penalty derivative in r is $2(P_2+P_3r)(s-3r-Z/r^3)$. On $Z^{1/4}\le r\le\sqrt U$ its maximizer is the root clipped to that interval whenever the first factor is positive. A rigorous interval for the root suffices, including at a multiple root. Bound the free top vertex separately. The switch occurs at $s=4\sqrt U+P_3(U-V)/P_2$. The sign correction is a minimum of zero and the two quadratics in the absolute trace. A minimum of functions with a common upper curvature bound still has that bound in the chord sense. At a change of sign of R take the minimum of the signed costs, or bound the smooth pieces and verify downward derivative jumps at a zero.
* A global certificate still needs to bound every ingredient outward. This includes feature translations and Taylor remainders in `mkbase/mktab`, corner penalties, curvature and interpolation losses, all pruning and denominator tests, and evaluation of any chosen nonnegative constraint multipliers. Optimizing the multipliers may be heuristic if the final bound is reevaluated rigorously. A fixed $10^{-10}$ addition to a table radius or a $10^{-8}$ acceptance threshold does not establish those enclosures. Ordinary arithmetic in the interval helpers is rounded to nearest, with additional optimization permitted by fast math. Also `isc` returns a midpoint on disjoint intervals, which should instead invalidate a certified computation. I have no evidence that branch was taken.

The independent results establish the initial coverage and remove the singular neighborhood. They do **not** upgrade the bulk run to a proof. A new full outward run or a different global inequality remains necessary.

[src]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/bulk.c
[driver]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/allpoints.py
[root]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/bulk.c#L67
[call]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/bulk.c#L105-L116
[grid]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/bulk.c#L198-L211
[log]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/run_log.txt
