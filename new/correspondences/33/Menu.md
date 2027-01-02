# The exact boundary for changing actors

The stationary-inventory theorem is sufficient for counting. There is a second, sharp formulation for a **changing** source. It uses no assumption of n permanent sites or even n distinct available profiles. Keep the actual F18 action and faithful start and end measurements. A delivery here includes a cold attempt. Distinguish productive changes below.

## Local theorem

Fix m windows with starts $q_j$ and nonzero desired changes $d_j$. Assume the honest single delivery is feasible in each window, so $d_j$ belongs to the permitted menu $A_j$ and $B(q_j,d_j)=1$. Any sequence of permitted actors may be delivered within a window. Apart from a global total cap $m+1$ there are no joint restrictions. This last independence is needed only for necessity.

**Theorem 7.** Every history returning these endpoints delivers exactly one turn in each window iff

$$\forall j,\ \forall a\in A_j,\qquad B(q_j,a)=1\quad\text{and}\quad B(d_j,a)=0.$$

**Proof.** Any cold actor at the beginning can be inserted before the honest turn. Any cold actor at the end can be appended after it. Both produce the same endpoint with one extra delivery. Thus all menu elements must be hot at both ends. Subtraction gives the displayed condition. Conversely the only possible exception to one delivery per window is a two-turn window, since no change is zero. In a two-turn realization the first turn must be productive by initial heat. The second must be productive by final heat, since F2 makes its own heat invariant across the turn. Write the actors a,b. Then $a+b=d_j$. This implies $B(a,b)=B(a,d_j)=0$. Hence $B(q_j,d_j)=1+1=0$, a contradiction. ∎

A menu can be very large. The data do not have to select any particular actor in advance. Honest feasibility is needed to state necessity without vacuity. For sufficiency without presupposing a feasible honest trace, require nonzero changes with $B(q_j,d_j)=1$ and the displayed conditions on the actual possibilities. Any realizing trace must then itself prove feasibility.

If only **productive** deliveries count, the exact two-productive-turn obstruction is instead an a with $a,d_j+a\in A_j$, $B(q_j,a)=1$ and $B(a,d_j)=1$. Indeed $B(q_j,d_j+a)=0$ but $B(q_j+a,d_j+a)=1$. Conversely solving for the second actor in any two-productive-turn realization gives exactly these equations. A silently added delivery is not a productive event. This distinction prevents promoting a proof about one change into a proof about one contact.

## Maximal moving menu in the split bank

Take the same q throughout. Suppose the $d_j$ span a silent n-space U in a nonsingular alternating $2n$-space. Then $U^\perp=U$. If every window has the same allowed menu, the unique largest menu containing the honest actors and forcing exact counts under the cap is

$$\boxed{A_{\max}=\{a\in U:B(q,a)=1\},\qquad |A_{\max}|=2^{n-1}.}$$

The intersection of the conditions of Theorem 7 is exactly this set. A nonzero linear functional splits U evenly. Any outside actor is cold initially or can be appended silently at some endpoint. At cap $m+2$ even this maximal menu cannot protect a single honest turn from triplication. At n=3 the three columns 9,18,36 and their sum 63 are all allowed at q=7. At n=12 a menu of 2,048 distinct profiles is possible. Logical membership of **every** delivery in this menu still needs a physical justification.

**An alternative sufficient contract.** The inventory can change at every event. Suppose only that the span of all actually delivered profiles has dimension at most n over the run, and that every delivered actor has charge one under the same quadratic refinement Q. This is a promise about actual contributors, including silent ones. It follows for instance from a fixed silent source sector, without fixing the profiles. If returns span a silent U of dimension n, the actual span equals U by containment and dimension. Q is linear on U by polarization. Verify $B(q,d)=Q(d)$ on a returned basis. It now holds throughout U, making every actually delivered actor hot. The aggregate parity argument of Theorem 3 applies unchanged. The result forces counts and grades at the events. It cannot force body continuity. Rank of the returned changes gives a **lower** bound on actual span, so dropping the independent upper bound is not justified.

**Preparation.** For a known allowed family A and desired changes, first check orthogonality to the desired changes. Then solve $B(q,a)=1$ for each a by Gaussian elimination. With a nonsingular calibrated bank this is possible exactly if no odd subset of A sums to zero. An odd relation would send zero to one. In the absence of such a relation assigning each a value one extends linearly to the span, then to the space. For a charged silent family Q itself supplies this assignment. Thus the algebra can design the necessary challenge and quantify the maximal permitted source space. It cannot enforce that a real interface obeys it.

**Why the physical question survives.** In the maximal menu one body may move through different allowed grades, or a pair of bodies may alternate at one grade. The visible changes continue to pass. Even perfect count certification has no power to distinguish those histories without a connection between profile and persistent body. [Incidence](Incidence.md) describes the stronger condition under which the binding at contact times follows.
