# How much of a turn can the multiplication preserve?

There are two different sixes in play. The six selected points here come from fifteen **unsigned** gaps in dimension four. In [framework step 110](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fae2c67d009a049358658897108065b2cb54ee55/framework-20261223/checks/TwoIsForced.lean) a single pair has three meanings and can retain two answers per meaning. Its reading theorem assumes a composable reading, transport of firing by a turn and recovery of the second maker. [Step 112](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b4aba8890f2762518b810c91ecf3b8d42d36e08d/framework-20261223/checks/TwoIsForced.lean) studies both sides of transport without that recovery hypothesis. We use the **right** transport question in another domain. The correspondence is conditional.

## Precisely what is supplied

Let $G$ be any group, with a surjection $p:G\to V=\mathbb F_2^4$ taking products to XOR. Initially its kernel need not be central, finite or binary. Use the [recovered pairing](RIGIDITY.md) $B$. Turn by a particular lift $c$ of a nonzero direction by putting

$$R_c(x)=\begin{cases}
xc & B(p(c),p(x))=1,\\
x & B(p(c),p(x))=0.
\end{cases}$$

This induces F18 on labels. Say that $c$ **carries active products** if

$$B(p(x),p(y))=1\quad\Longrightarrow\quad
R_c(xy)=R_c(x)R_c(y)$$

for every pair of group elements. This test supplies a group realization and compatibility on the whole comparison space, including mixed gaps. An unsigned F18 turn by itself gives no such requirement. The group product is a calculation on representatives, with no instruction for either participant to disappear or for an interaction to occur.

## The two return equations

[The theorem `test`](Carry.lean) in namespace `Six.Transport` proves the condition is equivalent, for $p(c)\ne0$, to

$$cyc=y\ \text{on active }y,\qquad cy=yc\ \text{on silent }y.$$

For active $y$, use the active pair $(cy,y)$ in the test and cancel $cy$ on the left. For silent $y$ with nonzero label, choose a label active with both $p(c)$ and $p(y)$. This is possible by nondegeneracy, including when the two labels coincide. The corresponding carrier paired with $y$ gives $cy=yc$. For a kernel element $y$, apply the latter calculation to $cy$ and cancel $c$. Conversely the four combinations of the two comparison bits prove the product identity, even for silent input pairs.

Suppose now that $x,y$ both carry and are active with each other. Then $xyx=y$ and $yxy=x$. Both computations of $xyxy$ give

$$x^2=y^2=(xy)^2=t,\qquad t^2=1,\qquad xy=t\,yx.$$

Indeed $t$ commutes with each generator, and $x^2yx^2=x(xyx)x=y$, so $t^2=1$. If $t=1$ this pair commutes. If $t\ne1$ these generators span a copy of $Q_8$. [CarryPair](CarryPair.lean) derives the identities. [Q8Embedding](Q8Embedding.lean) constructs an injective homomorphism from Mathlib's `QuaternionGroup 2`, with its two generators mapping to $x,y$. It also verifies the embedding after the [central corrections](SYMMETRY.md) under the separate automorphism test.

## What the six directions force

Write $D=\{g:Q(g)=1\}$ for the six doubled gaps of the original seven. **Assume all lifts over all six directions carry active products**. The following results require no chosen central sign and no prescribed commutator.

1. The kernel is central and every element in it squares to one. Every $z\in G$ is a product of two lifts over $D$ because its label is the sum of two members of $D$, allowing repeats. Each such lift commutes with the kernel by the silent test. For a kernel element $k$ replace $x$ with $xk$ in an active axial pair. Since $(xk)^2=y^2=x^2$, we get $k^2=1$.
2. If there is a noncommuting pair **anywhere in the group**, a copy of $Q_8$ is forced on one of the planes. Otherwise, with all axial squares trivial, every product of two axial lifts would square to one by the active or silent identity. A group of exponent dividing two is abelian. Some axial square must therefore be nontrivial, and its active peer gives the embedding.
3. If just **one** lift $c$ of any one of the other nine nonzero labels also carries, every element of $G$ squares to one. Indeed $p(c)$ is active with two members of each triple. Within each triple every two different labels are active. Through these links every axial lift has the same square $t=c^2$. Factor $c=xy$ using two axial lifts. They must be on opposite planes and commute. Thus $t=(xy)^2=t^2$, so $t=1$. The previous argument finishes the collapse. Conversely, exponent dividing two makes all directions pass.

These are the Lean theorems `kernel_central`, `kernel_square`, `contains_Q8`, `one_more` and `all_iff` in [Carry](Carry.lean) and [Maximal](Maximal.lean). In a nonabelian realization satisfying the six tests, **exactly** these six nonzero directions can carry. Requiring every possible label turn to transport multiplication would erase the order distinction entirely.

## What remains free

Here is the group classification by hand. Let $K=\ker p$. In each triple all lifts have a common square $t_i\in K$. Within a plane this is also the commutator on independent labels. Opposite planes commute. Write one pair of basis lifts from each triple, in a fixed order. By the relations, every word in them reduces to four binary exponents and a factor from $\langle t_1,t_2\rangle$. The image fixes the four exponents, so the only relations left are those among the two central involutions, allowing the identity. Choose a vector-space complement of their span in the elementary abelian $K$. It contributes an independent central factor. The subgroup generated by the four lifts is as follows.

| Squares | Generated group | Interpretation |
|---|---|---|
| Both trivial | $C_2^4$ | Unsigned XOR passes |
| Exactly one nontrivial | $Q_8\times C_2^2$ | Order distinguishes one plane |
| Same nontrivial element | $(Q_8\times Q_8)/\langle(-1,-1)\rangle$ | One shared sign |
| Two distinct nontrivial elements | $Q_8\times Q_8$ | Independent signs |

All four occur by using the indicated groups with their natural projections and applying the two return equations. Noncommutation alone need not involve both planes. A single common binary kernel **and** noncommutation on both planes force the 32-element central product. A pointwise kernel-fixing symmetry exchanging the planes also identifies the two signs when both are present. Nothing in the unsigned counts imposes such a symmetry on a further group.

## Native falsification

[Returns.obl](native/Returns.obl) computes the commutator and both return quotients as full words. Each order quotient shown is $-I$.

| Supplied words $x,y$ | $(xyx)y^{-1}$ | $(yxy)x^{-1}$ |
|---|---:|---:|
| JX and JZ | $+I$ | $+I$ |
| XJ and ZJ | $+I$ | $+I$ |
| XI and ZI | $-I$ | $-I$ |
| IX and IZ | $-I$ | $-I$ |
| (JX)(XJ) and JZ | $-I$ | $+I$ |

The last line is the mixed direction $L+B$ versus $R$. The unsigned question still fires. Only one directed return works. [Replay](native/replay_returns.py) checks both masks, the scalar phases, 16 reversed controls and the [emitted certificate](native/Returns.cert.lean). It also independently computes the 12 directed active returns on the six supplied quaternionic words and the four failed returns for each of the nine extra directions. These finite controls are separate from the arbitrary-group proof.

## Is six also the largest possible number?

The six are maximal **by inclusion**. Another realization can have ten carrying directions while missing some of these six. Here is the sharp hand argument, where a direction counts only when **all** its lifts carry.

Let $A$ be the nonzero directions counted in any nonabelian realization and suppose $|A|\ge7$. The only way they could fail to span is if they are all seven nonzero vectors of a hyperplane $W$. That hyperplane has a one-dimensional radical $\langle r\rangle=W^\perp$. Take lifts $u$ of a nonradical direction in $W$ and $z$ of $r$. The lifts $u,uz$ have a common active peer in $W$, hence equal squares. They are products of commuting factors, so $z^2=1$. By the return test $z$ commutes with the whole group. Now take a lift $v$ outside $W$. Exactly one of $u,uz$ is silent on $v$, so both commute with it. The active return then forces $u^2=1$. All lifts over $W$ are central, including the kernel by taking quotients of two lifts over the same direction. This makes the group abelian since the remaining quotient has order two. Contradiction.

Thus $A$ spans. Its graph joining active directions is connected. Otherwise the spans of its components are pairwise orthogonal and sum to $V$. Each is nondegenerate since a vector in its radical would be orthogonal to all of $V$. This permits only two planes and at most six vertices. Along the connected graph all lifts have the same square $t$. The carrying lifts commute with the kernel. They generate the whole group since their labels span and their quotients over a fixed direction cover the kernel. Thus the kernel is central. Replacing one lift by a kernel translate gives exponent dividing two in the kernel. If $t=1$ the return test makes all generators central, so $t\ne1$.

For a carrying lift $x$ and arbitrary $y$, the return test now gives $[x,y]=t^{B(p(x),p(y))}$. Centrality extends this formula to all words. Collecting squares in a basis of carrying lifts shows that every square is $t^{f(p(x))}$ with $f$ a quadratic refinement of $B$. Conversely the test says a nonzero direction carries exactly when $f=1$ there. The [sixteen refinements](Centres.lean) have either six or ten ones. This proves that above six the only possible size is ten, and it is achieved by choosing an origin in $D$, equivalently using one quaternionic and one dihedral plane with a common sign.

[turn_sets.py](turn_sets.py) separately checks the elementary central case from all 1,024 scalar quadratic polynomials on four bits (four square values and six commutator values). It checks the two return tests against literal products, then intersects carrying sets to allow any number of scalar coordinates. This suffices for any elementary central kernel since the ten pieces of data span a finite subspace. The [enumeration](logs/turn_sets.txt) is a computational check in that class. The argument covering other kernels above six is by hand.
