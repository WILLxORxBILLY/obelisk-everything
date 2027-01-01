# 22A · One live bit on the dependent chart

[Gate compiler](gate.py) · [Full native tour](native/Tour.obl) · [Transition witnesses](evidence/tour.json) · [Enumeration](sparse.py) · [Tallies](evidence/sparse.log) · [Lean bridge](lean/Bridge.lean)

## The signed state space

Fix the five distinct held H axes, their order and one active coset of their span. Each pair compares positively. They sum to zero, have rank four, and have square-positive signed representatives. The sign theorem uses those representatives consistently across versions. It also applies to signs taken relative to grouped squares of arbitrary fixed homogeneous representatives. Give the target its five current readings $r_i=B(x,H_i)$ in ABCDE order, A the low bit. These are its coordinate within the coset. Indeed the five by five comparison matrix has zero diagonal and ones elsewhere, hence kernel exactly the all-one vector, already the unique grade relation. Its image is precisely the even rows.

A paid letter $i$ leaves bit $i$ set and flips all other bits. A refusal preserves the row. The zero row is isolated. The fifteen active rows form the **subdivision of the complete graph on five vertices**. Name each weight-four row by the missing letter $j$ and each weight-two row by its pair $\{i,j\}$. Letter $i$ joins these two rows. Each undirected edge can be traversed in either direction with the same actor. This describes the entire reachable active component.

A closed path uses each actor evenly. Every step that pays toggles the weight class, so the length in hits is even. The net change at position $i$ is length plus count of $i$ modulo two. In particular a prefix with four distinct paid actors needs at least four more hits. This gives the sharp eight in the gate. A triangle in the unsubdivided graph pays six hits, a cyclically ordered triple repeated twice up to rotation. Its signed product is negative by three swaps. Every loop reduces by immediate backtracks to a walk on the ordinary complete graph, after moving the base point to a weight-four row if necessary. Triangles generate its cycle space by splitting at chords. Loop signs multiply because every loop is scalar. Transport to any starting row preserves a scalar. Thus **both signs occur above every active grade**. A one-bit lift is necessary even for a reader asked only for signed closed returns. A common continuation back to the start distinguishes the two sheets.

If all five requests are legal as attempts, their refusal outputs distinguish the fifteen rows. With an observable literal return and all continuations, the signed summary of a path from a fixed calibrated start has exactly 30 classes, hence five packed bits, or one extra bit if the target itself remains available. This excludes sign conventions, physical storage, control, access and separate count outputs. A reader observing only one fixed word can exploit that narrower promise.

![One active component of fifteen grades](lift/incidences.svg)

## An attaining online update

Install three profiles with native `other`. Call them $P_C=A+D$, $P_D=A+E$, $P_E=A+C$. Each is a linear combination of **held current profiles**. None is used as a port. Initialize $z=0$. At a request $i$ take its incoming hit $h=r_i$. For C, D or E do

$$
z' = z \oplus \big(h\,B(x,P_i)\big).
$$

For A and B keep $z$. Always perform the actual requested Graph and profile turns. Each toggle is unchanged on traversing its edge backwards, since its probe contains two letters other than the actor. Consider the incidence label $u_{ij}$ on the half-edge from pair $ij$ to missing $j$ under actor $i$. In row order the five sets of columns labeled 1 are

$$
\varnothing,\quad\varnothing,\quad\{A,D\},\quad\{A,E\},\quad\{A,C\}.
$$

Complement row B off the diagonal. This changes no loop sum since B occurs evenly. Now exactly one of $u_{ij},u_{ji}$ is one for each pair. Thus every triangle toggles the bit once modulo two. By the preceding cycle argument this computes every closed literal sign. In particular the negative suffix toggles and the positive one clears. Intermediate bit values depend on the choice of section. They need not equal an individual SignedWord's sign.

For an explicit open-path conversion from initial row 5 write $p(r)=r\oplus 5\oplus [|r|=4]\,31$ as five-bit masks and $F(r)=[r\in\{20,30\}]$. On a hit, $p$ toggles exactly the used actor. The toggle above plus $F(r)+F(r')$ equals the parity of higher positions in the old $p$ on each hit and zero on refusal. This finite identity is checked for all 75 requests. Consequently $p$ gives the parity section and $z+F(r)$ the inversion bit from this start. These suffice for the whole product up to later supplied calibration. The update is reversible for a named actor. It does not recover an unknown past command.

[Tour.obl](native/Tour.obl) installs E96 into the designated bank, takes an Euler circuit on this double cover and undoes the installation. Each of the 30 signed states receives each of five requests exactly once in a single run. The test circuit is supplied as an instruction sequence. The expected paths only enter the judgments. See [the compiler and checks](tour.py) and [log](evidence/tour.log). The proof of correctness does not depend on the finite tour.

## Sharp probe bound

Consider the following local class. The reader has exactly one auxiliary bit. It sees the actor and its live hit. It may also use at most one actor-specific fixed linear comparison on the current target. It has no other target lookup, history, phase, clock or count input. It must answer at every closed return, for arbitrary histories. Count one comparison whenever the designated instruction executes, including on a refusal in the straight-line program.

At each vertex both bit values are reachable and distinguishable. Each legal edge acts bijectively on the bit, hence by XOR of a fixed edge label. Immediate returns force the two directions to agree. A constant label per actor cannot handle a triangle consisting just of three such actors. Therefore at least three actors need an extra observation. Since the gate makes two requests per actor except E, this costs at least five additional straight-line comparisons. If conditional reads were available, only four successful informative calls would be necessary on these two test routes.

There is a further shared-probe bound. On a fixed coset a linear probe restricts to an affine binary form in $r$. Represent its linear part by the unique even mask, using complement equivalence. A nonconstant update given this one reading must be the reading or its complement on hits. Reversal implies that the actor coordinate of this mask is zero, since the other four entries flip on a hit. A nonconstant incidence row then has exactly two ones. Constant rows have zero or four.

For any valid labels, $u_{ij}+u_{ji}+1$ has zero sum on triangles, so equals $b_i+b_j$ by fixing one base vertex. Complement rows according to $b$. This normalizes the rows to a tournament with all outdegrees even. Either every outdegree is two, or there is a source and a sink with the remaining three of outdegree two, by summing the degrees and uniqueness of a source or sink.

* A single linear probe can serve at most two informative actors. Its even mask vanishes at every actor it serves. In the normalized tournament the row offsets for any two of those actors must differ by the edge between them. Three pairwise different binary offsets do not exist. Thus five informative actors require at least three probes.
* With source and sink present, the three informative rows all agree in the source column. Sharing a probe would require equal offsets there, contradicting the previous pair argument.

Thus three distinct linear profiles, three informative actors, five extra straight-line comparisons and one retained bit are **jointly sharp in this class**. The compiler uses three profile sums, five `compare`, five `change` and five bit `other` for this predictor. The separate signed calculation, full mask, counters and snapshot checks have their own costs. Fixed-route knowledge, unrestricted use of stored target coordinates or a genuine signed register can change the appropriate bound.

## Extension to other menu sizes

For $n\ge4$ take the analogous weight-two and weight-$(n-1)$ comparison component of an all-hit menu. The same transition rule gives a subdivided complete graph on $n$ vertices. Restrict additional probes to linear combinations of held actors and insist on one reversible bit computing the grouped-square phase for closed walks on this row graph. A solution exists exactly when $n$ is even or $n\equiv 1\bmod 4$.

Indeed any nonconstant reversible row must have even off-diagonal parity. The two input rows on opposite directions of each edge differ at every position except the actor, so the probe coefficients away from the actor sum to zero. On the weight-two input the actor coefficient adds a row constant. For odd $n$ complementing a row preserves even parity. The tournament must therefore have an even number of edges, equivalent to $n\equiv1\bmod4$. In that case use a source, sink and cyclic regular tournament on the $n-2$ remaining vertices. Each interior outdegree including the edge to the sink is $(n-1)/2$, even. For even $n$ complement any odd row of a tournament to make it even. Complements preserve closed signs since the paid path length is even and every actor count is even. Use the resulting off-diagonal ones as the coefficients of each probe. A normalized source and sink need no probes, so $n-2$ informative actors are necessary and sufficient whenever a solution exists. This concerns the row graph and specified single-read class. In particular it does not assert that every such menu is installed at rank eight.
