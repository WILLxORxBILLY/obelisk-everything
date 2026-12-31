# From a certified count to the two setpoints

[Coordinate ledger](../Geometry.md) · [Recovered dependency arc](../marked/Arc.md) · [Signed compression](../marked/Geometry.md) · [Exact phase file](../marked/packet.csv)

## D.1 Which measure?

Let $p_x$ be a process limit on complete inventories, or a visit limit on an actual path if proved. A deterministic observation exposing $n_{xz}$ copies of report $z$ per input $x$ gives the limit
$$
 \nu_z=\frac{\sum_x p_x n_{xz}}{\sum_{x,y}p_x n_{xy}}
$$
when the denominator is positive. This follows by dividing counts, also for a bounded finite exposure vector per event if the indicated joint frequencies exist. For history-dependent observation include the required memory in the state. Zero exposure is not a negative answer. For a requested law $\pi$, the exact requirement is that these numerators be a common positive multiple of $\pi_z$. Thus on the convergent census one counts observation preimages, without a prior on meanings. The same condition on each reachable cycle is necessary and sufficient for a finite graph to force the law on every walk with divergent nonnegative exposure. Subtract $\pi$ times total exposure. Zero-exposure cycles already have zero excess. Erasing cycles leaves a bounded simple path, and a bad positive cycle can be repeated. For a conditional maximum use the signed excess per public cell instead. Appendix H gives the potential form on strongly connected graphs.

Inventory size grows strictly once active, so the actual inventory dynamics admit no stationary probability there. At stationarity even the expectation of the bounded strictly increasing function $s/(1+s)$ of size could not rise. Equal normalized shares form a fixed point of the limiting map. On a finite reversible permutation invariant laws instead assign arbitrary masses to cycles, uniform within each. Residence and sampling are separate choices. None of these results forces another act.

## D.2 Which geometry?

Take **the same** attained report and answer $s_*=\pm1$ under this law. On real weighted functions let $P$ average over the retained record, $T$ multiply by the answer, $A=PTP$, $L=(I-P)TP$. Then
$$
 \mathcal D=PT(I-P)TP=L^*L=P-A^2.
$$
With $m=E[s_*\mid R]$, on the record $A$ multiplies by $m$, the lost comparison has squared norm $1-m^2$ on each normalized cell constant. On that constant and its normalized signed residual, $(2P-I)T$ has rows $(m,\sqrt{1-m^2})$ and $(-\sqrt{1-m^2},m)$. Thus a quarter turn, equal opposite masses, orthogonality, unit defect and one conditional bit coincide there. Pure cells have no such two-plane. For an additional record replacing $m$ by $m'$,
$$
 U-U'=E(m'-m)^2,\qquad C-C'=I(s_*;\text{additional record}\mid R).
$$
Expand the square by conditional expectation and use the entropy chain rule. Equality in either is $m'=m$ almost surely. Include selection, timing, refusal and retained evidence when public.

The unaltered ledger gives
$$
 d=|Es_*|,\quad V=\operatorname{Var}m,\quad U=E(1-m^2),\quad
 1=d^2+V+U,\quad r^2=d^2+U .
$$
The two feet are $(d,1-d)$ and $(r,1-r)$ with equal arms $r-d$. The annulus $[d,r]$ folds to radius $s=\sqrt U$ by $s\,ds=r\,dr$. The sphere uses $(s\cos\theta,s\sin\theta,\pm d)$ on $r=1$ and has area element $|dd|\,d\theta$ like the unit cylinder wall. No meridian or occurrence density follows from this area identity. With $g(a)=h_2((1+a)/2)$ the heights give axial $H=g(d)$ and spectral $S=g(r)$ with eigenvalues $(1\pm r)/2$. The conditional $C=E g(m)$ and joint $H(R)+C$ need the record. These are geometric and classical readings. No quantum execution is presumed.

On the closure $d=0$ axial entropy peaks throughout the disk, spectral entropy at its centre, conditional entropy at its rim. For fixed depth
$$
 C\le g(\sqrt{1-U}),\qquad S+C\le 2g(\sqrt{(1+d^2)/2}).
$$
The even power series of $1-g$ has strictly positive higher coefficients, so $g(\sqrt x)$ is strictly concave. Apply Jensen first to $m^2$ and then to $1-U,r^2$. Equality of the sum requires and suffices that $|m|$ be constant and $U=(1-d^2)/2$. Absolute equilibrium requires $d=0$ and both orientations of $1/\sqrt2$ in equal mass. Thus the **entire** joint law on labels and signs must have the corresponding ratios. No finite integer census, finite periodic path or deterministic finite readout of an equal finite census has those irrational biases. A chronological law can approach them if separately scheduled (Appendix B.3). With two mixed names and unlike signs available assign half the mass to each name, then the two conditional positive fractions $(1\pm1/\sqrt2)/2$. This is an existence example with a supplied schedule and vanishing flat share. Positive limiting mass on any known flat excludes exact equilibrium.

For the counted law the 269 positive and 17 negative inert flats have 512 units apiece and eight addresses have 512 unit words each. At either historical sign the active cells are balanced. Thus
$$
 d=6/7,\quad U=C=w=4/147,\quad V=5/21,\quad r^2=16/21,\quad
 4k^2 U=r^4,\quad k=4/\sqrt3 .
$$
For refinements preserving these starts the residual $3(d^2+U)^2-64U$ decreases strictly on $[0,w]$ and vanishes only at $w$. Crossing is then equivalent to active-cell fairness everywhere. At that point $S$ is minimal among these refinements. Without those masses, crossing requires just the displayed scalar equation. For example exchange one count between two positive flat names, retaining both. The coordinates survive but the joint law changes. No assertion about a physical pivotal switch or the separate hidden-plane repair follows.

## D.3 Two declared realizations

**Six taps.** Start each of eight separate banks from its 512 actual entries, one per word, retain one inert entry per flat. Within each bank compare by the installed $B$ and enlist XOR offspring under Appendix A. All 64 columns occur. Fourteen zero entries are inert. With the same completed depth across banks the 63 nonzero meanings per bank dominate the count ($N=16$). The observer keeps the bank and reads mask 51 on the resulting meaning. Descendants have no inherited historical phase. The limit has $m=-1/63$, $d=1/63$, $U=3968/3969$, $r=1$, $C=H=g(1/63)$ and $S=0$. No quarter turn. Gating on $B(63,x)=1$ keeps exactly 16 of each sign by independence of masks 60 and 51. This reaches the conditional rim in the gated experiment. Keeping status instead leaves the 31 refusals with mean $-1/31$. All 63 meanings together give an invariant ensemble for projected $D$. On every single $D$ orbit the sign stays fixed forever, giving zero within-bank sign entropy along that orbit. The mean of an invariant ensemble need not describe one run.

**Recovering the packet by a larger installation.** Make the retained name and the existing nine-bit raw window into two nine-bit fields $a=1+\mathrm{name}$ and $p=\mathrm{raw\ rank}$, taking $p=0$ on the flat seeds. Start with exactly one seed per raw word. Install the alternating comparison
$$
 B((a,p),(b,q))=a\cdot q+b\cdot p.
$$
This is nine ordinary hyperbolic pairs. It is an extra comparison installation. The old six taps remain the output reader via the pinned inverse phase lookup. Flat outputs remain inactive, but their **codes participate** in this larger grammar. If the source forbids that, the construction is unavailable. Do not charge its work to the small transport.

Every active name $u$ has every window. Same-name positive products give $(0,r)$ whenever $u\cdot r=1$. These pure directions translate a present sheet $a$ by any such $r$ with $a\cdot r=1$. They span all nine translation bits for every nonzero $a$. Indeed the excluded directions satisfy all active homogeneous equations of rank at least two. In the affine hit hyperplane either none are excluded or at most a quarter are excluded (if $a$ is outside the active span). More than half of the hyperplane remains, impossible in a proper subspace. Repeating translations fills every seeded sheet. Two distinct full nonzero sheets generate the full sheet of their sum since one can solve $(a+b)\cdot p=1+a\cdot r$ for each desired sum window $r$. The names span, so all nonzero sheets and then every nonzero pure direction appear. The resulting family has $2^{18}-1$ nonzero profiles, connected by common neighbours and separated.

Accept exactly $1\le a\le294$. Read the original sign and four slides on active names via the actual phase corresponding to $p$. Ignore $p$ at a flat output. Appendix A now gives one limiting unit per active word and **512** per flat by the observation fibres, with 111,615 out-of-range profiles excluded per 262,143. The accepted joint law is exactly the old counted law in the limit. The observer pays for the range test, dispatch and window readout or reconstruction. The tags and permissions were not inferred. This explains one sufficient mechanism without a mass input and makes the remaining asymmetry explicit.

The construction survives every injection of the 294 names into nonzero nine-bit codes. Any such image spans, since even a full hyperplane has only 256 points. The eight active names still contain two independent codes. Their windows need only cover each sheet bijectively, and a flat may start at any single window. The observer must transport the inverse dictionary as well. No preferred ordering of addresses follows.

This size is minimal among deterministic once-per-meaning subset readouts of a single equal nonzero binary family. An accepted active word has probability $1/150528$, so the accepted size is a positive multiple of 150,528. Seventeen bits give at most 131,071 meanings. At eighteen bits one affine hit still gives at most 131,072. Total acceptance of a full nonzero space fails at any rank by odd cardinality. The bound does not concern observation of pairs, non-equal laws or multiplicity clocks. The 18-coordinate reading is a mathematical installation and verified closure certificate. No execution of its growing inventory on finite hardware is claimed.

## D.4 Exactly what backtracking can change

[Phase Current](https://github.com/WILLxORxBILLY/obelisk-everything/blob/63a0d5f3968ccd077832217c1db1f485bd852e5d/new/joint-acquisition-frontier/Phase-Current.md) identifies signed net flow on the forward edge bins. Here is the complementary unsigned law. On a closed walk of nonnegative winding $j$ on the 512-ring, let $b_i$ count reverse traversals of edge $i\to i+1$. Conservation forces $j+b_i$ forward traversals there, so actual departures satisfy
$$
 n_i=j+b_i+b_{i-1},\qquad T=512j+2\sum b_i.
$$
For $j\ge1$ every such nonnegative integer vector $b$ occurs. Insert $b_i$ out-and-back pairs during one forward lap. Exact uniform occupation holds iff $b_i=b_{i-2}$ for all $i$. Only the alternating component can be invisible to the full occupation histogram. Parity is always exactly uniform. For a nonclosed path erase at most 511 steps worth of simple residual path by cycle decomposition. The same limiting description holds, using the opposite orientation for negative winding.

Thus the possible limiting unsigned laws even with edge fairness and diverging positive progress are **exactly** the convex hull of the uniform laws on adjacent pairs. The uniform lap itself is their average. For sufficiency use blocks of one forward lap with $k$ additional bounces allocated to edges approximating the desired mixing proportions by bounded rounding. Add one bounce per edge for fairness and interleave complete blocks. The last block is negligible in accumulated length. Progress tends to infinity including within blocks. This also shows a departure statistic has a forced mean precisely when its adjacent averages are constant, i.e. it is constant plus an alternating term.

For a cell sign array $c_i=1_{\{f_i=b\}}s_i$ fair at uniform phase, the exact remaining numerator is $\sum_i b_i(c_i+c_{i+1})$. Universal maximal conditional entropy requires zero on every adjacent sum, for every label. This forces equal adjacent labels and opposite signs. Even a single constant label fails for the historical four-slide sign since phases 36 and 37 are both positive. Late knowledge of net winding cannot repair that actual frequency. Signed edge accounting can recover the balanced phase statistic, if orientation and common edge identity are retained. It supplies no flat visits. The counter counts, departure histogram and operated steps are distinct bills.
