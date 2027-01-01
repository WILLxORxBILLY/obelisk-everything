# 120 · A larger unrestricted interval and a price test on every inverse column

[Units and starting proof](../audit/README.md) · [Compact law](../../consistency/charge/README.md) · [Relative pivots](../../partners/relative/README.md) · [Inverse partners](../../partners/cavity/README.md) · [Refinement](delta.zst) · [Lean](Transfer.lean)

**Theorem.** Under the hypotheses of 119, W is the unique minimizing law up to common unitary throughout
$$
 \boxed{\quad 1/8-2^{-28}\ \le\kappa\le\ 7/50+2^{-39}.\quad}
$$
This is a sufficient interval. The change at the lower end is 2048 times the earlier exterior extension of $2^{-39}$. The interval from the local test alone would be larger and is not used as a global theorem.

## 1. A certificate for the entire weak part

Keep both original kernels. At $1/8$ the [previous trees](../../residual/proof/README.md) store a dyadic floor $2^{16-k}$ at each computed leaf of tag k. Tags 0 through 5 specify a split along one of six coordinates, 6 rules out an impossible region, 7 delegates both spectra to the local theorem and 9 refreshes the Taylor enclosure. The previous replay checks every tag and bound. Retain all computed tags through 40 and replace every one of the 200,484 weaker leaves. The address is the original root index and the zero-based byte position within that tree. These leaves cover all possible weak points outside the local region, possibly some strong points too.

[Refinement writer](refine.cpp) · [Reader](verify.cpp) · [Replay](proof.sh) · [Rebuild log](proof.log) · [Independent prefix parse](replay.py) · [All bins](hist.csv)

The reader starts with the original ordered closed boxes, reconstructs both children at every original split, checks the complete replacement sequence, refreshes the interval jet at each graft and replays the inherited directed terminal tests with floor $2^{-24}$. The writer and reader use the shared directed enclosures of the earlier proof. No sampling or random choice is part of the verification. Grafted terminals comprise 338,023 computed, 16,751 impossible and 1,308 delegated, with 11,053,762 slab calls on the computed terminals. The resulting totals are **12,219,476 computed, 684,267 impossible, 36,145 delegated**. The full cover includes both closed copies of split faces, zeros and repeated roots. The least new computed margin exceeds $2^{-24}$. Retained computed leaves have at least this floor. The upper endpoint uses 119 unchanged.

## 2. Endpoint movement with a remaining reserve

For either original endpoint let m be the exterior floor, $2^{-24}$ below or $2^{-35}$ above. For the comparison kernel use [the fixed tangent](../../interval/README.md), with the circle meaning removal of the angular scalar,
$$
 H=\tfrac95 w^2w'^2-\tfrac13 h_3^\circ-\tfrac43 s_{21}^\circ+
 \tfrac{25}3 e_3^\circ+2h_2^\circ+2ww'e_2^\circ .
$$
The functions here are Schur traces of the product. Add $\epsilon H$ to the kernel and $\epsilon s^2$ to the normalized pair cost. The scalar term changes by exactly the required baseline increment. The global bound $|s^2-H|\le14$ in [13](../../structure/bridge/README.md) is independent of both original kernels. Therefore an outward shift of $m/16$ leaves at least $m/8$ on every computed leaf.

For the delegated part it is essential to test the **shifted** kernel at each end. [Exact generator](deform.py) checks the contact jets, all six Gram levels with the unchanged reserve, and the two-angle Bernstein test at outward shifts $-10^{-6},+10^{-6}$ respectively. See [Gram output](gram.log), [lower cells](low.log) and [upper cells](high.log). For each base the [contact proof](../../cells/README.md) with the shifted coefficients covers both spectra with $|w-1/\sqrt2|\le.01,\xi\le.01$, including its central strip and both slopes. Interpolate from zero to the checked shift there and in the Gram tests. This suffices because $m/16<10^{-6}$. Each shifted endpoint retains the same fixed-spectrum zero set as 119 by the Bernstein signs. The integration and rigidity proof in 119 now applies unchanged. Interpolating the two extended prices proves the theorem.

In particular write $d\nu=t^2N^2\,d\mu$ on positive trace and let M be its mass, O its mass **outside** the single-point local region and $B=\int Q\,d\nu$. At each new endpoint we can add
$$
 \frac{m}{8\cdot256}\,(2MO-O^2)
$$
to the right side of 119. The parenthesis is the product mass with at least one outside shape. Use $O^2+2O(M-O)$ interpreted as a sum of disjoint integrals if moments are infinite. At finite price the reserve bounds O since Q is bounded below off the region, and local N is bounded. This proof uses the independent product of one actual law.

## 3. The same price must pass all inverse tests

Use compact z of 72, $\tau z^2=1$ with $\tau=\operatorname{tr}/4$, $t_z=\tau z\ge0$. For **any finite nonnegative measure q** on these shapes set $Y_z=4(1-t_z^2)$, $A=z/\sqrt{Y_z}$ and $w=2t_z/\sqrt{Y_z}$. Inertia gives $t_z^2\le1/2$. Now compute M,O,B on $Y_z\,dq$ in A coordinates and put $R_m(q)=10^{-6}B^2+(m/8)(2MO-O^2)$. The comparison works also at zero trace by the closed domain or by approximation, with strict outside points remaining outside. No normalization of q is needed. Define
$$
 D_\kappa(z,z')=P_\kappa(z,z')-\tfrac{16}5(1+9\kappa)t_z^2 t_{z'}^2,\quad
 \Delta(q)=\iint \big[s(zz')^2-\tfrac{144}5t_z^2t_{z'}^2\big]\,dq\,dq .
$$
Here $s(zz')$ means the unscaled sum of product moduli. At $\kappa_*=7/172$, $D_*=(200/43)K$ exactly for the compact excess kernel of 72. Put $C=200/43$, $I(q)=q^\top Kq$ in integral notation, and $d=\kappa_{\rm new}-\kappa_*$ for either extended endpoint. By homogeneity and affine dependence,
$$
 d\Delta(q)\ \ge\ R_m(q)-C I(q). \tag{1}
$$
In particular a lower defeat must have positive size excess. An upper defeat relative to W at $1/6$ requires the opposite sign by the same argument starting there. One cannot carry a single cheaper population through the entire interval.

Here is a stronger use of (1) specific to strict lower defeat. On any least-size defeating table every inverse column gives a probability $\rho=a(-K^{-1})e_i$, $a>0$, $b=\rho_i\ge0$, $K\rho=-ae_i$ by [114](../../partners/cavity/README.md). Let $h=K_{ii}>0$, and define $\sigma=\rho+(a/h)\delta_i$. Then
$$
 \boxed{\quad d\Delta(\sigma)\ge R_m(\sigma)+C(ab+a^2/h).\quad} \tag{2}
$$
Indeed $I(\rho)=-ab$ and the change at additional mass l is $-2al+hl^2$, minimized at $l=a/h$. This is the sharp gain from the diagonal perturbation of I. It gives a strict requirement **even when the inverse diagonal is zero**. It must hold for every i simultaneously. The rescaled measures here are tested by their own independent draws. The inverse coupling itself has no such price guarantee.

For the [41-shape compression](../../partners/reduce/README.md) keep the pivot radius r. Equation (1) implies $d\Delta(q)\ge R_m(q)-C(c+r^2/10)$ for the same reduced law. For the [44-shape system](../../partners/cavity/README.md) write u for the actual upper bound in (4) there, including $r^2$. Its compressed law retains $K(i,q)=-a$. Thus for all $l\ge0$,
$$
 d\Delta(q+l\delta_i)\ge R_m(q+l\delta_i)+C(2al-u-hl^2). \tag{3}
$$
This is a single quadratic test with no extra shapes. To check $A l^2+B l+D\ge0$ on that ray require $A,D\ge0$ and either $B\ge0$ or $B^2\le4AD$. The 44-point table is PSD, so (2) cannot simply be assigned to q. These tests constrain relaxations and give quantitative information about exact possible losses. For actual matrices they are consequences of the interval theorem, not an additional exclusion proof for all 41 or 44 shapes. A prescribed passing level of the finite stopping criterion is still missing.

[Seven formal scalar implications](Transfer.lean) · [Lean output](lean.log) · [Exact arithmetic](check.py) · [Limit on the lower method](../lower/README.md) · [Limit on the upper method](../upper/README.md)
