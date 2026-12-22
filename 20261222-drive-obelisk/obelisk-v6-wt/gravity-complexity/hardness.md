# The equivalence with P = NP

Use the standard finite-string definitions of polynomial time and polynomially checkable certificates in [Cook’s problem description](https://www.claymath.org/library/monographs/MPPc.pdf#page=84). All claims concern one uniform deterministic algorithm across unbounded input sizes. An efficient algorithm here need not be practical at physical scales.

## Define the data before asking the question

There are three registers of counters. Every candidate packet has a public identifier, an early or late tag, and one specified counter in each register. Each packet can fire at most once. A firing contributes a unit hit to each of its three counters. These are passive observations of one packet. They transfer no additional energy. Candidates are listed explicitly.

Each counter reports exactly one final hit. Observers receive the list of candidates and the counter sums. They receive no time stamps, packet identities at a hit or individual firing bits. A supplied valid binary example $h_0$ guarantees feasibility. It need not be the actual history. A history $h$ is a bit vector satisfying $Ah=\mathbf1$ for the incidence matrix $A$. Equivalently its fired triples cover each counter exactly once. The common final count $N$ equals the number of counters in each register. Require $n\ge2$ and $n>N$ for this exterior test, with $n$ given in binary. Reject malformed inputs in polynomial time.

Let $E(h)$ count packets arriving before the quiet interval. Use the [per-history prediction](prediction.md) and classical conversion
$$
u(h)=E(h)/n,\qquad \mathcal I(h)=12u(h)^2 .
$$
We ask whether all compatible histories have $\mathcal I>0$. Separately we ask whether all have **the same** $\mathcal I$. The two predicates can differ. Several positive counts could all imply curvature while disagreeing on its size.

Both decision problems lie in coNP. A flat history witnesses failure of the first. Two histories with different early counts witness failure of the second. Verification only requires sums and exact comparisons. Invalid inputs can also be recognized directly in the complement.

## Reduction from three-dimensional matching

Start with three disjoint classes of $q>0$ elements each. A family $C$ of triples contains one element from each class in each triple. Does a subfamily cover every element exactly once? This is [Karp’s NP-complete problem 17](https://www2.seas.gwu.edu/~simhaweb/champalg/tsp/papers/KarpOriginal.pdf#page=11). Use the explicitly listed ground set. Interleave its classes so element $i$ has color $i\bmod 3$ for $0\le i<3q$.

Introduce packet bits $z_i,b_i$ for each element, $x_j$ for each original triple, and $c_a$ for each block of three consecutive elements. Four counters per element read
$$
R_i=z_i+b_i=1,\qquad S_i=b_i+z_{i+1}=1,
$$
$$
E_i=z_i+\sum_{j:i\in C_j}x_j=1,\qquad
T_i=b_i+c_{\lfloor i/3\rfloor}=1 .
$$
Indices in the cycle wrap modulo $3q$. The counter name $E_i$ is separate from the early count $E(h)$. Each variable is a **packet**, each equation a **counter**. Assign $E_i,S_i$ to register $i\bmod3$, $R_i$ to $(i+1)\bmod3$ and $T_i$ to $(i+2)\bmod3$. Every packet touches each register exactly once, including $z_0$ through the wrap. Each register has $4q$ counters. The number of incidences is linear in the explicit input size.

Declare $z,c$ early and $b,x$ late. Give the valid baseline in which all $z,c$ fire and nothing else fires. Set $n=6q$.

1. The first two equations imply $z_i=z_{i+1}$. The connected cycle has one shared bit $z$. Thus $b_i=1-z$ and $c_a=z$.
2. At $z=1$, every $x_j$ is zero. Exactly $4q$ packets fire early.
3. At $z=0$, every $b_i$ fires. The selected $x_j$ must form an exact cover. Every cover works and contains $q$ triples. There are $4q$ late firings and zero early ones.

Consequently the compatible readings are exactly
$$
\{16/3\}\ \cup\
\begin{cases}
\{0\}&\text{if a perfect matching exists},\\
\varnothing&\text{otherwise}.
\end{cases}
$$
The matching problem reduces to existence of a flat alternative and to ambiguity. Both are NP-complete. Their complements on valid inputs, inevitable positive curvature and unique curvature, are coNP-complete. The reduction always produces valid inputs, and malformed ones have a direct polynomial check. [Cycle proof](Cover.lean) · [Registers](ThreePorts.lean) · [Times](Early.lean) · [Curvature](Bridge.lean)

## Both directions

**If $P=NP$.** Deterministic polynomial time is closed under complement. This decides both universal questions. To obtain more, ask whether some history has a specified early count and begins with a specified bit prefix. This is in NP. Try counts from zero through $N$ to find the entire spectrum. For any attainable count, extend a prefix one bit at a time using the same decision procedure. This constructs a history at either endpoint in polynomial time, with exact rational output. Listing all histories could still require exponential output.

**Conversely.** A polynomial algorithm deciding either universal question decides three-dimensional matching by negating its answer on the reduction. An algorithm producing the endpoints also decides positivity by testing the smaller one. Thus each would imply $P=NP$. The statement is an equivalence about the existence of algorithms. Neither direction supplies an unconditional fast algorithm.

**Approximation.** Even a guaranteed additive error strictly below $8/3$ in the minimum of $\mathcal I$ suffices by comparison with $8/3$. For the optimal matrix on a partial record the relevant count is the maximum. Interchange the time tags. Now the maximum early count is $4q$ precisely when a matching exists and zero otherwise. Computing its coefficient within error strictly below $1/3$ decides matching. The [squared-error penalty](Projection.lean) strengthens this. Any predictor within $n/9$ of optimum in worst expected total row loss, with strict inequality and the stated coordinate norm, has mean error in its $b$-to-$a$ coefficient below $1/3$ by Cauchy–Schwarz. The converse for the optimum uses the same count queries and returns the common coefficient, a compact representation even for binary $n$.

## Two controls on the source of difficulty

**No timing information needed in a mixed register model.** Omit $T,c$ and forget the tags. Now the $b_i$ packets touch two counters and all others touch three. The possible final counts are $3q$ always and $4q$ exactly when a cover exists. At $n=6q$ the outgoing coordinate speeds $(1-u)/(1+u)$ are $1/3$ and $1/5$. Thus even the final neutral coefficient can be ambiguous if the number of counters touched differs between packets. [Easy cases](boundaries.md)

**Constant energy, signed memory.** Keep all registers. In a separate variant set $n=12q$, give each $c$ packet sign $-1$ and the others $+1$. Store each fired sign in its own slot and leave unused slots zero. For $N$ firings and signed sum $w$, averaging the glide matrices' actions once across slots gives the determinant shift coefficient $N/n-(w/n)^2$ by subtraction of the squared mean. This is a different response rule from the neutral walk. The baseline gives $11/36$ and an exact cover gives $2/9$, despite the fixed $N=4q$. [ThreePorts.lean](ThreePorts.lean) checks this spectrum. This variant makes no claim about physical electromagnetism or the neutral curvature formula.
