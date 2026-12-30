# 09 · Can the complete effect single out an actual history?

[Explore the examples](histories.html) · [10 · What if probabilities are assigned?](REPORT-10.md) · [Lean](Respelling.lean) · [Checks](CHECKS.md) · [Earlier identification of actors](REPORT-08.md)

**If the duration and the complete effect of an interval of three or more effective calls determine its spelling, the same actor repeats throughout.** For a long interval the ambiguity is much larger. One may replace practically the entire opening by an arbitrary compatible alternative and repair the whole effect in bounded space at the end, even keeping the length fixed.

This concerns effective actions on one evolving profile. The earlier [08](REPORT-08.md) identified exactly which composition algebra this uses. It is important to specify what is erased. At the two boundaries we allow the strongest product observation in that algebra, on **all** starting targets. We retain the length as well. If every intermediate state or the F20 trace itself is retained, that is a different question. No selection rule is assumed.

## 1 · Three calls are enough to lose uniqueness

Throughout, a list is printed in chronological order. Write $a$ for the restricted elementary change $P_a$ that moves $x$ to $x+a$ on $B(x,a)=1$ and otherwise fails. Failure is absorbing. A word is feasible if it has at least one successful input. Write $\sim$ for equality of the entire resulting partial map. Its domain, outputs, and every failure are compared. The following equal-length replacements are valid inside any earlier and later contexts.

* When $B(a,b)=0$, $ab\sim ba$. A change by either actor leaves the other's test intact.
* $aab\sim bcc$ where $c=T_b a$. Two copies of the same actor test its hit and restore the input. Transport that test through the turn by $b$. Reversal of the identity also works because each letter is a partial involution.
* When $B(a,b)=B(b,c)=1$,

$$abc\sim (a+b)\ b\ (c+b).$$

Indeed the first two hits on the left require $B(x,a)=1$ and $B(x,b)=0$. The first two tests on the right impose the same requirements. Given those, the last tests coincide and both displacements are $a+b+c$.

Every mixed triple has an alternative. An adjacent repeat uses the second rule in one direction or the other. Otherwise exchange a silent adjacent pair if possible. The remaining case uses the third rule. All replacements differ as lists. [Respelling.again](Respelling.lean) proves this for arbitrary rank on the entire profile domain. The identity for contexts is `in_context`.

A nonconstant longer word contains a mixed triple. Conversely a feasible constant word $a^l$ succeeds on the whole hit set $H_a$ and [Guard.pure](Guard.lean) forces every other spelling to use only $a$. Thus **for lengths at least three, uniqueness is exactly constancy**.

The bound is sharp. For $B(a,b)=1$ the word $ab$ is uniquely spelled at length two. Its domain requires readings $(1,0)$ on $(a,b)$ and its displacement is $a+b$. Every equal spelling must have the same actor span by the domain calculation below. The first letter must be $a$ or $a+b$ since it must hit on the whole domain. The latter would leave zero for the second actor. Hence $ab$ is forced. Even here forgetting duration allows paired insertions.

## 2 · How much of an opening can be changed?

Now let $N$ be the finite dimension of $V$. For any nonempty feasible word $h$, let $W$ be its actor span, $r=\dim W$, $x$ any successful input and $y$ its output at $x$. Its entire effect is

$$\text{domain }x+W^\perp,\qquad z\longmapsto z+x+y.$$

This follows from the simultaneous equations of [06](REPORT-06.md). In particular the domain determines $W$, and the same span together with the same input-output pair suffices for equality. Set $\lambda=B(x,-)|_W\ne0$. The pair $(W,\lambda)$ is another description of the domain. The restriction of $B$ on $W$ may be degenerate.

The targets available while using only $W$ lie in the finite graph

$$C=(x+W)\setminus W^\perp,\qquad u\longleftrightarrow v\quad\text{if } B(u,v)=1.$$

Each edge has a unique actor $u+v\in W$. Every vertex has exactly $d=2^{r-1}$ neighbors since precisely half the actors in $W$ hit it. The new point still hits that actor. The graph is connected with diameter at most two. For distinct silent $u,v$ choose $w\in W$ hitting both, possible because their nonzero functionals on $W$ coincide or are independent. The point $u+w$ hits both.

If $B|_W=0$, the graph is complete bipartite, with sides distinguished by the value of $B(x,-)$ on $x+W$. If $B|_W\ne0$, every vertex $u$ lies on a triangle. Choose a hitting $a\in W$ outside the radical of $W$. The hitting set spans $W$ so such an $a$ exists. The two nonzero functionals of $a,u$ on $W$ differ at $a$, so there exists $b\in W$ hitting both. Then $u,u+a,u+b$ form a triangle.

**Bounded replacement theorem.** Let $h$ have length $l$ and let $v$ be any length-$k$ sequence of actors in $W$ effective from $x$. If $l-k\ge 2r+4$, there is a length-$l$ spelling of the exact effect of $h$ beginning with $v$.

1. Run $v$ from $x$ and call the result $z$. Pick a basis of $W$ consisting of actors hitting $z$, possible since the hit set of a nonzero linear functional spans. Use each basis actor twice consecutively. All $2r$ calls move their targets and return to $z$. The spelling now spans $W$.
2. Join $z$ to $y$ in the remaining $l-k-2r$ calls. A shortest path uses zero, one, or two calls. In the bipartite case its parity is already right by the original length and opening. Otherwise insert one triangle if the parity is wrong. At length at least four the needed path always fits, since an odd budget of at least four is at least five. Fill any even excess by moving out and back.
3. The resulting history succeeds at $x$, ends at $y$, spans exactly $W$ and has length $l$. This forces identical effects on all targets.

The bound is sufficient. No optimality claim about the additive overhead is needed. It implies a sharp growth rate. Write $C_l(g)$ for the number of length-$l$ spellings of a fixed nonzero nonidentity effect $g$. Whenever that length is attained and $l\ge2r+4$,

$$d^{\,l-2r-4}\le C_l(g)\le d^l,\qquad
\lim_{\substack{l\to\infty\\ C_l(g)>0}}\frac{\log_2 C_l(g)}l=r-1.$$

Each of the $d^k$ possible openings gives a distinct spelling. Conversely every spelling lives on this graph. Arbitrarily large lengths are attained by repeating any used letter twice more. **The rate follows from counting possible histories alone.** No likelihood, stationarity or typicality principle is used here.

## 3 · The exact alternatives for infinite histories

Specify the question deliberately. A family of allowed finite prefixes is prefix closed, has no dead ends, and contains only feasible words. Suppose it respects the following limitation on the retained information.

> If a finite prefix is allowed, every equally long spelling of its whole effect is allowed.

Call this condition (E). It is an explicit use of F14 equality at a chosen interface. F20 may keep the entire trace, so the static primitives do not compel (E) for every physical law. No demand to act is added by an empty family. For a nonempty family the no-dead-end assumption asks about continued activity.

For each nonzero subspace $W$ and nonzero functional $\lambda$ on it, let $\mathcal T(W,\lambda)$ consist of every finite word using only $W$ and effective from a point $x$ with $B(x,-)|_W=\lambda$, plus the empty word. Such a point exists by finite duality. Any other such point has identical success on these words. Each node has exactly $2^{r-1}$ children. Each tree obeys (E) by the effect formula.

**Classification. Every such family is a union of these trees.** Its unique irredundant representation uses the maximal pairs under

$$(U,\mu)\le(W,\lambda)\quad\Longleftrightarrow\quad U\subseteq W,\ \mu=\lambda|_U.$$

For the proof take any infinite continuation in the family. Its growing spans stabilize at some $W$, and its nested nonempty initial domains stabilize at $x+W^\perp$. This gives $\lambda$. Every finite opening of $\mathcal T(W,\lambda)$ can be substituted into a sufficiently long stabilized prefix by section 2. Hence it belongs to the family by (E) and prefix closure. Conversely each prefix has an infinite continuation. Taking the union gives equality. Finally, a basis of $W$ hitting $x$ used twice per actor gives a prefix of full span. Any tree containing that prefix has to extend $(W,\lambda)$. This proves both the inclusion order and uniqueness of the maximal pairs.

An equivalent finite test is that all permitted prefixes for all time are determined by those of length at most $N$. Indeed a length-$r$ word isolating the desired initial domain exists by [06, section 3](REPORT-06.md), and membership of that word tests whether some maximal pair extends the proposed pair. Thus the indecomposable choices of a whole future correspond exactly to the **proper nonempty affine states already found by looking at pasts**. The order on the affine sets is reversed.

## 4 · The consequence for actuality

If a nonempty family identifies a single infinite history, only $r=1$ is possible. Then it is one repeated actor forever. If it permits any nonconstant infinite history, it permits every branch of a tree with at least two children per node, hence continuum many infinite histories. Here histories are understood by all their finite prefixes. No finite observer is being asked to test infinity. Even identifying paths under relabeling, reversal where defined and a shift of origin cannot collapse that continuum, since these give only countably many representatives of any one path in finite rank.

There is also a statement requiring no closure at infinite limits. A nonconstant one-sided infinite word contains a mixed triple. A single local replacement changes the trace while preserving the effect through every subsequent boundary beyond that triple. This already rules out unique trace recovery from those data.

If **no actor is named** and all comparison symmetries are respected, even the single repeating option cannot be selected. Any nonzero actor can be moved by a turn from a hitting partner. More precisely, no nonempty finite word is fixed under every such relabeling. This does not prevent describing an orbit of possible histories. It prevents choosing a particular member just from the invariant structure.

For a stricter test even an unrooted cyclic ordering of *all* the actors cannot cure that issue. If every symmetry acted on a single periodic history by shifts or reversals, its faithful action on the occurring labels would be a quotient of a subgroup of a dihedral group. At rank at least four the symmetries contain independent swaps on two orthogonal planes, hence a subgroup $S_3\times S_3$ whose order-three subgroup $C_3\times C_3$ is not cyclic. Every odd-order subgroup of a cyclic or dihedral group is cyclic, and the same holds in their quotients. In rank two the three actors themselves can form an unoriented triangle and this last obstruction disappears. No inference to a performed cycle follows.

The closed family result leaves a precise opening. It determines the possible structures of ongoing actuality when histories are identified by their complete effects. It does not declare that any member is enacted.

## 5 · A cross-check with the other direction

[Observer composition 18, Theorem 18.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2a199058e1174e702a1c660d04c0c4ee47426f0/new/observer-composition/REPORT-18.md) characterizes equality of these partial maps by asking whether each word can be effective with one chosen letter before it and one after it, varying both over all actors. This has a direct consequence. The three-call ambiguity survives every such external test, even when all tests together recover the complete map. Conversely (E) can be phrased entirely as respect for equality of these two-sided feasibility tables at the same length. Access to the internal trace would change the question.
