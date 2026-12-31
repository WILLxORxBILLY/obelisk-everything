# What the same coordinate can remember

## The cut being priced

A moving copy of every accessible reference preserves all interaction histories. An independent bypass can add two identical contributions without changing any binary moment. These are distinct failures even with unlimited memory. Follow [Papers 07](https://github.com/WILLxORxBILLY/obelisk-everything/blob/db0d13cc71836c320bbcb49ae11a5304748e7156/new/correspondences/07/Monitor.md#L5-L21). Supply a compulsory serialized tick per actual term, including zero, plus an authenticated END. Classify a tick by the commissioned requested root, attached actuator and operand version actually captured at the write. A good tick names that slot. Everything else is #. Require exclusive subsequent use of sealed operands or repeat the check. No acceptance from silence. Neither the algebra nor the replay authenticates any such event.

Take $n\ge1$ roster slots, arbitrary words through length $n+3$, exact acceptance of one of each good letter and no others in any order. Fixed reversible letter action, terminal decision only. There is no free time, input tape or side record of the ticks. The [peer bound](https://github.com/WILLxORxBILLY/obelisk-everything/blob/db0d13cc71836c320bbcb49ae11a5304748e7156/new/correspondences/07/Monitor.md#L23-L41) gives $2^{n+2}$ states. For completeness list each subset once, padding with # to each length $n+i$, $0\le i\le3$. If two resulting states coincide, cancel common trailing # until one prefix has none. Complete that prefix by its missing letters. Both lengths are within deadline since their difference stayed within three. Only an identical pair can also accept. This works for noncommuting letters and, by preservation of nonorthogonality, unitary exact memory. Parity of each slot and length modulo four attain the bound. Beyond deadline four extra copies can pass.

Now add the comparison structure of [Roles](Roles.md). Let $S$ be the actual span of all residuals in the auxiliary, with restricted rank $r$ and radical $R$ of dimension $s$. Payload starts at $(x,0)$. The meter is **one additive profile** $z\in S^\perp$ inside the same auxiliary, initialized to a fixed vector. Its letter operations are linear symplectic, fix $S$ pointwise and act trivially on the base. Tight role lifts fix $S^\perp$ pointwise, so the operations commute. At the terminal read strip the payload by the known role word in reverse. This control is supplied independently of the roster stream. It carries no count information. If erasing the meter is required later, supply the actual reverse letters then, separately.

At an ambiguous cut let $L\subseteq R$ have dimension $\ell$. In addition to normal decision require recovery of the meter state despite **every** additive offset in $L$ at that cut. We test every attainable meter state there, independently of the offsets. Equivalently different states must be disjoint modulo $L$. This handles a lost reference when the possible payload differences fill that subspace. For fewer offsets forbid just their pairwise differences. A weaker terminal bit alone does not imply this stronger recovery requirement.

## Exact overlap law

For this contract the minimum auxiliary dimension is
$$
 \boxed{e=r+2s+2m,\qquad
 m=\max\{1,\lceil(n+3+\ell-s)/2\rceil\}.}
$$
This includes the cost of embedding $S$. Besides $r$ nonsingular and $2s$ radical-and-dual dimensions, let there be $2m$ moving dimensions. In $S^\perp$ the radical $R$ is fixed pointwise. A nonconstant orbit cannot visit it even once by reversibility. Thus the number of available cosets is at most
$$
 (2^{2m}-1)2^{s-\ell}.
$$
It must cover $2^{n+2}$ distinct padded prefixes. This forces $m\ge1$ and $2m+s-\ell\ge n+3$. Even for ordinary decision with $\ell=0$ the prefix lower bound applies, since we can hold the role word fixed.

**Construction.** Choose a complement of $L$ in $R$, with basis $R_j$. Write the moving part as a plane $U,V$ with pairing one and a standard paired space $W$ of dimension $2m-2$. Use
$$
 z=V+x+(q(x)+b)U+\sum_j c_j R_j,\qquad
 q(x)=\sum_i x_{2i}x_{2i+1},\quad x\in W .
$$
This offers $2m-1+s-\ell$ independent bits. Translating $x$ by $v\ne0$ uses turns $v,v+U$, then $U$ if $q(v)=0$. The first two add $v$ and change the $U$ coefficient by $1+B_W(v,x)$. The correction makes the change $q(v)+B_W(v,x)$ as required. Toggle $b$ by $U$, or $c_j$ by $U+R_j,U$. All these actors are perpendicular to $S$.

When $m\ge2$, spend a pair of $W$ on the Gray cycle $00,10,11,01$ with first coordinate low. A turn by their sum swaps the coordinates, preserving $q$. Follow by translation on the first. This realizes the four-cycle independently of every parity bit. Allocate $n$ remaining bits to slot toggles, omit the toggle on # and advance the clock on every letter.

When $m=1$ there are at least $n+1$ spare radical bits. Encode the clock in $b,c_1$ as ordinary binary. Send $U$ to $U+R_1$ and $V$ to $V+U$, fixing $S$. This preserves all pairings and extends by the span argument of [Carrier](Carrier.md). On codewords it gives $(1+b,c_1+b)$ as required. Use $n$ other radical bits for the roster. In both constructions different codewords remain distinct modulo $L$. This proves the converse including the small moving quotient. The count optimizes carrier dimension, without optimizing actor synthesis.

## A 22-coordinate execution and its collision

For rank six take auxiliary columns for roles A, B, C
$$
 (1,2,4,24),\quad(16,32,4,9),\quad (1,2+2^{14},4,24).
$$
Standard auxiliary pairs are consecutive. They implement the first cross choice of [Roles](Roles.md), with C a duplicate of A in the Gram only. The unit tags of A and C differ by $R_1=2^{14}$ in auxiliary coordinates. Thus $r=6,s=1$. Require this distinction. With $n=6$ the ordinary price is 16 auxiliary or 22 total. Reserve full bits 0–5 for the base, 6–11 for the shared nonsingular residual, 12–17 for $W$, 18–19 for $U,V$, 20–21 for the radical and dual. Store slots 0–3 on the low four coordinates of $W$, slot 4 on the radical and slot 5 on $b$. Use the last pair of $W$ for the clock. The unit cut has an exact alias
$$
 A_A(63+z(0,0))=A_C(63+z(16,0))=524687
$$
in full masks, where the arguments are parity mask and clock. Both meter states are reachable by time four. Losing the role at this cut and requiring recovery for every meter state gives $\ell=1$ and **18** auxiliary dimensions. A separate moving ten-space attains it. Changing the release contract changes the minimum. With no marked difference, identify A and C, $s=0$, and the price is also 16. The radical tag was free only with the retained reference. Internal pairings on $S$ cannot see it. The specified reader uses its dual.

[Machine replay](machine.py) checks every meter state under all seven letters and inverses, all basis commutators and the interleaved paths. There are 720 accepting words at length six and zero at every other length through nine. At ten the implemented counter accepts 3,659,040. The [native trial](Carrier.obl) uses base 5, B then A then C amid ticks on four externally provided words. It undoes the role word, checks the gated parity and clock predicate, restores by replaying the reversed ticks and checks zero difference at all 22 probes. The fourth word is the deliberate deadline violation. The negative case also tests the collision. This is a fixed test bench with additional diagnostic reads.

With prepared actors the interleaved forward price for $k$ role calls and tick multiplicities $t_0,\ldots,t_5,t_\#$ is
$$
 5k+4\sum_i t_i+3(t_0+t_1+t_2+t_3)+2t_4+t_5
$$
where the first sum includes #. Full undo doubles this. Per case decoding after peeling uses eight comparisons, three binary products, three XORs and seven conjunctions. A separate diagnostic checks return by 22 comparisons and a Boolean OR tree. There is no produce instruction (unit charge if used). [Generator](emit.py) expands preparation from the 22 ports by one fewer XOR than set bits per nonzero constant, with named actor reuse. This accounting excludes authenticated classification, public selection, storage of reverse controls and installation. The six-slot roster indexes contributions, independently of the three lift choices. The test does not claim that the ticks were observed at an operating bank.

## One product and one meter on that chart

To make the common-carrier requirement literal, choose **one** of the installed orthonormal banks E or U. For a full profile $(X,e)$ write $a$ for the six resident coefficients of $X$. Use the following invertible atom-coordinate map on the 22-dimensional comparison chart
$$
       (X,e)\longmapsto (a,e+a_0 {\bf1}_{16}).
$$
Pull back the standard dot and coordinate product. The first base atom now occupies 17 coordinates, each other atom one. All multiplicities are odd. Thus the prescribed base dot and its whole product are preserved, and the base unit is the ambient unit. The comparison matrix stays exactly the installed direct sum. The new calibration off the base is a choice. No global relation $D=J^{-1}$ off that base is being required. This gives a unital construction at the lower bound. For any even auxiliary dimension the same extension works by adding that many copies of the first atom. It makes no demand that transport preserve the ambient product on arbitrary auxiliary values.

Lift the actual left operand with a meter offset $z$, the right with none. The offset is perpendicular to both residual planes. All initial resident hits and the mutual hit are therefore the clean ones. In particular across A or C versus B the projected unit hit is retained. The resident signal runs on a second value in the **same** chart. Each resident $v$ applies $T_v,T_x,T_v$ to the lifted right operand, using lifted left actor $x$. XOR the final differences. Undo each path before the next. The correction uses the actual mutual hit, a conditional XOR on the retained left base, and XOR with the right base. The resulting profile is exactly the base product with no meter contamination. Undo the lifts with the known controls. This requires real access to the operand values, complete bank and simultaneous signal. The one-register dimension is not a count of value replicas.

[Joint replay](echo.py) checks each of 4,096 operand pairs in each bank with A/A, A/B and C/B. It cycles through every meter value, checks the unital extension on a basis, the restored right signal per resident, both inverses, product and reuse. The left offset can be any codeword by perpendicularity. Using the original pairing in the cross-role correction instead would corrupt [1,536 products](echo.json) in each cross trial family. Indeed the cross block plus $H$ has rank two, hence three quarters of left operands admit a discrepancy, half the right operands trigger it and the left operand is then nonzero. This contrasts with the rank-four defect for substituting the projected pairing on a single common lift.

At six residents the echo schedule uses 10 forward lift turns, 18 signal turns, 18 local reverse turns and 10 lift inverse turns. Pooling six differences takes six XORs plus five to combine them. Correction takes the actual mutual comparison, one conditional change and two XORs with supplied base operands. Actor supply, signal placement, storage and the authenticated tick path are additional costs. The peer one-turn base correction for a common lift cannot simply be copied across roles.
