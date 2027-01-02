# What the real intermediate grades cost at the December 21 crossing

## An explicit connection, with a sharp gap

Retain the [original 4,382 raw addresses](../marked/packet.csv) and [512 phases](../cycle/winner.txt). The [join](phase.py) rechecks all 4,096 active leaves, raw ranks, names, taps, installed lift and signs. The 269 positive and 17 negative inactive flats each retain weight 512. Eight active names each have 512 words of weight one. Only this section declares the historical counts.

For phase i in an active name prepare one [stationary trial](Twins.md). Choose the two pair orders by $s_i,s_{i+k}$ from the actual cyclic word. A one puts u first. The external preparation, lag selector and trial access are explicit. This is a possible joint experiment. Execution, probability and causal attachment do not follow from the packet. The entire numerical transcript is constant. Recording the actual boundary grades at cuts 12 and 15 instead, or just their designated comparisons, recovers both bits under correct settlement.

Let $X=(-1)^{s_i}$, $Y=(-1)^{s_{i+k}}$ and $T=(-1)^{s_i+s_{i+4}+s_{i+6}+s_{i+10}}$, the [installed mask 51](../marked/Bridge.md). The sums of X, Y, T and TX vanish on the actual 512. For a cell $(x,y)$ let n be its count and z its T sum. Put $A=\sum XY$, $B=\sum TY$, $C=\sum TXY$. Expanding the two binary indicators gives
$$
       4n=512+xyA,\qquad 4z=yB+xyC,\qquad
       \lambda=\frac1{512}\sum_{n>0}z^2/n .
$$
Thus zero loss is equivalent to $B=C=0$. Equal occurrence counts additionally require $A=0$. This tests **all** phase lags, with no assumption of independence. By contrast, X is the original sign itself and its loss is one for every lag.

**Gap theorem.** Take any $4m$ equal units, m even and positive, any two balanced binary readings X,Y, and any sign T balanced within each X row. For a nonzero loss,
$$
                  \lambda\ge 1/(m^2-1).
$$
The count matrix must have diagonal a and off-diagonal $2m-a$. Endpoints force zero loss. Each row has opposite charges, say $z_j,-z_j$, with $z_j$ of the parity of a. Then
$$
              \lambda=(z_1^2+z_2^2)/(2a(2m-a)).
$$
For odd a the numerator is at least two and the product at most $m^2-1$. For even a positive loss needs numerator at least four and the product is at most $m^2$. The odd bound is attained precisely at $a=m\pm1$ and both magnitudes one. These cell counts and charges are feasible by splitting each cell into $(n\pm z)/2$ signs. A balanced distinction that almost respects the centre can therefore have a strictly smaller positive cost than one with perfectly equal cells.

At $m=128$ the unique attaining lag is **491**, with sizes 127,129,129,127 and charges $-1,1,-1,1$ in the published order. The largest loss in the lag family is $37/1015$ at 28. Among 511 nonzero lags exactly $3,7,10,224,256,266,286$ have zero loss. Of these all except 10 and 224 also give exactly two conditional receipt bits given the active name. Lag 10 has counts 132,124,124,132. Lag 4 has four counts of 128 and charges $-8,8,-8,8$, hence loss $1/256$. Compare lag 3. **The same four-history capacity, identical count entropy, identical visible path and identical endpoint need not give the same defect.** [Whole census](lags.json) and [cell membership](phase.json) for lags 10 and 4 are supplied.

## Return, fold and future

At the [05:27–05:47 centre](../marked/Arc.md) cancellation is fibrewise. After specifying the above panel, let P condition on the name and retained receipt and use T also for sign multiplication. The [F09 defect](../marked/Geometry.md) $PT(I-P)TP=L^*L$ with $L=(I-P)TP$ acts on the visible functions by $1-\mu^2$ where $\mu=z/n$. The signed constant is perpendicular to the visible constant on a mixed cell precisely at zero charge. Then $(2P-I)T$ is a quarter turn on its two-plane. This uses the declared counting inner product. It is separate from the binary turn bank.

With the same lag on all active names,
$$
 d=6/7,\qquad U=(4/147)(1-\lambda),\qquad r^2=d^2+U .
$$
The cone feet are $(d,1-d),(r,1-r)$, the squared folded distance is U and the sphere and cylinder share area element $|dd|\,d\theta$ on the unit wall. Here $64U=3r^4$ iff $\lambda=0$ since the difference is strictly increasing in U on this interval and vanishes at $r^2=16/21$. Lag 4 gives $2389/3136$ instead. If a single state must reproduce the receipt after **every cyclic advance without another input**, X is already a component. Its nine successive bits identify the phase uniquely. The least such record has 512 states per active name and zero remaining sign defect. Preparing a new trial with external inputs is a different contract.

For $g(x)=h_2((1+x)/2)$ distinguish axial $g(d)$, spectral $g(r)$, conditional $E g(\mu)$ and joint $H(R)+E g(\mu)$ for retained record R. At zero loss conditional entropy is maximal under these refinements and spectral minimal. On the continuous closure $E\mu^2=1+d^2-r^2$. Strict concavity of $g(\sqrt x)$ gives the sum bound $2g(\sqrt{(1+d^2)/2})$ with constant magnitude and equal allocation. The global maximum has $d=0,r^2=1/2,|\mu|=1/\sqrt2$, balanced orientations. No finite rational cell has that magnitude. The receipt gap above is an integer constraint on this particular measured refinement. Neither maximum supplies the event that creates the receipt.
