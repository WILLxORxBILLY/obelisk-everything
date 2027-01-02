# 38.3 · A joint obstruction through 6,149 copies

## What is forced

For the unreduced two-observable test of §38.1, $d_k(28)<0$ for every $2\le k\le6149$. Even $d_k(8)<0$ through 6,116. Moreover, with the entire two-copy $AB$ marginal fixed to $I/D^2$ in the square proof space, the score remains strictly negative through 6,067. In particular every penalty on input-only two-copy readings accepting that marginal fails as a zero-threshold converse through this order.

The first two endpoints are sharp **for the family of trials specified below**. The universal optimization may survive longer. All three results concern tests on proof copies. No trial implements the service.

## What is supplied

Keep $D=256,q=32$, and $8\le r\le28$. Set
$$
 \ell=18495/65536,\quad C=3/2048,\quad U=135/8192,\quad J=1/8-1/8192 .
$$
Use the joint frame from §38.2 and its isometry vector $x$. On the message $x$ has uniform marginal, so it identifies a 32-space in $ABE$ paired maximally with $Q$. All placements below use the **same** output dimensions.

## Minimum repair and proof

### A change of which copy symmetry to test

Replace $x^{\otimes n}$ by a symmetric pairing of the message with that 32-space in the balanced permutation type of §38.1. Average unitarily on the 32-space. Its two-copy reduction relative to the uniform product on that space is
$$
 d(I-\delta F_{ABE}),\qquad
 f=h_{32}(n),\qquad
 \delta=\frac{1-32f}{32-f},\qquad d=\frac1{1-\delta/32}.
$$
Indeed the uniform pair has sign weights $(1\pm1/32)/2$ and the new weights are $(1\pm f)/2$. Operators supported on $ABE$ can be evaluated by this rule. On the old coherent power $F_{ABE}$ can be replaced by $F_Q$ on the ket. For $F,P,H=P F_E$ the old readings are $1/D,0,C$. With this extra swap the readings become $1/8,U,\ell$, respectively. For the last use $P F_E F_Q=P F=L$ and the maximally mixed input. The resulting comparison vector is
$$
 (j,p,c)_{\mathrm{main}}=d(-\delta J,-\delta U,C-\delta\ell). \tag{4}
$$
Here and below subscripts identify comparisons only. This trial alone fails both readings. These correlated swaps are essential to the calculation.

### Repair simultaneously

Use two further trial types.

* Put the same real pure product on every input and take a symmetric pairing of $E,Q$ in the minimum-swap type for dimension $r$. This is possible because $r\le q$. The vector is $(b,b,b h_r(n))$ where $b=1-1/D$.
* Split each real 16-vector into two octonions $x_i,y_j$. In 16 complex message coordinates send $(x_i y_0+\mathrm i x_i y_1)_{i=0,1}$ with one retained level. The octonion products here are real coordinate vectors. Norm composition gives the real product test. On the 256 basis inputs the rows are orthogonal of squared length 16. Hence its normalized coherent powers have vector $(1/16-1/D,0,0)$. [independent.py](independent.py) checks these polynomial identities and a one-sign failure.

Take the three positive masses
$$
 1,\qquad y=\frac{d\delta U}{b},\qquad
 z=\frac{d\delta(J-U)}{1/16-1/D}.
$$
Divide by $1+y+z$. This cancels both readings. The numerator of the score is
$$
 d\left[C-\delta\left(\ell-U h_r(n)\right)\right]. \tag{5}
$$
At $n=6149,r=28$ the normalized score is $-151558190985/1525712027423014912$. At $6116,8$ it is $-6392483304645/31757491759481421824$. Trace down to cover every smaller order. The [source data](data/sectors.json) include every intermediate rank. Higher rank here is an ambient dimension, never a hidden classical choice.

Even the endpoint construction can be pure on the proof space. In the first term choose a maximally entangled vector of the two Schur multiplicity spaces instead of twirling. The matching permutation spaces have their canonical invariant vector. This realizes the same reduced state on the 32-space, since the two unitary multiplicities have equal dimensions. The first trial has message type of length 32, the second of length $r<32$, the third only types of length at most 16. The latter two are also separated on $E$ by lengths $r$ and one. Thus all cross terms vanish for the three **averaged** comparisons, which commute with collective output unitaries. Use square roots of the three normalized masses as amplitudes. This removes even a classical mixture from the endpoint witness. The resulting vector is entangled across proof copies.

### Why these endpoints are sharp in the stated family

Allow as primary trials every square frame of §38.2 (including separately rotated inputs), any message permutation type, and the twirl of the paired 32-space. Allow corrections with $c\ge h_r(n)p$, including the two above and arbitrary coherent powers with zero product defect. For clarity, consider only the range $n\ge6000$ where $h_r(n)>0$. At $p=0$, a negative score requires some primary term with $c-h_r(n)p<0$. Its value is (5) with its own $C,U$ and swap mean.

Always $0\le U\le1/8$ by squared projection and the complementary purity. The coefficient of $\delta$ inside the brackets is strictly negative. Hence the best message type minimizes $f$. When a rotated frame is used the bracket is an average of the corresponding brackets in the binary charts. At integer $w\ge4$ the bracket is positive already by $4/2048>\delta(6000)\ell$. At $w=3$ §38.2 gives $U\ge135/8192$. Consequently (5) has the optimal sign test. Its bracket increases with order since $\delta$ decreases and $h_r$ increases. [sectors.py](sectors.py) checks the opposite signs on consecutive integers at every endpoint. No assertion of unrestricted optimality follows. For example the inequality imposed on corrections is not a theorem on entangled trials.

### Fixing the entire input pair

Use an alternative correction. In the frame coordinates the input is isomorphic to a 32-space and an eight-space. Take the same pure unit vector on the first at every copy, uniformly averaged, and maximally entangle the second with an eight-space of the actual message. Use the remaining message four-space paired with four retained levels in the minimum-swap type. This fits even the square budget. The first two systems need only the original frame basis change on the input.

The correction's input density pair relative to uniform is $(I+F_{32})/(1+1/32)$, with identity on the two eight-spaces. The primary trial's is $d(I-\delta F_{32})$ by tracing its eight-space partners. With masses $1$ and $d\delta(33/32)$ the swap coefficients cancel exactly. After normalization the full input pair is uniform. For the correction $p=135/(256\cdot33)$ by the same $U$ comparison, and $c=p h_4(n)$ by independence of the spectator pair. Thus (5) holds with 4 in the last factor. At $n=6067$ the normalized score is $-46648191/791813092081664$. Both matrix coefficients are checked independently in [independent.py](independent.py). In particular all orbit probes acting only on two input copies have their exact answers.

## Next irreducible reduction

A stronger converse must keep genuinely joint data. The complete two-copy input density still allows negative proof states even though every physical single-vector score is nonnegative. The physical issue is simultaneous factorization through one sender across the entire continuation language. No proof here turns a trial into that factorization.
