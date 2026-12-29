# When do crossed histories retain the same set of profiles?

Of the 32,768 subsets of the fifteen nonzero profiles, **593 pass for every ordered choice with the first comparison positive**. Restricting to positive crossings of the two actors gives exactly the same 593 sets. Requiring all four target steps to be active instead leaves 749 sets.

This comparison keeps the original set and adds every profile made by an active comparison, including preparation of the crossed actor. Multiplicities, order and separate names of equal profiles are ignored. The two constructions are tested from the same set. There is no assumption that a construction is performed, that all pairs are scheduled, or that this record must be used. The [native example](../native/WORLDS.md) shows what a retained intermediate can reveal.

## The test

Take $x,y,a$ from $W$, allowing repetitions. Write $T_a x=x+B(x,a)a$, $p=B(x,y)=1$, $u=B(x,a)$ and $v=B(y,a)$. Define
$P=T_y x$, $U=T_a x$, $V=T_a y$, and $E=T_a P=T_V U$. The two retained sets are

$$
L=W\cup\{P,E\},\qquad R=W\cup\{U,V,E\}.
$$

A silent comparison contributes an item already present, so these formulas also cover silence. The target answers are $(1,u+v)$ and $(u,1)$ modulo two. The actor preparation reads $v$ separately.

Use the [six-site realization](../../futures/Signs.lean) with site words $0,14,11,8,2,15$. The XOR of two site words labels their edge. Two edges compare positively exactly when they meet in one site. The sum of meeting edges joins their two unshared endpoints. Thus each $W$ is a simple graph on the six sites. Its *comparison graph* has the edges in $W$ as vertices, with adjacency given by positive comparison.

| $(u,v)$ | Shape for three distinct edges | Requirement for equality |
|---|---|---|
| $(0,0)$ | $a$ disjoint from $x,y$ | Automatic |
| $(0,1)$ | Three-edge path with middle edge $y$ | Both two-edge shortcuts $P,V$ already belong to $W$ |
| $(1,0)$ | Three-edge path with middle edge $x$ | Both two-edge shortcuts $P,U$ already belong to $W$ |
| $(1,1)$ | Triangle or three-edge star | Automatic on a triangle. On a star the two leaf pairs $U,V$ must belong to $W$ |

On a path the common final edge joins its ends. The two intermediate shortcuts differ from each other and from that edge. On a star $E=P$, and the other two leaf pairs are distinct from $P$. If $a=x$ or $a=y$, direct substitution gives equality.

## Classification on six sites

The tests with $v=1$ already include the paths and the stars in the table. Interchanging $x,y$ takes the other path case to the tested path. On any star the three choices of $a$ require every leaf pair. These observations prove that testing $v=1$ suffices.

Now take meeting edges with their shortcut missing. Any third edge meeting either one would give a path or a star, forcing the shortcut. The only other possibility would be the missing shortcut itself. Hence the two edges must form a component by themselves in the comparison graph. Conversely, if every such pair is isolated in this way, all the required shortcuts are present. Any remaining connected component on the sites is closed under short cuts of length two, hence complete by shortening paths. The accepted site graphs are exactly disjoint unions of **cliques and three-site paths**, counting unused sites as singleton cliques.

When only the four-active-target case $u=1,v=0$ is tested, every three-edge simple path must have both shortcuts. A triangle in a component forces the component to be complete. Indeed, from any clique of size at least three, a vertex attached to one member has a three-edge path through that member and any two others. The shortcut attaches it to each other member. Repeat until the component is exhausted. A triangle-free component can therefore have no three-edge simple path. If it contains a two-edge path, every further vertex must be a leaf at the middle, since an edge extending either end would give a three-edge path. Thus the exact list is **cliques and stars of every size**. A three-edge star gives the smallest difference between the tests.

## Looking one firing ahead

**Testing all-active targets after every single permitted addition already recovers the 593 sets.** Here we quantify over each positive pair as a possible prior firing. We include a firing even when the generated profile is already present. The present set needs no separate test.

The reason extends to any binary alternating frame. Suppose $B(x,y)=B(y,a)=1$, $x\ne a$ and $y+a$ is missing. First retain $d=x+y$. This cannot supply $y+a$. Choose $c=x$ if $B(x,a)=0$ and $c=d$ otherwise. Then $B(y,c)=1$, $B(a,c)=0$, and $c\ne a$. In the second case $d=a$ would have given $y+a=x$ already. The all-active comparison at target $y$ with actors $a,c$ must now fail. Its intermediates $y+a$ and $y+c$ are distinct and both differ from the common endpoint $y+a+c$. The right side cannot supply the missing $y+a$.

Conversely, if every active pair with a missing sum forms an isolated component in the comparison graph, adding a new sum can only turn such a component into a closed triangle. Bilinearity keeps the new sum silent to every outsider. The property therefore persists for every finite sequence of these additions. This is a comparison of hypothetical extensions, with no obligation to take one.

The distinction between a firing and a strict increase matters. If the current test is omitted **and only strict increases are tested**, 848 sets pass. The 255 additional sets have one clique of size at least four missing one edge, with all other components complete. Indeed, adding a missing shortcut creates a triangle in its component. To pass the all-active test that component must then be complete, so it had only one missing edge. If the original set failed the unrestricted test, some incomplete component had at least four sites. A clique of that size missing one edge contains a triangle and fails the all-active test. Adding elsewhere would leave it in failure. The counts for sizes four, five and six are $15\cdot6\cdot2=180$, $6\cdot10=60$ and $15$.

## Counting and symmetry

| Requirement | Labeled sets | Orbits under all 720 site permutations | Orbits under the 72 bank permutations |
|---|---:|---:|---:|
| Closed under all active sums | 203 | 11 | 21 |
| Every $p=1$ comparison, equivalently every $p=v=1$ comparison | 593 | 15 | 36 |
| All four target steps active | 749 | 19 | 45 |

A union of cliques is a partition of the sites, giving 203 sets. Exactly one three-site path contributes $\binom63\cdot3\cdot5=300$ more, since the remaining three sites can be partitioned in five ways. Two such paths add $\binom63\cdot3^2/2=90$. Allowing larger stars adds $\binom64\cdot4\cdot2=120$ sets with a four-site star, $6\cdot5=30$ with a five-site star, and 6 with a six-site star.

Every site permutation acts on the full profile set by a comparison-preserving renaming. All such global renamings arise this way, since the six stars of size five are the only five-cliques of the full comparison graph, and any two determine their common edge. The [bank subgroup](../../makers/SYMMETRY.md) preserves or exchanges the triples $012$ and $345$. Orbit counts compare different initial sets. The equality $L=R$ itself always uses the same profile names.

## Replay

The arguments above are by hand. [census.py](census.py) checks the exact set unions on the four-bit profiles for every subset, then compares the answers with both graph characterizations. It also tests every one-firing successor and the strict-growth variant. It independently enumerates the orbits under both permutation groups and checks labeled orbit sizes by the component stabilizers. Run `python3 -IB census.py` in this directory. The [output](census.txt) includes the counts by set size and component type, with $K_n$ a clique and $S_n$ a star on $n$ sites.
