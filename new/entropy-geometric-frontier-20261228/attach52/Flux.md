# Recovering the balance without counting pulses

## What the six-state monitor actually watches

In [Report 51](../contact51/Monitor.md) number the gates 0 through 35. For $i=0,1,2$, the first tree in block $12i$ has offsets $x,y,z,u,v,w=0,1,2,3,4,5$. Its internal edges are $y,z\to u\to v$ and $x,v\to w$. Committing x counts $+1$, committing u counts $-1$, every other call counts zero. Call the true integer sum J. The sixth position wraps modulo six. On viable cuts $-3\le J\le2$.

An x call uses two stock operands and **creates** an x product. Its internal consumption by w is later. Updating at that later use misses the crucial cut after 12,24. The next locally eligible proposal 0 must already be vetoed. An u call consumes y and z together. Counting each input separately would count u twice. The unit of this question is one actual committed gate using its specified inputs. Legal production, downstream receipt and individual operand use are three different targets.

Grant the first nominal [36 products](../contact51/wires.json), stock readings and the closed internal pool with pair exclusion and retirement. Report 50's six stock expressions are nonconsuming. They carry no intrinsic history of their users. Let $X,U,V$ count **live** products of these three types, and $a,b$ count committed x and u. A current u remains an obligation through its v until w. If c calls of w have occurred, then $X=a-c$ and $U+V=b-c$. Consequently
$$
                         J=a-b=X-U-V.
$$
This identity is for every size with these dependencies. Actual live gate identities suffice. Exact signed values alone fail because x and y outputs in different blocks coincide.

## Derive the missing distinction from the collisions

Read the 42 external operand uses by the six stock types A,B,C,a,b,c. Equivalently count the remaining uses in a true finite inventory initially containing $8,8,8,6,6,6$ occurrence slots, debiting at use. This latter contract would need real custody of those slots. No retirement of a reusable stock expression follows from the K product. Leave out issue order, user identities and the X/U class. Keep only the anonymous multiset of live signed results. Roots may be collected immediately.

Seek a weight q on each distinguishable value, zero on collected roots, such that
$$
 q(\text{left})+q(\text{right})-q(\text{out})=d_g e
$$
where $d_g$ is the required step and e a nonzero element in an abelian group. These are algebraic residues, unrelated to occurrence probabilities or to quadratic charge. Consider one collision on each cyclic pair of axes j and $j+1$. Write H,L for the corresponding high and low weights. The x gate uses high then low, the y gate low then high and their output has one common weight. Subtraction forces
$$
              (L_{j+1}-H_{j+1})-(L_j-H_j)=e.
$$
Adding around the three names gives $3e=0$. Hence **every nonzero additive signal has order exactly three**. Enlarging its carrier cannot remove this restriction. On a general permutation of names with these paired gates the exact criterion on the pairs is that each cycle length annihilate e. Sum around each cycle for necessity. For sufficiency integrate this difference equation around each cycle and take the shared output weight from y. Other products and roots can add constraints.

Take $e=1$ modulo three. Write $L_i-H_i=t+i$ on A,B,C numbered from zero. Both actual roots of block i use $2L_i+L_{i+1}+H_i+H_{i+1}+2H_{i-1}$ in total and have net step zero. Neutrality gives $H_{i+1}+H_{i-1}=1$ modulo three. Thus **all solutions** on the six roles are
$$
                    (2,2,2,t,t+1,t+2),\qquad t\in\mathbb Z/3 .
$$
Propagate the equation through both trees. The remaining repeated values come from equal products with equal steps and cause no further obstruction. The [exact calculation](flux.py) tests all 729 tuples. Choose $t=0$ to print coordinates. Changing t has no effect on the answer.

## The present cut theorem

Let the observable be
$$
             F=\sum_{\rm external\ uses} q-\sum_{\rm live\ outputs}q .
$$
At a committed gate each external input adds one weight. Each retired internal input also contributes its weight because it leaves the subtracted sum. The new result subtracts its own weight. Thus **$F=J\bmod 3$ at every cut**, by induction from zero. The entire initial use inventory has weight zero. With actual residual slots the same F is minus the sum over the remaining slots and the live products. There is no chronological receipt in this formula. [Lean](lean/Flux.lean) proves the multiset step, trace induction, torsion obstruction and decoding window.

This is also a general test. For a finite set of events let each column of M list the change in visible multiplicities under that event. A linear reading giving unit steps d modulo three exists iff $d$ annihilates $\ker M$ over the three-element field. Necessity follows from $q^\top M=d$. Conversely define the functional $Mz\mapsto dz$ on the image and extend a basis. For a partial set of attainable events use just those columns. An actual silent bypass with zero column and nonzero desired step defeats even a nonlinear decoder on the same before and after views. No algebra selects an apparatus enforcing these changes.

## Exact lift and minimum price

Here signed values identify U,V and the number m of occupied mixed x/y classes. Put $T=U+V$ and let $x_0$ be the representative of $F+T$ in $\{0,1,2\}$. Then on viable cuts
$$
             J=x_0+3[\,x_0=0,\ m=3,\ T>0\,]-T .
$$
Only $X=0,3$ can collide. With three mixed classes occupied, $X=0$ means all three y are live, so no u has happened. With $X=3$ no w has happened, and viability requires some u, hence $T>0$. The unguarded prefixes 0,12,24 and 1,13,25 have the same stock-use multiset and live triples and balances 3 and 0. Viability matters for the lift. At a locally eligible x, $a<3$ and the veto is simply $T=0$ and $F=2$.

On the 1,588,775 viable cuts, 519,103 anonymous inventories give one balance, 276,480 give two, and 66,096 give three. These are counts of distinct visible inventories. The three prefixes (0,12), (13,12), (13,25) attain the same inventory but balances 2,1,0. Thus one additional three-valued distinction is necessary and sufficient to read the exact balance given that inventory. Gate 24 is locally eligible after both the first and the last prefix, since 1 is absent. Only the first requires a veto. This is a bound on the retained distinction. Reading or physically maintaining the stock debits still costs work.

For any length l of the same abstract x/y conflict cycle the analogous lift uses $F=J\bmod l$, m up to l and the same indicator with l in place of 3, whenever the other labels still identify T. Fill $l-1$ mixed classes independently by x or y. All balances $0,\ldots,l-1$ occur behind one inventory. The statement is conditional on the alias pattern and availability of the residue. It does not assert the other trees admit such a calibration at every size.
