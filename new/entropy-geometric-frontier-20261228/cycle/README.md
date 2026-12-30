# 23 · A fair cycle in 265 dimensions

[Reading copy](Report.pdf) · [Interactive atlas](atlas/Atlas.html) · [Eight plates](atlas/Plates.pdf) · [Verification](Replay.md)

## 1. The gap closes

**265 is the exact minimum binary orbit dimension for one 512-step cycle with all 512 nine-sign windows equally frequent.** This uses a fixed word of F18 turns and the original linear incidence for the sign. The [512 bits](winner.txt) and [six explicit actuator lists](actors.json) attain it. Lean proves the lower bound and verifies the witness in the kernel. The .obl programs verify the local operations. The separate compiler checks their composition against the original packet.

For $k$ signs the exact minimum on a fair $2^k$-cycle is
$$
 \boxed{r_{\min}(k)=
 \begin{cases}
 2 & k=1,\\
 3 & k=2,\\
 2^{k-1}+k & k\ge3 .
 \end{cases}}
$$
Allowing a longer finite cycle with the same exact frequencies cannot decrease this number. The lower bound holds even when the sign trace repeats before the underlying state does.

[Report 22](../gluing/Native.md) gave 257 from the order of a binary linear action. That number is sharp with a free lookup of the sign. It misses eight dimensions required by the incidence probe. Its 507-dimensional example solved the problem for one prescribed trace. Optimizing over fair traces saves **242 dimensions**. On the winning cycle an arbitrary function of nine successive signs can identify the phase. The binary shifts have rank 265. The real shifts with the constant have rank 481. The weighted compression on the entire original packet still has cyclic dimension four.

[Appendix E](Readout.md) shows exactly what changes at 257. One extra Boolean product of separately available readings suffices. A fixed production sequence on a single live profile that must retain all future distinctions still needs 265.

The trace minimum itself is classical. [Appendix A](Orders.md) derives it from the fixed-observation formulation, credits the original results and gives a constructive proof. The additional results here concern actual Obelisk realizations, private support, signed lag tests and preparation. All are conditional on the specified resources.

## 2. The experiment at the December crossing

Apply [the algorithm](../../../algorithm-20261223/ALGORITHM.md) at the level of the actual request. Cases are phases on an original active address. The question is the sign at any future block boundary, the observation is by the centre, and the answer must advance by the same fixed reversible word every time. Keep the affordable comparisons, distinguish collisions under continuations, find the necessary dimension and exhibit the realization. Repeat the test after adding the private implementation. The [original comparison primitives](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) give the linear dynamics. They supply neither fairness nor the repeated invocation.

Keep the [4,382 raw words](../intrinsic/packet/README.md), including 286 flats with counted weight 512 each, and 4,096 active words of weight one. Keep $R_j=w_j+w_{j+3}+w_{j+6}$ for $0\le j<3$. On $x=c+\sum_j w_j e_j$ the binary sign $B(c,x)$ is the total parity. The next eight sign bits of our chosen chart occupy $w_0,\ldots,w_5,w_{10},w_{11}$. The address and sign reconstruct all leaves. Each cycle visits every word on its address once. Flats remain inert. This supplies no trajectory moving between the 294 names.

For the original partition and supplied weights keep
$$
 (d,1-d,U,r_{\rm geom}^2)=(6/7,1/7,4/147,16/21),\qquad
 4(4/\sqrt3)^2 U=r_{\rm geom}^4 .
$$
The old cone has $r_{\rm geom}=d$, the cylinder $r_{\rm geom}=1$. Folding takes transverse radius to $\sqrt U$ and the outer wall to the sphere, preserving its area per depth and azimuth. This scalar crossing is unchanged. In the sign compression $A=PTP$, $L=(I-P)TP$, $PT(I-P)TP=L^*L$. The active means vanish. The mixed block is a quarter turn, $W=\|LA1\|^2=0$, and the literal third-moment condition still fails. Nothing here silently substitutes the H=1 or H=13 repairs.

## 3. What the extra eight dimensions do

Let $s_i$ be the binary sign, $E$ one shift and $D=1+E$ on the binary trace. Here $D$ denotes a forward difference, distinct from the real compression defect. On a period of 512, $D^{256}s$ compares opposite phases. Its rank measures **exactly the dimensions above 256**. Rank one would mean opposite signs at every opposite pair. More generally if that rank were below nine, one nonzero linear test of a nine-window would have even weight by fairness and odd weight by telescoping on the same half. This is impossible.

In the winning word the opposite-phase difference is eight zeros and eight ones repeated. Its eighth difference is one and its ninth is zero. In particular the state can advance by the sparse recurrence
$$
 (1+E)(1+E^8)(1+E^{256})s=0 .
$$
The recurrence alone does not imply fairness. Changing the bits at phases 0 and 256 preserves rank 265 and leaves only 495 distinct nine-windows. [Lean](lean/Witness.lean) checks recurrence **and** an inverse table for the windows. [Independent enumeration](audit.py) also checks both conditions and exhausts all cycles up to rotation through order five.

An exact observable certificate uses signed lag counts. Count dates where both signs at lag $j$ are negative. On a fair order-nine cycle of length 512 the rank is minimal iff those counts are odd exactly at odd residues 9 through 23 modulo 32. This follows from an exact product identity for the rank of the parity sequence. It requires exact counts over a full cycle. Both the old and new examples give 128 joint negatives at each of lags 1 through 8. At lag nine they give 197 and 129.

## 4. The carrier and its price

The [actuator theorem](Carrier.md) optimizes the cost of a fixed F18 word at each even rank $q$ of the comparison restricted to the 265-dimensional orbit. Under the stated access, the minimum number of turns per full call is
$$
 528-\max(q-1,0).
$$
A tree of paired leaves realizes the nonsingular part in $q-1$ turns at $q>0$. Two turns per remaining addition suffice by the silent-target identity. The lower bound simultaneously counts required displacements and the independent actors needed to sense the input. These are counts of F18 invocations with preassembled F4 actors.

| Orbit rank $q$ of comparison | F18 turns | Private span | Private states | Private bits of entropy |
| --- | --- | --- | --- | --- |
| 0 | 528 | 257 | 384 | 8.5 |
| 2 | 527 | 256 | 382 | 8.4921875 |
| 128 | 401 | 256 | 384 | 8.5 |
| 256 | 273 | 256 | 384 | 8.5 |
| 264 | 265 | 264 | 512 | 9 |

Each row gives simultaneous minima at its $q$ and uniform phase on one active address. The [original one-pair extension](native/Native.md) permits $q\le2$. The shortest 265-turn word requires additional live private comparisons. At the minimum private span 256 the shortest word needs 273 turns. The number of visited private states and the number of independent binary directions are different resources.

[Appendix C](Memory.md) proves the support and entropy laws for $k\ge8$. The exceptional rank-two construction merges phases across two different residues. The [reader](memory.py) finds 252 private singletons and 130 pairs. The other rank-two example has the same sign trace and same span, with 384 private states.

## 5. What is still supplied

The cycle starts at a matched full state. Advancing it never consults a date or draws a fresh bit. Arbitrary repeated calls are a requirement of the experiment. The preparation of private data for all possible raw inputs is another question.

There is a sharp obstruction. At order nine the prepared state as a function of the original nine free bits needs algebraic degree eight. In the displayed chart all nine independent degree-eight monomials occur in its row span modulo lower-degree terms. The first sign after the entire nine-bit window is already a balanced nonlinear function. A single clean private start for every raw input cannot provide it. Nor can a fixed total-production word on the unaugmented affine bank with just one final comparison. Its nonzero answer set is an intersection of affine tests on the initial profile, since on every success the prefix is a fixed translation and any miss is absorbing. A set of half the bank of this form is a hyperplane. Its indicator would be affine. See [the current observer comparison](Replay.md).

The 265-dimensional result prices a closed orbit with the specified boundary preparation. It gives neither a free initializer nor a theorem that all active words must enter this cycle. In particular the earlier hold, alternating pulse and nine-bit rotation remain lawful alternatives. The extra conclusion is a sharp cost **if one running cycle is required to exhibit every window with equal frequency**.
