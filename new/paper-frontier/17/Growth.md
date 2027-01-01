# The cost of the last sign grows quadratically

## Contract and result

Continue [Checkpoint 16, statement and trace](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cda60b132202680df2edde664393a4697a9e9c36/new/paper-frontier/16/Frontier.md#L3-L65). All vector calculations use the binary field. Independent normalized actors have alternating Gram table $\Gamma$ and initial guard $h$. From mask $x=0$ call $i$ hits exactly when $h_i+(\Gamma x)_i=1$. On a hit add $e_i$ to $x$ and add $\sum_{j>i}\Gamma_{ij}x_j$ to the sign bit. Every call costs one. A grade relation fixes every reachable mask. Its signs form one column indexed by those masks. Price the last independent column by the smallest $L$ for which the span of columns of relations of length at most $L$ is the entire sign kernel.

Maximize that price over rosters fitting a nondegenerate alternating comparison space of even dimension $d$. An $n$-actor component of rank $s$ costs $2n-s$ dimensions since each radical coordinate needs a dual, and adding just those duals suffices. Any guard extends. The target need not be independent. Write the maximum as $B(d)$.

**Theorem.** For $d\ge8$, put $L=4\lfloor(d-8)/4\rfloor$. Then
$$
 B(d)\ \ge\ (L+1)(L+2)/2,\qquad B(d)=\Theta(d^2).
$$
In particular the lower leading coefficient is at least $1/2$. The leading constant of the maximum is open. The [finite theorem](Ten.md) gives $B(10)=75$. Neither assertion prices a uniform negative, a single occupied return, total basis cost, or a physical read.

Components commute and project to individual loops, so their maximum suffices. Inactive and bipartite components need no signs by the even-subgraph argument of [Checkpoint 16](../16/Frontier.md). Below take connected active components. We first prove the reduction giving the upper bound, then build a family forcing quadratic transport.

## Algebra of residuals

Use $V=\mathbb F_2^n$, $B(u,v)=u^t\Gamma v$, $R=\ker\Gamma$, $R_0=R\cap h^\perp$ with the latter perpendicular for ordinary dot product. Put
$$
 q(x)=\sum_{i<j}\Gamma_{ij}x_ix_j,\quad Q(x)=q(x)+\sum_i x_i .
$$
From arbitrary guard $y$, the word produces mask $Xy$ and a zero-constant Boolean quadratic $f(y)$. Calling $i$ adds row $i$ of $I+\Gamma X$ to row $i$ of $X$. A graded loop is exactly $XU=0$ for $U=\operatorname{im}\Gamma+\langle h\rangle$, since attainable mask differences span by propagation along edges. We use the following [word identities](../16/Frontier.md) including the parity lemma in its maxima section.
$$
 X+X^t=X\Gamma X^t,\quad Q(Xy)=y^tXy,\quad
 T(f)=\sum_{i<j}\Gamma_{ij}X_{ij},\quad
 |w|\equiv\operatorname{rank}X\pmod2 .
$$
Here $T(y_i y_j)=\Gamma_{ij}$, so linear terms vanish.

For a loop $X$ is symmetric supported on $R_0$ in both slots. Hence
$$
 X Q|_{R_0}=\operatorname{diag}X,\qquad T(f)=q(\operatorname{diag}X).
$$
The first equality contracts the tensor against a linear functional. For the second, expand symmetric matrices in rank-one squares, on which it is immediate, and use linearity of $q$ on $R$. Residuals add on concatenation of loops because $\Gamma X=0$.

If $Q$ vanishes on $R_0$ the allowed matrices are alternating. Otherwise take $r\in R_0$ with $Q(r)=1$ and a basis of $S=R_0\cap\ker Q$. In these coordinates the first column equals the diagonal. Thus squares $(r+z)(r+z)^t$ for $z\in S$ span all allowed matrices. Indeed differences with the initial square supply each mixed first-column term with its required diagonal, and four squares give $zt^t+tz^t$ for $z,t\in S$. In particular a trace-one residual requires and algebraically permits some $r$ with $Q(r)=q(r)=1$ in $R_0$, since two nonzero binary functionals are simultaneously one somewhere. Realization and observability still require proof.

## Getting a six-direction core

Call a vector a root if obtained from some actor by transvections $\tau_u v=v+B(u,v)u$ along actors. Each has $Q=1$. A conjugated call in direction $u$ has mask matrix $uu^t$, by the row rule or conjugating the transvection on the space with radical duals. Its sign need not be that of a formal new actor. Conjugation by a word costs twice the word length plus one.

We prove a dichotomy for rank at least six. Either the table is the edge-intersection table of a connected loopless token multigraph (identical edges pair to zero), or there are six roots of cost $O(n)$ whose table is the path on five vertices with a sixth joined to the middle, the $E_6$ diagram.

Start with two adjacent actors. Enlarge their nonsingular connected list two roots at a time. Project the original actors off the list onto its orthogonal complement. While rank remains there, some actor pairing with the list has nonradical projection. Otherwise all actors with nonradical projection form a nonempty part with no edge to the list or to any actor with radical projection. More explicitly, if all the former were orthogonal to the list, their mutual edges would be their only possible edges, contradicting connectedness and positive list rank. Choose such a first actor and a second whose projection pairs to one with it. The enlarged Gram matrix is nonsingular by elimination. The second joins the list or is adjacent to the first. This reaches six original actors.

The [small lemma](base.py) checks all 43 connected nonsingular six-vertex tables up to relabeling. Their closures contain either the $E_6$ basis (32 cases) or the six-edge path (11 cases). This uses the NetworkX atlas and a breadth-first orbit on 64 masks followed by direct Gram embedding. The fixed-size lemma is the finite ingredient in this proof. Its costs are absolute constants.

## Enlarging a token tree

In the path case start with a tree on seven tokens. Tree directions identify with the even token subspace by endpoint incidence. Every extra actor restricts to a functional represented by a subset of tokens up to complement. Pairing with a tree edge reads endpoint difference. As long as a singleton occurs, add that original actor as an edge to a fresh token. This preserves all pairings. No independence of the new list is needed for the restriction calculation. The initial six roots have bounded cost and every appended edge costs one. Hence a token transposition along any path costs $O(n)$ by traversing it and reversing all but the last edge.

If both sides of a subset have size at least three, choose three tokens on each side. Realize the five consecutive swaps on these six, the first three on one side. The actor pairs only with the middle swap. This is the required core.

Otherwise all restrictions are zero or pairs. Two pair actors whose mutual comparison disagrees with endpoint parity can be made disjoint by moving the second pair by at most two token transpositions. The disagreement persists since each tree transvection changes actual and predicted comparison by the same bit. Now the actual pairing is one, so the sum is a root restricting to four tokens, with at least three outside. This again gives the core at linear cost. If a zero restriction occurs, connectedness supplies an edge from a zero actor to a pair actor. Conjugating the zero by the pair produces another root with that pair restriction and actual pairing one with it. Apply the same disagreement argument. Some nonzero restriction must occur since original actors span and the tree has nonzero pairings.

In the remaining case all original actors are pairs with correct comparisons. Their token graph is connected on used tokens by comparison connectivity. This proves the dichotomy. It also explains the use of seven initial tokens, since four versus two would fail the three-per-side test.

## Quadratic routing to the core

With a core, every $Q=1$ vector outside $R$ is a root with a conjugating path of $O(n^2)$ calls. Here is the cost-sensitive argument. Use a formal list starting with the six core roots followed by all original actors ordered to maintain connected prefixes. It spans, and every core vertex meets an original actor. A coordinate vector maps to the actual vector by summing listed directions. The formal Gram and quadratic (one on each direction) are the pullbacks, even with dependencies. Start with a lift of the desired vector, which has nonzero guard $\Gamma_{\rm list}x$.

Remove the last noncore coordinate $i$ while keeping a nonzero guard on the shorter prefix.

* If its coefficient is one, propagate a lit guard to $i$ by a shortest path from the lit set, firing along it up to the predecessor. Then fire $i$. If the remaining vector is radical on the prefix, the guard at $i$ could still be one, so this point requires the repair below.
* With coefficient zero, just delete unless the prefix guard is zero. This includes the possible bad output of the previous operation. In that case only $i$ is lit, since the full transformation is invertible and preserves the radical.

For the repair take a shortest path from $i$ to the core. Fire from $i$ through the last exterior vertex $p$. The nonzero guard on the core is exactly its contact $a$ with $p$. Inside the core choose a nonzero reachable increment $z$ with $a\cdot z=0$. [Direct closure](base.py) checks this for all 63 contacts. No earlier exterior vertex meets the core. Hence the reversal of the exterior path fires exactly as in the unmodified reversal and restores all exterior coefficients. The new core guard differs from the original zero by the nonsingular core matrix applied to $z$. Delete $i$.

Every stage uses $O(n)$ ordinary calls and a bounded number of core calls costing $O(n)$ each. Propagation to a lit endpoint can be taken simple and uses each core vertex at most once. After all deletions the core vector has $Q=1$ and the [six-vertex check](base.py) reaches every such vector from the simple roots. Reverse the reduction and include the construction of that initial root. This proves the cost and saturation simultaneously.

## One missing trace, in any radical dimension

In the core case the actual residual matrices are **exactly** the allowed ones. For $r\in R_0$ with $Q(r)=1$ choose three independent mutually orthogonal directions modulo $R$ (a symplectic basis has at least three pairs). Lift them to $Q=1$ by adding $r$ as needed. Call them $x,y,z$. Use the seven commuting directions
$$
 x,\ y,\ z,\ x+y+r,\ x+z+r,\ y+z+r,\ x+y+z .
$$
Each is nonradical with $Q=1$. Their seven squares sum to $rr^t$. Adjoining $r$ completes an affine three-flat, on which every polynomial of degree below three sums to zero. [Lean](Law.lean) checks the coordinate identity. These are commuting **mask** actions so the seven conjugated calls have exactly the claimed residual. Their total length is $O(n^2)$.

If $Q$ vanishes on $R_0$, take $z,t\in R_0$ and adjacent actors $x,y$. The directions $x,x+z,y,y+t$ are roots. Apply that sequence twice. The first pair has matrix
$A=xz^t+zx^t+zz^t$, and the second has the analogous matrix $C$ for $y,t$. Under composition matrices combine by $A+C+C\Gamma A$. As $C\Gamma A=tz^t$ and $A\Gamma C=zt^t$ are radical tensors, squaring gives exactly $tz^t+zt^t$. This generates all alternating residuals with the same order of cost.

In fact for a nonbipartite core graph the sign span of universal identities $X=0$ already equals $\ker T$ as polynomials on the whole guard space. We give the proof because a dimension count on ambient matrices alone could misprice a real observation.

## Saturation by one odd cycle

There is an induced odd cycle whose indicator is nonradical. Otherwise choose a shortest odd cycle. Any outside neighbor sees an even number on it. For length at least five the circular gaps are at least two, since consecutive contacts give a triangle. An odd gap must be at least the cycle length minus two, else that arc with the outside vertex gives a shorter odd cycle. Thus exactly two contacts at distance two occur. For a triangle there are also exactly two. Replace their middle vertex by the outsider. The new induced odd cycle also has radical indicator. Subtracting shows that the outsider is a false twin of the replaced vertex. There is consequently no second exterior layer. The graph is a cycle with parallel copies of edges in its token chart. This cannot contain the core, since all roots in a token chart still project to pairs, while a pair cannot meet three pairwise disjoint pairs once each. Equal pairs among the three would give equal rows in the nonsingular core.

For such a nonradical cycle $C$ and $i\in C$, the [complementary-path square](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cda60b132202680df2edde664393a4697a9e9c36/new/paper-frontier/16/Frontier.md#L67-L77) gives a universal sign $(x\cdot y)(z\cdot y)$ of cost $4|C|-4$ for directions $x=e_i$, $z={\bf1}_C+x$ and guard $y$. They have $Q=1$ and pair to zero. The complementary path has an endpoint of internal degree one, so $z$ is nonradical. Their images are independent modulo $R$.

Conjugation acts on directions by the transvections. It is transitive on ordered pairs of this kind. Move the first direction to its destination using root saturation and adjacency (adjacent actors lie in one orbit). For the second, say $v$ must go to $w$ orthogonal to the fixed first $x$. If $B(v,w)=1$ use $\tau_{v+w}$. Otherwise choose $u$ with $B(x,u)=0$ and $B(v,u)=B(w,u)=1$. The only possible dependence modulo the radical is compatible with these values. Adding $x$ toggles $Q(u)$, so choose one. Then $v+u$ pairs to one with both $v,w$, giving a two-step route through it.

## Why the annihilator has dimension one

A linear functional on guard quadratics gives a symmetric bilinear form $D(x,z)$ by evaluating it on the product of the two linear forms. For fixed root $x$, the admissible partners span $x^{\perp_B}$. Indeed choose two independent orthogonal classes in $x^{\perp_B}/(R+\langle x\rangle)$ and lift to roots $v,w$ by adding $x$ if needed. Then $v,w,v+w+x$ are partners summing to $x$. For any vector outside $R+\langle x\rangle$ in the perpendicular, it or its sum with $x$ is a partner. Taking differences also recovers all of $R$.

Hence an annihilator satisfies $D(x,-)=\lambda_x B(x,-)$ for every actor. Symmetry along edges forces a common scalar. The only annihilator is the trace line. For cost, take the span of the seed and its transports by at most $j$ letters. Equality of consecutive spans implies stabilization. At most $m=n(n+1)/2$ strict increases are possible. Each step adds two calls to the maximum price. Thus $4|C|-4+2m$ suffices for the entire trace-zero space, without pricing a separate long conjugation for every pair.

Together with the seven-direction identity this is an exact classification on a nonbipartite core graph. Restrict $\ker T$ to the live guards. One additional direction survives exactly when both $q,Q$ are nonzero on $R_0$ **and** $T$ is in the span of live evaluations. If $T$ does not descend, restricting its hyperplane already gives all restrictions. This distinction also explains why a test at an arbitrary off-orbit vector can bound word length but need not be an authorized probe.

## Token graphs with arbitrary chords

It remains to prove the quadratic upper bound in the pair case. Write $m$ for token count in this section. Choose a spanning tree and solve its initial labels by a token vector $P_0$. Use coordinates $(P,z)$ with $P=P_0+\partial x$ and $z_c=x_c$ for each chord, including parallel copies. These are affine coordinates on the entire mask space by independence of tree columns. $P$ has fixed parity. Tree calls are token transpositions, leaving $z$ fixed. For chord $c$ with endpoint vector $e$ put $\delta_c=h_c+P_0\cdot e$. The chord followed by the ordinary tree swap of its endpoints gives
$$
 D_{c,e}:\quad P\mapsto P+\delta_c e,\qquad
 z_c\mapsto z_c+P\cdot e+\delta_c .
$$
Conjugating by tree permutations gives every endpoint pair $e$ at cost $O(m)$, since at most two transpositions move a specified ordered pair. Tree permutations of length $O(m^2)$ realize all of $S_m$. The action on the even difference space is faithful for $m\ge3$ since distinct pair vectors identify every token. Hence grades split into the permutation group and the normal part generated by these $D$'s. Here and below grade equality on the live orbit agrees with affine equality by spanning.

We show that relations of length $O(n^2)$ normally generate the grade relations. This suffices. The kernel of signs is abelian and conjugates of a relation act on its quadratic sign by guard substitution. As above at most $n(n+1)/2$ transport steps span all conjugates, independent of the number of relations.

## The normal part and its prices

Introduce letters for ordinary swaps and the $D$'s with the implementations just given. Include their defining relations and the rewrite of original chords. Within permutations use a chosen tree word for each permutation and its multiplication table against swaps. Conjugation by any swap simply permutes the pair index of $D$. These true relations cost $O(m^2)$ or less and move permutations to one side.

First suppose some $\delta_c=1$. Each same-chord triangle product is identity. Its three constant terms sum to $\delta_c$ and the three pairwise dot products contribute another $\delta_c$. Every letter is involutory.

A commutator of two different chords on pairs meeting once translates $\delta_c e_d+\delta_d e_c$ in chord coordinates. These generate the hyperplane $\delta^\perp$ using one fixed active chord. A single active translation can only be needed if some further word supplies it. Modulo these commutators the triangle identities for each chord and involutivity reduce every product to one even vector $u_c$ per chord. Indeed the pairs from one fixed token are a basis, and same-chord letters commute. The induced shear on differences is $P\mapsto(P\cdot u_c)_c$ in the $z$ rows. Its kernel requires every $u_c$ zero or the all-ones vector, the latter available only for even $m$. The translation of $P$ further requires $\sum_c\delta_c u_c=0$.

These dependencies are generated by single all-ones rows on inactive chords and pairs of all-ones rows on active chords. Each costs $O(m^2)$ using a perfect matching of tokens. Its image is central. If it is outside the commutator hyperplane choose one such dependency as an extra central generator. Products of at most two such dependencies lying inside the hyperplane are corrected by $O(n)$ commutators at $O(m)$ apiece. Thus centralizing the chosen words, imposing squares, and reducing dependencies modulo that hyperplane and at most one surviving bit all cost $O(n^2)$ per relator. This is complete since the remaining central vectors are independent as translations. When every $\delta_c=0$, commutators vanish and single all-ones rows translate their own coordinate by the fixed parity of $P$. They are either trivial or independent. The same bound follows.

For ranks at most four, the [quotient bound](../16/Frontier.md) is linear in radical dimension for bounded quotient size. This finishes the universal upper bound.

## An obstruction that fills a path

Use the [55-call example](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cda60b132202680df2edde664393a4697a9e9c36/new/paper-frontier/16/Frontier.md#L94-L110), with rows $(16,28,98,2,3,68,36)$ and radical $108$. Append a path of $L=4t$ new actors to vertex 3 (the anchor, indexed from zero). The old table contains the core on $(0,4,1,2,5,3)$ in path-then-branch order. Eliminate the even path from its leaf. The new radical is one-dimensional, extending the old one with $0,1,0,1,\ldots,0,1$. Its generator $r$ still has $q(r)=Q(r)=1$ since it adds even weight and no internal marked edges. The dimension bill is $8+L$.

Choose a nonzero guard in $\operatorname{im}\Gamma$. The whole nonzero image is live. Indeed each nonzero quotient direction has a root lift by adding $r$. Transvections in all these directions are transitive on nonzero quotient vectors (join nonorthogonal vectors by their sum, or use a common partner). Hence trace descends. The seven-square construction realizes trace one. A spanning set must include a word with $X=rr^t$.

Apply this very same word algebraically to the **off-orbit** guard supported only on the anchor. Its final mask must be $r$. Number the anchor 0 locally, the path sites $1,\ldots,L$, and put $x_{L+1}=0$. Form $L+1$ bits
$$
 b_j=x_{j-1}+x_j,\qquad 1\le j\le L+1.
$$
A path call at $j$ swaps $b_j,b_{j+1}$, since its hit predicate is their difference. An anchor hit toggles $b_1$. No other call moves a bit. All bits start zero and must end one. Consequently $\Phi=\sum_j j b_j$ rises from zero to $(L+1)(L+2)/2$, by at most one per call. Equivalently each interior cut must import its entire suffix. [Lean](Law.lean) verifies the arithmetic implication. Filling farthest first attains this cost in the relaxed injection-and-swap problem. It need not be an executable grade relation.

This is a lower bound on a single indispensable direction. A rank-one residual can have quadratic transport cost even though all the live masks have zero net displacement. It establishes the sharp growth order without extrapolating the small census or supposing an off-orbit measurement.
