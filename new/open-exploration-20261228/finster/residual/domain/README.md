# 01 · Exact domain of the remaining comparison

[Interactive explorer](domain.html) · [Shape map](spectra.png) · [Boundary chart](boundaries.png) · [Grid audit](boxes.png) · [Lean proofs](Maps.lean) · [Axioms](lean.log)

**Result.** Two ellipses and a single interval describe the shapes exactly. The best possible exclusion test for a closed rectangular shape box needs one rational witness. It reduces the historical 800 boxes to **734** and the unordered pairs from 320,400 to **269,745** before any cost comparison. The complement of the two earlier certificates has a compact closure described below. These are domain results. Retaining a pair does not imply failure of the kernel.

## 1. Shape projection

Use [the spectral inverse](../../geometry/README.md#the-exact-one-point-domain), [formalized here](../../geometry/Rigidity.lean). Put
$$
 q=\sqrt{1-2d^2},\qquad H=(1-w^2)/2-d^2+wd,\qquad
 C=(H-|d|q)/2.
$$
One point has coordinates $w,d,m$ with $w\ge0$, $3d^2\le1$, $0\le m\le C$. Recover $\xi=H-2m$, $m_2=m$, $m_1=m+\xi-wd$. Thus the last coordinate can instead be $|d|q\le\xi\le H$. The identities
$$
 4C=(q-|d|)^2-(w-d)^2,\qquad
 |w-d|+|d|=\max(|w|,|w-2d|)
$$
show the projection onto $(w,d)$ is **exactly**
$$
 w\ge0,\quad w^2+2d^2\le1,\quad (w-2d)^2+2d^2\le1.
$$
Indeed the two ellipses give $|w-d|+|d|\le q$, hence $3d^2\le1$ and $C\ge0$. Conversely $3d^2\le1$ gives $q\ge|d|$, so one can take the nonnegative square root of the cap inequality. See Lean `projection` and `ellipseRoots`.

For $0\le w\le1$ the lower endpoint is $(2w-\sqrt{6-2w^2})/6$. The upper endpoint is $(2w+\sqrt{6-2w^2})/6$ through $w=1/\sqrt3$ and $\sqrt{(1-w^2)/2}$ thereafter. To check the branch, substitute $D=\sqrt{(1-w^2)/2}$ in the second ellipse. Its excess is $4D(D-w)$. The negative endpoint $-D$ always has nonnegative excess $4D(D+w)$.

* At $w=0$ the interval is $[-1/\sqrt6,1/\sqrt6]$. This is a limit of normalized positive-trace shapes. In the measure proof nonpositive traces are handled [separately](../../geometry/README.md). At $w=1$, $d=m=\xi=0$.
* A curved edge forces $m=0$. On the upper arc $w=q$, $d\ge0$ and $m_1=0$ also. The corner $w=d=1/\sqrt3$ has a single nonzero eigenvalue. For general $m=0$, at least one small slot vanishes. Both small slots vanish exactly when also $w=d$, by $h-z=|w-d|$ in the spectral inverse.
* At $m=C$, $z=|d|$ in that inverse, so equal positive or equal negative slots are allowed. At $d=0$ the two descriptions of this face meet and $\xi=0$. Throughout the domain $0\le m\le m_1$ and $m+m_1=(1-w^2)/2-d^2$.

## 2. One witness per box

Intersect the three intervals first with $w,m\ge0$. For nonempty closed intervals $W,D,M$, let $d_0$ be the closest point of $D$ to zero, $w_0$ the closest point of $W$ to $d_0$, and $m_0=\min M$. The box intersects the domain **if and only if** this triple does. The exact test for rational endpoints is
$$
 3d_0^2\le1,\qquad \xi_0\ge0,\qquad
 \xi_0^2\ge d_0^2(1-2d_0^2).
$$

For a feasible triple set $a=q-|d|$, $b=|w-d|$, and $j=|d-d_0|=|d|-|d_0|$. Then $a\ge b\ge0$. Moving to the proposed witness raises $a$ to at least $a+j$ and sends $b$ to at most $b+j$. Hence $4C_0\ge(a+j)^2-(b+j)^2\ge4C$. The reverse implication is immediate. [Lean](Maps.lean) proves `boxTest` over the reals, including ties.

[Exact ledger](boxes.csv) · [Checker](boxes.py) · [Log](boxes.log) · [Former filter](../../bulk/audit.py)

On the [historical grid](../../bulk/README.md#coverage) indices $(i,j,k)$ give lower bounds $(i/16,j/32,(k-7)/16)$ in **w,m,d** order. Widths are $(1/16,1/32,1/16)$. Of 2,176 boxes, 682 fail the sign test and 760 more fail the squared test. The old filter missed 66 of these exclusions. The 732 strictly feasible witnesses give interior points by continuity and a small move toward the box center. The two remaining boxes $(8,6,6)$ and $(8,6,7)$ meet the domain only at $(w,d,m)=(1/2,0,3/16)$. Indeed $m\le(1-w^2)/4-d^2/2$. We retain both. This is the exact count for **one-point feasibility**, before spectral weights or pair delegation.

## 3. Removing the two prior regions

Define the signed functions
$$
 n=\max(|w-1/\sqrt2|,\xi)-1/100,\qquad
 b=\max(\xi,|d|)-2^{-18}(1-w^2)-2^{-56}.
$$
Write $N$ for $n\le0$ and $B$ for $b\le0$. By [near contact, including the intermediate strip](../../cells/README.md#closing-the-entire-spectral-neighborhood) and [all radii](../../band/README.md), remove $N\times N$ and $B\times B$. The exact residual condition is
$$
 \max(n,n')>0\quad\text{and}\quad\max(b,b')>0.
$$
This is Lean `residual`. In particular $d=d'=0$, $(w,\xi)=(7/10,1/200)$, $(w',\xi')=(1,0)$ is a residual pair even though each point separately passes a test. [All 16 classes](pairs.csv) use exact rational witnesses. Threshold equality counts as passing that test.

**Compact closure.** Replace both strict signs by weak signs. Continuity gives one inclusion. For the converse perturb each point with a tight test so every tight test becomes strictly positive, keeping any already strict inequalities by continuity. Here are details to account for intersections of faces.

* At $n=0$ we have $.69<w<.72$, $\xi\le.01$, $|d|\le\sqrt3\,\xi$. At $b=0$ both $|d|$ and $\xi$ are below $.000004$. In either case if $w\le.9$ there is strict room below $H$ by substitution. Increase $\xi$ by $2\varepsilon$ and increase $|d|$ by $\varepsilon$ with fixed sign, choosing positive at zero. The floor $|d|q$ increases by at most $\varepsilon$ since $q$ decreases and $q\le1$. Move $w$ by $\varepsilon$ outward from $1/\sqrt2$ if the near radius threshold is tight. Otherwise keep $w$ fixed except to move zero to $\varepsilon$. The band threshold changes by at most $2^{-17}\varepsilon$.
* At $b=0$, $w>.9$, make the same changes in $\xi,d$ and decrease $w$ by $5\varepsilon$. The initial derivative of $H$ is at least $5(w-d)-|w-2d|>3$. This allows the change even at the cap. The band threshold rises by at most $5\cdot2^{-17}\varepsilon$.
* Points with neither equality need no perturbation unless $w=0$. To approximate that limit take $(w,d)$ to $(1-\varepsilon)(w,d)+\varepsilon(1/2,0)$ inside both ellipses and replace $m$ by its minimum with the new cap. The same construction proves density of positive radii independently of the tests.

Thus the weak signs give the exact compact closure in shape coordinates. For the seven-variable enclosure below one may clip $s$ to the perturbed interval, whose endpoints are continuous. The proof applies to the scalar enclosure. Realizability by a relative unitary can further restrict it.

## 4. Spectral weight, pairing and repeated roots

Put $U=m_1m'_1$, $V=mm'$, $Z=UV$. A sufficient compact domain adds
$$
 4Z^{1/4}\le s=\sum_i|\lambda_i|\le\sqrt{(1+w^2)(1+w'^2)}.
$$
The lower bound is AM–GM and the upper bound is the trace norm inequality. Nonemptiness also follows algebraically since $2\sqrt{m_1m}\le m_1+m\le(1-w^2)/2$. This interval need not parametrize attainable spectra.

The [indefinite pairing theorem](../../geometry/README.md#products-in-indefinite-signature) gives two real like-sign pairs or conjugate pairs, allowing one of each. For products $p,p'$ of magnitudes and pair sums $a,s-a$ keep the closed constraints
$$
 V\le p'\le p\le U,\quad pp'=Z,\quad
 a\ge2\sqrt p,\quad s-a\ge2\sqrt{p'}.
$$
Repeated real roots, including ones admitting a Jordan chain, require no strict cut. At a conjugate pair the corresponding sum bound is tight. If $U=V$ both products coincide. If $V=0$, then $p'=0$ and $p$ may be zero. If $U=0$ both vanish. Avoid dividing by $p$ at zero. At $s=0$ every eigenvalue vanishes, even if the product matrix itself does not. Evaluate the two coincident poles directly. At signed trace zero either sign convention in the [pole estimate](../../band/README.md#retain-both-products) works.

For the [doubled family](../../bulk/README.md#repair-and-remaining-obligations) put $P(r)=3r^4-sr^3+Z$. At $s>0$ set $x=4r/s-1$ and $D=1-256Z/s^4$. The largest real root is the unique solution on $0\le x\le1/3$ of
$$
 D=x^2(6+8x+3x^2),\qquad \sqrt D/3\le x\le\sqrt{D/6}.
$$
[Lean](Maps.lean) proves the factorization, monotonicity, existence, uniqueness and the squared bounds. There is no root above $s/3$ by direct substitution. For $0<D<1$ a second, smaller simple root lies in $(0,s/4)$ since $P'=3r^2(4r-s)$ and $P(0)>0$. At $D=0$ the two roots coalesce exactly at $s/4$ with multiplicity two. At $D=1$ there is a triple zero and the simple root $s/3$. For $s=0$, $Z=0$, zero has multiplicity four. The root describes an extremum only under the penalty hypotheses. [Root-free alternatives](../analytic/README.md) are separate inequalities.

## 5. Replay and scope

Run from this folder in a Mathlib v4.36.0 environment with Python, NumPy and Matplotlib. The last command is optional and needs Playwright and Chromium.

```sh
lean Maps.lean > lean.log
python3 -B build.py > replay.log
python3 -B boxes.py > boxes.log
python3 -B browser_test.py > browser.log
```

[Builder](build.py) · [Replay](replay.log) · [Browser test](browser_test.py) · [UI log](browser.log)

[Shapes](shapes.csv) use $d=2t/(1+2t^2)$, $q=(1-2t^2)/(1+2t^2)$ with rational $t$, so every boundary sample is exact. [Weights](weights.csv) store fourth powers of the lower endpoint. [Root curve](roots.csv) uses rational $x$. [Independent sign brackets](brackets.csv) have width $1/(12\cdot2^{128})$ for $r/s$, including defects down to $2^{-240}$ and both endpoints. The self-contained browser explorer uses integer fractions, a finite slider grid and 96 bisections for the ratio. Its pixel coordinates and decimal labels are illustrative. All continuous statements above follow from inequalities, independently of sampling.
