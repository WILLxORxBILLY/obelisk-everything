# When correction makes the present actor dispensable

This is the central separation. The protection test in the [joint extension theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dd0e991a23e1d59c702e144920f5bade3c9093fc/new/joint-acquisition-frontier/PROTECTED-CARRIER-EXTENSION-20270101.md) is linear. Here its single-column obstruction gives an actual signed positive-write bypass on the [original banks](Contract.md). We use the nine installed roles and any finite list of additional positive binary births, chained or repeated. During a hit window freeze all roles except X, allow an arbitrary finite word of positive right multiplications into X, and compare the entire signed endpoint with the requested hit. No faults during the test. This is an explanation of boundary values with unknown intervening word. It does not require that the independent service monitor would accept that word as one event.

## Theorem 1 · Exact current-actor criterion

Let $T_i$ list the extra birth rows incident to role $i$, counting participation as child as well as parent. Use installation coordinates before service. For each scheduled actor $a$ among A–D, the following statements are equivalent on **both** E and U, at every scheduled hit of that actor.

1. Every positive explanation uses the current $a$ an odd number of times.
2. There is no signed positive explanation avoiding the current $a$ altogether.
3. $T_a=0$ or $T_a=T_X$.

This holds even for arbitrary orientations of the extra roles. A relation to an earlier version of a is permitted. Current use is local to this window.

**Proof of the obstruction.** Introduce the technical lift $\ell(v)=(v,1+q(v))$. Positive addition is linear in this lift since the polar form is the comparison. Changing the quadratic refinement is an invertible shear. The old nine lifted vectors are independent. Their only grade relation H has odd lifted defect ($5+10$ mod two), and the original eight span. A positive birth adds precisely the relation on its three participants. Consequently the full lifted kernel $K$ has dimension $k$ and its coordinate functionals in this row basis are $T_i$. The sign detector has one **more** row H. Using that extra row here would give the wrong test.

At the start of a hit, a prefix with actor parity vector $r$ has transported an installation relation $z$ to $z+z_X r$. Thus the possible expressions for the requested target, in current coordinates, are $e_X+e_a+z+z_Xr$. A word rewriting only X keeps coefficient one on the input X. Therefore $z_X=0$. It can omit a in parity only if $z_a=1$. Such $z$ exists exactly when $T_a$ does not vanish on $\ker T_X$, equivalently when (3) fails. This proves 3 ⇒ 1 ⇒ 2 and the necessary linear test. The same necessity applies to the full invertible extension model even under maximal protection outside X, because an alternative with X coefficient one cannot belong to that protected subspace.

**Proof of sufficiency for a bypass.** The remaining implication requires positivity and signed reachability. Quotient the lift by the span $Z$ of the seven old fixed roles excluding X and a. Denote the four classes by $0,a,x,x+a$ in installation coordinates. A lifted relation with $z_X=0,z_a=1$ says that the extra classes span $a$. Either one is $a$, or there is a pair in $x,x+a$. The current and desired X lie on opposite sides $x,x+a$, since all other service actors lie in $Z$.

Here is a finite orbit certificate with its complete algorithm in [passage.py](passage.py), function `universal`. It uses no panels or bound on their size. Generate the orbit from one signed representative in each of $x,x+a$ by repeatedly adjoining $uy$ for each reached $u$ and each of the seven residents $y$ with positive comparison. Edges are reversible by positive powers since $y^4=1$ and the comparison is unchanged. The table gives the numbers of **nonzero grades** by class, followed by the reached signed sizes. Each reached set equals the whole indicated signed class.

| Bank and omitted actor | 0 | a | x | x+a | signed x | signed x+a |
|---|---:|---:|---:|---:|---:|---:|
| E A,C,D and U A,B,C |72|55|64|64|128|128|
| E B |64|63|56|72|112|144|
| U D |64|63|72|56|144|112|

For every grade in class a at least one x grade hits it. So this extra actor crosses between the two complete orbits. For every pair $(v,u)$ in classes $x,x+a$, set $N(S,v)=\{s+v:s\in S,\ B(s,v)=1\}$ on grades. Starting with the two complete sides $R,T$, test whether $N(R,v)$ meets the seven-actor closure of $N(T,u)$, or the same test with $u,v$ swapped. All $6\cdot4096+2\cdot4032=32640$ tests pass. The intersection gives a path across using the two extras and old actors. Any sign on reaching the other side suffices by completeness there. The seven fixed grades are independent (the only old relation contains a), so a grade character changes their signs arbitrarily while permuting both complete signed sides. This proves the orbit check for all orientations. A zero grade cannot be born on a hit. The search is exhaustive by closure on at most 512 signed words. This proves 2 ⇒ 3. For a concrete word use breadth-first search with the actual fixed roster, omitting a and X, as in `bfs`. A shortest witness takes at most 511 writes.

**Examples.** On the 13 seven-child E construction, replace the first A by slots 14 then 4 acting on X. On U, take A A C B, refuse E, then replace B by slots 2 then 11. The two words in each comparison give identical entire signed banks for all 256 orientations. [seams.py](seams.py) checks this and Origin 75's five-write movable W example. The seven-child panels admit such positive bypasses in 30/42 and 33/42 distinct signed (current X, actor) requests respectively at the displayed orientation. Holding children fixed alone does not prevent their use as actors.

## Theorem 2 · The exact price of retaining indispensable actors

Require the criterion for all four actors as well as clean recovery. In the [fault quotient](Recovery.md) their columns are $(1,T_a)$, all in the same class modulo $(0,T_X)$. Therefore $m\ge4$ and **at least two temporal bits are necessary, for any number of children**. This includes nonlinear record encoders. With zero $T_X$ at least three are needed. Every terminal-only correction panel admits a real bypass. Even a one-bit optimum loses the all-actor property.

Two bits can keep all four actors indispensable. For protected bits, two children are necessary and sufficient. For bits sharing the extra fault, three are necessary and sufficient. The lower bounds follow from the unconstrained frontier. Choose these panels from [panels.py](panels.py), using decimal slots.

| Carry | E parents | U parents | row weights from H onward |
|---|---|---|---|
| protected | (0,2) (6,7) | (0,3) (0,7) | 1,2,4 |
| vulnerable | (0,4) (2,3) (3,7) | (0,2) (6,7) (3,10) | 1,2,4,7 |

All four actor columns either vanish or equal the target column in the lifted kernel. The last child in the U vulnerable panel uses a previous child. Every birth is a separate occupation. With fewer births the four-bit no-child and three-bit one-child constructions also preserve current use (choose 67 for the one-child vulnerable panel, with 6 then 7 as parents). More precisely the nondominated $(k,b)$ pairs under mandatory current use are $(0,4),(1,3),(2,2)$ protected and $(0,4),(1,3),(3,2)$ vulnerable.

## Theorem 3 · Minimum fixed protection in the relaxed extension model

Allow intermediate changes outside a fixed pointwise protected subspace $P$ of the non-X coordinate hyperplane. Use the joint theorem's **invertible lifted** explanations, with local endpoint banks on every window. This part concerns mandatory odd contribution to X. Positive realizability of arbitrary extensions is not assumed.

The simultaneous minimum $P$ across all forward hits of the strict 16 or broad 44 is as follows.

* If condition 3 fails for any actor, impossible, by Theorem 1.
* If all pass and $T_X=0$, zero suffices.
* Otherwise its dimension is exactly **$k+4$**. For coordinate protection take exactly the union of the four actors and all non-X supports of the installation kernel.

To prove this, the span of all unwanted target columns must be protected and suffices. Indeed for any single column outside P with the right lift, prescribe it alongside the identity on P. This is an injection respecting the two lift maps. Extend a basis of its kernel part to bases of both lift kernels, then extend the projected independent vectors to a common image basis and lift the new vectors on both sides. The resulting invertible map is an admissible explanation. Inside P a target column violates independence. This is the single-column case of the joint extension proof.

When $T_X\ne0$, each actor functional equals zero or $T_X$. On any relation with $z_X=1$ the four actor bits are therefore the same fixed vector $p$. It has weight at most one by looking at the first positive birth involving X. For a hit of actor a after prefix r, a bad column has the form $e_X+e_a+z+r$ where $z_X=1$ and $(p+r)_a=1$. Its four actor bits are $p+r+e_a$. For each of $p=0,1,2,4,8$ these patterns affinely span all four bits, already on the strict 16. [spancheck](passage.py) enumerates the prefixes, takes differences from the first pattern and closes under XOR, obtaining 16 elements for each p. Holding z fixed thus puts the whole actor space into the required protection. Modulo it the remaining span is the kernel with X and the four actors projected out. It has dimension k because the child submatrix is triangular invertible and the affine set $z_X=1$ spans K. This gives the dimension and the coordinate support formula. Actual coordinate lists are in [passage.txt](passage.txt). For the protected two-child panels they cost 8 fixed non-X coordinates on either bank, for the vulnerable three-child panels 11 on E and 10 on U. These are restrictions on already occupied roles. A requirement to freeze every non-X role is a stronger menu. No protection inference for the stationary refusal follows from a hit proof.

## Theorem 4 · Minimum individual reads

Fix the two-bit solutions at their respective minimum child counts in Theorem 2, with any panel that preserves current-actor necessity. Require a fixed subset of s occupied signs sampled individually at entry and again after pullback. Allow arbitrary two-bit storage, and closed product tests (even adaptive) after pullback. Diagnosis uses **at least 15 sign reads** counting both temporal cuts. All four panels above attain it using only the original nine slots for the temporal taps.

**Lower bound.** This strengthens the application of [Integration 24 §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/71685c98a6bc598f5f747820e5dce4bb2b72099b/new/integration/report-24/03-frontier.md) to actor-preserving designs with the specified extra fault. Let n be the number of roles. Take full grade relation columns C, including H. Put a equal to the number of occupied quotient groups in Recovery §2 and l equal to the number of distinct exact non-X columns including empty. With X unsampled, each group can contain at most one unsampled site including empty. Otherwise, on identical entry signs two choices of the extra fault and suitable X errors agree on every observation. With X sampled, the same applies to exact columns. Consequently $s\ge\min(n-a,1+n-l)$. At two bits, t must be nonzero. The orientation bound also requires $m\le4$ and $m_0+2[\text{vulnerable}]\le4$.

[taps.py](taps.py) proves the minimum of this simple lower test is at least six on both banks. To reproduce the test, append all positive pairs on the current list until k is reached, retaining only prefixes with each actor column zero or equal to the X column in the birth rows. A failed condition cannot recover on appending bits. At each leaf form the full columns as above, discard failures of the necessary inequalities, and assert the displayed bound is at least six. In the code the case v=0 is this full-column test. This allows children themselves to be sampled. With six samples, the no-fault case and a single flip at any unsampled role on the same initial bank agree at all temporal taps, leaving at least $1+n-6\ge6$ alternatives for closed tests. Thus three are necessary. With seven samples at least two alternatives still agree, requiring at least one test. With eight samples the taps alone cost sixteen. The argument counts distinct reads, allowing fanout in the receiver.

**Construction.** Use the three binary invariant rows specified by the weights above. For a slot with temporal color u, include its sign in each indicated bit of the two parity registers. Crucially X can have nonzero color even when t is nonzero. Within a quotient group write each closed column $c_i=g+\lambda_i t$ using the smaller binary representative g. Assign distinct adjusted colors $u_i+\lambda_i u_X$ within each group. Reserve 0 in group zero for none and, when vulnerable, reserve 1 and 2 for the two bit faults. Then two equal combined signatures first agree in group, then in adjusted color, then in target error. This is the generalized coloring used to reduce support. To reconstruct the color vector from [taps.txt](taps.txt) take the line with r=3. A discarded direction 15 means XOR row 3 into each of rows 0–2. The independent decoder verifies all diagnoses directly.

| Panel | Temporal colors for slots 0 to 8 | Others |
|---|---|---|
| E protected |1 0 0 2 3 2 0 1 3|0|
| U protected |0 0 2 0 3 1 2 1 3|0|
| E vulnerable |1 0 0 0 2 1 2 3 3|0|
| U vulnerable |2 0 3 0 3 2 0 1 3|0|

These are symmetric individual taps, not a lower bound for direct arbitrary parity sensors or a controller allowed to change the sample set during the run.
