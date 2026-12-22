# The Crossed Pairings Theorem

**One backup bit suffices at each of two horizons separately. Two bits are necessary when the same backup must serve both.** The horizon is revealed to the decoder. Each label can even select a different one-exchange program for each horizon.

The four starts are consecutive ports on one rational orbit. They stay distinct under the dynamics. What changes is which starts one short program can recover simultaneously.

| Setting | Pairs one program can recover | A smallest cover | Labels | Fixed bits |
|---|---|---|---:|---:|
| One round | 01, 12, 23 | 01 and 23 | 2 | 1 |
| Two rounds | 02, 13 | 02 and 13 | 2 | 1 |
| Same label for both rounds | None | 0, 1, 2, 3 separately | 4 | 2 |

[Exact evidence](certificate.json) · [Independent replay](check.py) · [Three-start minimum](#the-three-start-minimum-theorem)

## Experiment

Use rational projective ports with slope $r$, allowing $\infty$. The harmonic exchange $S_{a,b}v$ fixes its two distinct anchors and negates the probe in coordinates sending those anchors to zero and infinity. When $a=b$, it returns $v$. For distinct finite anchors and a finite probe its slope is

$$
S_{a,b}v=\frac{(a+b)v-2ab}{2v-a-b}.
$$

A zero denominator means infinity. The other cases use $S_{a,b}\infty=(a+b)/2$ for distinct finite anchors and $S_{a,\infty}v=2a-v$ for finite $a,v$, with infinity fixed.

The complete partner record is $s(r)=(r,-1/r,-r,1/r)$ with poles interpreted projectively. The simultaneous update sends

$$
(a,b,c,d)\mapsto(S_{c,d}a,S_{c,d}b,S_{a,b}c,S_{a,b}d).
$$

On this family, substitution gives $s(r)\mapsto s(T(r))$ with $T(r)=(r^3-3r)/(1-3r^2)$. Choose $x_i=T^i(1/2)$ for $i=0,1,2,3$. In order they are

$$
\frac12,\qquad -\frac{11}2,\qquad \frac{1199}{718},\qquad \frac{130656229}{2726446322}.
$$

For start $i$ and horizon $n\in\{1,2\}$ the decoder receives all four entries of $s(T^n(x_i))$ and must return $x_i$. It can output a constant, a projection, or one ternary exchange. Each of the three slots may be any record entry or any fixed rational projective port. Wire repetition, free copying, all rational constants including infinity, and coincident anchors are allowed. The backup label and the known horizon select the program. There is no further test, branch or external arithmetic during decoding. The encoder is unrestricted and its output length is charged. The description size of the programs is uncharged.

For separate optimization the encoder knows $n$. For persistent optimization it knows only that either horizon can be requested, and its label stays fixed. The observations at the other horizon are unavailable. The statements concern exact recovery of the first original port.

## Positive pairs by a single formula

Take $j=i+n\le3$. The first wire on start $i$ is $v=x_j$, precisely the answer needed at start $j$. Write $x=x_i$. The fractional linear chart

$$
\chi(z)=\frac{z-v}{x-z},\qquad \chi^{-1}(t)=\frac{v+tx}{1+t}
$$

sends $v$ to zero and $x$ to infinity. Let $w=\chi(T^n(x_j))$, finite and nonzero in all five instances. In this chart, set the constant anchor to $3w$ and the constant target to $3w/2$. Then

$$
S_{3w,0}(3w/2)=\infty,\qquad S_{3w,w}(3w/2)=0.
$$

Harmonic exchange commutes with every projective change of coordinates, directly by its definition. Thus a one-gate decoder is

$$
v_{\rm live}\longmapsto S_{\chi^{-1}(3w),\ v_{\rm live}}\big(\chi^{-1}(3w/2)\big).
$$

The chart determines constants offline. No chart evaluation is charged to the online decoder because the gate uses the original live wire directly. For example, pair 01 at horizon one takes $S_{2057/2434,\ v_{\rm live}}(2827/2294)$. The [certificate](certificate.json) supplies all five constant pairs and evaluates each program on all four starts.

## Why no other pair works

The following elimination is specific to these eight record rows. The replay first checks that each row has four distinct finite values and none equals its desired answer. Each wire column has distinct entries across the starts at a fixed horizon. Thus a projection never succeeds and a constant cannot serve two starts.

There are seven rejected pair and horizon combinations, namely 02, 03, 13 at horizon one and 01, 03, 12, 23 at horizon two. For each, write the first answer as $x$ and the second as $y$. Every gate falls in one of the following classes, up to swapping its anchors.

**Three live slots.** Evaluate all $4^3=64$ assignments with repetitions on both rows. None succeeds on both.

**One constant.** Two identical live anchors leave the constant target unchanged. An identical live target and live anchor give a projection. For distinct live slots there are two possibilities.

* $S_{v,w}a=x$ forces $a=S_{v,w}x$ by involutivity. Compare the two required constants for every unordered pair of wire indices.
* $S_{a,v}w=x$ forces $a=S_{w,x}v$. Indeed the three known ports $v,w,x$ are distinct. The necessary anchor follows by solving the harmonic equation, equivalently by exchanging the anchor pair with the pair it swaps. Compare the two required constants for every ordered pair of distinct indices.

In each of the six and twelve tests respectively the two required constants differ. Projective infinity is included.

**Two constants.** For each of four possible live wires, let $v$ be its first-row value. Use the same chart $\chi$ as above, sending $v$ to zero and $x$ to infinity. Let $w$ be the second-row live value in that chart and $t=\chi(y)$ its required output. All 28 cases have $w,t$ finite, nonzero, $w\ne t$ and $t\ne w/2$. The certificate checks these exclusions explicitly.

1. For $S_{a,b}v$ to send zero to infinity its anchors must be opposite finite nonzero values $a,-a$. Equal anchors or an anchor at zero or infinity cannot do this. On $w$ it gives $a^2/w$, requiring $wt$ to be a rational square.
2. For $S_{a,v}b$ to send zero to infinity, $a=0$ would force $b=\infty$ through the skip and the next output would be $w/2$. The case $a=\infty$ forces $b=\infty$ and gives a constant. Otherwise $b=a/2$. A skip on the second row would again give $w/2$. In the remaining case $S_{a,w}(a/2)=t$ implies $a^2-3wa+2wt=0$, requiring $9w^2-8wt$ to be a rational square.

Both square tests fail in every case. For a reduced rational $p/q$ with $q>0$, it is enough to test $pq$ since $p/q=pq/q^2$. Negative values are rejected directly. For a nonnegative nonsquare the certificate gives the integer $k$ with $k^2<pq<(k+1)^2$. This rules out all rational choices of the two constants without truncating their range.

**Three constants.** The output cannot depend on the start.

## From pairs to the exact label count

If a program succeeded on three starts it would serve all three pairs among them. Neither pair list contains a triangle. Each singleton is attainable by a constant. With bit $i$ representing start $i$, the exact nonempty success masks are

$$
\begin{aligned}
n=1 &: \{1,2,3,4,6,8,12\},\\
n=2 &: \{1,2,4,5,8,10\}.
\end{aligned}
$$

For a fixed persistent label the feasible set is the intersection of its two horizon-specific success sets. Every such pair of programs is allowed. The nonempty intersections are precisely $\{1,2,4,8\}$, so no label can cover two starts. The four constant programs give the matching upper bound. The separate pair covers are displayed at the top.

For equal prior weights, every optimal separate cover divides the four starts into two pairs and each persistent label identifies one start. Thus the corresponding minimum label entropies are respectively one and two bits as well. This is a statement about a finite exact task, without an assumption about physical storage or heat.

## The Three-Start Minimum Theorem

Keep starts 0, 1, 2 from the same orbit. At horizon one either 01 or 12 plus the remaining singleton suffices. At horizon two use 02 plus 1. No persistent pair exists, so the optimal label counts are $2,2,3$, giving fixed lengths $1,1,2$ bits.

Three starts are minimal for a strict increase in the fixed-length cost over the larger separately optimized cost. For at most two starts, if each horizon costs zero bits, its single program can be selected solely by the known horizon with a shared constant label. Otherwise a one-bit start identifier is already enough at both horizons and costs no more than the larger separate cost. One horizon alone always gives equal costs.

## Reproduction and scope

From this directory run

~~~sh
python3 -B check.py
python3 -B check.py --json
~~~

The first command checks the complete saved certificate. The second emits the exact evidence. The replay uses the Python standard library and direct slope formulas. It checks the simultaneous update, both charts, each geometric exclusion, the gate assignments, the nonempty masks, and the label covers. The completeness argument and the minimum-size theorem above are written proofs.

The original exchange and one-gate setting are documented in the workspace at [the balanced update](/Users/will/Developer/obelisk-v6-wt/forcing/reversibility/Balanced.lean#L13) and [the earlier one-gate method](/Users/will/Developer/obelisk-v6-wt/exchange-memory/Audit.md). A separate pass with [the earlier solver](/Users/will/Developer/obelisk-v6-wt/exchange-memory/one_gate.py) produced the same masks. The replay here eliminates the constant choices directly using the special rows. It does not import the earlier solver.
