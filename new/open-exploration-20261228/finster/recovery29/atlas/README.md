# Common populations and spectral splitting · Plates 215–228

Open [Recovery.html](Recovery.html) offline. At the supplied multiplier $7/172$ the normalized price target is $47/50$. Select a tab and move its slider. On 215 and 219 drag or focus the diagram and use arrow keys to rotate. Reset restores the initial view. Price calculations use independent draws from one law. The unrestricted comparison remains open.

| Plate | Interpretation |
|---|---|
| [215](215.png) | [192 §§1–3](../jordan/README.md) gives balanced anchor patterns on graphs of exact contacts between distinct invertible sites. W has 40 edges and D has 80. |
| [216](216.png) | [189](../../frontier28/obstruction/README.md) bounds the true excess and earlier comparison. Full overcharge is at least $.148p-5.05p^2$. |
| [217](217.png) | [192 §4](../jordan/README.md) proves the signed payment after averaging. Entries are actual pair-price changes on orthogonal rank-one sites. |
| [218](218.png) | [193](../compete/README.md) permits arbitrary conditional means in one star. Here d denotes radial spread. Elsewhere d denotes wedge norm. |
| [219](219.png) | The [194](../restitution/README.md) equation at $r=t=3/2$, $m=\ell=1/9$ and second split zero gives $B_X=1/3$. Residual length in units of $p/3$ is $2\sin(\theta/2)$ at angle $\theta$ from opposition. The [189](../../frontier28/obstruction/README.md) cancellation occurs at zero. |
| [220](220.png) | Signed heatmap and Gram means from the eight-site control below. |
| [221](221.png) | The 10,402 [rooted cells](../alignment/mesh.csv) and 2,329 [coefficient cells](../restitution/radii.csv) use different charts. Both display squared projected radii. Depth means log₂ subdivision. Counts select the upper cell at a boundary. Subpixel cells merge. [Independent reader](../restitution/replay.py) further refines the right partition. |
| [222](222.png) | The W slice of [191](../alignment/README.md) at $m=\ell=0$ keeps $.42d^2$ on $[0,1]$. This is the angular test. |
| [223](223.png) | [194 §2](../restitution/README.md) proves an overlap floor of $.035$. Larger slider values test a stronger hypothesis. The displayed ceilings use outward integer rounding. |
| [224](224.png) | [194](../restitution/README.md) includes arbitrarily small p and the boundary $p=n=0$. The shift $.23p^2$ is displayed directly to avoid numerical cancellation. |
| [225](225.png) | Inactive-side repair in [194](../restitution/README.md). The illustration sets $q=1/2$, $d=10^{-13}$ and $a=-xd^2$ strictly below zero. |

**Projection.** [data.json](data.json) stores W as signed axes and D as even signs. Multiply W by $\sqrt2$ or D by $1/\sqrt2$ for the standard spatial coordinates. The linear projection with columns $(8,1,8)$, $(11,-4,-7)$, $(-1,-7,3)$, $(4,3,-3)$ and $(2,-6,-1)$ precedes plot scaling. Contacts use the original coordinates. The first completion adds a fifth W vertex and the two missing vertices of D's overlapping cliques. Subsequent layers use the five-edge test on four previous neighbors.

**Feasible moments.** For $r\ge1$, $K=Er^2$ and $d=K+1-2Er$, Jensen gives $d\ge(\sqrt K-1)^2$ while $d\le K-1$. For $K>1$, mass $(K-1)/(s^2-1)$ at $s\ge\sqrt K$ and the rest at 1 gives $d=(K-1)(s-1)/(s+1)$. This exhausts the interval up to the unattained upper limit. The selected line has $K=2$. The white point is the ten-site [Gram control](../compete/check.py).

**Eight coherent sites.** Alternate planar unit vectors $(1,0)$ and $(3/5,4/5)$ with their successive common quarter turns. For site $i=0,\ldots,7$ and its direction $(x_i,y_i)$ put
$$
 P_i=(I+x_i\sigma_z+y_i\sigma_x)/2,\quad U_i=(2P_i-I)\otimes I,\quad
 Z_i=(-1)^i pP_i\otimes\sigma_z .
$$
Take $p=10^{-44}, n=0$ and common projected radius $r=3/2$, with $R^2=r^2-.23p^2$. Use uniform weights. Then $U_iZ_i=Z_i$ and for $A_{ij}=(1+x_ix_j+y_iy_j)/2$,
$$
 \tau(Z_iZ_j)=(-1)^{i+j}p^2 A_{ij}/2,\qquad
 H_h=64^{-1}\sum_{ij}(-1)^{i+j}A_{ij}^{h+1}.
$$
Plate 220 displays summands using a diverging square-root intensity scale. This gives the signed Gram kernel of 194 at $h=16$, divided by $b_r^2p^2/2$. Each mean is a squared norm by tensor powers of $(1,x_i,y_i)/\sqrt2$ with the indicated signs. Direct matrix products give
$$
 H_0=H_1=H_2=0,\quad H_3=9/1250,\quad H_{16}=63337925285487/625000000000000 .
$$
This establishes no minimal degree for the price theorem.

**Weighted third site.** For support sites U,V on the endpoint shell take a third site Y independently. Put $a=(m(V,Y)-\ell)_+$ and $\eta=Ea$. Under the minimizing-row estimates in 194, $\eta\ge.035$, $E d(U,Y)^2\le.00021$ and $E[a(1-m(V,Y))]\le.00006$. Multiply $d(U,V)\le d(U,Y)+\sqrt{2(1-m(V,Y))}$ by a and integrate. Cauchy with $a^2\le a$ gives $d(U,V)\le(\sqrt{.00021}+\sqrt{.00012})/\sqrt{\eta}$. At the proved floor this is below $.13602$. The estimates use the same law even if U or V has arbitrarily small mass.

## Replay

Run **sh verify.sh** with Python 3, SymPy, Playwright and Chromium. It reconstructs the exact dyadic covers, figures, data and HTML in a temporary directory, exercises every slider, both rotation methods and widths 1360, 385 and 320, and rejects network requests and JavaScript errors. See the [generator](build.py), [arithmetic audit](audit.py), [plot code](body.js), [offline controls](render.py), [verification log](verification.log) and [hashes](images.sha256). Pixel hashes use Chromium 156.0.8078.79 and Playwright 1.62.0 on Debian 13 with matching system fonts. The continuous inequalities use the proofs and independent verifier artifacts of the cited reports.

## Two additional plates

[226](226.png) plots [196](../dual/README.md) at $p=(1+R)/2$ with variable negative split, against $R^2-1$. [227](227.png) shows the exact W and D price lines and the separate restricted and unrestricted W intervals. D lies above the allowed mean squared radius in the positive-split theorem. The charts evaluate closed formulas for display. The proof uses exact arithmetic.

[228](228.png) plots the [sharp two-block bound](../dual/Cone.md) with a compactified unbounded radius. At the right endpoint use the limit as R goes to infinity.
