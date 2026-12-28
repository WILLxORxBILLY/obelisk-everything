# Thirty readings and a forced fourth root of unity

The [seven-point calculation](../six/Incidence.lean) gives six sites after the distinguished point is removed. Their fifteen unordered edges label the fifteen nonzero gaps bijectively. Active edges meet in exactly one endpoint. The output label is the third side of the triangle. All three properties are proved for the actual binary comparison.

Consider a reading with both makers recoverable and opposite orders always distinguished. On every triangle the [minimum argument](README.md) applies. The edge graph is connected by triangles, so all fibres have the same size, at least two. The minimum is 30 readings. The rest of this page concerns that minimum. We ask first about tables with cyclic return on **every** triangle.

## Gluing the triangles

Choose the two names over an edge to be its two orientations, writing $e_{ji}=-e_{ij}$. Here minus initially means reversing the name. One solution is

$$e_{ij}*e_{jk}=e_{ik},\qquad
(-x)*y=x*(-y)=-(x*y).$$

For a turn by $e_{ij}$, swap vertices $i,j$ and reverse an edge if it contained $j$ before the swap. This fixes both orientations of the actor and every disjoint edge. [Oriented](Oriented.lean) checks recovery, order, return and transport on all active pairs, and projection to F18. Using the identity on silent inputs just encodes the turn.

By the [three-bit classification](Triad.lean), the freedom on each triangle with return is a simultaneous change of all its output signs. Thus allow one bit $f_{ijk}$ per **unordered** triple in the first formula. Equivalently, first compare to the displayed solution in the same edge names, then take the difference of the three forward bits. This passage from the minimum to the input of [Faces](Faces.lean) is by hand.

On four distinct sites, compare the two valid constructions

$$(e_{ij}*e_{jk})*e_{kr}=e_{ij}*(e_{jk}*e_{kr}).$$

Right transport implies this equality because $ij$ and $kr$ are disjoint. A faithful representation of the active products in any group implies it by associativity and injectivity. The equation reads

$$f_{ijk}+f_{ikr}=f_{jkr}+f_{ijr}.$$

Fix **one** root $r$. Ten such equations suffice, one for each unordered triple away from the root. Choose $s_{ij}=f_{ijr}$ off the root and zero on its star. The equations say exactly that $f_{ijk}=s_{ij}+s_{jk}+s_{ik}$. Reverse the two names on edge $ij$ when $s_{ij}=1$. This gives the displayed solution, hence full transport. All ten tests are independent since each solves for a different off-root bit. Of the $2^{20}$ local choices, exactly $2^{10}$ work, in one class under edge renaming. [Faces.criterion and only_names](Faces.lean) prove the equivalences. [Hub.consistent](Hub.lean) proves the group implication. The counts follow by hand.

## The group generated in any faithful realization

Only the 30 readings must be distinct. Only active products must be represented. The target group can be infinite. Normalize the names as above. Put $g_i=e_{0i}$ for $1\le i\le5$ in the target. For two different star edges $x,y$, cyclic return gives $xyx=y$ and $yxy=x$. By [the pair lemma](../six/CarryPair.lean),

$$g_i^2=t,\quad t^2=1,\quad g_i g_j=t g_j g_i\quad(i\ne j).$$

Here $t$ is common, central in the subgroup and nonidentity by order distinction. The reversal of an edge is multiplication by $t$, as seen by turning twice on an active partner. All other readings are generated via triangles. Put $\Omega=g_1g_2g_3g_4g_5$. Moving any generator past the remaining four costs four interchanges, so $\Omega$ is central. Squaring costs ten interchanges and five squares,

$$\Omega^2=t^{10+5}=t\ne1.$$

Every word reduces to a sign and a subset of the five generators in order. Commutation with the generators determines this subset up to complement. Complementary subsets differ by $\Omega$ up to sign, so they have **opposite squares** and cannot coincide. The two signs are distinct. Only the empty and full masks are central. Thus the generated subgroup has exactly **64 elements**, with cyclic centre of order **four** and central quotient of order **16**. [Hub.size](Hub.lean) is the theorem for the normalized table, using [Volume](Volume.lean) through [VolumeCenter](VolumeCenter.lean). Transferring the statement by renaming is immediate since the image set is unchanged.

The [native word experiment](native/VOLUME.md) realizes the table. In it the volume word is $IIJ$, with $J=XZ$. The vertex order there is $LR,R,L,B,C,BC$, interchanging sites 0 and 2 from `Six.pt`. This choice changes the named star.

## Why this coexists with the six-direction obstruction

The five star labels span the four-dimensional comparison space with just the all-ones relation. Indeed all edge labels are sums of star labels and the six vertices sum to zero. Thus the central quotient maps bijectively to the unsigned labels. Over each nonzero label there are four lifts

$$e,\quad te,\quad \Omega e,\quad t\Omega e.$$

The first two have square $t$ and are the readings in the table. The other two have square one. All four have the same commutation comparisons, by the star relations and bilinearity. By [the full-group test](../six/TRANSPORT.md), precisely the first two carry active products on the whole group. The earlier obstruction tests **all lifts** of the six directions. This example fails that hypothesis on each one.

The fourth root is intrinsic to this generated group up to inversion. No choice of orientation, extra physical coordinate, continuous scalar system, evolution law or assumption that every gap carries is made by the unsigned data.

## Related work in the repository

The [framework loop argument](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0592e2d30fd8a3d31e997b956ccd80ebe17c1b67/framework-20261223/checks/NoExtraBit-proof.md) already treats removal of sign choices by renaming in its frame setting. [EveryStart](https://github.com/WILLxORxBILLY/obelisk-everything/blob/10c78c241d39f2bcc3cf60bfa97c4fc8fc77c55d/framework-20261223/checks/EveryStart.py) checks linked starts. Here the inputs are the actual fifteen comparison labels with two readings each. The ten equations, the subgroup size in an arbitrary target, and the distinction between the two lifted domains are the points of this calculation.
