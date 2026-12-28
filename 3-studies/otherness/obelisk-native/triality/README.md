# One commutator read twice forces three labels

A two-cell word has fifteen nonzero possibilities. Require neighboring words to commute, advance both by Obelisk's triality map, and require them to commute again. On a connected collection of closed triples, **every word must now belong to the same three-element orbit**. This gives exactly the [two binary markings that cover every input](../../inevitability/critical.md#L12-L26). The Petersen graph admits 720 assignments at the first reading and none at the second.

## What enters

Use the existing [two-cell algebra](/Users/will/Developer/obelisk-v6/core/ObeliskV6/Bridges/EmergentTriality.lean#L148-L204). A word is $u=(a,b)$ with $a,b\in\mathbb F_2^2$. Write $D$ for [the exchange of the two bits](/Users/will/Developer/obelisk-v6/core/ObeliskV6/Bridges/DistinctionGroup.lean#L65-L66). Addition is bitwise XOR.

$$
J(a,b)=(Db,Da+b),\qquad
P((a,b),(c,d))=\det(a,c)+\det(b,d).
$$

The [word commutator](/Users/will/Developer/obelisk-v6/core/ObeliskV6/Bridges/ManyCells.lean#L58-L70) is $(-1)^P$. The existing results give $J^2+J+I=0$, $J^3=I$, nondegeneracy of $P$, and $P(Ju,v)=P(u,Jv)$. The form $Q(u,v)=P(Ju,v)$ is alternating by its [commutator expression](/Users/will/Developer/obelisk-v6/core/ObeliskV6/Bridges/EmergentTriality.lean#L275-L285).

The network adds the following conditions. Each label has a single nonzero word, shared across every triple containing it. Every triple $(u,v,w)$ obeys

$$
u+v=w,\qquad P(u,v)=0,\qquad P(Ju,Jv)=0.
$$

The sum expresses closure after forgetting the central sign. Bilinearity, alternation and closure make the choice of pair immaterial. This is a test of word labels. $J$ can change commutation, so it cannot be simultaneous unitary conjugation of the original operators.

## Why only three words remain

By self-adjointness for $P$ and the triality equation,

$$
P(Ju,Jv)=P(J^2u,v)=P(u,v)+Q(u,v).
$$

The two readings therefore test simultaneous commutation for $P,Q$. Fix $u\ne0$. Then $Ju$ is neither zero nor $u$. The plane $L_u=\operatorname{span}(u,Ju)$ is isotropic for $P$ because $P(Ju,u)=Q(u,u)=0$. The joint centralizer of $u$ is exactly

$$
\{v:P(u,v)=Q(u,v)=0\}=L_u^\perp=L_u.
$$

Indeed the two equations are independent by nondegeneracy and the perpendicular has dimension two. Closure with nonzero words rules out $v=0,u$. Thus the triple uses precisely $u,Ju,J^2u$. Each of those three words determines the same orbit. A shared word forces two triples to use the same orbit, and connectivity propagates this throughout the network.

Conversely choose any one orbit and name its three words by three colors. Every assignment using all three colors once per triple satisfies both readings and closure. The fifteen nonzero words split into five orbits, so there are exactly five times as many word assignments as named colorings on a nonempty connected triple system.

Choose coordinates in the common plane. The three nonzero words become $10,01,11$. Both coordinate strings lie in the binary kernel of the incidence matrix by closure, and together they cover every label. Conversely two such covering strings have all three values in each triple, since equal nonzero values would force the third to vanish. These two-bit coordinates come from a plane **inside** the four-dimensional word space. The two-dimensional span of the coordinate strings lives in the **kernel of the network**. The proof connects the two spaces by evaluation.

The [abstract pencil theorem](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Games/EmergentTwoCellTriality.lean#L204-L215) supplies the same identities whenever $P,Q,P+Q$ are nondegenerate alternating forms on a four-dimensional binary space. The [six-input route](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Games/EmergentTwoCellTriality.lean#L565-L594) uses a maximality hypothesis. Here the concrete $J$ and $P$ suffice. The proof gives no general polynomial-time method for finding the global assignment.

## Remove the second reading

Take the [matched cubic graphs](../../inevitability/coherence.md#the-pentagonal-prism-and-the-petersen-graph). The labels are edges and the triples are the three edges meeting at each vertex. Number outer vertices $0,\ldots,4$ and inner vertices $5,\ldots,9$. In the Petersen graph, outer edges connect index $i$ to $i+1$, inner edges connect $i$ to $i+2$, and spokes join corresponding indices, modulo five.

| Graph | First reading alone | Both readings | Named colorings |
|---|---:|---:|---:|
| Pentagonal prism | 6,570 | 150 | 30 |
| Petersen | 720 | 0 | 0 |

A Petersen assignment for the first reading, in increasing order of starting index, is

| Outer | Inner | Spokes |
|---|---|---|
| 1, 4, 2, 10, 13 | 15, 11, 9, 3, 14 | 12, 5, 6, 8, 7 |

Read the four bits from least significant to most significant as $((b_0,b_1),(b_2,b_3))$. Every vertex closes and commutes. After the triality step, vertices $0,1,3,7,8,9$ fail. Exhaustion rules out every replacement. The graph argument in the linked note independently excludes a proper three-edge-coloring.

## Verification

[Triality.lean](Triality.lean) imports the existing core module. It checks the two-reading identity, centralizer, local orbit, propagation, equivalence to three-coloring for an arbitrary connected triple relation with a root, and the ten numerical witness triples. The [Lean log](Triality.log) reports at most `propext`. The [standard-library enumeration](replay.py) reconstructs both graphs, checks all 256 ordered pairs and counts all assignments by extending compatible triples. Its [results](replay.log) include the five orbits and the vertex order of the witness.

Replay from this directory with the existing compiled v6 library, inspected at `ceac0e4a57cbd69af78431688a9c2bbad9e34909`.

~~~sh
export LEAN_PATH=/Users/will/Developer/obelisk-v6/.lake/build/lib/lean
/Users/will/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean -j2 -DwarningAsError=true Triality.lean
python3 -B replay.py
~~~
