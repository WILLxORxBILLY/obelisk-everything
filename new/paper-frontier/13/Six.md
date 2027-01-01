# Six calls settle the disconnected record

## The experiment and theorem

Fix the [rank-six experiment](../12/Roles.md) with $J=(36,20,11,4,2,1)$ in binary column masks, $B(x,y)=(Jx)\cdot y$, $D=J^{-1}$, $N=D+I$. A role is any fixed **five** F18 turns on one profile in the orthogonal comparison sum of the base and an arbitrary symplectic auxiliary. On clean ingress its base output must be $Dx$. Do not clear the auxiliary between roles. Every role word is tested from every blank start $(x,0)$. Include at least one directed requirement that the clean middle pairing of arbitrary left input against the right unit 63 equal its projected value. The graph of requirements may be disconnected. Additional readers and promised partial paths change this question.

Use the actual active packet counts and sign $51\cdot x$. Require a nonconstant deterministic base label balancing the sign on each original fibre and updating from itself and the called role. No other public leakage is part of this label test. Every base profile occurs initially. Thus each generator must act by the same label permutation induced by $D$. The [previous exhaustive proof](../12/closure.py) gives exactly 17 nonconstant candidates, all with involutive updates.

**Theorem.** Testing words of length at most six is necessary and sufficient, independently of the auxiliary dimension and number of roles. The unique survivor up to names is
$$
 Q(x)=51\cdot x+x_0x_4+x_1x_5+x_2x_3 .
$$
It remains fixed. Six is sharp even with a disconnected graph and with this specific record. The test below also gives an exact block description, with obstructions supported on at most five roles. Five is sharp for testing the specified record by restrictions to subsets of roles.

This extends the [connected theorem](../12/Wide.md) and retains its free auxiliary and tight length assumptions. The earlier three-call cutoff still applies to the narrower quotient lifts. The result concerns a fair public label under issued calls. It gives no firing rule. It does not preserve the full phase history, every product, or a literal signed action.

## The local eliminations

Take $P=(12,26,41,4,52)$ and $t(x)=P^tJx$. Then $Pt(x)=Nx$ and $t$ is onto. The five projected displacements exhaust the actor span. It is isotropic by cancellation of the calibration defect. By the [shortest-word proof](../12/Wide.md) we may use five actors with columns $(P,R_i)$ for each role, without changing any full **grade** action. The basis change is not asserted for signed implementations. Put
$$
 C_{ji}=R_j^t B_E R_i,\quad H=C_{ii}=(24,16,16,1,7),\quad
 v_i=t(x)+R_i^t B_E e .
$$
Here $B_E$ denotes the auxiliary matrix. On calling $i$ the exact changes are
$$
 x'=x+Pv_i,\qquad v'_j=v_j+(H+C_{ji})v_i .
$$
This follows by summing the silent actor changes and using $P^tJP=H$. The initial $v_i$ all equal $t(x_0)$. The unit constraint on $a,b$ is $C_{ab}(24)=0$.

We reuse the [exact block table](../12/wide.json), regenerated from all signed-mass candidates in the replay. In brief, for each input $j=t(x)$ precompute the allowed images $y$ for which $f(D^2x+Py)=f(D^2x)$ throughout that fibre. Extend all five columns successively, testing every new sum and then the transpose. Propagate all remaining signatures through depth six. Only $Q$ passes a unit pair. The possible anchor blocks $U=C_{ab}$ are
$$
 (24,0,0,7,7),\quad (24,24,24,1,1),\quad
 (30,1,1,1,1),\quad (30,25,25,7,7).
$$
For any third vertex its two blocks seen from $a,b$ are $(H,U^t)$ or $(U,H)$, or, only for the last two anchors, $(Z,Z)$ with $Z=H+I_5$. This prior check uses twelve possible general blocks in both positions, giving 576 triples.

The first two anchor choices therefore give precisely the earlier two-type solution. Apply the triple test again using the opposite anchor and any duplicate. For either of the last two anchors the same argument forces duplicate rows including their entries against outsiders. The only undecided pairs are among outsiders. For two outsiders $c,d$, try each of the twelve blocks on $cd$ in the four-vertex diagram. [cut.py](cut.py) tests both anchors from all 64 starts. Exactly $H,U,Z$ pass, with explicit rejecting words for the other nine per anchor in [cut.json](cut.json). This is the only new four-vertex enumeration.

## The forbidden pattern

For the last two anchors put $L=H+U$. In order the masks are $(6,17,17,0,6)$ and $(6,9,9,6,0)$. Both are symmetric of rank two with $L^2=0$. Thus the **full actor** cross blocks $H+C$ are zero, $L$ and identity. These are five by five actor matrices, distinct from the two by two parent matrices of [the sign test](Sign.md).

Every triangle containing a $U$ edge must have other two edges $H,U$ in either order or $Z,Z$, by using that edge as anchor. Hence the only possible failure of transitivity of the relation “edge different from $Z$” is a triangle $H,H,Z$. None can involve a duplicate of either initial anchor, since each outsider sees both original types by $Z$.

Suppose such a triangle has $cd=Z$ and $ce=de=H$. Its three vertices are outsiders. On five roles $a,b,c,d,e$, use the word
$$
 c,\ e,\ a,\ b,\ d,\ e .
$$
For the first symmetric anchor start at 1. The base trace is $1,32,1,32,10,1,43$. For the second start at 5 and obtain $5,40,5,40,62,5,19$ with the final value computed from the full masks in the replay. In each case the last label changes. The joint auxiliary Gram has rank 20 and is realized by elimination. These failures use physical-coordinate F18 formulas in the model, without a clearance or a reset.

Consequently the vertices separate into classes with every between-class edge $Z$. Within a class either all pairs have block $H$ or the vertices split into two sides with $H$ on each side and $U$ across. Indeed use one internal $U$ as anchor, after which all within-class vertices are duplicates. A one-sided class is permitted. No unit requirement can cross classes. Conversely the following invariant proves sufficiency for **any** number of such classes. This replaces a growing reachability bound by a finite pattern test.

## Why the reduction terminates

Write $t_0=t(x_0)$. Every $v_i$ is a formal combination of $t_0,Lt_0$, because the only interaction matrices are $0,I,L$. Track the two coefficients of the sum of all vectors used so far, denoted $A,B'$. For each class let $s,t$ be the first coefficients accumulated on its two sides, $c$ the combined second coefficient there. These are bits. At a call on the first side the coefficients of the vector being used are
$$
 p=1+A+s+t,\qquad q=B'+c+t .
$$
Other classes contribute both coefficients, the opposite side contributes only its first through $L$, and the same side contributes nothing. Add $p$ to $s,A$ and $q$ to $c,B'$. For the other side exchange $s,t$.

The initial state is all zero. Maintain four assertions.

* At most one class has $s\ne t$. Such a class implies $A=1$.
* Every equal-sided class has $c=s=t$.
* $A=1$ implies $B'=0$.

When $A=0$ all classes have equal sides. Selecting one makes it unequal and sets $B'$ to $c+t=0$. When $A=1$ an equal-sided class has $p=q=0$. Selecting an unequal class equalizes it, with new $c$ equal to the unchanged side and new $A=0$. This proves the invariant by induction. [Lean](Closure.lean) checks the abstract transition on an arbitrary index type and its consequence for the installed $Q$.

The base now equals $x_0+P(At_0+B'Lt_0)$. Of the four formal coefficient pairs only $(1,1)$ could alter $Q$. Direct binary substitution on all 64 inputs gives respectively $0,0,0,16$ failures for $00,01,10,11$ for each $L$. The invariant excludes the fourth pair. All roles are involutions, so this includes reverse words. The five-role example passes every word through five calls by exhaustion. Deleting an outsider yields the proved class form. Deleting either anchor leaves only $H,Z$. Then every $v_i$ is just a bit times $t_0$, so the base always equals $x_0$ or $Dx_0$. Thus every proper restriction works forever.
