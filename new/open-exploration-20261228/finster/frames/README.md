# The six possible frames and an extra F18 observable

[Native judgments](Stars.obl) · [Reconstruction](bridge.py) · [Output](bridge.log) · [Lean dual bounds](Modes.lean) · [Axioms](modes.log) · [December 21 experiment](../../beal/Experiment.md)

This is a two-pair statement. The state retains the Pauli coordinates relative to a **fixed** comparison basis. Unitary equivalence alone identifies all the individual frames. The experiment below distinguishes moving one frame by a common transformation from sampling a new frame for each point of a measure.

## Why the same ten?

For a profile $(a,b,c,d)$ the two silent pairs have comparison
$B(v,v')=ab'+ba'+cd'+dc'$ over the binary field. Use the lift
$i^{ab+cd}(X^a Z^b)\otimes(X^c Z^d)$ with X and Z the Pauli reflections. It is Hermitian and squares to identity, is traceless off zero and gives commutation sign $(-1)^{B(v,v')}$. Changes of lift sign are immaterial for a sign-balanced law. A comparison-one clique of size k has binary Gram matrix $I+J_k$ of rank k for even k and $k-1$ for odd k. Dimension four forces $k\le5$. At five the profiles sum to zero since their sum is orthogonal to a spanning set. Any four are a basis.

The [archived first frame][words] is $(1,2,7,11,15)$ in low-bit-first encoding. Its operator lift has five anticommuting axes. Conversely the [equality proof](../geometry/README.md) recovers five anticommuting involutions on the fixed spectrum and identifies them up to a common unitary and sign with precisely such a lift. The [global comparison](../residual/README.md) now extends this conclusion to **arbitrary** spectra under the stated variational hypotheses. Both routes reach a maximal anticommuting system. Binary comparison alone supplies neither signs as probability masses, complex Hilbert structure, trace normalization, radius, action nor budget. In particular the same five axes at another radius solve a different optimization problem.

## Turn the frames

Enumerating the 3003 five-subsets of 15 profiles gives six cliques. Each nonzero profile belongs to exactly two, with each pair of cliques meeting once. Identify the six cliques with vertices and the profiles with edges of the complete graph. Comparison one means distinct incident edges. A silent plane is a perfect matching. These facts are checked exhaustively. For a direct count, for the first two vectors choose any symplectic pair (120 ways), then choose a symplectic pair in its orthogonal complement (6 ways) to add to their sum for the third and fourth vectors. The fifth is determined. This gives $720/5!=6$.

F18 acts by $T_a x=x+B(a,x)a$. It preserves B, swaps precisely the two frames incident to a for nonzero a, and fixes the other four. Indeed for an incident edge $x\ne a$, the third edge completing the triangle is $x+a$ (also checked natively). The zero actor fixes every frame. [Stars.obl](Stars.obl) computes the 240 turns on nonzero inputs. For each frame the elementary symmetric Boolean polynomial of degree four in the five comparisons reads membership, because there are four hits on a member and two otherwise. The file tests the predicted transposition by constancy of each discrepancy. The replay anchors all six constants at zero, reads back all targets, and reverses every judgment separately. With B set per [the native recipe](../../REPLAY.md), run `python3 -B bridge.py` here.

The six-state transition matrix for uniform actors including zero is $(10I+J_6)/16$. Thus an independent nonnegative count N starting at frame 0 gives
$$
 d=u+\lambda(e_0-u),\qquad u=(1,\ldots,1)/6,\qquad
 \lambda=\mathbb E[(5/8)^N].
$$
Every almost surely finite independent selector has positive bias. A matching does not identify a marked star, even with every future matching query. Swapping the endpoints of one of its edges preserves the entire current matching and hence every matching continuation, while moving that mark. The stabilizer acts transitively on marks.

## Exact bias range under exact Beal selection

Let $x=3/8,y=-1/8,z=5/8$. The original J transition matrix in order 0,1,2 is
$$
 16^{-1}\begin{pmatrix}10&6&0\\8&6&2\\0&12&4\end{pmatrix}.
$$
Its three eigenvalues are $1,x,y$. The initial row at 2 and its first two iterates are independent by the two nonzero steps down the subdiagonal. Thus equality of output laws is equivalent to equality of both nonconstant moments, by diagonalization. Evaluating the [known certificate](../../beal/Count.lean) gives the exact target $(3,3,1)/7$ iff
$$
 \mathbb E x^N=3/28,\qquad \mathbb E y^N=1/28.
$$

**Theorem.** Under these two constraints and $0\le N\le M$ for any integer $M\ge3$, the attainable frame biases are precisely
$$
 \boxed{\frac17+\frac{45}{56}\frac{h_M}{g_M}\ \le\lambda\le\ \frac4{13}},
\qquad
 h_n=z^n-(3x^n-y^n)/2,\quad g_n=1-(9x^n-5y^n)/4 .
$$
At $M=4$ the interval is $[50/203,4/13]$. If the finite cap is removed but N remains finite almost surely, the range is $(1/7,4/13]$.

Both h and g vanish at 0 and 1. From 2 onward h is positive strictly decreasing, g positive strictly increasing, by comparing the powers using $|y^n|\le x^n/9$ and $25x^n\le9z^n$. Hence $h_n g_M\ge h_M g_n$ throughout the cap. Take expectations and use $\mathbb E g_N=45/56$, $\mathbb E h_N=\lambda-1/7$. For equality place
$$
 p_M=45/(56g_M),\qquad p_1=1/7-2p_M(x^M-y^M),\qquad p_0=1/28+p_1/8-p_M y^M.
$$
They solve the two constraints and sum to one by substitution. Since $g_M\ge g_3>45/56$, $p_M<1$, and $2(x^3+|y|^3)<1/7$, all three weights are positive. Without a cap, $\mathbb E g_N>0$ forces $\mathbb E h_N>0$, and these finite witnesses approach the infimum.

The upper dual is
$$
 z^n\le 28/195+(243/130)x^n-(79/78)y^n .
$$
Check 0 through 4 directly, with equality just at 0,2,3. For $n\ge5$ even $28/195-(79/78)8^{-5}$ exceeds $z^5$. Taking expectations gives $4/13$, attained by the original selector. Mixing the two selectors fills the interval. [Modes.lean](Modes.lean) proves both pointwise dual bounds for unbounded integer parameters and the integrated cap-four theorem over real probabilities. Run with Mathlib v4.36.0.

## Selection, execution and observation disagree

At cap four there are three independent linear constraints, so each vertex has at most three nonzero masses (otherwise perturb in a null direction). The [exact elimination](bridge.py) checks all triples, including possible zero entries, and finds just four vertices. Our two-pair minimum support is three. The [general sharp support question](../../beal/Memory.md) remains open.

| Counts | Mass numerators | Denominator | Mean requests | Frame bias |
|---|---|---:|---:|---:|
| 0,1,3 | 3,3,64 | 70 | 39/14 | 41/140 |
| 0,1,4 | 30,67,512 | 609 | 705/203 | 50/203 |
| 0,2,3 | 3,24,64 | 91 | 240/91 | 4/13 |
| 0,2,4 | 15,268,256 | 539 | 1560/539 | 635/2156 |

Three distinct unique choices result. The first minimizes selector entropy, the second minimizes frame bias, the third minimizes expected requests. For entropy use strict concavity and compare the vertex values exactly via $\prod p_i^{Dp_i}$ for a common denominator D. This also explains why bounded fair-bit cost is a separate restriction. The desired output includes denominator seven.

One common request is a permutation of **all** profiles. Of the 16 actors, one edits zero axes, ten edit two, five edit four, while only five move the frame as a set. Thus expected set changes, expected individual edits and expected requests are $(5/16)\mathbb E N,(5/2)\mathbb E N,\mathbb E N$ respectively. A uniform actor draw has four bits of entropy. An independent selector with bounded support followed by all draws uses joint Shannon entropy $H(N)+4\mathbb E N$. None of these costs is the physical action. With a supplied nonuniform actor policy one can reach a uniform frame in a single step by drawing uniformly from zero and the five edges at the initial star. The obstruction above uses exactly the prescribed independent uniform actors.

## Consequence for two variational problems

Fix the six stars in **one common Pauli basis**. To sample a point, draw a star from d, then a uniform signed axis within it. Use the same law independently on both sides of the action integral. For an edge $ij$ the unsigned mass is $(d_i+d_j)/5$. Write $q=\sum_i(d_i-1/6)^2$. The probability A of equal unsigned axes and the probability C of distinct commuting axes are
$$
 A=\frac1{15}+\frac4{25}q,\qquad C=\frac25-\frac{12}{25}q.
$$
The first is a sum of squares. For the second, the mass of edges disjoint from ij is $3(1-d_i-d_j)/5$, so $C=3/5-3A$. The physical pair costs averaged over independent signs, multiplied by 256, are

| Squared radius | Same axis | Distinct commuting | Anticommuting |
|---|---|---|---|
| 1 | (8,32) | (12,16) | (4,16) |
| 2 | (16,80) | (20,64) | (0,16) |

For commuting distinct axes every joint sign occurs once by orthogonality. For equal or anticommuting axes use the two-plane calculation. Therefore
$$
 \begin{array}{c|cc}
 &S&T\\\hline
 1&9/80-5T/4&1/15+q/100\\
 2&17/480-11q/400&37/240-q/20 .
 \end{array}
$$

For F18 from a fixed star, $q=5\lambda^2/6$. At squared radius one, **every such selector produces a global constrained minimizer at its own budget**
$$ T=1/15+\lambda^2/120, $$
by the [sharp lower-budget theorem](../range/README.md). With no Beal constraint, any positive $\lambda\le1$ is a convex combination of consecutive powers of 5/8. A cap M permits exactly $[(5/8)^M,1]$. At zero bias the endpoint requires another policy or a limit. Imposing the exact J law cuts this down to the sharp interval above. Thus even unbounded almost surely finite exact Beal selectors leave a strict budget gap $T-1/15>1/5880$.

At squared radius two, any nonzero chance of a request gives $\lambda<1$ and **strictly increases both S and T** over a single ten-word frame. In contrast, if one draws a single common frame for the whole universe, every realization has exactly the original S and T. Averaging the measure before squaring it and averaging the actions after common transport are different operations. The recovered variational theorem therefore cannot supply the Beal randomization.

## Predictive memory and the quarter turn

Ask only whether the current frame equals a distinguished star. If future actors are inputs for which the prediction must work uniformly, six states are necessary and sufficient. Any two distinct nondistinguished stars are separated by the single edge sending one of them to the distinguished star. Three fixed-width bits suffice. Under the stationary uniform law this record has entropy $\log_2 6$.

If actors are hidden and iid uniform and only the law of future answers matters, the hit bit itself is the minimal predictor. The next hit probabilities are $11/16$ from a hit and $1/16$ otherwise. Thus both symbols admit immediate reversal and holding. In stationarity the hit probability is $1/6$, the predictor stores $H_2(1/6)$ bits and the entropy rate is
$$
 H_2(11/16)/6+5H_2(1/16)/6 ,
$$
where $H_2$ denotes binary entropy. The two distinct conditional probabilities force every exact statistic of the past predicting this law to determine the current bit, so equality in storage leaves no extra positive-entropy label. More quantitatively, for any record R of the past, the excess optimal one-step log loss in bits over this entropy rate is at least
$$
 \frac{2}{\ln 2}(5/8)^2\,\mathbb E[\operatorname{Var}(\mathbf1_{\rm hit}\mid R)] .
$$
Indeed the conditional next probability is affine in the conditional hit probability. Average the binary relative entropy to that probability and use the second derivative lower bound $4/\ln 2$ for negative binary entropy. This bound concerns predictive error, not an execution charge.

The [December 21 deterministic quarter turn](../../beal/predictive/README.md) needs two entered length-two runs and minimum predictive states. Those hypotheses fail for the hidden iid experiment. They can be **implemented** on four marked stars by repeating a common four-cycle and reading 0011 around it. The consecutive bits are 00,01,11,10, requiring four distinct futures and giving entropy rate zero at uniform phase. The least fixed common sequence per update is three F18 requests, since a four-cycle is three transpositions and each transposition changes the number of cycles by one. One adaptive request per update would suffice if only a known current star must move. Neither the variational minimization nor the selector chooses that clock. The [late moment obstruction](../../beal/prime/README.md) concerns ordinary power sums of rational probability lists with extra hypotheses. The three geometric moments here are not those data and supply no new prime conclusion.

[words]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/nine/obl/1_ten_words.obl
