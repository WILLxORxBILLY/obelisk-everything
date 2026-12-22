# The Shared Companion Theorem

For holes 01,02,03,04,12 in the split exterior model, and for every relabeling, the two active crossings and isolated site admit a **single Pauli replacement in no greater dimension**. The same holds for holes 01,02,03,04,14,23. In both orbits the exact minimum is

\[
 d_{\rm unitary}=d_{\rm Pauli}=8\min_{L,U,s}2^{r+\epsilon}.
\]

The finite values are 8, 16 and 32. The empty minimum is infinity. The selected set U need only be inclusion-minimal for the other choices. This is a written proof with a small finite lemma checked twice. The Lean file proves parts of the argument.

## 1. Scope and reductions

Eight rows prescribe scalar signs for products of pairwise commuting Hermitian involutions on a common nonzero finite-dimensional complex space. Five core rows 0 through 4 have even incidence in each column and product of signs −1. Additional rows a,b have private variables, c has none, and exterior columns ac and bc both exist. Terms may equal identity or each other. A site is a pair of core rows, with all columns having precisely that core support. A hole has at least one column there missing all three additional rows. There is no assumption on commutators outside row tests. The conclusion concerns an available solution. The original operators and their statistics may change.

Use the reductions of the [four-edge star proof](prior/prior/prior/Proof.md) §1, with the following details. Reserve one private variable in each of a,b for the final product reset. Merge identical columns, clear exterior ab, absorb exterior abc into ac. Write W,V for exterior ac,bc. Both commute with every c tag and with each other. W commutes with a tags, V with b tags, and the product C* of all core c tags equals ±WV. A weight-four core column commutes with the whole core. If marked on any additional row it commutes with both W,V by C* and a direct test. Fix such columns on a common nonzero sector and absorb signs. Unmarked weight-four columns (heavies) remain. Their sectors need not be preserved by W,V.

At a site use binary masks a=1, b=2, c=4. Move a strict superset into an available submask, multiplying the two tags. If c is lost, also multiply the moved tag into W when it bears a, otherwise V when it bears b. That tag commutes with both exterior products, the c row and the required private row. Keep c-only above the empty mask. Thus a hole g retains its empty tag and optionally a c tag G_g. Active masks are an antichain. Unused variables can be identity. Write P_i for each site total, C_i for its c aggregate (G_i at holes), D_i=P_i C_i. Missing products mean identity.

Two sites are neighbors if their edges are disjoint. On a heavy sector the star products of totals are scalar, with product −1 because each heavy occurs four times. Eliminate the four edges through 0 by these equations. The other six satisfy
\[
 (12\ 13\ 14)(12\ 23\ 24)(13\ 23\ 34)(14\ 24\ 34)=-I .
\]
Commuting incident edges cancel 12 and 34. The middle 14 and 23 commute with both 13 and 24 and cancel in nested order. Thus 13 and 24 anticommute. Relabeling gives negative exchange at every neighboring pair. The six edges away from 0 form three independent anticommuting pairs. Their algebra splits off three qubits, as seen by diagonalizing one letter in each pair and translating by its mate. Hole totals through 0 are signed products of their three other incident edges. This calculation also rules out a missing site.

In the core Pauli basis each site tag has components only along identity and its own total, with coefficients on multiplicity space. Indeed the incident totals with the site itself span its five-dimensional perpendicular (at 12 take 12,13,14,23,24). Any neighboring total implements the same flip, written prime. These identities hold on the direct sum of heavy sectors. Tested commutations at distinct sites persist under independent flips. Conjugate by a neighbor of one that neither equals nor neighbors the other. Such choices exist by degree three and the absence of triangles and squares in the Petersen graph.

## 2. The Sector Record Theorem

In lexicographic edge order the hole masks are 31 and 207. Their active pairs are respectively (13,24),(14,23) and (13,24),(12,34). Only 31 has the isolated active site 34. In 207 the holes 14,23 have no active neighbor. For 31 the active-to-hole neighbor lists are

| i | 13 | 24 | 14 | 23 | 34 |
|---|---|---|---|---|---|
| N(i) among holes | 02,04 | 01,03 | 02,03 | 01,04 | 01,02,12 |

For a pair with disjoint non-c masks choose a at i and b at j, recording (i,j,1,−1). We call it free. Otherwise it is forced. Then all non-c tags across it commute, so D_i and D_j commute. Moving the totals left and canceling gives
\[
 C_i' C_j=-C_j'C_i,\qquad Q_i=-Q_j,\qquad Q_i=C_i'C_i .
\]
Flip i alone to see that Q_i equals its inverse. These involutory ratios commute with the totals, heavies and all c aggregates by independent flips and local involutivity.

At any active site lacking both private singleton choices (neither a nor b occurs alone), W and V both commute with its total. Conjugating C* by that total gives the product of the three neighboring Q's equal to identity. Each can be flipped alone among those three by a different neighbor of its site, again by girth five. Thus all three are involutory with the same commutations. Call such an active site rigid.

Take joint sectors of the heavies and all ratios just proved involutory. This counts dimension without restricting either exterior product. On each sector orient a forced pair i,j with Q_i positive, Q_j negative. Since P_i anticommutes with C_j there, some available non-c mask A at i is disjoint from some c-bearing H at j. Otherwise the whole P_i would commute with C_j. Choose any non-c companion t at j if present, else 0. Record (i,j,A,t). Necessarily A is 1,2 or 3 and t is 0 or meets A. Keep the witness H. Let L consist of both records.

At 34 in case 31 choose s to be any available private singleton if possible. Otherwise choose 3 if available, else choose class 4, signifying an arbitrary available c-bearing tag. There all tags then bear c. Use s=0 in 207. Let U consist of the negative holes among the involutory ratios recorded above. Every chosen hole requires an actual c tag. Write q_k for the parity of N(k) intersected with U. Impose exactly the following tests on forced records and the isolated choice, besides availability.

* A=3 requires q_i=1, and t=3 requires q_j=0.
* t=0 requires no selected hole neighboring j.
* s=3 requires q_34=0. Class 4 requires no selected hole neighboring 34.

These follow respectively from rigidity with the mate's sign, from P_j=C_j commuting with each selected G, and from isolation with rigidity or P_34=C_34. A mask 3 precludes a singleton by the antichain rule. Unknown Q's cannot affect the rigidity tests. Now shrink U to any inclusion-minimal subset still passing the tests. No removed sign is treated as positive in the input.

Let J be the negative forced endpoints and M their union with this smaller U. Take K to be the adjacency matrix induced on M, over the binary field, and 2r its rank. Each
\[
 Y_k=P_k C_k\quad(k\in M)
\]
commutes with the core totals on the sector. Their mutual exchange matrix is K since the C's commute and each selected C flips negatively at every neighbor. This includes **hole against hole**. Symplectic elimination gives r further anticommuting pairs commuting across pairs and with the core. Hence the sector dimension is a multiple of \(8\cdot 2^r\). At equality the joint commutant of the totals and Y's on that sector is scalar by the same eigenspace translation argument.

## 3. The Common Sign Theorem

Prescribe the exterior sign w of W against the six independent core totals. At each pair set
\[
 w_i=[A=2](1+q_i),\qquad w_j=[t=-1\text{ or }t=2]q_j.
\]
In 31 set w_34=[s=2]q_34 and let w_12 be a free bit. In 207 set w_14=w_23=0. Extend to the four edges through 0 by summing the incident signs at each nonzero vertex. Put ε=0 if for some permitted bit the restriction of w to M lies in the image of K. Otherwise put ε=1.

Represent K by Pauli labels Y on r qubits via its nondegenerate quotient. In the successful case there is an auxiliary word with signs w on those Y's by the image condition. In the other case add one qubit, append Z to just the Y's requesting sign one and take X on that qubit as the auxiliary word. Multiply this word by the unique core label implementing w. This gives one W for the entire problem.

1. Give a free pair its indicated totals. For a forced pair put P_i on A, P_j Y_j on H and Y_j on t when present. When t=0 the j row of K and its requested bit are zero, so Y_j is identity.
2. For g in U put P_g Y_g on c and Y_g on the empty mask. At other holes use only the empty total. If present put P_34 on the indicated s mask. In class 4 any chosen c-bearing mask works because no selected hole touches it.
3. The core and auxiliary exchanges cancel between selected c tags. At a forced pair A and H are disjoint. Different active components commute, and nonneighbor core tests hold because the corresponding auxiliary signs vanish. The exchange bit of C* on a forced first total is 1+q_i, on a free first total it is q_i, on every second total it is q_j, and on the isolate it is q_34. Furthermore C* acts on Y_j as on P_j since it commutes with P_j Y_j. The sign rule therefore makes W commute with all a,c tags and V=±W C* with all b,c tags. The tests for ab are precisely the parity rules above.
4. Choose Hermitian phases. Set heavies to identity. Restore any odd core sign pattern by pairing discrepant vertices and negating one tag at each corresponding edge. Choose V's sign after this adjustment, and reset the two private products. All row equations hold in dimension \(8\cdot2^{r+\epsilon}\).

## 4. The Twelve Exceptions Theorem

The following finite lemma is on abstract records, independent of any operator dimension. The table counts inclusion-minimal choices before imposing mask availability.

| holes | r=0 | r=1, ε=0 | r=1, ε=1 | r=2 | other |
|---|---:|---:|---:|---:|---:|
| 31 | 1904 | 260 | 12 | 308 | 0 |
| 207 | 516 | 64 | 0 | 84 | 0 |

In the twelve cases s=3, U={01,02}, and J is {23,24} or {13,14}. Both pairs are forced and their two t's are 1 and 2 in some order. The two J rows of K coincide and meet just one selected hole. In particular the exceptional cost is always 32.

Here is reproducible finite proof detail. For each of two orientations of each pair use (1,−1) and all (A,t) with 1≤A≤3, 0≤t≤3 and either t=0 or A bitwise-intersects t. This gives 22 per pair. For each s test all hole subsets by §2. Retain a subset if it passes and no proper subset passes. Form K and take the set of all binary sums of rows. Its size is 4^r. Test the allowed w restrictions for membership. In 207 the two unused holes drop from every minimal subset since no rule sees them. [First checker](verify.py) performs symplectic elimination and constructs the rows. [Independent checker](independent.py) uses literal powersets including those unused holes and row sums, and verifies every entry in the [ledger](choices.json). In 31 the free bit on 12 matters. Requiring it to be zero changes the calculation.

## 5. The Locked Product Theorem

Suppose a finite solution exists. Choose a counting sector and minimal record as in §2. Outside the twelve cases §3 fits in its dimension. In the twelve cases the sector costs at least 16. If the total reduced dimension is at least 32 we are done. If another sector has r=0 its own construction already works. Otherwise every sector costs a multiple of 16, so we have just one sector and dimension exactly 16. **Only now** are the input exterior products used on that entire sector.

Write x,y for the two Y's at J. Identical rows mean xy commutes with all selected Y's and core totals, hence is scalar. Each is an involution, so x=±y. If either endpoint has both singleton companions available, choose t there to match the other. This is allowed since a forced pair with both companions requires A=3. Neither the parity tests nor minimality change. The table then gives ε=0.

Otherwise the two companions are unique. Label x the a companion, y the b companion. Consequently W fixes x and V fixes y. Since xy is scalar, W also fixes y. We show C* must negate y, a contradiction.

At y's site j, C_j commutes with C*, so it suffices to compute the action on P_j. Its mate has positive Q. One adjacent hole in U has negative Q. The last adjacent hole g is outside U, and its action has never been assumed homogeneous. This hole neighbors j but misses the site of x. Thus G_g commutes with x by the core tests. Since xy is scalar, it commutes with y as well. It commutes with C_j by the c tests, hence with P_j=y C_j. Therefore exactly one neighbor contributes a minus sign. This contradicts C*=±WV fixing y.

This proves the cost formula and simultaneous replacement. No connected transport, common exterior eigensector, or independent normalization of the components was assumed. In particular the extra qubit in the exceptional construction is forced when no cheaper record exists.
