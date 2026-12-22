# What the extremal projection remembers

[Interactive experiment](Atlas.html) · [Chronological reader](Reader.html) · [Theorem and proof](Rigidity.md) · [Quantum recovery](Recovery.md) · [Across the 19 problem collections](Across.md) · [All-mode entropy class](Coherence.md) · [Proof correction](Audit.md) · [Evidence and scope](Evidence.md)

![Comparison of three maximizers](Comparison.svg)

## The result I would carry forward

The sharp rank-sixteen calculation contains more information than its reported optimum. **It forces an entire four-mode matrix factor to pass through unchanged.** The remaining five modes are a single parity line. Up to orthogonal rotations, that line has one real parameter. Measuring any one of the following recovers exactly the same parameter.

* The length-two mass of the normalized projection.
* The purity after any known, strictly positive, finite heat time.
* The purity of the environment produced by a uniformly random residual Majorana fault.

The rank and score, and even the entire real matrix of directional compression overlaps, can be identical for every value of this parameter. All those cases correct the same ten-dimensional space of single-letter errors. Their error states span **five** dimensions at the Gaussian endpoint and **nine** at every other point.

This connects the record-recovery theorem, exterior algebra, a computer-assisted isoperimetric bound, heat flow and quantum error correction on **one specified physical system**. The identification is stronger than a resemblance between proofs. [Rigidity](Rigidity.md) derives the equality classification from the existing physical reduction and a newly extracted consequence of its exact dual. [Recovery](Recovery.md) constructs the decoding isometry. The five-mode heat majorization theorem and the all-rank directional stability estimate in that paper stand independently of the rank-sixteen computation.

There is also a significant negative finding. The auxiliary nine-mode *entropy* proof in the frontier checkout uses half the contracted entropy in its cubic bound. **233 of 283** stored auxiliary certificates fail when that normalization is corrected. A commuting 12-mode Clifford example refutes the suggested scalar substitute. See [the audit](Audit.md). The projection result uses a different proof.

## How the problem changed in this conversation

Open the [reader](Reader.html) for the complete saved public conversation text, including the interruptions. The numbered links point to requests, including the resumed attempt. All figures below count modes unless explicitly labelled generators.

| Requests | What changed in the argument |
|---|---|
| [01](Reader.html#t1) | The failure of the traceless fourth-moment test at ten **generators**, by $20890/243$, motivated splitting parity. The two-copy exterior congruence proved E4 directly. The original coupled route to O4 remained open. |
| [02](Reader.html#t2) | Matching the inner heat cost instead of interpolating two endpoints gave the all-mode cubic theorem and $C_Q\le1.5$. |
| [03](Reader.html#t3) | The purification argument gave $D$, losing the factor two. Commutation with $K(X)$ alone failed at 16 and 24 letters. The full stationarity equations survived. |
| [04](Reader.html#t4)–[05](Reader.html#t5) | Moving from matrices to the overlap-weighted edge entropy gave arbitrary spectra through four modes, a geometric rival in six modes and a reduction of two-level spectra to uniform cuts. The six-mode $2\times5$ cut exceeds 7 by about $0.00002398855$. The label correction in request 5 matters. |
| [06](Reader.html#t6)–[08](Reader.html#t8) | A residual 32-vertex graph acquired a positive mutual-information identity. Weighted spinor squares solved rectangular overlap through rank eight in all dimensions. Two freely rotating triples satisfy all 21 facet orbits, with other labels fixed. Neither graph theorem covers all five-mode bases. |
| [09](Reader.html#t9)–[12](Reader.html#t12) | Nine remaining seven-mode pairs survived threshold bounds. Five fell under stronger support tests. The last four required the common projection, commutator and signed fourth-order constraints. A feasible moment list could be unrealizable. |
| [13](Reader.html#t13)–[17](Reader.html#t17) | At 16 letters the artificial $64.004010$ solution was excluded before the exact balanced bound was established. Then $5+6,8+8,5+7,8+9,9+9$ fell. Excluding one witness and proving an inequality are different stopping points. |
| [18](Reader.html#t18)–[23](Reader.html#t23) | Exchanging selected and omitted lines with the individual overlap retained, followed by strict two-sided separation, settled $6+6,6+7,6+8,7+7,7+8,9+10,10+11$ and the remaining eight-mode screen. |
| [24](Reader.html#t24)–[28](Reader.html#t28) | At 18 letters $4+5$ fell below 27.9. The rank-ten projection result preceded the stronger $5+5$ dyadic result. The spectral-prefix argument needed a rectangular repair at $3+8$. The remaining small-side-four row followed. |
| [29](Reader.html#t29)–[32](Reader.html#t32) | Crossed positivity excluded the 48-block witness at $5+6$. Rank twelve used $5+7,6+6$. Rank thirteen used $5+8,6+7$, followed by rank fourteen and the explicit 513 to 512 repair. Use [the replacement derivation](../nine-mode-rank-fourteen/method.md) and its cert58 and cert67. |
| [33](Reader.html#t33)–[35](Reader.html#t35) | Two interrupted attempts preceded the rank-fifteen strict bounds $55,57,58$. The exchange argument needs the small correction below. |
| [36](Reader.html#t36)–[37](Reader.html#t37) | The earlier segment records the near miss at $64.001$. The resumed segment replays the existing exact endpoint and three strict bounds $119/2,62,127/2$. I retained both histories. The exact dual was already in the sibling. The complete equality argument here uses two previously unexploited positive rows. |
| [38](Reader.html#t38) | The synthesis request led to the new orbit, heat and recovery theorems, a sharp all-mode coherence class, and the independent entropy audit. |

### A local exchange repair

In the [rank-fifteen text](../nine-mode-rank-fifteen/method.md) the reverse neighbor of $7+8$ is $8+7$. By exchanging parity roles and applying a reflection these maxima are equal. Only the other neighbor is $6+9$. There is no independent justification there for using 57 on both sides. The required losses are $1,-1$. For a putative maximum $m\ge58$, one has $m-a\ge1$ from $a\le57$ and $m-b\ge0$ from $b\le m$. This gives the same conservative pair, including the difference required by the exchange identity. [exchange78](Probe.lean) checks this with the weaker hypothesis. The fixed matrices need no changed loss. No parent file has been edited.

## The common mathematical objects

### 1. A boundary, then experiments on that boundary

The starting words in [the canon](/Users/will/Developer/obelisk-v7/CANON.md) are “Two fields meet at a boundary. The dualities emerge.” [v6](/Users/will/Developer/obelisk-v6/README.md) and [Primitives](/Users/will/Developer/obelisk-v7/core/Obelisk/Primitives.lean) give a particular metric-free realization. Its invariant coordinates, two setpoints and admissibility inequalities are extra structure. Once $r^2=x^2+z^2$ is supplied, the real two-channel form has $4\det M=(1-h)^2-r^2$. Positivity of the form describes a cone subject to the height conditions. The abstract boundary alone leaves even a singleton with no changing action possible. This is the point of [the return to the axiom](../../axiom-return-1220/Result.md).

For a state $x$, readout $r$ and target $t$, an exact decoder exists on attained readings precisely if $\ker r\subseteq\ker t$, where kernels mean equal-reading relations. [The Lean statement](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean) requires no metric. If future operations matter, replace $t(x)$ by the entire response $a\mapsto t(ax)$. With composable actions equality of responses is stable under continuation. The coarsest refinement preserving an existing record and this target is the pair of the two. A bit price requires specifying the available probes. A quantum channel must also preserve coherence on reference systems.

### 2. When a square or a Clifford generator really follows

The [ordered-word experiment](../../return-rank-1220/Result.md) begins with empty value zero, unit singletons and nonnegative readings. If totals on three switches are recoverable from their three pair tables for *every* substitution of words, the even and odd switch populations force the vanishing third difference. Thus $F(AB)-F(A)-F(B)$ is separately additive on concatenation. The further measured return $F(+-+-)=0$ forces the signed square $(p-q)^2$. The pair tables alone permit a length counter. This is a concrete way a square can be forced by a specified experiment.

A different square occurs in [OneBitClifford](/Users/will/Developer/obelisk-v7/ObeliskV6/Analysis/Information/OneBitClifford.lean). For projections $P,Q$ the squared norm after the two-outcome Lüders map on $P$ is $\frac12\operatorname{Tr}P+2\operatorname{Tr}(PQP-P/2)^2$, with the square taken before tracing. Saturation forces the compression $PQP=P/2$. Both sectors give anticommutation of the signs. The new rank-sixteen proof similarly converts a zero sum of nonnegative defects into an operator identity. In one calculation the compressed observable is halfway between outcomes. In the other the direction is either fully inside or fully outside the code.

[Three complementary pairs](../../factor-01a2913b/Report.md) require a coherent change of fusion order and allowed crossings. A bare fusion table can have a stochastic realization without those tests. Likewise the [braid study](../../loops-01a2915b/Report.md) records words with identical pair windings and different Ising signs. The [four-state contact experiment](../../context-1220/Cycle.md) and [moving copy positions](../../five-01a290db/Report.md) specify a finite operational model. They show where a context or an address carries information. They do not derive a physical clock or fermionic matter from the bare boundary.

### 3. A common lift before discarding signs

For $X=\sum x_I i^{|I|/2}\gamma_I$ even Hermitian, the exterior proof uses signed two-copy coefficients $(-1)^{b(I,J)}x_Ix_J$. The [transpose factorization](../even.md) retains the alternating word order. After taking a norm and repeating the pairing, an orthogonal rotation acts on an exterior space. One gets the whole weighted estimate, with $S_r=r^N$, $a=(1+2z^2)^{-1/2}$ and $Y=S_{\sqrt a}X$,

$$|\tau(Y^2 S_z(Y^2))|\le \tau(X^2)^2.$$

At $z=1$ this is E4. At $z=1/\sqrt2$ the weighted Cauchy inequality for $\langle Y^2,Y\rangle$ matches the inverse smoothing cost exactly. [ExteriorSchatten](/Users/will/Developer/obelisk-v7/ObeliskV6/Analysis/Substrate/ExteriorSchatten.lean) now includes the complex even norm bounds. [The cubic manuscript](../constant-one/cubic.md) supplies the interpolation and differentiation. The endpoint exponents are sharp. Sharpness of an endpoint does not determine the derivative of the optimal curve near two.

In the signed lift the four copies must also come from a single object, now $P^{\otimes4}$. Its crossed and chirality tests check aspects of that consistency. The shared lesson with [the v8 compiler](../../../obelisk-v8/SPEC.md) is precise. Separate satisfiability of partial observations need not produce one admissible realization. Its test pattern 60 requires combining the shared lift and trace restrictions. Its [actual finite engines](/Users/will/Developer/obelisk-v8/README.md) also distinguish 50,688 banks, 198 visible assignments and 33 operational classes. This is a structural comparison. The compiler is not the verifier of the Clifford calculation.

### 4. What the entropy graph forgets

For opposite parity eigenvectors let $M_{il}=\frac12\sum_j|\langle e_i,\gamma_j f_l\rangle|^2$. For probabilities $a_i,b_l$ define $F(a,b)=(a+b)\ln(a+b)-a\ln a-b\ln b$. Then the sufficient product test is $H(p)\ge\sum M_{il} F(a_i,b_l)$. The [corrected density proof](../stationary-and-mlsi/density.md) and [product work](../product-all-n/README.md) give the implications to sharp entropy and deletion at a state. Heat decay needs control along the orbit. At equal weights on a support with parity ranks $r,s$, $R=r+s$, this becomes

$$S=2\sum_{i,l\text{ selected}}M_{il}\le R\log_2R
\quad\Longleftrightarrow\quad
\tau(PN(P))\ge (R/2^n)\log_2(2^n/R).$$

The stronger dyadic inequalities $S\le 2^{1-k}rs+kR$ imply this via $rs\le R^2/4$ and $2^\theta\le1+\theta$ for the fractional part of $\log_2 R$. The [spinor bound](../nineteen-mode-and-single-graph/harper.md) gives $k=0,1$ universally. The [later rank-24 ledger](../nine-mode-rank-twenty-four/rank24.txt) reports 1,307 remaining candidates in its nine-mode screen at $k=3,4,5$. I reran the seven upper-split integer contractions including $12+12<108$. The separate [k=2 ledger](../nine-mode-k2-closure/README.md) reports that stratum exhausted. These are advances beyond this conversation. They do not settle every weight. The [new coherence theorem](Coherence.md) instead works on all weights of explicit heat-invariant algebras in every dimension.

At score 58 a pair of actual occupation cuts has the same directional Gram and retained scores 52 and 56 after optimal deletion. [Exact check](math.log). At score 64 there is more rigidity, but a continuum of heat spectra survives. The decisive question is **which future query the statistic must answer**.

## Where this leaves the original goals

| Scope | Defensible result from this pass |
|---|---|
| All modes, general even algebra | $\|3^{-N/4}X\|_4,\|2^{-N/4}X\|_3\le\|X\|_2$. Written consequences give LSI coefficient $(3/2)\ln2$ and $C_Q\le3/2$. The local [compression synthesis](../../Five-01a289a3/Reduction/join/Quantum.md) describes the separate coding interpretation and order of limits. |
| Sharp coefficient one | [Eight-mode proof](/Users/will/Developer/obelisk-v7/research/v7/eight-mode-proof/README.md) is the last general dimension I would carry from these sources. Nine-mode entropy requires an independent repair. All-mode special classes include [two disjoint bases](../constant-one/bases.md) and [the new coherence theorem](Coherence.md). |
| Sharp rate four | [Unrestricted through four modes](../product-all-n/README.md), plus invariant restricted families. Five-mode maximum output order at each time is weaker than contraction relative to every input deficit. |
| O4 | [Later work](../all-m-odd-and-cl9-o4-closure/README.md) reports the full nine-generator case and all-generator restricted cases. E4 did not require unrestricted O4. |
| Isoperimetry | All ranks through eight modes and rank at most eight in every dimension in this research line. The nine-mode program has continued through rank 24. The rank-sixteen equality proof depends on the validity of the physical lift. |
| General conclusion | No universal sharp LSI, universal dyadic bound, unrestricted five-mode product theorem or all-mode compression constant $1/\ln2$ is claimed here. |

## The reduction in four parts

1. **Forced.** Conditional on the signed physical rows, exact rank-sixteen equality forces a matrix factor. The residual orbit, heat order and correction space then follow by direct algebra.
2. **Supplied and lost.** The Clifford representation, generator heat, allowed interventions and exact channel model are supplied. The vacuum and the four-particle cat have the same directional Gram and different future purities. In the entropy relaxation a two-class scalar spectrum hides the actual distribution of word lengths.
3. **Minimum repair.** One interior purity resolves the continuum of heat profiles, with an explicit optimal time and noise bound. With identity included the largest real linear space of correctable single-letter directions has dimension ten. These are separate resource statements.
4. **Next irreducible test.** Can an arbitrary five-mode parity eigenbasis enforce the edge entropy inequality after the within-bit interference terms of [the incidence test](Coherence.md) are restored? The unrestricted five-mode heat majorization proof eliminates the pure-output question. The missing step is a relative estimate retaining the correlations between different eigenvectors. Independently, the nine-mode entropy tree needs a correctly normalized cubic envelope or new physical inequalities.
