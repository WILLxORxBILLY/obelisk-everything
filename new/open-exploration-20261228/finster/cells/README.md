# A replacement proof at all three contacts

Run `sh replay.sh /absolute/path/to/eleven/kernel_all.json` here with Python 3.12, python-flint 0.9.0 and g++ 14.2 on x86-64. [Independent results](replay.log). [Original quick replay and two bulk sample counts](original.log). All references below are to [af428fa8][src].

Use the normalized variables of [the geometric audit](../geometry/README.md). Write $s=\sum|\lambda|$ for the spectral weight of a pair, not the action. The claim here covers both poles at $s\le .65$ and the positive pole at $s\ge1.35$ whenever both points have $|w-1/\sqrt2|,\xi\le 1/100$. By the domain lemma $3d^2\le1$, so $|d|\le\sqrt3\xi$ first, then $|d|\le (1+2^{-10})\xi$ since $\xi\ge |d|\sqrt{1-2d^2}$. The positive high end of $s$ is at most $\sqrt{(1+w^2)(1+w'^2)}<1.52$ by the trace norm inequality.

## From spectra to the endpoint functions

In the pole formulas put $\sigma=\pm1$, $M=\sigma(2A-B)$, $g=\sigma(A-B+C)$, $P=2-D+E-Ms$, $U=m_1m'_1$, $V=m_2m'_2$, $Z=UV$ and $b=\sqrt U$. Here A through G and R are the eight scalar coefficients of the [kernel](../kernel/README.md). For pairs with products $p\ge p'$ and sums of magnitudes $a,s-a$, the penalty subtracted from
$$
 (7/8-D)s^2-\sigma A s^3-F(\sigma s-ww')-G-|R|ee'
$$
is $P e_2+g e_3$, where $e_2=a(s-a)+p+p'$, $e_3=p(s-a)+p'a$ and $e^2=\xi^2+d^2-d^4$. Here $e_2,e_3$ use magnitudes. Expand the elementary symmetric polynomials to check the formula.

For signs use [the pole identity][sign]. Its two losses $X,Y$ are nonnegative, $X+2Y=s^2-t^2$ for trace $t$, and the last term after division by s has magnitude at most $|g| bY/2$ since $|p-p'|/s\le b/2$. [slope.py](slope.py) encloses $D+\sigma A u$ and $D+E+\sigma B u-|g| b/2$ strictly above zero for $0\le u\le s$ on each stated strip. For $s\ge1.35$ this addresses only the correction at positive trace. The opposite pole itself must still be bounded in the bulk. The common $R$ term uses Cauchy–Schwarz.

At fixed $r=\sqrt p\in[Z^{1/4},b]$ allow **all** $a\ge2r$. The maximum penalty is at $2r$ or the free vertex $a_*=s/2-g(p-p')/(2P)$. The unconstrained vertex value is
$$P(s^2/4+p+p')+g(p+p')s/2+g^2(p-p')^2/(4P).$$
It increases with p at fixed Z since $P>|g|s$. If the top vertex is feasible, use its value. Otherwise move any feasible vertex to the last feasible p, which exists by compactness and must have $a_*=2r$. Thus the maximum then comes from the doubled family alone. This avoids differentiating a numerically determined root.

On the low strip the doubled slack has positive derivative in s at every fixed r. The same holds at the free top vertex. The interval proof encloses the coefficients by their linear terms plus the norm of everything higher. It checks the two derivatives by differentiating the displayed formulas using $e_2=2rs-3r^2+Z/r^2$, $e_3=r^2s-2r^3+2Z/r$ for the doubled family. The minimum over fixed r is increasing. At a switch the two descriptions agree because the top vertex coincides with the doubled value and bounds every doubled value. There are only finitely many switches by the quadratic vertex test. At $s=4Z^{1/4}$, $4(b-Z^{1/4})\ge(U-V)/b$ and $P>|g|b$, so the top vertex is below the constraint or on it. The doubled penalty decreases with r there, by its derivative $2(P+gr)(s-3r-Z/r^3)$. Thus all four magnitudes are equal at the endpoint used for the bound. On the high strip the free top slack is decreasing, so use the upper trace norm endpoint. The interval calculation also checks feasibility there.

## A genuine tail and directed chord bounds

[The original series code][jets] extrapolates from two coefficients 30 degrees apart. No bound on subsequent ratios follows. [The original driver][driver] also uses a degree-eight truncation for a lower denominator bound, and some remainder sums assume $|d|\le\rho$ even though the box allows more.

[contact.py](contact.py) works at 192-bit Arb precision. Translate the exact certificate to the six coordinates $(w-1/\sqrt2,\xi,d)$ and their partners, and retain total degrees through six. A remainder bounds the sum of absolute discarded coefficients weighted at $H=.01002$. Products add every discarded convolution plus both propagated errors and their product. For $(1+x)^\alpha$, $0<\alpha<1$, the binomial coefficients decrease in magnitude from order one. If the weighted absolute sum of x is $u<1$, orders after six cost at most $|\binom\alpha6|u^7/(1-u)$. The constant terms underneath the roots are exactly $1/64$ for each product and $9/4$ for the squared upper endpoint. In the vertex correction use $P>1019/1024$ from the same full norm bound. Exact vanishing of orders zero and one follows from [the contact check](../kernel/check.py), unchanged by replacing the denominator of a term with a double zero.

Put $\rho=\max(|w-1/\sqrt2|,\xi,|w'-1/\sqrt2|,\xi')$, scale the coordinates by $1/\rho$, and set $v=100\rho$. The omitted terms after dividing by $\rho^2$ cost at most $10^4$ times their norm at H, since each input is bounded by $vH$ and every omitted degree exceeds two. For R keep orders through two. The product of scaled norms is at most $1+(1+2^{-10})^2<2.1$. Charge 2.1 times the remaining norm of R. The retained R stays positive by the constant-minus-tail test. Enlarge each scaled norm to $\sqrt{y_\xi^2+y_d^2}$, dropping the negative quartic. This loses accuracy in the safe direction and removes all radial derivatives of the norms.

[faces.cpp](faces.cpp) checks the negative of this lower bound on the three faces $y_w=\pm1,y_\xi=1$. Exchange symmetry covers the other three. The code upper-bounds its corners. For the polynomial part it retains the signed constant second derivative of pure squares and uses absolute monomial bounds elsewhere. For the subtracted norm product the upper bound on the second derivative of the lower bound costs at most $|R_{ii}|hh'+2|R_i|h'$ for a variable of the first norm h, interchanging partners as needed. This follows from convexity and the unit Lipschitz bound. At a zero norm the derivative jump of the lower bound is downward. The chord loss is therefore still at most the positive curvature bound times width squared over eight. Apply in each coordinate.

Input intervals are outward-checked hexadecimal endpoints. All cost sums, magnitudes, square roots and curvature losses use IEEE binary64 rounding toward positive infinity. Negative corner coefficients use lower absolute powers via negated products. Both children use the same split point. The executable requires assertions and tests dynamic rounding. All worst upper bounds are below $-2^{-17}$. Thus the slack on these strips is at least $2^{-17}\rho^2$. This face calculation alone does not certify the intermediate spectral weights.
[sign]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/nine/Forced2.lean#L6-L73
[jets]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/jets6.py#L43-L66
[driver]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/local6.py
[src]: https://github.com/WILLxORxBILLY/obelisk-everything/tree/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230

## Closing the entire spectral neighborhood

[strip.py](strip.py) treats the **remaining** spectral weights in this same neighborhood, including all orientations. Write $T_0=U+V$, $h=2-D+E$. The free top value bounds every penalty even if its vertex is infeasible. Expanding the slack leaves a cubic
$$
 (M/4-\sigma A)s^3+(7/8-D-h/4)s^2+
 ((M-g/2)T_0-\sigma F)s+Fww'-G-hT_0
$$
minus $(g(U-V))^2/(4P)+|R|ee'$. On $[.65,1.35]$ for the positive pole and $[.65,1.52]$ for the negative pole, bound the subtracted terms by absolute norms as above, with $ee'\le2H^2$. Check the sign conditions separately, using $|\operatorname{tr}AA'|\le1-ww'$ when the trace is negative. For a cubic f on $[a,b]$ the Bernstein coefficients are $f(a), f(a)+(b-a)f'(a)/3, f(b)-(b-a)f'(b)/3, f(b)$. Form these as jets **before** bounding by the norm. Every coefficient after both losses exceeds $1/64$ by interval arithmetic. The Bernstein weights are nonnegative and sum to one.

Consequently the [support and stability theorem](../geometry/README.md) holds **unconditionally for all probability measures whose positive-trace points almost surely satisfy** $|w-1/\sqrt2|,\xi\le .01$. Zero and negative traces require no such restriction. The equality classification and the constrained optimum follow in this class. No support cardinality, orientation or atomicity hypothesis is used.

**Review correction.** In the first version of slope.py the correction in the derivative of the free slack was added with the wrong sign. It is $-M(g(U-V)/(2P))^2$ since $P=h-Ms$. The current [replay](replay.log) includes the corrected derivative and the additional cubic check. Both strips still pass without subdividing the shape coordinates.
