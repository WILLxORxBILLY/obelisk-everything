# 02 · Conditioning, positive evidence and a decision theorem

## What is being conditioned?

Take finitely many preparable rows, finite regular control and $m$ nonnegative hidden coordinates. At a legal step multiply the current unnormalized row by a supplied nonnegative matrix, allowed to depend on the finite control and letter. Registers for distinct calculations can be combined by direct sums, including a constant. Specified terminal probabilities have form
$$
 \frac{\alpha M_w y}{\alpha M_w t},\qquad 0\le y\le t.
$$
Terminal columns may depend on the control vertex. For finite-dimensional state targets use finitely many such tomographic probabilities with actual joint target positivity promised. Unconditional probabilities can use a constant denominator. A substochastic filter followed by further supplied letters uses the unnormalized product until the final ratio. This includes the usual normalized posterior update by cancellation of the intermediate denominators. If exposure itself is requested, include it, in probability units where appropriate. A requirement to expose a raw unbounded number is outside this probability model.

Positive-denominator legality and support flags are finite-state. Propagate the set of nonzero coordinates by Boolean multiplication, refining the control graph. Keep witness support separate from nonzero mass for Force and include it in this tracking when needed. At zero exposure specify an undefined flag or omit the query as actually required. Pure promises are not answers. The controller is never handed a hidden random outcome. The rule models a **requested conditional law** on supplied legal words. It does not grant the device physical postselection, nonlinear transformations of an arbitrary unknown mixed input, nor sequential adaptive access to observed branches. A real success flag with a joint output has its own unnormalized probabilities. A conditioned calculation on a fixed finite list of preparations need not be affine on their convex hull.

## Theorem 2 · Reduction to a finite presentation

Refine the finite graph so that legal suffixes and denominator positivity are determined there, and discard unreachable vertices. Let $p=\mathrm{lcm}(1,\dots,m)$. A finite closed lift exists iff both tests pass.

1. At every reached vertex, for every loop word $v$ and every legal prefix and suffix there, inserting $v^p$ changes no requested answer.
2. On the resulting finite presentation of future answers the [profile program](01-partial.md) is feasible.

Here equal futures are compared **at the same refined control vertex**, across all incoming histories. The first test guarantees finitely many such rows even for normalized-only observations. The second test can share physical codes across different vertices. This is an effective decision procedure for exact rational or real-algebraic input. Neither a cutoff on posterior values nor a promise that the current posterior is itself reported is needed.

**Necessity of the loop test.** For a nonnegative $m$-square matrix $A$, every defined ratio $\beta A^{pn}y/\beta A^{pn}t$ has a limit as $n\to\infty$ if the denominator stays positive. To see this, the diagonal irreducible blocks of $A^p$ after splitting into communicating classes are primitive or zero by the period theorem. For each scalar sequence keep only nodes on paths from the row support to the terminal support. Either the sequence is eventually zero or its largest reachable Perron root $r>0$ contributes. Indeed a fixed entry path through a maximizing primitive block gives a lower bound by a positive constant times $r^n$ for all large $n$. On that spectral circle the only eigenvalue is $r$, so Jordan expansion gives a positive leading term $c n^k r^n$. Comparing the two expansions proves convergence since the ratio is bounded. This argument allows arbitrarily rare evidence.

If bounded dimensions work with vanishing errors on increasing horizons, take the compactness limit. Along this repeated legal loop the ratio also comes from a fixed unitary or permutation. Positive powers of its $p$th power recur to identity. Every fixed term is therefore a subsequential limit of later terms. Convergence forces constancy including term zero. This uses no inverse commands.

**Why the first test makes the future rows finite.** At one vertex loops act by appending on the set of reached future rows. The test makes every action a permutation of exponent dividing $p$, even if this set initially looks infinite. We prove finiteness of the induced group. An abstract exponent relation alone would be insufficient.

Choose a loop matrix $A$ of minimum rank $k$, including the empty word among candidates. If $k=0$, inserting its $p$th power gives the same future from every incoming history there. Otherwise let $V$ be the row image of $A$ and $N$ its left kernel. Since $A^2$ has rank $k$, the row space splits as $V\oplus N$. For every loop matrix $B$, the sandwich $A^p B A^p$ has image $V$, kernel $N$ and invertible restriction to $V$. These sandwiches compose inside the same collection, and each acts on future rows just as $B$ does. Identify the restrictions with a semigroup $\mathcal S\subset GL_k(\mathbb R)$, writing $\widehat g$ for extension by zero on $N$. Identical matrices give identical answers in all contexts.

Let $G$ be the real Zariski closure of $\mathcal S$ inside $GL_k$. It is a group. Multiplication extends by separate polynomial continuity, and for $g\in G$ the descending chain of closed sets $G\supseteq gG\supseteq g^2G\cdots$ stabilizes by Noetherianity. Cancelling gives $gG=G$, hence identity and inverses belong. This closed matrix group has finitely many ordinary connected components by semialgebraic finiteness.

For every incoming row $\beta$ and every feasible suffix numerator and denominator $y,t$ pulled to the vertex, the polynomial
$$
 f(g)=(\beta\widehat g y)(\beta t)-(\beta\widehat g t)(\beta y)
$$
satisfies $f(g^p)=0$ throughout $\mathcal S$, hence throughout $G$. The power map is locally onto near identity in the matrix Lie group $G$ (its derivative is $p$ times identity). Thus $f$ vanishes on an open neighborhood there and by analytic continuation on the whole identity component. These arguments use the closed subgroup theorem and the real-analytic identity theorem. Denominators need not be defined on formal group points.

If $g,h\in\mathcal S$ lie in the same component, apply this last polynomial identity **after the legal sandwich for $h$**, using the formal element $h^{-1}g$. Since $\widehat h\,\widehat{h^{-1}g}=\widehat g$, the two actual sandwich answers agree. Both actual denominators are positive. Thus at most one action per component occurs. The group is finite.

For paths between two vertices of a strongly connected component append a fixed return path to turn each into a loop. That return is injective on reached future rows at its source, since it can itself be followed by a path back and the resulting loop permutes the rows. There are only finitely many path actions between the two vertices. The component graph is acyclic and the root set finite. Induction along that graph gives finitely many reached rows at every vertex. This proves the asserted reduction.

**Effective implementation.** Given two reached histories at a common vertex, compare all future ratios by propagating the tensor of their rows with $M_a\otimes M_a$ in graph blocks and testing $y\otimes t-t\otimes y$ at each requesting vertex. Linear span closure terminates. Equality is a forward congruence. Enumerate reached future rows by breadth first search with this comparison. In parallel enumerate finite counterexamples to test 1 by length. If test 1 holds, the preceding proof makes the search terminate. If it fails, a counterexample occurs at finite length. If the row search finishes first, just use the profile program, already necessary and sufficient on any finite presentation. No effective bound on the number of real components is required. For a proposed fixed dimension one can also check equality directly by the blocked linear test of 01 tensoring the augmented physical state with the unnormalized row and testing output times denominator minus numerator. This gives a horizon bound of $|Q_{\rm control}|m(d^2+1)$ before quotienting, for exact equality only.

### A filter that separates three contracts

Take the returned prefix prior $P(K=0,1)=(2/3,1/3)$. A supplied keep has likelihood $1$ at zero and $1/2$ at one. Repeat it $n$ times. The exposure is $(2+2^{-n})/3$. Conditional replay of the **same** stop gives
$$P(K=1\mid\text{kept})=\frac{1}{2^{n+1}+1}.$$
A constant conditional display alone needs one state. Asking the exposure or conditional replay fails the loop test. For the ratio alone a $d$-dimensional unitary gives a sum of $s\le d(d-1)+1$ unit phases to the $n$th power. Multiply by $2^{n+1}+1$ and subtract one. The result is a sum of at most $2s+1$ distinct exponential sequences. It cannot vanish at $0,\ldots,2s$ by Vandermonde independence, since the doubled-radius terms would all have zero coefficient. Hence $T<2s$ for exact horizon $T$. A classical permutation gives $s\le d$. A clock of size $T+1$ with a fixed randomized terminal read suffices. This filter is an explicit additional experiment on the returned bits. It is not part of the historical toggle.

In contrast the actual deterministic keep $K=0$ conditions once and thereafter changes nothing. From this same prior even one iteration changes the conditional replay. A legally repeatable keep with that replay at every stop still fails recurrence. If it is legal only once, a two-position cycle suffices and one dimension fails. Requiring an actual inverse would need a separate legal specification. The physical swap alone supplies no such option.
