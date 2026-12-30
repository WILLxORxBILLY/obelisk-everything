# 07 · What must have occurred if a change is established?

[06 · Possible occurrence](REPORT-06.md) · [Lean identities](Forced.lean) · [Finite checks](forced.py) · [Native example](Crossing.obl)

Suppose one target really moved from $x$ to $y$, with $x\ne y$ nonzero. No individual actor is compulsory when every generated turn is available. Nevertheless there are **smallest groups of actors such that every explanation uses a member of the group**. In rank four the minimum is five out of fifteen. Every history uses members of such a minimum group an **odd** number of times.

The question is conditional. We posit two readings of the same target in a common profile space and explanations by finite sequences of F18 turns. Every nonzero profile is allowed, with repetition, and we count effective moves only. Silent calls may be erased. These are F12 case choices, with no physical time law. Any necessity here also holds on a restricted nonempty subset of these explanations. Attainability and minimum sizes may change under restrictions.

## 1 · What remains after deleting the order

At each effective occurrence the target $z$ changes to $z+a$ with $B(z,a)=1$. Equivalently an edge joins each positive pair $z,z'$ and bears the unique actor $a=z+z'$. Any two distinct nonzero targets can be joined. If silent they have a common hit by separation and fusion.

Take the list $a_1,\ldots,a_l$ of effective actors and keep just the set $P$ of names used an odd number of times. Then

$$\boxed{\sum_{a\in P}a=x+y,\qquad |P|+\sum_{\{a,b\}\subset P} B(a,b)=B(x,y)\pmod 2.}$$

The first is telescoping. For the second, sum $1=B(x,a_i)+\sum_{j<i} B(a_j,a_i)$ over the effective calls. Repeated equal terms cancel and self-comparisons vanish. See [Forced.displacement and Forced.endpoint](Forced.lean). No selected quadratic form occurs in either identity.

**Completeness.** These are all the constraints on an actor parity set for specified nonzero endpoints in finite rank. Every $P$ satisfying them is attained by some finite effective history, possibly longer than $|P|$. This is about multiplicities modulo two. It does not promise a particular order, length, or absence of paired uses.

To prove it consider the binary vector space of actor parity sets and the span $C$ of triples $\{a,b,a+b\}$ with $B(a,b)=1$. Every triple is the actor parity of the cycle around that positive triangle. It may be inserted at any target by going to the triangle, traversing it and returning along the reverse connecting path. All connecting actors cancel in parity. Hence an attained parity can be changed by any element of $C$.

A binary weight $f$ is orthogonal to $C$ exactly when

$$f(a+b)=f(a)+f(b)\quad\text{whenever }B(a,b)=1.$$

Every such weight telescopes along a positive path to $f(x)+f(y)$, since $B(z,a)=1$ at each step. [Lean telescopes](Forced.lean) verifies this implication. We now classify the weights without supplying a preferred charge.

Choose orthogonal symplectic planes by repeatedly splitting off one positive pair. On each plane the three nonzero values obey the displayed equation, hence are linear. Subtract the linear functional matching them on all planes. The remaining weight vanishes on single planes. It is invariant under every turn within a single plane by the same equation, so it depends only on the set of occupied planes. Such turns permute all three nonzero values transitively.

Write $c_{ij}$ for the value on two occupied planes. For three distinct indices, add words supported on $ij$ and $jk$ with different nonzero entries on the common plane. They hit, so the value on $ijk$ is $c_{ij}+c_{jk}$. Using the other two decompositions forces all three pair values equal. Thus there is a common value $c$ when there are at least two planes. For a larger set append one plane by this same construction using one overlapping plane. Induction gives the remaining weight $c(1+\#\text{occupied planes})$ modulo two.

The parity $Q_0$ of the number of occupied planes satisfies

$$Q_0(a+b)=Q_0(a)+Q_0(b)+B(a,b).$$

Check this on one plane and add. Thus on nonzero actors the complete space of weights is the linear functionals together with one extra generator $1+Q_0$ in rank at least four. In rank two this extra generator vanishes. Different plane splittings change $Q_0$ by a linear functional. For an actor set $P$,

$$\sum_{a\in P}(1+Q_0(a))=|P|+Q_0\left(\sum_{a\in P}a\right)+\sum_{\{a,b\}\subset P} B(a,b).$$

Consequently a proposed $P$ satisfies the two boxed identities exactly when it agrees with any reference path on every weight in $C^\perp$. Its difference from that path belongs to $C$ by finite duality. The triangle insertion argument finishes the proof. At rank four the five independent parity constraints leave $2^{15-5}=1024$ parity sets per ordered nonzero endpoint pair. [Exhaustive exploration](evidence/forced.txt) checks all starts and all attainable pairs of endpoint and parity vector at ranks two and four, without a path length cutoff.

## 2 · The minimum number of actor names that can certify an occurrence

Call a set $D$ unavoidable for $x,y$ when every path between them uses an actor in $D$. Equivalently deleting every edge whose actor belongs to $D$ disconnects the two points. Fix rank $N=2m$ and put $s=2^m$, so $n=s^2=|V|$.

**Theorem.** In rank two the minimum size is two. In every higher finite rank it is

$$\boxed{d_{\min}=\frac{n-s}{2}-1.}$$

For $N\ge4$ **all** the smallest sets are precisely

$$D_Q=\{a\ne0: Q(a)=0\},$$

where $Q$ is a binary quadratic refinement of $B$ with $\sum_v(-1)^{Q(v)}=-s$ and $Q(x)\ne Q(y)$. These are the elliptic, or minus-type, refinements. Their appearance follows from the minimum problem. No charge or minimization rule for the actual process has been postulated.

| Comparison rank | Nonzero actor names | Smallest unavoidable group |
|---:|---:|---:|
| 2 | 3 | 2 |
| 4 | 15 | 5 |
| 6 | 63 | 27 |
| 8 | 255 | 119 |

**Lower bound.** Given such a deletion choose $f$ to indicate the remaining component of $x$. Retain in $D$ only actors that can change $f$ on some input. This possibly smaller set still blocks the endpoints. For each of its members $q$ and every $a$ hitting $q$,

$$T_q=T_a T_{a+q} T_a.$$

Therefore at least one of $a,a+q$ must also belong to $D$. Otherwise all three turns preserve $f$ everywhere. This is [Forced.forced_neighbour](Forced.lean), using F19. The $n/2$ neighbors of $q$ pair off into $n/4$ such pairs. Each member of $D$ has at least $n/4$ neighbors inside $D$.

For completeness, the size bound follows from the comparison table alone. Use its ordinary real adjacency matrix $A$ on the $n-1$ nonzero points. Every row sums to $n/2$, and distinct rows have $n/4$ common hits by independence of distinct nonzero binary linear functionals. Hence

$$A^2=(n/4)(I+J),$$

where $J$ is all ones. On real vectors perpendicular to the constant vector, $\|Au\|=(s/2)\|u\|$. Decompose the indicator of $D$ into its constant and perpendicular parts. Cauchy–Schwarz bounds its mean internal degree, for $d=|D|$, by

$$n/4\ \le\ \frac{1_D^T A1_D}{d}\ \le\ s/2+(n/2-s/2)d/(n-1).$$

Rearranging gives $(s-2)(s+1)/2=(n-s)/2-1$. The rank-two bound follows separately from the three-edge triangle.

**Equality forces the charge.** At equality no deleted name was redundant. Every member sees exactly one member in each of the neighbor pairs just used. Thus each positive triangle of actor names has zero or two members in $D$. Its indicator satisfies the equation of section 1. A nonzero linear functional has weight $n/2$, too large. Therefore the indicator on nonzero profiles is $1+Q$ for a quadratic refinement $Q$. The size fixes the sign sum at $-s$.

**Every such cut measures an actual parity.** On an effective move,

$$Q(z+a)+Q(z)=1+Q(a)=1_{D_Q}(a).$$

So a difference of endpoint values forces an odd count from the group. To see that the endpoints must differ in $Q$ for the deletion to block them, it remains to check connectivity inside each of its two nonzero level sets. Positive same-level points are directly joined by an allowed actor. For distinct silent same-level points $u,v$, look for a same-level common hit. The $n/4$ common hits have signed sum

$$\frac{-s}{4}\left(1-(-1)^{Q(u)}-(-1)^{Q(v)}+(-1)^{Q(u+v)}\right).$$

Expand the two hit indicators and use $\sum_z(-1)^{Q(z)+B(z,w)}=(-1)^{Q(w)}\sum_z(-1)^{Q(z)}$, by shifting $z$ by $w$. The sum is zero for level zero and $-s$ for level one. In both cases a common hit of the required level exists.

**Attainment for every pair.** For a positive pair $x,y$ choose them as first symplectic plane and prescribe $Q(x)=0,Q(y)=1$. Use one further plane with both basis values one and use zero on the remaining basis vectors. For a distinct silent pair choose $x,y$ as the first vectors of two orthogonal symplectic planes. To obtain them choose a partner hitting $x$ and silent to $y$, split off that plane, then choose a partner for $y$ in its complement. Give $x$ and its partner value zero and $y$ and its partner value one. In either construction a plane contributes $-2$ to the sign sum if both basis values are one and $+2$ otherwise, giving $-s$ overall. This supplies the claimed minimum.

## 3 · What if only the relationship may select the group?

The minimum problem above allows any group as a certificate. Requiring a group to be invariant under every comparison symmetry fixing the endpoints is stronger. For a **positive** pair write $q=x+y$, $W=\langle x,y\rangle^\perp$, and $W^*=W\setminus\{0\}$. Write $H_z=\{a:B(a,z)=1\}$.

| Rank | Any group | Invariant for ordered $(x,y)$ | Invariant for unordered $\{x,y\}$ |
|---:|---:|---:|---:|
| 2 | 2 | 2 | 3 |
| 4 | 5 | 5 | 9 |
| $N\ge6$ | $(n-s)/2-1$ | $n/2$ | $3n/4$ |

These are minimum cardinalities of unavoidable groups. For $N\ge6$ the ordered minima are just $H_x$ and $H_y$. The unique unordered minimum is their union.

**Proof.** Fixing $x,y$ pointwise fixes their plane. On $W$ the symplectic maps act transitively on its nonzero points, since any nonzero point can be completed to a symplectic basis. So besides the three singletons $x,y,q$, the orbits are $W^*,x+W^*,y+W^*,q+W^*$. For unordered endpoints the swap interchanges $x,y$ and the corresponding two translated orbits.

A blocking group must include $q$ by the direct edge, and $x$ or $y$ by the route via $q$. It must include all of $x+W^*$ or all of $y+W^*$ by the conjugation identity in section 2 applied to $x+w,y+w$. Silent calls in a realization of that identity may be dropped. Suppose by symmetry it includes $y+W^*$. If it includes $y$ it contains $H_x$ and is sufficient. Otherwise it includes $x$.

In rank four the group $\{x,q\}\cup(y+W^*)$ already suffices. It is the elliptic zero set constructed for the positive pair above. Its swap also works. In rank at least six choose independent silent $u,v$ in $W$. If the group omits $x+W^*$ as well as $y$, take $x$ to $q$ by $y$, then $q$ to $y$ by the three actors $x+u,x+v,x+u+v$. They all hit $q$, are mutually silent and sum to $x$. This avoids the supposed blocking group. Thus it must contain $x+W^*$ and therefore $H_y$. This proves the ordered claim. Both $H_x$ and $H_y$ suffice because the first and last effective moves hit the respective endpoints.

For unordered endpoints the group must contain $\{x,y,q\}\cup (x+W^*)\cup(y+W^*)$. In rank four this union of the two five-member minima has size nine and suffices. In rank at least six the three actors $q+u,q+v,q+u+v$ take $x$ directly to $y$ in three effective moves. This forces the remaining translated orbit $q+W^*$. The resulting group is $H_x\cup H_y$, of size $3n/4$. The rank-two claims follow by inspecting the triangle. The odd-count assertion in section 2 concerns the unrestricted minima. Symmetry requirements can enlarge the group and need not preserve that assertion.

## 4 · Reading the result at the port

Knowing a positive endpoint pair identifies the unique **one-step** explanation $q=x+y$. It leaves other histories open. In rank four with $x=1,y=2$ in adjacent bit coordinates, one minimum group is $\{1,3,6,10,14\}$. A direct move uses 3. The route $1\to3\to2$ uses 2 then 1. Either history has odd count in the group, even though they share no actor. The [native table](Crossing.obl) verifies the same flip criterion for every actor and every target.

There is a genuine implication about occurrence here. With the specified endpoint evidence and turn semantics, some member of a mathematically characterized class **must have taken effect**. The endpoint evidence is essential. An unchanged target admits the empty history and double turns, as in [06](REPORT-06.md). Neither the identities nor the minimum principle selects which occurrence starts a world.

[08 · Reconstructing unnamed actors from the multiplication table](REPORT-08.md)
