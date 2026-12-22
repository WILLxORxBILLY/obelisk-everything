# When does a finite seed need unbounded memory?

## A distinction can disappear during formalization

The [REPAIR history](#session/01a28369) and [Otherness](#read/O) meet at an easily missed step. Form a rank-two alternating quotient. Its three nonzero profiles A, B and A+B are permuted by the six linear automorphisms. If primitive multiplicities are retained, only permutations preserving the three counts survive. Their orders are 1, 2 and 6 when all counts differ, two tie or all tie. An ordered pair of distinct nonzero profiles fixes the third, so the action on such choices is free. Under this symmetry model a choice therefore needs respectively one, two or six possible marks. Encoding the marks costs zero, one or three fixed-length bits. Passing immediately to the generated vector space destroys the count asymmetry that can choose an orientation for free. Choosing an individual inside a repeated profile is a further question.

There is a second loss. A static comparison can specify the action of a constructed query on both parents. [CURVATURE LIGHT MEMORY](#session/01a2826c) shows how such a query acts through its construction. If the language says nothing about which executable word is invoked, changing the invocation preserves that static evidence. [ENT ORTH](#session/01a29199) recovered the author's D6 amendment on precisely this point. The execution law and autonomous choice must be accounted for. In [MODES](#session/01a283f2) the edited eleven-site ring is evidence for the narrower proposition that a particular initial contact under an installed law can create the relations sustaining recurrence. A small construction can discharge a premise inside a model without deriving the entire model.

## A shared port makes a translation possible

[DISTINCTIONS](#session/01a290db) uses two reflections fixing the same direction. On an affine chart they are $A(z)=-z$ and $B(z)=2-z$. Both square to identity. Their ordered product $BA(z)=z+2$ has an infinite orbit in characteristic zero. Reduction modulo a fixed integer makes that orbit finite. Even over the original chart a constant detector gives a single observational state. The unbounded orbit and the unbounded *observable* demand require separate arguments.

[FUSION BOUNDARY](#session/01a2915b) supplies a suitable detector. In its forward coordinates take the reduction
$$
F(x,y)=\begin{cases}
(x+1,y-1)&y>0,\\
(0,x+1)&y=0,
\end{cases}\qquad b(x,y)=[y=0].
$$
Starting at the origin, each level $m=x+y$ is traversed from $(0,m)$ to $(m,0)$. The next step opens level $m+1$. This proves that every nonnegative pair occurs. The observation is one exactly at the end of a level. End times start at zero and successive differences are $2,3,4,\ldots$, hence $t_i=i(i+3)/2$. A finite deterministic generator with fixed evolution must repeat a state and thereafter repeat its output periodically. An eventually periodic sequence with infinitely many ones has bounded gaps. This one does not.

## Exact theorem for any finite observation window

Here is a sharper consequence derived for this edition. Permit any reachable start. For an integer $H\ge1$ demand the next H readings, including the current one. The minimum number of possible initial records is
$$
N(H)=1+H+\left\lfloor\frac{(H-1)^2}{4}\right\rfloor .
$$
In fact it suffices to keep the offsets of the first two ones, clipping each at H to denote absence. At $(x,y)$ they are $y$ and $x+2y+2$. If two ones occur, their gap $g=x+y+2$ identifies the level and their first offset identifies the position. These determine the entire infinite future. If fewer than two occur the clipped pair already describes the window. Conversely the window returns both clipped offsets. The two records determine each other.

Count the windows. One contains no one. All H placements of a single one occur by taking the level sufficiently large. For two or more ones the first offset $r$ must satisfy $0\le r\le g-2$ and $r+g\le H-1$. Conversely each such pair occurs at $(g-2-r,r)$. Each contributes a different window. Hence the extra count is
$$
\sum_{g=2}^{H-1}\min(g-1,H-g)=\left\lfloor (H-1)^2/4\right\rfloor,
$$
by summing the rising and falling halves. Any record answering the H readings must distinguish different windows. Numbering the windows attains the bound with a supplied position counter. This counts initial records. An apparatus required to return to the same full H-step capability after each tick has to handle every future tick by induction. No finite record suffices for that stronger task.

|Readings|Classes|Fixed-length bits|Classes with one more reading|
|---|---:|---:|---:|
|2|3|2|5|
|4|7|3|10|
|8|21|5|26|
|16|73|7|82|
|64|1,057|11|1,090|

### Executable test

The finite input panel contains all levels through H+2. It covers all cases for length H+1. Two hits force level at most H−2. A single hit at any required offset can be placed on level H+2, and its first position can also lie beyond the window. With unary position columns, the next x-zero column is the present y-zero column. For positive i, the next x-i column is the conjunction of y nonzero and x at i−1. The next y-i column is the XOR of two disjoint terms, live descent from i+1 or boundary reset from x at i−1. Those are the actual updates executed in the programs.

The host supplies starts and the proposed clipped coordinates. Native evaluation runs the recurrence and proves mutual recovery between the readings and those coordinates, then refutes recovery of the next reply. An independent enumeration compares all windows through H=64 against the formula. No new primitive or interpreter change is involved. The general proof still rests on the argument above.

[Two](Return2.obl) · [Four](Return4.obl) · [Eight](Return8.obl) · [Sixteen](Return16.obl) · [Generator and checker](growth.py) · [Receipts](growth.json)

## Three independent meanings of growth

[PHASE](#session/01a26738) gives a transport proof. On a half-line with a common left boundary and $F(x)_i=x_{i+1}\oplus f(x_{i-1},x_i)$, a first difference at $d>0$ moves to $d-1$ because the two f inputs there agree and the right input differs. Earlier positions still agree. Induction gives exact detection time d at site zero. If all starting prefixes are allowed, all $2^H$ prefixes of length H are distinguished in H readings. Locality excludes any dependence on later bits during those readings. This is exponential window complexity under a rich preparation menu. The preceding single orbit has quadratic window complexity.

The [seed experiment](#read/mseed) asks the inverse question. How long must one wait to identify every n-bit initial address from valuation-parity replies? The sharp horizon is $3\cdot 2^{n-1}$. At seven bits, the pair 128 and 192 survives 191 replies and separates on the 192nd. The data are one bit per call, yet the first 191 calls tell a fair choice between that pair nothing. [RULIO](#session/01a285a9) adds an intervention test. In its specified growing two-row law, suppressing any one of the simultaneous opposing encounters at a given width causes eventual extinction. The counterfactual dependence of growth on an encounter is stronger than counting encounters. It is different from recovering which encounter occurred.

These examples distinguish growth of the reachable domain, number of visible futures, observation delay and dependence of survival on an act. They also locate the added resources. Integer addresses grow, extended rows acquire sites, or a family of preparations is supplied. A bounded description of the law alone does not put a fixed bound on the changing physical carrier.
