# The exact December frontier under reuse

[Coordinates](../Geometry.md) · [All 129 sites](cycle.json) · [Original register](../history/README.md)

## 1. The fold measures an operator loss

In the signed December return let $P$ average over each occupied name and $T$ multiply by the four-slide sign $X$. Write $L=(I-P)TP$. The defect
$$
        D=PT(I-P)TP=L^*L
$$
acts by $1-m^2$ at signed posterior $m$. Its mean $U$ gives $r^2=d^2+U$ at $d=|EX|=1-h$. The cone feet $(d,h),(r,1-r)$ have equal arm length $r-d$. The annulus folds to a disk of radius $s=\sqrt U$ since $s\,ds=r\,dr$ at fixed depth. Cylinder wall and hemisphere have equal area element $|dd|\,d\theta$. These changes of coordinates impose no frequency law.

Keep 286 flat words at 512 units each and 4,096 active words at one each, grouped into eight names. Then $d=6/7$, active mass $w=4/147$, initial $U=w$, $r^2=16/21$, $4k^2 U=r^4$ at $k=4/\sqrt3$. With $g(x)=h_2((1+x)/2)$, spectral entropy $S=g(r)$ peaks at the limiting apex, axial $H=g(d)$ on the whole limiting top disk, conditional sign entropy $C=E g(m)$ on its rim. The equal-variance circle has $r^2=1/2,d=0$. Joint classical entropy adds the entropy of the record to $C$. The chart alone does not fix the latter record entropy.

A protected noisy answer to $X$ at the old record costs mean leakage at least $(1-\alpha)U/2$, $\alpha=2\sqrt{e(1-e)}$. With symmetric errors on active names, after readout $m=\pm(1-2e)$ so the new folded variance is $w\alpha^2$ and $C=w h_2(e)$. The new record and disturbance of the old row are distinct. At $e=1/5$ the least leakage is $2/735$. The new sign operator has infinite order, since $2m$ is rational and nonintegral. Among these symmetric rational channels only $e=0,1/4,1/2$ give finite signed order. The middle case fails 512-step return.

The deterministic $55/64$ site has **exact** success or failure per phase. Its 18 mistakes per sign are an average. Adding an independent symmetric channel of error $e$ to that site makes the posterior for $X$ have magnitude $(55/64)(1-2e)$ when only the noisy bit and name are kept. This is different from already retaining the exact site and subsequently acquiring $X$. The [wedge theorem](wedge/Wedge.md) prices the latter experiment.

## 2. Entropy after maximum recurring return

Impose [the 265-dimensional recurrence experiment](Cycle.md) on every active name. At the sharp optimum with $0<e<1/2$ every input sends mass $1-2e$ to a singleton and $2e$ to four-point records. Within every posterior the four-slide sign is constant or balanced. Hence
$$
                 C=U,\qquad S+C=g(\sqrt{36/49+U})+U .
$$
The latter is decreasing throughout this interval since $\operatorname{atanh}(6/7)>2(6/7)\ln2$ and $\operatorname{atanh}(x)/x$ increases. For instance the first four positive terms $x+x^3/3+x^5/5+x^7/7$ already suffice using $\ln2<0.7$ (or use $\operatorname{atanh}(6/7)=\ln(13)/2$).

Require the released channel to advance jointly with the actual phase by permutation, including its estimate. Four-set masses are then translation invariant, hence a mixture of the orbits with low gaps $d'=16,32,\ldots,128$ on the low circle of size 256. For each gap the number of balanced blocks per 256 low starts is exactly
$$
               (196,194,190,194,186,198,192,200).
$$
The [computation](cycle.py) obtains these counts directly from the four translated installed bits. Consequently the **entire interval** of possible $U$ under this covariance is
$$
              2ew\,186/256\ \le U\le\ 2ew\,200/256.
$$
Use rational mixtures for a finite rational law, or real mixtures if only the posterior means need be rational. No other phase assignment is made.

**Attainment at minimum record size.** For any directed gap $d'$ among the 15 nonzero multiples of 16, provide one singleton and one block record for each guessed $j$. Its block contains $j,j+256,j+d',j+d'+256$ modulo 512. Conditional on the actual phase give its singleton probability $1-2e$ and each of the four incident guessed block labels probability $e/2$. Every column is constant on its support. The four possible ambiguous guesses at an input are themselves a circuit. Every linear question therefore has error zero or $e$ on that input. Advancing the guessed index by one works for both types. At 1,024 labels there is one ambiguous record per guess. Covariance fixes the gap, so arbitrary intermediate mixtures generally cost extra labels.

For classical implementation, alternately color the directed edges of each low-point gap cycle, which has even length. The two colors give perfect matchings, with opposite directed edges in a two-cycle. Choose a fair color and a fair lift of each selected edge's tail using one common bit. This supplies the four possibilities equally, with different labels for different seed choices at a given input. Reading the edge tail and lift recovers the seed on the ambiguous branch. The unambiguous branch needs no such bits. With this minimal record the active output entropy is $9+h_2(2e)$ bits. The input uncertainty given the receipt is $4e$, so the mutual information is $9-4e$ bits. Even with extra labels this mutual information is fixed by the optimal support distribution.

Every one of these maximal-return receipts leaves the original counted crossing. Indeed $U<w$ and $3(d^2+U)^2-64U$ decreases strictly with $U$. The largest $S+C$ among them occurs at gap 80, the smallest at 128. They have the same physical comparison price and the same retained phase information. The counted crossing is no activation or source-binding criterion.
