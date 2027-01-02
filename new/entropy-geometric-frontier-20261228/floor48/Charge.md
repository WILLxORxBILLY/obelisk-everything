# What a charged comparison can sustain

## A signed signal with no imposed probability

Use exactly the comparison rows $J=(22,41,73,134,97,146,148,104)$ from the [eight original roles](../gate/native/Nine.obl), least significant bit first. Write $B(a,x)=a^TJx$ over the binary field. The refinement q has polar form B and value 1 on each original basis actor. Hence it is the parity of the support size plus the number of induced edges. A positive contact produces $a+x$ at $B(a,x)=1$. The [closure](panel.json) of the eight is $8,20,68,120$, exhausting $M=\{q=1\}$. Its difference set is the full 256. Taking an ordered list of actual readers in M, give one count to each listed reading. The signed comparison, charge-oriented score and overall guaranteed margin are
$$
 m_d=\frac1n\sum_{i=1}^n(-1)^{B(x_i,d)},\quad
 z_d=(2q(d)-1)m_d,\quad \gamma=\min_{d\ne0} z_d .
$$
These are empirical contrasts in dimensionless units. Only when declaring the list a counting ensemble will we assign an entropy. The sign convention rewards both charge classes on the same test. This objective is a declared readout. It asks for separation from zero even when all 255 differences are possible.

For nonzero d the full charged sum is $8(2q(d)-1)$ by completing the quadratic square or by [exhaustion](charge.py). Conversely the sum of oriented characters over all nonzero d is 17 for each charged x. Indeed the full quadratic sum is 16 and translation by x reverses it. Thus
$$
 \gamma\le 17/255=1/15.
$$
Equality forces all 255 scores equal and hence the 120 reader frequencies exactly equal, by character inversion, including the constant component. Convergence of the minimum to its bound is likewise equivalent to convergence of shares to equal shares. In fact just the charged distances recover the shares. With $A_{uv}=B(u,v)$ on M in ordinary integers,
$$
 A^2=32I+4A+24J_{\rm all},\qquad
 A^{-1}=(A-4I)/32-3J_{\rm all}/224.
$$
These follow from degree 56 and common neighbor counts 28 and 24, checked on all 14,400 pairs. $Ap$ is the charged vector of disagreement fractions. The inverse applies also to the perturbation of this vector. An asymptotically conforming order is a consequence of a signal **demand**, never a consequence of comparing once.

## An unavoidable blind comparison and the exact tradeoff

Consider one moving grade, every success replacing x by $x+a$ for a named charged actor a. Count pre-states of successes only. This is a restricted continuation, distinct from a new tree added to a growing population. Put $h=255$. Then $q(h)=0$ and $B(h,x)$ is the ordinary bit parity of x. There are 64 odd and 56 even vertices. The original actors all toggle parity. At d=h the signs alternate for every path. Its absolute contrast is at most $1/n$, and zero on every even window. Positive margin on all differences is impossible.

Let $\eta$ be the share of odd vertices minus that of even ones. Over a closed walk it also equals the number of odd-to-odd steps minus even-to-even steps divided by length. On an open walk the error is at most $1/n$. In particular $|\eta|$ is bounded by the share of even-mask actions up to that error. Partition questions into h, 128 odd d, and 126 other even nonzero d. Their **mean** scores are exactly
$$
             \eta,\qquad (1+\eta)/16,\qquad (1-\eta)/14 .
$$
For example summing the oriented characters over odd d takes half the difference of the full transform at x and $x+h$. This gives 16 on odd x and 0 on even x. Subtract this and the h term from 17 to get the final mean. Within each parity give every reader the same count fraction. The same two-character identity in the other direction now makes each class constant, attaining all three means simultaneously. This proves the sharp upper envelope for arbitrary allocations at fixed parity.

**The original eight alone attain $1/16$ on the other 254 questions while losing precisely h.** [Integer edge flows](flow.json) give the actual closed walk. Entries $(x,y,v,w)$ give v forward traversals and w reverse traversals. Their graph is connected and balanced. [Hierholzer replay](charge.py) obtains 896 steps with eight visits per even site and seven per odd. All step masks are original. The extremal score follows from the two class means. This length is minimal for that particular equal-within-parity law, since length must be divisible by 112 and 128.

## The sharp cost of restoring the lost comparison

**For a periodic path reaching the optimal full margin, exactly two extra distinct resident actors are necessary and sufficient. Six binary productions suffice and are necessary to prepare such a pair. Exactly eight uses per 120 successes suffice and are necessary.**

To prove necessity, for each i the row mask $J_i$ is a charged leaf with just neighbor $J_i+2^i$ under the original actors. Directly $J^2=I$ over the binary field. An extra actor a touches that leaf iff its ith bit is one. A leaf in any augmented graph rules out a closed walk visiting every site equally often. All entries to the leaf and all exits require its one neighbor, exhausting the neighbor's visits and isolating the pair. A single repair would have to be 255, which is uncharged. For two actors all eight original input coordinates must occur among their dependencies. A binary production graph with at most two output components, eight sources and g gates has at least $8+g-2$ undirected edges and at most $2g$, so $g\ge6$. At optimum $\eta=1/15$, giving the action bound.

Use $3=1+2$ and $252=64+(4+(8+(16+(32+128))))$. All six internal pairs hit. [The 120-cycle](tour8.json) is a certificate with each vertex once, precisely eight even-mask steps and no missed turn. The [native replay](Tour.obl) regenerates both actors and checks every selected transition. Its 120 distinct starting positions also attain the minimum for a deterministic periodic display of all 120 readers, if the next command is addressed by that position. The tour is a supplied program, not a rule forcing each local actor to choose its successor. Its repeated signal for length $120k+j$ has numerator at least $8k-j$ on every start and question. Exact enumeration improves this to positive sign from **441** onward. For each residual length $1\le j\le120$ [the data](panel.json) give its least numerator and attaining difference and start. Adding a lap adds eight. The last bad length is 440.

For any budget $\alpha$ of even-mask action frequency the optimal limiting margin is $\min(\alpha,1/15)$ with these two extra residents. Concatenate the two closed walks with proportions of *steps* $1-15\alpha,15\alpha$ below saturation, rotating both to start at 1. For irrational proportions use blocks with cumulative rounding error bounded by one block, possible by rounding desired numbers of each type against growing cumulative length. Bounded partial laps are negligible. Both laws are equal within parity. The parity formula proves the claim. At saturation use the 120-cycle.

**If only limiting shares are required, one extra resident suffices.** [The successor permutation](matching.json) of M in ascending order uses only the eight and 3. Run each cycle j times in epoch j and join by fixed paths in the connected original graph. Each vertex earns j main visits per epoch. Through m epochs the bridges cost $O(m)$ against $\Theta(m^2)$ main visits. Partial epochs have vanishing influence. Zero added actors remain impossible. A finite deterministic autonomous machine would become periodic, so this saving has a real cost in control. The epoch construction needs growing counters or external service.

## The weakest order law on a fixed bank

For attempted turns include each miss as a self-loop. Write P for the symmetric transition matrix obtained by averaging the eight deterministic involutions as an algebraic reference, regardless of how acts are chosen. Let $N_x$ count departures and $n_{xa}$ the actual named departures. Define
$$
 b_y=\sum_{x,a:T_a x=y}(n_{xa}-N_x/8).
$$
Then $(I-P)N=b+e_{\rm first}-e_{\rm last}$. Connectivity shows **uniform occupation iff $b=o(n)$** componentwise, because $I-P$ is invertible on the zero-sum plane. This incoming imbalance criterion allows cancellations across sites. Equal local use is stronger. For a constructive example cycle the eight actors at each visited site, using any fixed local permutation. Every $|b_y|\le8$. Thus the error in every signed numerator is bounded by a constant, for every initial state. One can instead stop the proof at bounded imbalance, without choosing a schedule. The sample rotor has a 961-attempt transient and then all 960 site/actor pairs once per period. Its **448 hits** give degree-weighted shares, with worst oriented numerator $-24$. Discarding refusals can reverse the inference.

More generally for arbitrary supplied permitted edges, a limiting pre-state law p must admit a nonnegative edge flow with both marginals p by telescoping and compactness. In a strongly connected graph this suffices by finite cycle decomposition and the epoch construction. Equivalently $p(S)\le p(N^+(S))$ for every subset S by the usual source-to-left, right-to-sink cut calculation with capacities p. For a single periodic execution additionally require rational connected supporting flow, then clear denominators and use an Euler circuit. None of these criteria requires an external draw. They treat indefinite continuation as a premise.
